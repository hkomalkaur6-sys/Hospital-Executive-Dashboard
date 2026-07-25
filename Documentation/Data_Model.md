# Data Model

## Overview

The Hospital Executive Dashboard is built on a PostgreSQL relational database containing hospital operational data.

## Main Tables

- Patient
- Admission
- Billing
- Department
- Disease
- Insurance Provider
- Patient Insurance

## Relationships

Patient
│
├── Admission
│ ├── Billing
│ ├── Department
│ └── Disease
│
└── Patient Insurance
      │
      └── Insurance Provider

## Database

PostgreSQL 18

## Dashboard

Power BI was connected directly to PostgreSQL and all KPIs and visualizations were created from the imported relational model.# Data Model