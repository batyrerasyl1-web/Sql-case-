# Travel Agency Management System (Case 14 — PostgreSQL)

Бұл жоба — **Case 14: TRAVEL AGENCY MANAGEMENT SYSTEM (Туристік агенттік)** кейсі бойынша халықаралық туризм және турпакеттер сату компаниясының PostgreSQL дерекқорын жобалау, қазақша локализациялау (көлік түрлері, тур статустары, валюта белгісі `т`), шектеулерді (`CHECK`, `FOREIGN KEY`) реттеу және аналитикалық есептер шығару жобасы.

## Жоба құрылымы

- `database/`
  - `01_create_tables.sql` — 15 міндетті кестені құру (`clients`, `countries`, `destinations`, `tour_packages`, `hotels`, `flights`, `guides`, `tours`, `bookings`, `booking_participants`, `payments`, `insurance`, `transport`, `reviews`, `discounts`).
  - `02_insert_data.sql` — бастапқы тест деректерін енгізу (`INSERT INTO`).
  - `03_constraints.sql` — `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `DEFAULT` және қазақша `CHECK` шектеулері (`transport_transport_type_check`, `tours_tour_status_check`).
- `queries/`
  - `01_basic_queries.sql` — бастапқы тексеру, бағандарды көру және базалық таңдау сұраныстары.
  - `02_filtering.sql` — `WHERE`, `IN`, `LIKE`, `BETWEEN`, `CASE` арқылы сүзу және локализацияланған шығыс.
  - `03_aggregation.sql` — `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING` есептері.
  - `04_joins.sql` — `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `FULL OUTER JOIN` және клиент тапсырыстары мен төлемдерін салыстыру.
  - `05_case_update_delete.sql` — `transport` және `tours` кестелерін қазақшаға ауыстыру (`DROP`/`ADD CONSTRAINT`, `UPDATE`), жаңарту, өшіру, `ALTER TABLE`, `DROP TABLE`.
  - `06_business_analysis.sql` — сұранысы жоғары елдер мен бағыттар, рентабельді турлар, маусымдық белсенділік және жиынтық есептер.
- `docs/` — жоба сипаттамасы (`project_brief.md`), дерекқор құжаттамасы (`database_documentation.md`), ERD және қорытынды есеп орны.
- `results/` — сұраныс нәтижелері мен қорытынды талдау (`analysis_summary.md`).
- `presentation/` — қорғау презентациясына арналған бума.

## Іске қосу реті

1. `database/01_create_tables.sql`
2. `database/02_insert_data.sql`
3. `database/03_constraints.sql`
4. `queries/` бумасындағы SQL файлдарды ретімен орындаңыз.
