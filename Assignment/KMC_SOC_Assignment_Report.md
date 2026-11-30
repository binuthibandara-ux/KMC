# SERVICE ORIENTED COMPUTING (CSE5013) - WRIT1
## SOC-Based Solution for The Kandy Municipal Council (KMC) Event Management System

**Student Name:** [Student Name]  
**Student ID:** [Student ID]  
**Module Leader:** Gihan  
**Academic Year:** 2025/2026 | Semester 3  
**Institution:** Cardiff Metropolitan University / ICBT Campus  

---

## Executive Summary

The Kandy Municipal Council (KMC) requires a modernized, scalable, role-based software architecture to centralize city event management, support multi-tiered user privileges, enforce event approval workflows, enable public participant registrations, and allow integration with external event organizers (e.g., local businesses, community groups, and private event platforms).

This report presents a complete Service-Oriented Computing (SOC) solution engineered using Microsoft .NET technologies, ASP.NET ASMX Web Services ([EMS.asmx](file:///c:/Users/user/source/repos/KMC/kmc/EMS.asmx)), a 3-Tier decoupled architecture (`Presentation`, `Business.dll`, `DataAccess.dll`), and SQL Server (`KMC_DB` on `WIN-DGKFLE3ETG9\SQLEXPRESS`). 

The platform supports **4 Distinct Role Tiers**:
1. **Admin**: System Control Center (Manage user accounts, promote roles, review **Pending Event Approvals**, Approve/Reject event submissions, create/edit/delete ANY event, view system stats).
2. **Organizer**: Event creator privileges (create events which enter **Pending** state awaiting Admin approval, edit/delete ONLY their own events, view registrations for their events).
3. **RegisteredUser (Resident)**: Authenticated resident account (browse approved active events, one-click registrations, view "My Registrations" dashboard, cancel personal registrations).
4. **Guest (Public Visitor)**: Unauthenticated visitor (browse approved city events, filter by date/type/keyword, register as a guest).

---

# SECTION 1: ARCHITECTURE COMPARISON AND EVALUATION (TASK 1 - 20 MARKS)

## 1.1 Case Study Overview & Architectural Context

The Kandy Municipal Council (KMC) promotes cultural festivals (e.g., Esala Perahera), sporting events (e.g., Kandy City Marathon), art exhibitions, and community gatherings.

```mermaid
graph TD
    subgraph "External & Internal Clients"
        A["Admin Portal (AdminDashboard.aspx)"]
        B["Organizer Portal (OrganizerDashboard.aspx)"]
        C["Resident Portal (UserDashboard.aspx)"]
        D["Public Portal (Default.aspx)"]
    end

    subgraph "Service Interface (SOAP/HTTP)"
        E["ASMX Web Service (EMS.asmx)"]
    end

    subgraph "Business Logic Layer (Business.dll)"
        F[EventManager]
        G[UserManager]
        H[RegistrationManager]
    end

    subgraph "Data Access Layer (DataAccess.dll)"
        I[DB_Operations]
    end

    subgraph "Database Tier"
        J[("SQL Server: KMC_DB")]
    end

    A -->|Admin Auth & Approvals| E
    B -->|Organizer Auth & Submissions| E
    C -->|User Registrations| E
    D -->|Public Browsing| E
    E --> F
    E --> G
    E --> H
    F --> I
    G --> I
    H --> I
    I --> J
```

## 1.2 Role-Based Access Control (RBAC) Permissions Matrix

| Platform Feature | Admin | Organizer | RegisteredUser | Guest (Public) |
| :--- | :---: | :---: | :---: | :---: |
| **Browse Active Events** | Yes | Yes | Yes | Yes |
| **Register for Events** | Yes | Yes | Yes | Yes |
| **View Personal Registrations** | All | Own Events | Own Registrations | No |
| **Submit New Event** | Auto-Active | Pending Approval | No | No |
| **Review Pending Event Approvals** | Full Control | No | No | No |
| **Approve / Reject Events** | Yes | No | No | No |
| **Edit / Delete Events** | Any Event | Own Events Only | No | No |
| **User Account & Role Management** | Promote/Demote | No | No | No |

---

# SECTION 2: SYSTEM DESIGN AND IMPLEMENTATION (TASK 2 - 60 MARKS)

## 2.1 Entity Relationship (ER) Diagram

```mermaid
erDiagram
    USERS ||--o{ EVENTS : "organizes & creates"
    USERS ||--o{ REGISTRATIONS : "registers for (optional)"
    EVENTS ||--o{ REGISTRATIONS : "has participants"

    USERS {
        int UserId PK
        string Username UK
        string Password
        string FullName
        string Email UK
        string Role "Admin | Organizer | RegisteredUser"
        datetime CreatedAt
    }

    EVENTS {
        int EventId PK
        string Title
        string Description
        datetime EventDate
        string Location
        string EventType
        int Capacity
        int OrganizerId FK
        string Status "Pending | Active | Rejected | Cancelled"
        datetime CreatedAt
    }

    REGISTRATIONS {
        int RegistrationId PK
        int EventId FK
        int UserId FK "NULL for Guest"
        string ParticipantName
        string ParticipantEmail
        string ContactNumber
        datetime RegistrationDate
        string Status "Confirmed | Cancelled"
    }
```

## 2.2 Sequence Diagram - Event Approval Workflow (Admin vs. Organizer)

```mermaid
sequenceDiagram
    autonumber
    actor Org as Event Organizer
    actor Admin as KMC Administrator
    participant Service as Web Service (EMS.asmx)
    participant BLL as EventManager (Business.dll)
    participant DB as SQL Server (KMC_DB)

    Org->>Service: CreateEvent(title, desc, date, loc, type, cap, orgId, "Organizer")
    Service->>BLL: CreateEvent(evt, "Organizer")
    BLL->>DB: INSERT Event into dbo.Events with Status = 'Pending'
    DB-->>BLL: Return EventID #101
    BLL-->>Service: Return EventID #101 (Pending)

    Admin->>Service: GetPendingEvents("Admin")
    Service->>BLL: GetPendingEvents("Admin")
    BLL->>DB: SELECT * FROM dbo.Events WHERE Status = 'Pending'
    DB-->>BLL: Return Pending Events List
    BLL-->>Service: Return Pending Events
    
    Admin->>Service: ApproveEvent(101, "Admin")
    Service->>BLL: ApproveEvent(101, "Admin")
    BLL->>DB: UPDATE dbo.Events SET Status = 'Active' WHERE EventId = 101
    DB-->>BLL: Rows Affected = 1
    BLL-->>Service: Return true (Published to Public Portal)
```

---

# SECTION 3: SOFTWARE TESTING & DEBUGGING DEMONSTRATION (TASK 3 - 10 MARKS)

## 3.1 Test Cases Matrix for All 4 Roles

| Test ID | Role Tested | Scenario / Action | Expected Result | Actual Result | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Guest | Browse & search active public events | Only `Status = 'Active'` events visible | Hidden pending events | **PASS** |
| **TC-02** | Organizer | Submit new event as Organizer | Saved with `Status = 'Pending'` | Awaiting Admin Approval | **PASS** |
| **TC-03** | Admin | View Pending Approvals Queue | Displays pending event #101 | List displayed | **PASS** |
| **TC-04** | Admin | Click "Approve" on pending event | Event status updated to `Active` | Event now public | **PASS** |
| **TC-05** | Admin | View User Accounts & promote role | Role updated from `RegisteredUser` to `Organizer` | Role updated in DB | **PASS** |
| **TC-06** | RegisteredUser | View "My Registrations" dashboard | Displays ticket # for user | Registrations list loaded | **PASS** |

---

# SECTION 4: DEPLOYMENT TECHNIQUES AND EVALUATION (TASK 4 - 10 MARKS)

## 4.1 Production Deployment Options

1. **IIS Web Server**: Standard Windows Server hosting with `KMCAppPool` (.NET CLR v4.0 Integrated Pipeline).
2. **Docker Containerization**: Containerized Windows/Linux ASP.NET image packaged with `docker-compose`.
3. **Kubernetes Orchestration**: Auto-scaling cluster deployment with LoadBalancer services to handle high traffic during annual city events (e.g. Esala Perahera).

---
*End of Assignment Report*
