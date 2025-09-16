🔹 Challenge 1 – Container Dasar
# Jalankan container nginx di background dengan nama web_test.
# Map port 8080 di host ke 80 di container.
# Coba akses di browser http://localhost:8080.

docker container run -d --name web_test -p 8080:80 nginx:latest

👉 Pertanyaan:
# Bagaimana cara cek logs container web_test?
docker container logs web_test

# Bagaimana cara masuk ke shell container web_test?
Belum tau jawabannya.

🔹 Challenge 2 – Database & Volume
# Jalankan container MySQL dengan nama mysql_test.
# Gunakan volume bernama mysql_data_test untuk menyimpan datanya.

docker volume create mysql_data_test

docker container run -d --name mysql_test --mount "type=volume,source=mysql_data_test,destination=/var/lib/mysql" -p 3306:3306 -e MYSQL_ROOT_PASSWORD=secret -e MYSQL_DATABASE=challange_db -e MYSQL_USER=challange_user -e MYSQL_PASSWORD=challange_password mysql:latest

# Set environment:
# MYSQL_ROOT_PASSWORD=secret
# MYSQL_DATABASE=challenge_db
# MYSQL_USER=challenge_user
# MYSQL_PASSWORD=challenge_pass

👉 Pertanyaan:
# Bagaimana cara cek apakah database challenge_db sudah benar-benar ada?
dengan cara login ke My SQL Shell: docker exec -it mysql_test mysql -u challange_user -p
dan jalankan perintah: show databases;

# Jika container mysql_test dihapus, apakah datanya hilang? Kenapa?
Jika container dihapus datanya tidak hilang, karena sudah tersimpan didalam volume.

🔹 Challenge 3 – phpMyAdmin + Network
# Buat custom network bernama challenge_network.
# Jalankan ulang container mysql_test di network tersebut.
# Jalankan container phpMyAdmin bernama pma_test, hubungkan ke network yang sama.
# Pastikan phpMyAdmin bisa login ke mysql_test lewat browser di http://localhost:8081.

docker network create challange_network

docker network connect challange_network mysql_test

docker container run -d --name pma_test --network challange_network -p 8081:80 --env PMA_HOST=mysql_test phpmyadmin:latest 

👉 Pertanyaan:
# Host apa yang harus dimasukkan di phpMyAdmin supaya bisa connect ke MySQL container?
mysql_test.
# Kenapa tidak bisa langsung pakai localhost?
Tidak tau jawabannya.

🔹 Challenge 4 – Backup & Restore
# Backup volume mysql_data_test ke folder lokal D:\Learning\Docker\backup-data.
# Hapus container mysql_test.
# Restore volume backup ke container MySQL baru mysql_restore.
# Pastikan database challenge_db masih ada setelah restore.

docker container run --rm --mount "type=volume,source=mysql_data_test,target=/data" --mount "type=bind,source=D:\Learning\Docker\backup-data,target=/backup-data" busybox tar cvf /backup-data/mysql_data_test_backup.tar /data

docker container rm mysql_test

docker container run -d --name mysql_restore --network challange_network --mount "type=volume,source=mysql_data_test,destination=/var/lib/mysql" -p 3306:3306 --env MYSQL_ROOT_PASSWORD=secret mysql:latest

👉 Pertanyaan:
# Bagaimana command backup dengan busybox + bind mount?
docker container run --rm --mount "type=volume,source=mysql_data_test,target=/data" --mount "type=bind,source=D:\Learning\Docker\backup-data,target=/backup-data" busybox tar cvf /backup-data/mysql_data_test_backup.tar /data
# Bagaimana command restore dari file backup .tar?

🔹 Challenge 5 – Resource Limit & Inspect
# Jalankan container nginx dengan nama nginx_limited.
# Batasi resource:
# CPU: max 0.5 core
# Memory: max 256 MB
# Inspect container tersebut untuk melihat IP address internalnya.

👉 Pertanyaan:
# Bagaimana cara melihat penggunaan resource live?
# Dari hasil inspect, IP address nginx ada di subnet mana?