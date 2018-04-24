INSERT INTO log ("id", "facility", "severity", "hostname", "timestamp", "message") VALUES (log_seq.nextval,'cron','notice','somehost',to_date('1977-09-06 01:02:03', 'YYYY-MM-DD HH24:MI:SS') ,'testmsg');

