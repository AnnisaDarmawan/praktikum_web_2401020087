USE praktikum_web_2401020087;

INSERT INTO program_studi (nama_prodi) VALUES
    ('Teknik Elektro'),
    ('Teknik Perkapalan');

INSERT INTO mahasiswa
    (nim, nama, email, usia, program_studi_id)
VALUES
    ('2401020087', 'Annisa Darmawan',
     '2401020087@student.umrah.ac.id', 21, 1),
    ('2401020031', 'Salsabila Putri',
     'salsabila@example.com', 20, 1),
    ('2401030014', 'Reza Firmansyah',
     'reza@example.com', 22, 2),
    ('2401030099', 'Data Sementara',
     'sementara@example.com', 18, 2);

UPDATE mahasiswa
SET email = 'salsabila.putri@example.com'
WHERE nim = '2401020031';

DELETE FROM mahasiswa
WHERE nim = '2401030099';

SELECT m.nim, m.nama, m.email, m.usia,
       p.nama_prodi
FROM mahasiswa AS m
JOIN program_studi AS p
    ON p.id = m.program_studi_id
ORDER BY m.nim;