-- 汇总各任务的样本记录。sample_counts 为演示用内存表。
SELECT
    task,
    COUNT(*) AS windows_with_samples,
    SUM(samples) AS sample_count
FROM sample_counts
GROUP BY task
ORDER BY task;
