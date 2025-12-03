# 1. Menggunakan base image python 3.8
FROM python:3.8

# 2. Mengatur direktori kerja di dalam container
WORKDIR /usr/src/app

# 3. Menyalin file requirements terlebih dahulu (untuk caching layer)
COPY requirements.txt ./

# 4. Install dependensi tanpa cache agar image lebih ringan
RUN pip install --no-cache-dir -r requirements.txt

# 5. Menyalin sisa source code aplikasi
COPY . .

# 6. Mendefinisikan port yang akan diekspos (5000)
EXPOSE 5000

# 7. Perintah default untuk menjalankan aplikasi
CMD ["python", "./app.py"]