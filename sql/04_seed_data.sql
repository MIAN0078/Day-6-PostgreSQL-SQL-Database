-- Sample rows are additive: no TRUNCATE or DELETE is performed.
-- Natural-key conflicts make the sample set safe to load more than once.
INSERT INTO users (full_name, email, role)
VALUES
    ('Avery Morgan', 'avery.morgan@example.com', 'admin'),
    ('Jordan Lee', 'jordan.lee@example.com', 'manager'),
    ('Priya Shah', 'priya.shah@example.com', 'manager'),
    ('Mateo Rivera', 'mateo.rivera@example.com', 'employee'),
    ('Nina Patel', 'nina.patel@example.com', 'employee'),
    ('Owen Brooks', 'owen.brooks@example.com', 'employee'),
    ('Sofia Chen', 'sofia.chen@example.com', 'employee'),
    ('Harper Logistics', 'harper.logistics@example.com', 'client')
ON CONFLICT (email) DO NOTHING;

INSERT INTO projects (name, description, owner_id, status, budget)
VALUES
    (
        'Customer Portal Refresh',
        'Redesign the account portal and improve self-service support.',
        (SELECT id FROM users WHERE email = 'jordan.lee@example.com'),
        'active',
        85000.00
    ),
    (
        'Warehouse Analytics',
        'Build reporting for inventory movement and fulfillment performance.',
        (SELECT id FROM users WHERE email = 'priya.shah@example.com'),
        'active',
        62000.00
    ),
    (
        'Supplier Onboarding',
        'Standardize supplier registration, review, and approval workflows.',
        (SELECT id FROM users WHERE email = 'jordan.lee@example.com'),
        'planned',
        24000.00
    ),
    (
        'Mobile Sales Toolkit',
        'Give the field sales team a reliable mobile quoting workflow.',
        (SELECT id FROM users WHERE email = 'priya.shah@example.com'),
        'on_hold',
        41000.00
    ),
    (
        'Finance Close Automation',
        'Reduce manual reconciliation during the monthly finance close.',
        (SELECT id FROM users WHERE email = 'avery.morgan@example.com'),
        'completed',
        53000.00
    )
ON CONFLICT (name) DO NOTHING;

INSERT INTO tasks
    (title, description, project_id, assigned_to, status, priority, due_date)
VALUES
    (
        'Interview customer support team',
        'Capture common account and support pain points.',
        (SELECT id FROM projects WHERE name = 'Customer Portal Refresh'),
        (SELECT id FROM users WHERE email = 'nina.patel@example.com'),
        'done', 'medium', DATE '2026-10-15'
    ),
    (
        'Create portal wireframes',
        'Prepare responsive wireframes for the account overview.',
        (SELECT id FROM projects WHERE name = 'Customer Portal Refresh'),
        (SELECT id FROM users WHERE email = 'sofia.chen@example.com'),
        'in_progress', 'high', DATE '2027-01-20'
    ),
    (
        'Review accessibility requirements',
        'Document keyboard and screen-reader acceptance criteria.',
        (SELECT id FROM projects WHERE name = 'Customer Portal Refresh'),
        (SELECT id FROM users WHERE email = 'mateo.rivera@example.com'),
        'todo', 'medium', DATE '2027-01-28'
    ),
    (
        'Map inventory data sources',
        'List source systems and confirm ownership with operations.',
        (SELECT id FROM projects WHERE name = 'Warehouse Analytics'),
        (SELECT id FROM users WHERE email = 'owen.brooks@example.com'),
        'done', 'high', DATE '2026-11-02'
    ),
    (
        'Define fulfillment metrics',
        'Agree on pick accuracy, cycle time, and backorder definitions.',
        (SELECT id FROM projects WHERE name = 'Warehouse Analytics'),
        (SELECT id FROM users WHERE email = 'priya.shah@example.com'),
        'in_progress', 'urgent', DATE '2027-01-18'
    ),
    (
        'Draft operations dashboard',
        'Create an initial dashboard layout for warehouse leads.',
        (SELECT id FROM projects WHERE name = 'Warehouse Analytics'),
        (SELECT id FROM users WHERE email = 'nina.patel@example.com'),
        'todo', 'medium', DATE '2027-02-05'
    ),
    (
        'Document supplier intake fields',
        'Inventory required legal, payment, and contact details.',
        (SELECT id FROM projects WHERE name = 'Supplier Onboarding'),
        (SELECT id FROM users WHERE email = 'mateo.rivera@example.com'),
        'todo', 'low', DATE '2027-02-12'
    ),
    (
        'Design supplier review checklist',
        'Prepare a procurement and compliance review checklist.',
        (SELECT id FROM projects WHERE name = 'Supplier Onboarding'),
        (SELECT id FROM users WHERE email = 'jordan.lee@example.com'),
        'todo', 'medium', DATE '2027-02-19'
    ),
    (
        'Confirm mobile quoting requirements',
        'Collect field sales feedback before restarting discovery.',
        (SELECT id FROM projects WHERE name = 'Mobile Sales Toolkit'),
        (SELECT id FROM users WHERE email = 'sofia.chen@example.com'),
        'blocked', 'high', DATE '2027-03-01'
    ),
    (
        'Prototype offline quote draft',
        'Explore saving a quote while connectivity is unavailable.',
        (SELECT id FROM projects WHERE name = 'Mobile Sales Toolkit'),
        (SELECT id FROM users WHERE email = 'owen.brooks@example.com'),
        'todo', 'medium', DATE '2027-03-12'
    ),
    (
        'Review monthly close checklist',
        'Identify manual steps suitable for automation.',
        (SELECT id FROM projects WHERE name = 'Finance Close Automation'),
        (SELECT id FROM users WHERE email = 'avery.morgan@example.com'),
        'done', 'medium', DATE '2026-08-20'
    ),
    (
        'Automate reconciliation import',
        'Validate and import the approved reconciliation file.',
        (SELECT id FROM projects WHERE name = 'Finance Close Automation'),
        (SELECT id FROM users WHERE email = 'nina.patel@example.com'),
        'done', 'urgent', DATE '2026-09-10'
    ),
    (
        'Prepare finance handover notes',
        'Document support ownership and month-end operating steps.',
        (SELECT id FROM projects WHERE name = 'Finance Close Automation'),
        (SELECT id FROM users WHERE email = 'mateo.rivera@example.com'),
        'done', 'low', DATE '2026-09-25'
    ),
    (
        'Validate dashboard sample totals',
        'Compare analytics output against the source inventory report.',
        (SELECT id FROM projects WHERE name = 'Warehouse Analytics'),
        (SELECT id FROM users WHERE email = 'sofia.chen@example.com'),
        'todo', 'high', DATE '2027-02-10'
    ),
    (
        'Plan portal release checklist',
        'List QA, communications, and deployment readiness steps.',
        (SELECT id FROM projects WHERE name = 'Customer Portal Refresh'),
        (SELECT id FROM users WHERE email = 'owen.brooks@example.com'),
        'todo', 'low', DATE '2027-02-15'
    )
ON CONFLICT (project_id, title) DO NOTHING;
