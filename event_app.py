import tkinter as tk
from tkinter import ttk, messagebox
import mysql.connector

# Connect to MySQL database
def connect_db():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="Sid@9623",
        database="college_event_mgmt"
    )

# Load event data into the table
def load_events():
    tree.delete(*tree.get_children())  # Clear table
    conn = connect_db()
    cursor = conn.cursor()
    cursor.execute("SELECT event_id, name, event_date FROM events")
    for row in cursor.fetchall():
        tree.insert("", "end", values=row)
    conn.close()

# Register student to selected event
def register_student():
    selected = tree.focus()
    if not selected:
        messagebox.showwarning("Select Event", "Please select an event first.")
        return
    
    event_id = tree.item(selected)['values'][0]
    student_id = student_entry.get()
    
    if not student_id:
        messagebox.showwarning("Input Required", "Please enter a student ID.")
        return

    try:
        conn = connect_db()
        cursor = conn.cursor()
        cursor.execute("INSERT INTO event_participants (student_id, event_id) VALUES (%s, %s)", (student_id, event_id))
        conn.commit()
        conn.close()
        messagebox.showinfo("Success", f"Student {student_id} registered for event {event_id}.")
    except mysql.connector.Error as err:
        messagebox.showerror("Error", f"Database error: {err}")

def create_event():
    def save_event():
        name = name_entry.get()
        date = date_entry.get()

        if not name or not date:
            messagebox.showerror("Error", "All fields are required.")
            return

        try:
            conn = connect_db()
            cursor = conn.cursor()
            cursor.execute("INSERT INTO events (name, event_date) VALUES (%s, %s)", (name, date))
            conn.commit()
            conn.close()
            messagebox.showinfo("Success", "Event created successfully!")
            create_window.destroy()
            load_events()
        except mysql.connector.Error as err:
            messagebox.showerror("Database Error", str(err))

    create_window = tk.Toplevel(root)
    create_window.title("Create New Event")

    tk.Label(create_window, text="Event Name:").pack(pady=5)
    name_entry = tk.Entry(create_window)
    name_entry.pack(pady=5)

    tk.Label(create_window, text="Event Date (YYYY-MM-DD):").pack(pady=5)
    date_entry = tk.Entry(create_window)
    date_entry.pack(pady=5)

    tk.Button(create_window, text="Save Event", command=save_event).pack(pady=10)


def view_winners():
    selected = tree.focus()
    if not selected:
        messagebox.showwarning("Select Event", "Please select an event.")
        return
    
    event_id = tree.item(selected)['values'][0]

    try:
        conn = connect_db()
        cursor = conn.cursor()

        # Call procedure to calculate results (just in case it's not calculated yet)
        cursor.callproc('calculate_event_results', [event_id])

        # Get top 3 winners
        cursor.execute("""
            SELECT s.name, r.average_score, r.position
            FROM results r
            JOIN event_participants ep ON r.participant_id = ep.participant_id
            JOIN students s ON ep.student_id = s.student_id
            WHERE r.event_id = %s
            ORDER BY r.position ASC
            LIMIT 3
        """, (event_id,))
        
        winners = cursor.fetchall()
        conn.close()

        if winners:
            result_text = "\n".join([f"{row[2]}. {row[0]} - {row[1]}%" for row in winners])
            messagebox.showinfo("Top 3 Winners", result_text)
        else:
            messagebox.showinfo("No Results", "No results found for this event.")
            
    except mysql.connector.Error as err:
        messagebox.showerror("Database Error", f"{err}")

def view_participants():
    selected = tree.focus()
    if not selected:
        messagebox.showwarning("Select Event", "Please select an event.")
        return

    event_id = tree.item(selected)['values'][0]

    try:
        conn = connect_db()
        cursor = conn.cursor()
        cursor.execute("""
            SELECT s.student_id, s.name, s.department
            FROM event_participants ep
            JOIN students s ON ep.student_id = s.student_id
            WHERE ep.event_id = %s
        """, (event_id,))
        participants = cursor.fetchall()
        conn.close()

        if participants:
            info = "\n".join([f"{s_id}: {name} ({dept})" for s_id, name, dept in participants])
            messagebox.showinfo("Participants", info)
        else:
            messagebox.showinfo("No Participants", "No one has registered yet.")
    except mysql.connector.Error as err:
        messagebox.showerror("Database Error", f"{err}")


def add_student():
    name = name_entry.get()
    email = email_entry.get()
    dept = dept_entry.get()

    if not name or not email or not dept:
        messagebox.showwarning("Missing Info", "Please fill all student fields.")
        return

    try:
        conn = connect_db()
        cursor = conn.cursor()

        # Generate next student ID
        cursor.execute("SELECT MAX(student_id) FROM students")
        max_id = cursor.fetchone()[0] or 100
        new_id = max_id + 1

        cursor.execute("INSERT INTO students (student_id, name, email, department) VALUES (%s, %s, %s, %s)",
                       (new_id, name, email, dept))
        conn.commit()
        conn.close()

        messagebox.showinfo("Student Added", f"Student {name} added with ID {new_id}")
        name_entry.delete(0, tk.END)
        email_entry.delete(0, tk.END)
        dept_entry.delete(0, tk.END)

    except mysql.connector.Error as err:
        messagebox.showerror("Error", f"Database error: {err}")


# ---------------- Tkinter UI ------------------
root = tk.Tk()
root.title("College Event Manager")
root.geometry("500x400")

# Event table
tree = ttk.Treeview(root, columns=("ID", "Name", "Date"), show="headings")
tree.heading("ID", text="Event ID")
tree.heading("Name", text="Event Name")
tree.heading("Date", text="Event Date")
tree.pack(pady=10, fill="x")

# Student ID entry
frame = tk.Frame(root)
frame.pack(pady=10)

tk.Label(frame, text="Enter Student ID to Register:").grid(row=0, column=0, padx=5)
student_entry = tk.Entry(frame)
student_entry.grid(row=0, column=1, padx=5)

register_btn = tk.Button(root, text="Register Student", command=register_student)
register_btn.pack(pady=5)

winner_btn = tk.Button(root, text="View Top 3 Winners", command=view_winners)
winner_btn.pack(pady=5)

participant_btn = tk.Button(root, text="View Participants", command=view_participants)
participant_btn.pack(pady=5)

tk.Label(root, text="--- Add New Student ---").pack(pady=10)

form = tk.Frame(root)
form.pack(pady=5)

tk.Label(form, text="Name").grid(row=0, column=0, padx=5, pady=2)
name_entry = tk.Entry(form)
name_entry.grid(row=0, column=1, padx=5)

tk.Label(form, text="Email").grid(row=1, column=0, padx=5, pady=2)
email_entry = tk.Entry(form)
email_entry.grid(row=1, column=1, padx=5)

tk.Label(form, text="Department").grid(row=2, column=0, padx=5, pady=2)
dept_entry = tk.Entry(form)
dept_entry.grid(row=2, column=1, padx=5)

add_student_btn = tk.Button(root, text="Add Student", command=add_student)
add_student_btn.pack(pady=5)

create_event_btn = tk.Button(root, text="Create Event", command=create_event)
create_event_btn.pack(pady=5)

# Load data into event table
load_events()

root.mainloop()

