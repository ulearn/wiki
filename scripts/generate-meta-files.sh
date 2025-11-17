#!/bin/bash
# Generate _meta.ts files for proper navigation based on ARCHITECTURE.md

APP_DIR="/home/hub/public_html/wiki/app/pages"

# Helper function to convert names
convert_name() {
  echo "$1" | tr '[:upper:]' '[:lower:]' | tr '_' '-' | sed 's/-/ /g' | sed 's/\b\(.\)/\u\1/g'
}

# Root _meta.js
cat > "$APP_DIR/_meta.js" << 'ROOTMETA'
export default {
  index: 'Home',
  home: 'Home Page',
  mission: 'Mission',
  'company-structure': 'Company Structure',
  policy: 'Policy',
  process: 'Process',
  contacts: 'Contacts',
  'z-archive': 'Archive'
}
ROOTMETA

# Company Structure _meta.js
cat > "$APP_DIR/company-structure/_meta.js" << 'CSMETA'
export default {
  index: 'Overview',
  'departments-and-roles': 'Departments & Roles',
  committees: 'Committees'
}
CSMETA

# Policy _meta.js
cat > "$APP_DIR/policy/_meta.js" << 'POLMETA'
export default {
  index: 'Overview',
  'contracts-and-terms': 'Contracts & Terms',
  'company-handbook': 'Company Handbook',
  'disciplinary-procedures': 'Disciplinary Procedures',
  'employee-handbook': 'Employee Handbook',
  'programme-development': 'Programme Development',
  admissions: 'Admissions',
  'refund-policy': 'Refund Policy',
  hr: 'HR',
  'data-security': 'Data Security',
  'departing-employees-chklst': 'Departing Employees Checklist'
}
POLMETA

# Policy Admissions _meta.js
cat > "$APP_DIR/policy/admissions/_meta.js" << 'PADMETA'
export default {
  index: 'Overview',
  'non-eu-and-visa-students': 'Non-EU & Visa Students'
}
PADMETA

# Policy Admissions Non-EU _meta.js
cat > "$APP_DIR/policy/admissions/non-eu-and-visa-students/_meta.js" << 'NEUMETA'
export default {
  index: 'Overview',
  'admissions-checklist': 'Admissions Checklist',
  'answering-a-non-eu-enquiry': 'Answering a Non-EU Enquiry',
  'non-eu-health-insurance': 'Non-EU Health Insurance'
}
NEUMETA

# Process _meta.js
cat > "$APP_DIR/process/_meta.js" << 'PROCMETA'
export default {
  index: 'Overview',
  'task-bank': 'Task Bank',
  accommodation: 'Accommodation',
  activities: 'Activities',
  admissions: 'Admissions',
  'facilities-mgmt': 'Facilities Management',
  financial: 'Financial',
  'groups-jun-adult': 'Groups (Junior & Adult)',
  hr: 'HR',
  'it-and-softwre': 'IT & Software',
  operations: 'Operations',
  'sales-and-marketing': 'Sales & Marketing',
  'student-success': 'Student Success',
  'walk-in-enquiries': 'Walk-in Enquiries',
  'xero-reconciliation': 'Xero Reconciliation'
}
PROCMETA

# Process Task Bank _meta.js
cat > "$APP_DIR/process/task-bank/_meta.js" << 'TBMETA'
export default {
  index: 'Overview',
  'daily-tasks': 'Daily Tasks',
  thursday: 'Thursday'
}
TBMETA

# Process Accommodation _meta.js
cat > "$APP_DIR/process/accommodation/_meta.js" << 'ACCMETA'
export default {
  index: 'Overview',
  'host-costs-rates-paid': 'Host Costs & Rates Paid'
}
ACCMETA

# Process Admissions _meta.js
cat > "$APP_DIR/process/admissions/_meta.js" << 'PRADMETA'
export default {
  index: 'Overview',
  'admissions-filter': 'Admissions Filter'
}
PRADMETA

# Process Facilities _meta.js
cat > "$APP_DIR/process/facilities-mgmt/_meta.js" << 'FACMETA'
export default {
  index: 'Overview',
  'school-buildings-opening-and-closing-checklist': 'School Buildings Opening & Closing Checklist'
}
FACMETA

# Process Financial _meta.js
cat > "$APP_DIR/process/financial/_meta.js" << 'FINMETA'
export default {
  index: 'Overview',
  'accounts-year-end': 'Accounts Year End',
  'payment-methods': 'Payment Methods',
  'petty-cash': 'Petty Cash',
  payroll: 'Payroll',
  'revenue-and-eod-process': 'Revenue & EOD Process',
  'import-bank-to-xero': 'Import Bank to Xero',
  'accounts-payable-bills': 'Accounts Payable (Bills)',
  'accounts-receivable-invoices': 'Accounts Receivable (Invoices)',
  'incoming-payments': 'Incoming Payments'
}
FINMETA

# Process Financial AP _meta.js
cat > "$APP_DIR/process/financial/accounts-payable-bills/_meta.js" << 'APMETA'
export default {
  index: 'Overview',
  'bulk-pay-files': 'Bulk Pay Files',
  'credit-notes-fidelo': 'Credit Notes (Fidelo)',
  'host-family-payments': 'Host Family Payments',
  'paid-unpaid-bills': 'Paid/Unpaid Bills',
  'refund-process': 'Refund Process'
}
APMETA

# Process Financial AR _meta.js
cat > "$APP_DIR/process/financial/accounts-receivable-invoices/_meta.js" << 'ARMETA'
export default {
  index: 'Overview',
  'europass-invoices': 'EuroPass Invoices'
}
ARMETA

# Process Financial Incoming Payments _meta.js
cat > "$APP_DIR/process/financial/incoming-payments/_meta.js" << 'IPMETA'
export default {
  index: 'Overview',
  'incoming-payments-flywire': 'Incoming Payments (FlyWire)'
}
IPMETA

# Process HR _meta.js
cat > "$APP_DIR/process/hr/_meta.js" << 'HRMETA'
export default {
  index: 'Overview',
  onboarding: 'Onboarding',
  recruit: 'Recruitment',
  'employee-to-payroll': 'Employee to Payroll',
  'internship-programme': 'Internship Programme',
  'leave-and-hols': 'Leave & Holidays',
  'time-management-survey': 'Time Management Survey',
  'training-resources': 'Training Resources'
}
HRMETA

# Process HR Training _meta.js
cat > "$APP_DIR/process/hr/training-resources/_meta.js" << 'TRMETA'
export default {
  index: 'Overview',
  'how-to-screencast': 'How to Screencast'
}
TRMETA

# Process IT _meta.js
cat > "$APP_DIR/process/it-and-softwre/_meta.js" << 'ITMETA'
export default {
  index: 'Overview',
  bird: 'Bird',
  'google-users': 'Google Users',
  'web-dev': 'Web Development',
  fidelo: 'Fidelo'
}
ITMETA

# Process IT Web Dev _meta.js
cat > "$APP_DIR/process/it-and-softwre/web-dev/_meta.js" << 'WDMETA'
export default {
  index: 'Overview',
  'drupal-create-a-page': 'Drupal: Create a Page'
}
WDMETA

# Process IT Fidelo _meta.js
cat > "$APP_DIR/process/it-and-softwre/fidelo/_meta.js" << 'FIDMETA'
export default {
  index: 'Overview',
  'creating-courses': 'Creating Courses',
  'creating-health-insurance': 'Creating Health Insurance',
  'locate-payments': 'Locate Payments'
}
FIDMETA

# Process Sales _meta.js
cat > "$APP_DIR/process/sales-and-marketing/_meta.js" << 'SALESMETA'
export default {
  index: 'Overview',
  'email-sales': 'Email Sales',
  'email-metrics': 'Email Metrics',
  partners: 'Partners',
  'quiz-workflow': 'Quiz Workflow',
  reviews: 'Reviews',
  'hubspot-quotes': 'HubSpot Quotes',
  'video-quiz-mailchimp-workflow': 'Video Quiz MailChimp Workflow'
}
SALESMETA

# Process Student Success _meta.js
cat > "$APP_DIR/process/student-success/_meta.js" << 'SSMETA'
export default {
  index: 'Overview',
  'opening-a-bank-account-letter': 'Opening a Bank Account Letter',
  letters: 'Letters',
  certificates: 'Certificates',
  'arachas-insurance': 'Arachas Insurance'
}
SSMETA

# Z-Archive _meta.js
cat > "$APP_DIR/z-archive/_meta.js" << 'ZMETA'
export default {
  index: 'Overview',
  'beca-docs': 'BECA Docs',
  email: 'Email',
  'departures-reviews-massmail': 'Departures Reviews MassMail',
  'hr-issues': 'HR Issues',
  'events-fb-and-wp': 'Events (FB & WP)',
  'free-trial-class': 'Free Trial Class',
  'online-level-test': 'Online Level Test',
  'rate-your-ulearn': 'Rate Your ULearn',
  'how-to-student-geo-spend-map': 'How to: Student Geo Spend Map',
  announcements: 'Announcements',
  'civicrm-student-geo-data': 'CiviCRM Student Geo Data',
  'civicrm-student-profile': 'CiviCRM Student Profile'
}
ZMETA

# Z-Archive Announcements _meta.js
cat > "$APP_DIR/z-archive/announcements/_meta.js" << 'ANNMETA'
export default {
  index: 'Overview',
  'company-lunch-today': 'Company Lunch Today'
}
ANNMETA

# Z-Archive CiviCRM Profile _meta.js
cat > "$APP_DIR/z-archive/civicrm-student-profile/_meta.js" << 'CIVIMETA'
export default {
  index: 'Overview',
  'add-a-contribution-payment': 'Add a Contribution Payment',
  'add-holidays': 'Add Holidays',
  'civicrm-add-holidays': 'CiviCRM Add Holidays',
  'level-test-entry': 'Level Test Entry',
  'search-for-a-student-and-add-info': 'Search for a Student and Add Info'
}
CIVIMETA

echo "✅ Generated all _meta.js files based on ARCHITECTURE.md"
