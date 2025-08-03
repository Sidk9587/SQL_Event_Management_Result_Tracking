# 🎓 College Event Management System (SQL + Python + Tkinter)

This is a simple college event management desktop app built using Python, MySQL, and Tkinter. It helps manage student registrations, events, and judge scores — all stored and handled via a MySQL backend.

---

## 🛠️ Tech Stack

- **Frontend:** Python (Tkinter)
- **Backend:** MySQL
- **IDE:** VS Code + MySQL Workbench

---

## 📁 Folder Structure

## ⚙️ Setup Instructions
### 🔹 1. MySQL Database Setup

1. Open **MySQL Workbench**.
2. Create a schema named: `college_event_mgmt`
3. Import all `.sql` files from the `College_Event_Managemen` folder in this order:
   - `college_event_mgmt_students.sql`
   - `college_event_mgmt_events.sql`
   - `college_event_mgmt_event_participants.sql`
   - `college_event_mgmt_judges.sql`
   - `college_event_mgmt_scores.sql`
   - `college_event_mgmt_results.sql`

### 🔹 2. Python App Setup

1. Make sure you have **Python 3.12** or later installed.
2. Install required Python package:
   ```bash
   pip install mysql-connector-python
