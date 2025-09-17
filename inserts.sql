INSERT INTO hospital (name, address, beds_count) VALUES
('Tomsk Regional Clinical Hospital', 'Lenin Ave, 120', 250),
('Tomsk City Hospital No. 2', 'Sovetskaya St, 85', 180),
('Siberian State Medical University Clinic', 'Moskowskiy Trakt, 2', 150),
('Tomsk Emergency Hospital', 'Kirova St, 12', 120),
('Tomsk Maternity Hospital No. 1', 'Ivanovskogo St, 7', 90),
('Tomsk Children''s Regional Hospital', 'Frune St, 56', 110),
('Tomsk Cardiology Center', 'Vershinina St, 44', 70);

INSERT INTO ward (hospital_id, ward_id, name, beds_count) VALUES
(1, 1, 'Therapy Department', 25),
(1, 2, 'Surgery Department', 20),
(1, 3, 'Intensive Care Unit', 8),
(2, 1, 'Traumatology Department', 15),
(2, 2, 'Neurology Department', 12),
(3, 1, 'Diagnostic Department', 10),
(4, 1, 'Emergency Reception', 6),
(5, 1, 'Postnatal Ward', 10),
(5, 2, 'Delivery Room', 5),
(6, 1, 'Pediatric Department', 15),
(7, 1, 'Cardiology Ward', 12);

INSERT INTO staff (hospital_id, ward_id, last_name, position, shift, salary) VALUES
(1, 1, 'Ivanova', 'nurse', 'morning', 4200),
(1, 2, 'Petrov', 'orderly', 'evening', 2800),
(1, 3, 'Sidorova', 'nurse', 'night', 4800),
(2, 1, 'Kuznetsov', 'caregiver', 'morning', 3200),
(2, 2, 'Nikolaeva', 'nanny', 'evening', 2600),
(3, 1, 'Smirnov', 'nurse', 'morning', 4000),
(4, 1, 'Fedorova', 'orderly', 'night', 3000),
(5, 1, 'Egorova', 'nurse', 'morning', 4100),
(5, 2, 'Alekseev', 'caregiver', 'evening', 3100),
(6, 1, 'Pavlova', 'nurse', 'night', 4500),
(7, 1, 'Vasiliev', 'nurse', 'morning', 4300);

INSERT INTO doctor (hospital_id, last_name, specialty) VALUES
(1, 'Belov', 'Therapist'),
(1, 'Grigorieva', 'Surgeon'),
(2, 'Komarov', 'Traumatologist'),
(2, 'Orlova', 'Neurologist'),
(3, 'Semenov', 'Diagnostician'),
(4, 'Fedorov', 'Emergency Physician'),
(5, 'Tkachenko', 'Obstetrician-Gynecologist'),  
(6, 'Zaitseva', 'Pediatrician'),
(7, 'Lebedev', 'Cardiologist'),
(7, 'Morozova', 'Cardiac Surgeon');

INSERT INTO patient (last_name, address, birth_date, gender, insurance_number) VALUES
('Sokolov', 'Lenin Ave, 45, Tomsk', '1985-03-12', 'male', 'TOM-123456'),
('Volkova', 'Sovetskaya St, 23, Tomsk', '1990-07-24', 'female', 'TOM-654321'),
('Popov', 'Kirova St, 78, Tomsk', '1972-11-05', 'male', 'TOM-987654'),
('Novikova', 'Vershinina St, 15, Tomsk', '1988-12-30', 'female', 'TOM-456789'),
('Morozov', 'Frune St, 32, Tomsk', '1995-05-19', 'male', 'TOM-111222'),
('Pavlova', 'Moskowskiy Trakt, 67, Tomsk', '1978-09-14', 'female', 'TOM-333444'),
('Lebedev', 'Ivanovskogo St, 11, Tomsk', '1965-01-22', 'male', 'TOM-555666'),
('Kuznetsova', 'Gertsen St, 5, Tomsk', '1992-08-17', 'female', 'TOM-777888'),
('Egorov', 'Ushayki St, 43, Tomsk', '1980-04-03', 'male', 'TOM-999000');

INSERT INTO diagnosis (registration_number, diagnosis_type, complications, warning_info) VALUES
(1, 'Influenza', 'High fever', 'Penicillin allergy'),
(2, 'Fractured arm', 'Tissue swelling', 'None'),
(3, 'Gastritis', 'Acute form', 'Lactose intolerance'),
(4, 'Pregnancy', 'None', 'Gestosis at 34 weeks'),
(5, 'COVID-19', 'Pneumonia', 'Diabetes'),
(6, 'Angina', 'None', 'None'),
(7, 'Hypertension', 'Crisis', 'Asthma'),
(8, 'Appendicitis', 'Peritonitis', 'None'),
(9, 'Bronchitis', 'Chronic form', 'Smoking history');

INSERT INTO laboratory (name, address) VALUES
('Tomsk Regional Diagnostic Center', 'Lenin Ave, 150, Tomsk'),
('Medical Analysis Laboratory "SibMed"', 'Moskowskiy Trakt, 5, Tomsk'),
('Express Laboratory "Health"', 'Sovetskaya St, 90, Tomsk'),
('Molecular Diagnostics Laboratory', 'Vershinina St, 50, Tomsk'),
('Clinical Laboratory "Diagnost"', 'Kirova St, 25, Tomsk');

INSERT INTO analysis (registration_number, laboratory_id, analysis_type, appointed_date, appointed_time, direction_number, analysis_condition) VALUES
(1, 1, 'Complete blood count', '2023-11-01', '08:30', 'DIR-001', 'Completed'),
(2, 2, 'X-ray of the arm', '2023-11-02', '10:00', 'DIR-002', 'Completed'),
(3, 3, 'Abdominal ultrasound', '2023-11-03', '09:15', 'DIR-003', 'Canceled'),
(4, 4, 'Hormonal screening', '2023-11-04', '11:30', 'DIR-004', 'Completed'),
(5, 5, 'PCR test', '2023-11-05', '14:45', 'DIR-005', 'In process'),
(6, 1, 'Throat swab', '2023-11-06', '08:00', 'DIR-006', 'Completed'),
(7, 2, 'ECG', '2023-11-07', '09:30', 'DIR-007', 'Completed'),
(8, 3, 'Urinalysis', '2023-11-08', '10:15', 'DIR-008', 'Completed'),
(9, 4, 'Blood chemistry', '2023-11-09', '11:00', 'DIR-009', 'In process');

INSERT INTO hospital_laboratory (hospital_id, laboratory_id) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 1),
(6, 2),
(7, 3),
(1, 4),
(2, 5);

INSERT INTO doctor_patient (doctor_id, registration_number) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 1),
(1, 3),
(2, 5);

INSERT INTO placement (hospital_id, ward_id, bed_id, registration_number) VALUES
(1, 1, 1, 1),
(1, 2, 3, 2),
(2, 1, 2, 3),
(2, 2, 5, 4),
(3, 1, 4, 5),
(4, 1, 1, 6),
(5, 1, 3, 7),
(6, 1, 2, 8),
(7, 1, 1, 9);

INSERT INTO hospital_phone (hospital_id, phone) VALUES
(1, '+7-3822-51-11-11'),
(1, '+7-3822-51-12-12'),
(2, '+7-3822-42-22-22'),
(3, '+7-3822-53-33-33'),
(4, '+7-3822-54-44-44'),
(5, '+7-3822-55-55-55'),
(6, '+7-3822-56-66-66'),
(7, '+7-3822-57-77-77');

INSERT INTO laboratory_phone (laboratory_id, phone) VALUES
(1, '+7-3822-61-11-11'),
(2, '+7-3822-62-22-22'),
(3, '+7-3822-63-33-33'),
(4, '+7-3822-64-44-44'),
(5, '+7-3822-65-55-55');