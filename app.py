
import os
import mysql.connector

from flask import Flask, send_from_directory, jsonify, request, Response
from uuid import uuid4
from icalendar import Calendar, Event
from datetime import datetime, timezone
from zoneinfo import ZoneInfo

app = Flask(__name__)

STUDENT_ID = "ST001"
BASE_URL = os.environ.get(
    "ASACS_BASE_URL",
    "http://127.0.0.1:5001"
).rstrip("/")

KUWAIT_TIMEZONE = ZoneInfo("Asia/Kuwait")


# Database connection
def get_db_connection():
    return mysql.connector.connect(
        host="localhost",
        port=3306,
        user="asacs_app",
        password=os.environ["ASACS_DB_PASSWORD"],
        database="asacs"
    )


# Student interface
@app.route("/")
def home():
    return send_from_directory(app.root_path, "index.html")


# Database connection test
@app.route("/api/test-db")
def test_db():
    connection = get_db_connection()

    try:
        cursor = connection.cursor(dictionary=True)

        cursor.execute("""
            SELECT studentId, name
            FROM Student
        """)

        students = cursor.fetchall()
        cursor.close()

        return jsonify({
            "status": "success",
            "students": students
        })

    finally:
        connection.close()


# Retrieve student course selections
@app.route("/api/selections", methods=["GET"])
def get_selections():
    connection = get_db_connection()

    try:
        cursor = connection.cursor(dictionary=True)

        cursor.execute("""
            SELECT sectionId
            FROM CourseSelection
            WHERE studentId = %s
            ORDER BY sectionId
        """, (STUDENT_ID,))

        selections = cursor.fetchall()
        cursor.close()

        return jsonify({
            "studentId": STUDENT_ID,
            "sections": [
                item["sectionId"] for item in selections
            ]
        })

    finally:
        connection.close()


# Save student course selections
@app.route("/api/selections", methods=["PUT"])
def save_selections():
    data = request.get_json(silent=True)

    if not isinstance(data, dict):
        return jsonify({
            "error": "Invalid request"
        }), 400

    sections = data.get("sections")

    if not isinstance(sections, list) or not all(
        isinstance(section, str) for section in sections
    ):
        return jsonify({
            "error": "Invalid selections"
        }), 400

    connection = get_db_connection()

    try:
        cursor = connection.cursor(dictionary=True)
        selected_courses = set()

        for section_id in sections:
            cursor.execute("""
                SELECT courseId
                FROM Section
                WHERE sectionId = %s
            """, (section_id,))

            section = cursor.fetchone()

            if section is None:
                return jsonify({
                    "error": "Invalid section"
                }), 400

            if section["courseId"] in selected_courses:
                return jsonify({
                    "error": "Only one section per course is allowed"
                }), 400

            selected_courses.add(section["courseId"])

        cursor.execute("""
            DELETE FROM CourseSelection
            WHERE studentId = %s
        """, (STUDENT_ID,))

        for section_id in sections:
            cursor.execute("""
                INSERT INTO CourseSelection
                (selectionId, selectedAt, studentId, sectionId)
                VALUES (%s, NOW(), %s, %s)
            """, (
                str(uuid4()),
                STUDENT_ID,
                section_id
            ))

        connection.commit()
        cursor.close()

        return jsonify({
            "status": "success",
            "studentId": STUDENT_ID,
            "sections": sections
        })

    except mysql.connector.Error:
        connection.rollback()

        return jsonify({
            "error": "Unable to save selections"
        }), 500

    finally:
        connection.close()


# Retrieve published assessments for a student
def get_student_assessments(student_id):
    connection = get_db_connection()

    try:
        cursor = connection.cursor(dictionary=True)

        cursor.execute("""
            SELECT DISTINCT
                a.assessmentId,
                a.title,
                a.assessmentType,
                a.assessmentDate,
                a.status
            FROM Assessment a
            JOIN AssessmentSection ast
                ON a.assessmentId = ast.assessmentId
            JOIN CourseSelection cs
                ON ast.sectionId = cs.sectionId
            WHERE cs.studentId = %s
                AND a.status = 'Published'
            ORDER BY a.assessmentDate
        """, (student_id,))

        assessments = cursor.fetchall()
        cursor.close()

        return assessments

    finally:
        connection.close()


# Retrieve personalized academic calendar
@app.route("/api/calendar", methods=["GET"])
def get_calendar():
    assessments = get_student_assessments(STUDENT_ID)

    for assessment in assessments:
        assessment["assessmentDate"] = (
            assessment["assessmentDate"].isoformat()
        )

    return jsonify({
        "studentId": STUDENT_ID,
        "assessments": assessments
    })


# Issue #2: Generate or retrieve subscription link
@app.route("/api/subscription", methods=["GET"])
def get_subscription():
    connection = get_db_connection()

    try:
        cursor = connection.cursor(dictionary=True)

        cursor.execute("""
            SELECT feedId, subscriptionURL
            FROM CalendarFeed
            WHERE studentId = %s
        """, (STUDENT_ID,))

        feed = cursor.fetchone()

        if feed:
            feed_id = feed["feedId"]

            subscription_url = (
                f"{BASE_URL}/calendar/{feed_id}.ics"
            )

            if feed["subscriptionURL"] != subscription_url:
                cursor.execute("""
                    UPDATE CalendarFeed
                    SET subscriptionURL = %s
                    WHERE studentId = %s
                """, (
                    subscription_url,
                    STUDENT_ID
                ))

        else:
            feed_id = str(uuid4())

            subscription_url = (
                f"{BASE_URL}/calendar/{feed_id}.ics"
            )

            cursor.execute("""
                INSERT INTO CalendarFeed
                (feedId, subscriptionURL, lastUpdated, studentId)
                VALUES (%s, %s, NOW(), %s)
            """, (
                feed_id,
                subscription_url,
                STUDENT_ID
            ))

        connection.commit()
        cursor.close()

        return jsonify({
            "status": "success",
            "studentId": STUDENT_ID,
            "feedId": feed_id,
            "subscriptionURL": subscription_url
        })

    except mysql.connector.Error:
        connection.rollback()

        return jsonify({
            "error": "Unable to generate subscription"
        }), 500

    finally:
        connection.close()


# Issue #3: Generate ICS feed using current database data
@app.route("/calendar/<feed_id>.ics", methods=["GET"])
def calendar_feed(feed_id):
    connection = get_db_connection()

    try:
        cursor = connection.cursor(dictionary=True)

        cursor.execute("""
            SELECT studentId
            FROM CalendarFeed
            WHERE feedId = %s
        """, (feed_id,))

        feed = cursor.fetchone()
        cursor.close()

    finally:
        connection.close()

    if feed is None:
        return jsonify({
            "error": "Calendar feed not found"
        }), 404

    student_id = feed["studentId"]

    assessments = get_student_assessments(student_id)

    calendar = Calendar()

    calendar.add("prodid", "-//ASACS//Academic Calendar//EN")
    calendar.add("version", "2.0")
    calendar.add("calscale", "GREGORIAN")
    calendar.add("method", "PUBLISH")
    calendar.add("X-WR-CALNAME", "ASACS Academic Calendar")
    calendar.add("X-WR-TIMEZONE", "Asia/Kuwait")

    generated_at = datetime.now(timezone.utc)

    for assessment in assessments:
        event = Event()

        event.add(
            "uid",
            f"{assessment['assessmentId']}@asacs"
        )

        event.add(
            "summary",
            assessment["title"]
        )

        assessment_date = assessment["assessmentDate"]

        if isinstance(assessment_date, datetime):
            if assessment_date.tzinfo is None:
                assessment_date = assessment_date.replace(
                    tzinfo=KUWAIT_TIMEZONE
                )

            assessment_date = assessment_date.astimezone(
                timezone.utc
            )

        event.add("dtstart", assessment_date)
        event.add("dtstamp", generated_at)

        event.add(
            "description",
            f"Assessment Type: {assessment['assessmentType']}"
        )

        event.add(
            "categories",
            [assessment["assessmentType"]]
        )

        event.add("status", "CONFIRMED")

        calendar.add_component(event)

    ics_content = calendar.to_ical()

    # Record the latest successful feed generation
    connection = get_db_connection()

    try:
        cursor = connection.cursor()

        cursor.execute("""
            UPDATE CalendarFeed
            SET lastUpdated = NOW()
            WHERE feedId = %s
        """, (feed_id,))

        connection.commit()
        cursor.close()

    finally:
        connection.close()

    return Response(
        ics_content,
        mimetype="text/calendar",
        headers={
            "Content-Disposition":
                'inline; filename="asacs.ics"',
            "Cache-Control": "no-cache"
        }
    )


# Run application
if __name__ == "__main__":
    app.run(port=5001)
