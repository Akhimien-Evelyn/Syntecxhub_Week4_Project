SELECT * 
FROM bank_loan_data;

--- Total loan application
SELECT COUNT(id) AS total_application
FROM bank_loan_data;

--- Month to date loan application
SELECT COUNT(id) AS MTD_total_application
FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021;

--- Previous Month to date loan application
SELECT COUNT(id) AS PMTD_total_application
FROM bank_loan_data
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2021;

--- Total funding amount
SELECT SUM(loan_amount) AS total_funding_amount
FROM bank_loan_data

--- Month to date funding amount
SELECT SUM(loan_amount) AS MTD_total_funding_amount
FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021;

---Previous Month to date funding amount
SELECT SUM(loan_amount) AS PMTD_total_funding_amount
FROM bank_loan_data
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2021;

--- Total amount received from borrowers
SELECT SUM(total_payment) AS total_amount_received
FROM bank_loan_data;

--- month to date amount received
SELECT SUM(total_payment) AS MTD_total_amount_received
FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021;

--- Previous month to date amount received
SELECT SUM(total_payment) AS PMTD_total_amount_received
FROM bank_loan_data
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2021;

--- average interest rate
SELECT ROUND(avg(int_rate), 4) * 100 AS avg_interest_rate
FROM bank_loan_data;

--- Month to date average interest rate
SELECT ROUND(avg(int_rate), 4) * 100 AS MTD_avg_interest_rate
FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021;

--- Previous Month to date average interest rate
SELECT ROUND(avg(int_rate), 4) * 100 AS PMTD_avg_interest_rate
FROM bank_loan_data
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2021;

--- Average interest rate
SELECT ROUND(AVG(dti), 4) * 100 AS Avg_dti
FROM bank_loan_data;

--- Month to date Average interest rate
SELECT ROUND(AVG(dti), 4) * 100 AS MTD_Avg_dti
FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021;

--- Previous Month to date Average interest rate
SELECT ROUND(AVG(dti), 4) * 100 AS PMTD_Avg_dti
FROM bank_loan_data
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2021;

--- Good loan application percentage
SELECT
      (COUNT(CASE WHEN loan_status = 'Fully Paid' OR loan_status = 'Current' THEN id END) * 100)
      /
      COUNT(id) AS Good_loan_percentage
      FROM bank_loan_data;

      --- Good loan applications
      SELECT COUNT(id) AS Good_loan_application
      FROM bank_loan_data
      WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

       --- Good loan funded amount
      SELECT SUM(loan_amount) AS Good_loan_funded_amount
      FROM bank_loan_data
      WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

      --- Good loan total received amount
      SELECT SUM(total_payment) AS Good_loan_total_received_amount
      FROM bank_loan_data
      WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

      --- Bad loan application percentage
      SELECT
      (COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100)
      /
      COUNT(id) AS Bad_loan_percentage
      FROM bank_loan_data;

      --- Bad loan applications
      SELECT COUNT(id) AS Bad_loan_application
      FROM bank_loan_data
      WHERE loan_status = 'Charged Off'

       --- Bad loan funded amount
      SELECT SUM(loan_amount) AS Bad_loan_funded_amount
      FROM bank_loan_data
      WHERE loan_status = 'Charged Off'

      --- Bad loan total received amount
      SELECT SUM(total_payment) AS Bad_loan_total_received_amount
      FROM bank_loan_data
      WHERE loan_status = 'Charged Off'

      --- Loan status grid view
      SELECT loan_status,
            COUNT(id) AS Total_loan_application,
            SUM(total_payment) AS Total_Amount_Received,
            SUM(loan_amount) AS Total_Funded_Amount,
            AVG(int_rate * 100) AS Interest_Rate,
            AVG(dti * 100) AS DTA
    FROM bank_loan_data
    GROUP BY loan_status

    --- Month to date grid view
    SELECT loan_status,
          SUM(total_payment) AS MTD_Total_Amount_Received,
          SUM(loan_amount) AS MTD_Total_Funded_Amount
    FROM bank_loan_data
    WHERE MONTH(issue_date) = 12
    GROUP BY loan_status

    --- Each month grid view
    SELECT
          MONTH(issue_date) AS Month_Number,
          DATENAME(MONTH, issue_date) AS Month_Name,
          COUNT(id) AS Total_loan_application,
          SUM(loan_amount) AS Total_loan_funded_amount,
          SUM(total_payment) AS Total_amount_received
FROM bank_loan_data
GROUP BY MONTH(issue_date), DATENAME(MONTH, issue_date)
ORDER BY MONTH(issue_date)

--- State grid view
SELECT
          address_state,
          COUNT(id) AS Total_loan_application,
          SUM(loan_amount) AS Total_loan_funded_amount,
          SUM(total_payment) AS Total_amount_received
FROM bank_loan_data
GROUP BY address_state
ORDER BY address_state

--- Maximum funded amount by state
SELECT
          address_state,
          COUNT(id) AS Total_loan_application,
          SUM(loan_amount) AS Total_loan_funded_amount,
          SUM(total_payment) AS Total_amount_received
FROM bank_loan_data
GROUP BY address_state
ORDER BY SUM(loan_amount) DESC

--- Loan application maximum
SELECT
          address_state,
          COUNT(id) AS Total_loan_application,
          SUM(loan_amount) AS Total_loan_funded_amount,
          SUM(total_payment) AS Total_amount_received
FROM bank_loan_data
GROUP BY address_state
ORDER BY  COUNT(id) DESC

--- Loan term analysis
SELECT
          term,
          COUNT(id) AS Total_loan_application,
          SUM(loan_amount) AS Total_loan_funded_amount,
          SUM(total_payment) AS Total_amount_received
FROM bank_loan_data
GROUP BY term
ORDER BY  term

--- Employee length analysis
SELECT
          emp_length,
          COUNT(id) AS Total_loan_application,
          SUM(loan_amount) AS Total_loan_funded_amount,
          SUM(total_payment) AS Total_amount_received
FROM bank_loan_data
GROUP BY emp_length
ORDER BY  emp_length

--- loan purpose breakdown
SELECT
          purpose,
          COUNT(id) AS Total_loan_application,
          SUM(loan_amount) AS Total_loan_funded_amount,
          SUM(total_payment) AS Total_amount_received
FROM bank_loan_data
GROUP BY purpose
ORDER BY  purpose

--- home ownership analysis
SELECT
          home_ownership,
          COUNT(id) AS Total_loan_application,
          SUM(loan_amount) AS Total_loan_funded_amount,
          SUM(total_payment) AS Total_amount_received
FROM bank_loan_data
GROUP BY home_ownership
ORDER BY  home_ownership

--- home ownership analysis for grade A
SELECT
          home_ownership,
          COUNT(id) AS Total_loan_application,
          SUM(loan_amount) AS Total_loan_funded_amount,
          SUM(total_payment) AS Total_amount_received
FROM bank_loan_data
WHERE grade = 'A'
GROUP BY home_ownership
ORDER BY  home_ownership

--- home ownership analysis for grade A and Califonia
SELECT
          home_ownership,
          COUNT(id) AS Total_loan_application,
          SUM(loan_amount) AS Total_loan_funded_amount,
          SUM(total_payment) AS Total_amount_received
FROM bank_loan_data
WHERE grade = 'A' AND address_state = 'CA'
GROUP BY home_ownership
ORDER BY  home_ownership
