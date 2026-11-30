%dw 2.0
input records application/csv
output application/apex
---
records map(record) -> {
    FirstName: record.last_name,
    LastName: record.first_name,
    Email: record.email
} as Object {class: "Contact"}