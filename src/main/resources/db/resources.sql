-- Sample resources, inserted once together with the schema.
-- Columns: subject, docs (documentation), github, drive (tutorial / learning link)

INSERT INTO resource (subject, docs, github, drive) VALUES
('Java', 'https://docs.oracle.com/en/java/javase/21/', 'https://github.com/winterbe/java8-tutorial', 'https://dev.java/learn/'),
('Spring Boot', 'https://docs.spring.io/spring-boot/docs/current/reference/html/', 'https://github.com/spring-projects/spring-boot', 'https://spring.io/guides'),
('Spring Security', 'https://docs.spring.io/spring-security/reference/', 'https://github.com/spring-projects/spring-security', 'https://spring.io/guides/topicals/spring-security-architecture'),
('MySQL', 'https://dev.mysql.com/doc/', 'https://github.com/mysql/mysql-server', 'https://www.mysqltutorial.org/'),
('Python', 'https://docs.python.org/3/', 'https://github.com/python/cpython', 'https://realpython.com/'),
('JavaScript', 'https://developer.mozilla.org/en-US/docs/Web/JavaScript', 'https://github.com/getify/You-Dont-Know-JS', 'https://javascript.info/'),
('React', 'https://react.dev/', 'https://github.com/facebook/react', 'https://react.dev/learn'),
('Node.js', 'https://nodejs.org/en/docs', 'https://github.com/nodejs/node', 'https://nodejs.org/en/learn'),
('HTML & CSS', 'https://developer.mozilla.org/en-US/docs/Web/HTML', 'https://github.com/h5bp/html5-boilerplate', 'https://web.dev/learn/css'),
('Git', 'https://git-scm.com/doc', 'https://github.com/git/git', 'https://learngitbranching.js.org/'),
('Docker', 'https://docs.docker.com/', 'https://github.com/docker/awesome-compose', 'https://docker-curriculum.com/'),
('Kubernetes', 'https://kubernetes.io/docs/home/', 'https://github.com/kubernetes/kubernetes', 'https://kubernetes.io/docs/tutorials/'),
('Data Structures & Algorithms', 'https://www.geeksforgeeks.org/data-structures/', 'https://github.com/TheAlgorithms/Java', 'https://visualgo.net/'),
('System Design', 'https://aws.amazon.com/architecture/', 'https://github.com/donnemartin/system-design-primer', 'https://roadmap.sh/system-design'),
('AWS', 'https://docs.aws.amazon.com/', 'https://github.com/aws-samples', 'https://aws.amazon.com/getting-started/'),
('Linux', 'https://www.kernel.org/doc/html/latest/', 'https://github.com/torvalds/linux', 'https://linuxjourney.com/');
