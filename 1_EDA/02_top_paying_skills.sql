/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development priorities


Câu hỏi: Những kỹ năng trả lương cao nhất cho kỹ sư dữ liệu là gì?
- Tính lương trung bình cho từng kỹ năng cần thiết trong các vị trí kỹ sư dữ liệu
- Tập trung vào các vị trí làm từ xa có mức lương được ghi rõ
- Bao gồm tần suất xuất hiện của kỹ năng để xác định cả mức lương lẫn nhu cầu
- Tại sao? Giúp xác định kỹ năng nào được trả lương cao nhất 
    đồng thời còn cho thấy những kỹ năng đó phổ biến thế nào, mang lại cái nhìn đầy đủ hơn về các ưu tiên phát triển kỹ năng
*/

SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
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
HAVING
    COUNT (jpf.*) > 100
ORDER BY
    median_salary DESC
LIMIT 25;

/*
Here's a breakdown of the highest-paying skills for Data Engineers:

Key Insights:
- Rust remains the top-paying skill at $210K median salary, though demand is still relatively limited (232 postings).
- Terraform and Golang both have high median salaries at $184K, with strong demand (Terraform: 3,248 postings; Golang: 912 postings).
- Other notable skills with both high pay and moderate-to-high frequency include:
  - Spring: $175.5K median salary (364 postings)
  - Neo4j: $170K median salary (277 postings)
  - GDPR: $169.6K median salary (582 postings)
  - GraphQL: $167.5K median salary (445 postings)
  - Kubernetes: $150.5K median salary (4,202 postings)
  - Airflow: $150K median salary (9,996 postings)
- Bitbucket, Ruby, Redis, Ansible, and Jupyter all appear in the top 25 for pay, each with hundreds of postings.
- Most skills on the list are no longer extreme statistical outliers with just a handful of postings; instead, many show consistently strong demand.

Takeaway: While the very top-paying skill (Rust) still has less demand than major cloud and data tools, 
    most of the top-paying skills have both solid salaries and significant demand. 
    This suggests that learning tools like Terraform, Golang, Spring, Neo4j, 
    and especially core data engineering tools (Airflow, Kubernetes) provides a strong balance between compensation and marketability.


Kỹ năng trả lương cao nhất cho Data Engineer:

Điểm chính:
- Rust đứng đầu về lương, với mức trung vị 210.000 USD, nhưng nhu cầu còn hạn chế (232 tin tuyển dụng).
- Terraform và Golang đều có lương trung vị 184.000 USD, và nhu cầu khá cao: Terraform có 3.248 tin, Golang có 912 tin.
- Các kỹ năng khác có cả lương cao lẫn nhu cầu từ trung bình đến cao:
    - Spring: lương trung vị 175.500 USD (364 tin)
    - Neo4j: 170.000 USD (277 tin)
    - GDPR: 169.600 USD (582 tin)
    - GraphQL: 167.500 USD (445 tin)
    - Kubernetes: 150.500 USD (4.202 tin)
    - Airflow: 150.000 USD (9.996 tin)
- Bitbucket, Ruby, Redis, Ansible và Jupyter cũng nằm trong top 25 về lương, mỗi kỹ năng có hàng trăm tin tuyển dụng.
- Hầu hết các kỹ năng trong danh sách không còn là ngoại lệ thống kê chỉ có vài tin. Nhiều kỹ năng có nhu cầu ổn định.

Kết luận: Dù Rust trả lương cao nhất nhưng ít tin tuyển hơn nhiều công cụ cloud và dữ liệu lớn. 
    Phần lớn các kỹ năng trả lương cao đều có cả mức lương tốt lẫn nhu cầu đáng kể. 
    Vì vậy, học Terraform, Golang, Spring, Neo4j, và đặc biệt là các công cụ lõi của Data Engineering như Airflow và Kubernetes, 
    sẽ cân bằng tốt giữa thu nhập và khả năng xin việc.

┌───────────┬───────────────┬──────────────┐
│  skills   │ median_salary │ demand_count │
│  varchar  │    double     │    int64     │
├───────────┼───────────────┼──────────────┤
│ rust      │      210000.0 │          232 │
│ sheets    │      196698.0 │           98 │
│ solidity  │      192500.0 │           45 │
│ golang    │      184000.0 │          912 │
│ terraform │      184000.0 │         3248 │
│ next.js   │      180000.0 │           19 │
│ ggplot2   │      176250.0 │           15 │
│ spring    │      175500.0 │          364 │
│ haskell   │      172500.0 │           17 │
│ erlang    │      172500.0 │            9 │
│ ocaml     │      172500.0 │            1 │
│ neo4j     │      170000.0 │          277 │
│ gdpr      │      169616.0 │          582 │
│ zoom      │      168438.0 │          127 │
│ graphql   │      167500.0 │          445 │
│ plotly    │      162500.0 │           61 │
│ mongo     │      162250.0 │          265 │
│ centos    │      159350.0 │           31 │
│ fastapi   │      157500.0 │          204 │
│ mxnet     │      157500.0 │            5 │
│ drupal    │      156000.0 │            9 │
│ vue       │      156000.0 │           71 │
│ bitbucket │      155000.0 │          478 │
│ trello    │      155000.0 │           36 │
│ django    │      155000.0 │          265 │
└───────────┴───────────────┴──────────────┘
  25 rows                        3 columns
*/
