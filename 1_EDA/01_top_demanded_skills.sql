/*
Question: What are the most in-demand skills for data engineers?
- Join job postings to inner join table similar to query 2
- Identify the top 10 in-demand skills for data engineers
- Focus on remote job postings
- Why? Retrieves the top 10 skills with the highest demand in the remote job market,
    providing insights into the most valuable skills for data engineers seeking remote work


Câu hỏi: Những kỹ năng được yêu cầu nhiều nhất đối với kỹ sư dữ liệu là gì?
- Kết hợp job postings để inner join bảng giống như truy vấn 2
- Xác định 10 kỹ năng được yêu cầu nhiều nhất cho kỹ sư dữ liệu
- Tập trung vào các tin tuyển dụng từ xa
- Tại sao? Lấy ra 10 kỹ năng có nhu cầu cao nhất trên thị trường việc làm từ xa, 
    cung cấp cái nhìn về những kỹ năng giá trị nhất cho các kỹ sư dữ liệu đang tìm việc từ xa    
*/

SELECT 
    sd.skills,
    COUNT (jpf.*) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
GROUP BY 
    sd.skills
ORDER BY
    demand_count DESC
LIMIT 10;

/*
Here's the breakdown of the most demanded skills for data engineers:
SQL and Python are by far the most in-demand skills, with around 29,000 job postings each - nearly double the next closest skill.
Cloud platforms round out the top skills, with AWS leading at ~18,000 postings, followed by Azure at ~14,000.
Apache Spark completes the top 5 with nearly 13,000 postings, highlighting the importance of big data processing skills.

Key takeaways:
- SQL and Python remain the foundational skills for data engineers
- Cloud platforms (AWS, Azure) are critical for modern data engineering
- Big data tools like Spark continue to be highly valued
- Data pipeline tools (Airflow, Snowflake, Databricks) show growing demand
- Java and GCP round out the top 10 most requested skills


Dưới đây là phân tích các kỹ năng được yêu cầu nhiều nhất đối với kỹ sư dữ liệu:
SQL và Python vẫn là những kỹ năng được săn đón nhất, với khoảng 29.000 tin tuyển dụng mỗi kỹ năng - gần gấp đôi so với kỹ năng xếp sau.
Các nền tảng đám mây cũng góp mặt trong top kỹ năng, với AWS dẫn đầu khoảng 18.000 tin tuyển dụng, tiếp theo là Azure khoảng 14.000.
Apache Spark hoàn tất top 5 với gần 13.000 tin tuyển dụng, nhấn mạnh tầm quan trọng của kỹ năng xử lý dữ liệu lớn.

Những điểm chính cần nắm:
- SQL và Python vẫn là nền tảng cơ bản cho kỹ sư dữ liệu
- Các nền tảng đám mây (AWS, Azure) rất quan trọng cho kỹ thuật dữ liệu hiện đại
- Các công cụ big data như Spark vẫn được đánh giá cao
- Các công cụ quản lý dòng dữ liệu (Airflow, Snowflake, Databricks) đang có nhu cầu tăng
- Java và GCP hoàn thiện top 10 kỹ năng được yêu cầu nhiều nhất
┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
  10 rows         2 columns
*/
