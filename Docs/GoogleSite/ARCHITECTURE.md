# ULearn Google Site Architecture

This repository mirrors the Google Sites intranet at `/home/hub/www/wiki/Docs/GoogleSite`. Each page (or section) has its own folder with an `index.md` that contains the scraped content. The layout below matches the Google Sites navigation structure and can be used by Claude/automation to build menus or breadcrumbs.

```
GoogleSite
├── Home/
├── Mission/
├── COMPANY-STRUCTURE/
│   ├── Departments-and-Roles/
│   └── Committees/
├── POLICY/
│   ├── Company-Handbook/
│   ├── Disciplinary-Procedures/
│   ├── Employee-Handbook/
│   ├── Programme-Development/
│   ├── Admissions/
│   │   └── Non-EU-and-Visa-Students/
│   │       ├── Admissions-Checklist/
│   │       ├── Answering-a-Non-EU-Enquiry/
│   │       └── Non-EU-Health-Insurance/
│   ├── Refund-Policy/
│   ├── HR/        (PDFs + references)
│   ├── Data-Security/
│   └── Departing-Employees-Chklst/
├── PROCESS/
│   ├── TASK-BANK/
│   │   ├── Daily-Tasks/
│   │   └── Thursday/
│   ├── Accommodation/
│   │   └── Host-Costs-Rates-Paid/
│   ├── Activities/
│   ├── Admissions/Admissions-Filter/
│   ├── Facilities-Mgmt/
│   │   └── School-buildings-Opening-and-Closing-Checklist/
│   ├── Financial/
│   │   ├── Accounts-Year-End/
│   │   ├── Payment-Methods/
│   │   ├── Petty-Cash/
│   │   ├── Payroll/
│   │   ├── Revenue-and-EOD-Process/
│   │   ├── Import-Bank-to-Xero/
│   │   ├── Accounts-Payable-Bills/
│   │   │   ├── Bulk-Pay-Files/
│   │   │   ├── Credit-Notes-Fidelo/
│   │   │   ├── Host-Family-Payments/
│   │   │   ├── Paid-UnPaid-Bills/
│   │   │   └── Refund-Process/
│   │   ├── Accounts-Receivable-Invoices/
│   │   │   └── EuroPass-Invoices/
│   │   └── Incoming-Payments/
│   │       └── Incoming-Payments-FlyWire/
│   ├── Groups-Jun-Adult/
│   ├── HR/
│   │   ├── Onboarding/
│   │   ├── Recruit/
│   │   ├── Employee-to-Payroll/
│   │   ├── Internship-Programme/
│   │   ├── Leave-and-Hols/
│   │   ├── Time-Management-Survey/
│   │   └── Training-Resources/
│   │       └── How-To-Screencast/
│   ├── IT-and-Softwre/
│   │   ├── Bird/
│   │   ├── Google-Users/
│   │   ├── Web-Dev/
│   │   │   └── Drupal-Create-a-Page/
│   │   └── Fidelo/
│   │       ├── Creating-Courses/
│   │       ├── Creating-Health-Insurance/
│   │       └── Locate-Payments/
│   ├── Operations/
│   ├── Sales-and-Marketing/
│   │   ├── Email-Sales/
│   │   ├── Email-Metrics/
│   │   ├── Partners/
│   │   ├── Quiz-Workflow/
│   │   ├── Reviews/
│   │   ├── HubSpot-Quotes/
│   │   └── Video-Quiz-MailChimp-WorkFlow/
│   ├── Student-Success/
│   │   ├── Opening-A-Bank-Account-Letter/
│   │   ├── Letters/
│   │   ├── Certificates/
│   │   └── Arachas-Insurance/
│   ├── Walk-In-Enquiries/
│   └── Xero-Reconciliation/
├── CONTACTS/
└── Z-Archive/
    ├── BECA-Docs/
    ├── Email/
    ├── Departures-Reviews-MassMail/
    ├── HR-Issues/
    ├── Events-FB-and-WP/
    ├── Free-Trial-ClaSS/
    ├── Online-Level-Test/
    ├── Rate-Your-ULearn/
    ├── How-To-Student-Geo-Spend-Map/
    ├── Announcements/
    │   └── Company-Lunch-Today/
    ├── CiviCRM-Student-Geo-Data/
    └── CiviCRM-Student-Profile/
        ├── Add-a-Contribution-Payment/
        ├── Add-Holidays/
        ├── CiviCRM-Add-Holidays/
        ├── Level-Test-Entry/
        └── Search-For-A-Student-and-Add-Info/
```

**Usage tips**

- To link to a page, reference the folder’s `index.md` (e.g. `public_html/wiki/Docs/GoogleSite/PROCESS/Financial/Incoming-Payments/index.md`).
- PDFs or original attachments remain alongside the Markdown files in the same folders.
- Regenerate the content at any time with `python3 www/wiki/scripts/utils/export_google_site.py`.
