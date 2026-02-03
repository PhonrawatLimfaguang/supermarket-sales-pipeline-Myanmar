# 🛒 Supermarket Sales Data Pipeline (End-to-End Project)

โปรเจกต์นี้เป็นการจำลองระบบ **End-to-End Data Pipeline** เพื่อวิเคราะห์แนวโน้มยอดขายและพฤติกรรมลูกค้าของซูเปอร์มาร์เก็ตใน 3 เมืองหลักของประเทศพม่า ได้แก่ (Yangon, Mandalay และ Naypyitaw)

โดยเป้าหมายของโปรเจกต์คือการเปลี่ยน **Raw Data** ให้กลายเป็น **Business Insights** ที่จับต้องได้ ผ่านกระบวนการ **ETL**, การจัดเก็บข้อมูลลง **Database**, การเขียน **SQL Query** เพื่อวิเคราะห์ข้อมูลเชิงลึก, และการทำ **Dashboard** เพื่อนำเสนอผลลัพธ์

---

## 🙏 Data Source Credit (ที่มาของข้อมูล)
ขอขอบคุณชุดข้อมูล **Supermarket Sales Dataset** จาก **Kaggle** ซึ่งเป็นข้อมูลพื้นฐานสำคัญในการทำโปรเจกต์นี้

* **Dataset Owner:** [Fares Ashraf](https://www.kaggle.com/faresashraf1001)
* **Source Link:** [Supermarket Sales Dataset on Kaggle](https://www.kaggle.com/datasets/faresashraf1001/supermarket-sales)

---

## 🛠️ Tech Stack (เครื่องมือที่ใช้)
โปรเจกต์นี้ใช้เครื่องมือตามมาตรฐานอุตสาหกรรมข้อมูล (Data Industry Standard):

* **Python (Pandas, SQLAlchemy):** สำหรับกระบวนการ **ETL** (Extract, Transform, Load) เตรียมข้อมูลและส่งเข้าฐานข้อมูล
* **PostgreSQL:** ระบบจัดการฐานข้อมูล (RDBMS) สำหรับทำ **Data Warehousing**
* **SQL (DBeaver):** ใช้เขียน Query วิเคราะห์ข้อมูล (ใช้เทคนิค Window Functions, CTEs)
* **Power BI:** สร้าง Dashboard เพื่อแสดงผล **KPIs** และทำ **Data Visualization**

---

## 📊 Project Workflow (ขั้นตอนการทำงาน)

### 1. ETL Process (Python)
ไฟล์: `notebooks/etl_project.ipynb`
* **Extract:** ดึงข้อมูลจากไฟล์ CSV (`Raw Data`)
* **Transform:** ทำความสะอาดข้อมูล (Data Cleaning), เปลี่ยนชื่อ Columns ให้เป็นมาตรฐาน (Snake Case), และจัดการ **Date Formatting** ให้ถูกต้อง
* **Load:** โหลด **Cleaned Data** เข้าสู่ **PostgreSQL** โดยอัตโนมัติผ่าน Library `SQLAlchemy`

### 2. Database & SQL Analysis
ไฟล์: `sql/Script.sql`
ข้อมูลถูกจัดเก็บในตาราง `sales_data` และทำการวิเคราะห์ด้วย SQL:
* **Running Total Calculation:** คำนวณยอดขายสะสมรายวัน เพื่อดู **Revenue Growth**
* **Product Classification (CTE):** จัดกลุ่มสินค้าตามยอดขาย (Best Seller, Good Performer) เพื่อช่วยวางแผน **Inventory**

### 3. Dashboard Visualization
ไฟล์: `dashboard/Dashboard.pbix`
นำข้อมูลจาก Database มาแสดงผลผ่าน Power BI:
* **KPI Cards:** แสดงยอดขายรวม (Total Sales) และจำนวนรายการซื้อ (**Total Transactions**)
* **Sales Trends:** กราฟเส้น (**Line Chart**) แสดงแนวโน้มยอดขายรายวัน
* **Top Products:** กราฟแท่ง (**Bar Chart**) แสดงสินค้าขายดีที่สุดตามหมวดหมู่

---

## 🖼️ Project Preview

### 📈 Dashboard
<img width="1367" height="741" alt="Screenshot 2026-02-03 163807" src="https://github.com/user-attachments/assets/bc098e2f-00da-4931-837d-e30116ba7a7d" />


### 💻 SQL Analysis Example
*(ตัวอย่างการเขียน Code วิเคราะห์ข้อมูล)*

1.ตรวจสอบความเรียบร้อย (Data Inspection)

คำอธิบาย: เพื่อโชว์ว่าเราดึงข้อมูลมาครบถ้วน คอลัมน์ถูกต้อง

<img width="1919" height="962" alt="check_all_table" src="https://github.com/user-attachments/assets/60d7cdb0-1c25-4d5f-8a96-29106a2f13e4" />

2.Window Function (Running Total)

คำอธิบาย: คำนวณยอดขายสะสมรายวัน เพื่อดูการเติบโตของรายได้

![SQL Running Total](sql/running_total.png)

3.CTE + Business Logic (Product Classification)

คำอธิบาย: ใช้ CTE จัดกลุ่มสินค้าตามยอดขาย ว่าอันไหนเป็นสินค้าทำเงิน (Best Seller)

<img width="1919" height="945" alt="Product Classification" src="https://github.com/user-attachments/assets/c6290b31-b61b-415c-8027-4a8c04da4a64" />


---

## 🚀 How to Run (วิธีรันโปรเจกต์)

1.  **Clone Repository:**
    ```bash
    git clone [https://github.com/PhonrawatLimfaguang/supermarket-sales-pipeline-Myanmar.git](https://github.com/PhonrawatLimfaguang/supermarket-sales-pipeline-Myanmar.git)
    ```
2.  **Install Dependencies:**
    ```bash
    pip install pandas sqlalchemy psycopg2-binary
    ```
3.  **Setup Database:** สร้าง Database ใน PostgreSQL ชื่อ `postgres` (หรือแก้ไข config ในไฟล์ Python)
4.  **Run ETL:** รันไฟล์ Python เพื่อนำข้อมูลเข้า Database
    ```bash
    python notebooks/etl_project.ipynb
    ```
