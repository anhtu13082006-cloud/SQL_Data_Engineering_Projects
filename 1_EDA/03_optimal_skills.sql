/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.

Câu hỏi: Những kỹ năng tối ưu nhất cho các kỹ sư dữ liệu là gì—vừa cân bằng giữa nhu cầu và mức lương?
- Tạo một cột xếp hạng kết hợp giữa số lượng nhu cầu và mức lương trung bình để xác định những kỹ năng giá trị nhất.
- Chỉ tập trung vào các vị trí Kỹ sư Dữ liệu làm việc từ xa với mức lương hàng năm được chỉ định.
- Tại sao?
    - Cách tiếp cận này làm nổi bật những kỹ năng vừa cân bằng giữa nhu cầu thị trường và phần thưởng tài chính. Nó đánh giá đúng các kỹ năng cốt lõi thay vì để các kỹ năng hiếm, ngoại lệ làm sai lệch kết quả.
    - Biến đổi log tự nhiên đảm bảo rằng cả các kỹ năng có lương cao lẫn nhu cầu phổ biến đều được thể hiện là những kỹ năng thực tế và đáng học nhất cho sự nghiệp kỹ sư dữ liệu.
*/

SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.*) AS demand_count,
    ROUND(LN(COUNT(jpf.*)), 1) AS ln_demand_count,
    ROUND((MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*)))/1_000_000, 2) AS optimal_score
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
    AND jpf.salary_year_avg IS NOT NULL
GROUP BY 
    sd.skills
HAVING
    COUNT (jpf.*) > 100
ORDER BY
    optimal_score DESC
LIMIT 25;

/*
Here's a breakdown of the most optimal skills for Data Engineers, based on both high demand and high salaries:

Top Skills by Optimal Score:
- Terraform leads the list with a $184K median salary and 193 postings, resulting in the highest overall "optimal score".
- Python and SQL dominate demand (over 1100 postings each), with strong median salaries of $135K and $130K, respectively.
- AWS (783 postings, $137K median), Spark (503 postings, $140K median), and Airflow (386 postings, $150K median) are all highly sought-after cloud and big data technologies.
- Kafka offers high compensation ($145K median) and solid demand (292 postings).
- Tools like Snowflake, Azure, and Databricks each have 250–475 postings and median salaries between $128–$137K.

DevOps & Engineering Tools:
- Airflow ($150K), Kubernetes ($150.5K), and Docker ($135K) stand out for their mix of demand and top median salaries.
- Git ($140K/208 postings) and Github ($135K/127 postings) have broad utility and competitive compensation.

Noteworthy Languages:
- Java (303 postings, $135K median) and Scala (247 postings, $137K median) remain strong choices for well-paid data engineering roles.
- Go ($140K/113 postings) is another programming language with excellent compensation.

Databases & Cloud:
- Redshift ($130K/274 postings), GCP ($136K/196 postings), Hadoop ($135K/198 postings), NoSQL ($134.4K/193 postings), and MongoDB ($135.8K/136 postings) add to a well-rounded data engineering skill set.
- R, Pyspark, and BigQuery each deliver competitive salaries and meet the threshold for demand.

Summary:
Skills that consistently appear near the top balance a strong combination of market demand (job security) and financial benefit. 
    Python, SQL, AWS, Spark, Airflow, and Terraform are particularly strategic for both immediate opportunities and longer-term career growth in data engineering.


Đây là bảng phân tích các kỹ năng tối ưu nhất cho Data Engineer, dựa trên cả nhu cầu tuyển dụng cao lẫn mức lương cao:

Kỹ năng hàng đầu theo điểm tối ưu:
- Terraform dẫn đầu với lương trung vị 184.000 USD và 193 tin tuyển dụng, đạt điểm tối ưu cao nhất.
- Python và SQL áp đảo về nhu cầu (mỗi kỹ năng hơn 1.100 tin), với lương trung vị lần lượt là 135.000 USD và 130.000 USD.
- AWS (783 tin, trung vị 137.000 USD), Spark (503 tin, 140.000 USD) và Airflow (386 tin, 150.000 USD) đều là các công nghệ cloud và dữ liệu lớn được săn đón.
- Kafka có mức lương cao (trung vị 145.000 USD) và nhu cầu ổn định (292 tin).
- Các công cụ như Snowflake, Azure và Databricks mỗi cái có 250 đến 475 tin, lương trung vị từ 128.000 đến 137.000 USD.

Công cụ DevOps và kỹ thuật:
- Airflow (150.000 USD), Kubernetes (150.500 USD) và Docker (135.000 USD) nổi bật nhờ kết hợp tốt giữa nhu cầu và lương cao.
- Git (140.000 USD, 208 tin) và GitHub (135.000 USD, 127 tin) được dùng rộng rãi và có mức lương cạnh tranh.

Ngôn ngữ lập trình đáng chú ý:
- Java (303 tin, trung vị 135.000 USD) và Scala (247 tin, 137.000 USD) vẫn là lựa chọn mạnh cho các vị trí Data Engineer lương cao.
- Go (140.000 USD, 113 tin) là một ngôn ngữ khác có mức lương rất tốt.

Cơ sở dữ liệu và Cloud:
- Redshift (130.000 USD, 274 tin), GCP (136.000 USD, 196 tin), Hadoop (135.000 USD, 198 tin), NoSQL (134.400 USD, 193 tin) và MongoDB (135.800 USD, 136 tin) giúp hoàn thiện bộ kỹ năng Data Engineering.
- R, PySpark và BigQuery đều có mức lương cạnh tranh và đạt ngưỡng nhu cầu tối thiểu.

Tóm tắt:
Những kỹ năng thường xuyên đứng gần đầu danh sách cân bằng tốt giữa nhu cầu thị trường (sự ổn định công việc) và lợi ích tài chính. 
    Python, SQL, AWS, Spark, Airflow và Terraform đặc biệt có giá trị chiến lược, vừa mở ra cơ hội việc làm ngay, vừa giúp phát triển sự nghiệp lâu dài trong ngành Data Engineering.

┌────────────┬───────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ demand_count │ ln_demand_count │ optimal_score │
│  varchar   │    double     │    int64     │     double      │    double     │
├────────────┼───────────────┼──────────────┼─────────────────┼───────────────┤
│ terraform  │      184000.0 │          193 │             5.3 │          0.97 │
│ python     │      135000.0 │         1133 │             7.0 │          0.95 │
│ sql        │      130000.0 │         1128 │             7.0 │          0.91 │
│ aws        │      137320.0 │          783 │             6.7 │          0.91 │
│ airflow    │      150000.0 │          386 │             6.0 │          0.89 │
│ spark      │      140000.0 │          503 │             6.2 │          0.87 │
│ snowflake  │      135500.0 │          438 │             6.1 │          0.82 │
│ kafka      │      145000.0 │          292 │             5.7 │          0.82 │
│ azure      │      128000.0 │          475 │             6.2 │          0.79 │
│ java       │      135000.0 │          303 │             5.7 │          0.77 │
│ scala      │      137290.0 │          247 │             5.5 │          0.76 │
│ kubernetes │      150500.0 │          147 │             5.0 │          0.75 │
│ git        │      140000.0 │          208 │             5.3 │          0.75 │
│ databricks │      132750.0 │          266 │             5.6 │          0.74 │
│ redshift   │      130000.0 │          274 │             5.6 │          0.73 │
│ gcp        │      136000.0 │          196 │             5.3 │          0.72 │
│ nosql      │      134415.0 │          193 │             5.3 │          0.71 │
│ hadoop     │      135000.0 │          198 │             5.3 │          0.71 │
│ pyspark    │      140000.0 │          152 │             5.0 │           0.7 │
│ mongodb    │      135750.0 │          136 │             4.9 │          0.67 │
│ docker     │      135000.0 │          144 │             5.0 │          0.67 │
│ go         │      140000.0 │          113 │             4.7 │          0.66 │
│ r          │      134775.0 │          133 │             4.9 │          0.66 │
│ bigquery   │      135000.0 │          123 │             4.8 │          0.65 │
│ github     │      135000.0 │          127 │             4.8 │          0.65 │
└────────────┴───────────────┴──────────────┴─────────────────┴───────────────┘
  25 rows                                                           5 columns
*/
