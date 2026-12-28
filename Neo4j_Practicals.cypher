// NEO4J - CYPHER QUERIES


// 1. CREATE NODES

// Create a Student node
CREATE (s:Student {
    id: 1,
    name: 'Manas',
    age: 22,
    city: 'Pune'
});

// Create multiple nodes
CREATE
(s1:Student {id: 2, name: 'Rahul', age: 21, city: 'Mumbai'}),
(s2:Student {id: 3, name: 'Priya', age: 23, city: 'Pune'}),
(s3:Student {id: 4, name: 'Amit', age: 22, city: 'Nashik'});

// 2. DISPLAY NODES

// Display all nodes
MATCH (n)
RETURN n;

// Display only Student nodes
MATCH (s:Student)
RETURN s;

// Display specific properties
MATCH (s:Student)
RETURN s.name, s.age;

// 3. CREATE RELATIONSHIPS

// Create a Course node
CREATE (c:Course {
    course_id: 101,
    course_name: 'MCA'
});

// Create relationship between student and course
MATCH (s:Student {name: 'Manas'})
MATCH (c:Course {course_name: 'MCA'})
CREATE (s)-[:ENROLLED_IN]->(c);

// Create another course
CREATE (c:Course {
    course_id: 102,
    course_name: 'Python'
});

// Connect Rahul to Python
MATCH (s:Student {name: 'Rahul'})
MATCH (c:Course {course_name: 'Python'})
CREATE (s)-[:ENROLLED_IN]->(c);

// 4. DISPLAY RELATIONSHIPS

// Display all relationships
MATCH ()-[r]->()
RETURN r;

// Display student-course relationships
MATCH (s:Student)-[r:ENROLLED_IN]->(c:Course)
RETURN s, r, c;

// Display connected student and course names
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)
RETURN s.name, c.course_name;

// 5. WHERE CLAUSE (FILTERING)

// Students above 21
MATCH (s:Student)
WHERE s.age > 21
RETURN s;

// Students from Pune
MATCH (s:Student)
WHERE s.city = 'Pune'
RETURN s;

// Students with age between 21 and 23
MATCH (s:Student)
WHERE s.age >= 21 AND s.age <= 23
RETURN s;

// Students from Pune or Mumbai
MATCH (s:Student)
WHERE s.city = 'Pune' OR s.city = 'Mumbai'
RETURN s;

// Students whose name starts with M
MATCH (s:Student)
WHERE s.name STARTS WITH 'M'
RETURN s;

// Students whose name contains 'a'
MATCH (s:Student)
WHERE s.name CONTAINS 'a'
RETURN s;

// 6. RETURN DISTINCT

// Display unique cities
MATCH (s:Student)
RETURN DISTINCT s.city;

// 7. ORDER BY (SORTING)

// Sort students by age ascending
MATCH (s:Student)
RETURN s.name, s.age
ORDER BY s.age ASC;

// Sort students by age descending
MATCH (s:Student)
RETURN s.name, s.age
ORDER BY s.age DESC;

// Sort students by name
MATCH (s:Student)
RETURN s.name
ORDER BY s.name ASC;

// 8. LIMIT AND SKIP

// Display first 2 students
MATCH (s:Student)
RETURN s
LIMIT 2;

// Skip first 2 students
MATCH (s:Student)
RETURN s
SKIP 2;

// Skip 1 and display next 2
MATCH (s:Student)
RETURN s
SKIP 1
LIMIT 2;

// 9. UPDATE NODE PROPERTIES

// Update student city
MATCH (s:Student {name: 'Manas'})
SET s.city = 'Mumbai'
RETURN s;

// Add new property
MATCH (s:Student {name: 'Rahul'})
SET s.marks = 85
RETURN s;

// Update multiple properties
MATCH (s:Student {name: 'Priya'})
SET s.age = 24, s.city = 'Delhi'
RETURN s;

// Remove a property
MATCH (s:Student {name: 'Rahul'})
REMOVE s.marks
RETURN s;

// 10. DELETE NODES AND RELATIONSHIPS

// Delete a relationship
MATCH (s:Student {name: 'Rahul'})-[r:ENROLLED_IN]->()
DELETE r;

// Delete a student node without relationships
MATCH (s:Student {name: 'Amit'})
DELETE s;

// Delete a node and its relationships
MATCH (s:Student {name: 'Priya'})
DETACH DELETE s;

// Delete all student nodes and relationships
// WARNING: This removes all Student nodes.
MATCH (s:Student)
DETACH DELETE s;

// 11. AGGREGATE FUNCTIONS

// Count students
MATCH (s:Student)
RETURN COUNT(s);

// Average age
MATCH (s:Student)
RETURN AVG(s.age);

// Maximum age
MATCH (s:Student)
RETURN MAX(s.age);

// Minimum age
MATCH (s:Student)
RETURN MIN(s.age);

// Sum of ages
MATCH (s:Student)
RETURN SUM(s.age);

// 12. GROUP BY (USING WITH)

// Count students in each city
MATCH (s:Student)
RETURN s.city, COUNT(*) AS total_students;

// Average age in each city
MATCH (s:Student)
RETURN s.city, AVG(s.age) AS average_age;

// 13. OPTIONAL MATCH

// Display students and their courses if available
MATCH (s:Student)
OPTIONAL MATCH (s)-[:ENROLLED_IN]->(c:Course)
RETURN s.name, c.course_name;

// 14. MERGE

// Create node if it does not exist
MERGE (s:Student {id: 5})
ON CREATE SET s.name = 'Sneha', s.age = 21
RETURN s;

// Match existing node or create new node
MERGE (c:Course {course_name: 'Java'})
RETURN c;

// 15. LABELS

// Display labels of nodes
MATCH (n)
RETURN labels(n), n;

// Add another label
MATCH (s:Student {name: 'Manas'})
SET s:Developer
RETURN s;

// Remove a label
MATCH (s:Student {name: 'Manas'})
REMOVE s:Developer
RETURN s;

// 16. STRING FUNCTIONS

// Convert name to uppercase
MATCH (s:Student)
RETURN toUpper(s.name);

// Convert name to lowercase
MATCH (s:Student)
RETURN toLower(s.name);

// Get length of name
MATCH (s:Student)
RETURN s.name, size(s.name);

// 17. CHECK EXISTENCE OF PROPERTY

// Students having city property
MATCH (s:Student)
WHERE s.city IS NOT NULL
RETURN s;

// Students without city property
MATCH (s:Student)
WHERE s.city IS NULL
RETURN s;

// 18. MULTIPLE RELATIONSHIPS

// Create a Teacher node
CREATE (t:Teacher {
    teacher_id: 1,
    name: 'Prof. Sharma'
});

// Connect teacher to course
MATCH (t:Teacher {name: 'Prof. Sharma'})
MATCH (c:Course {course_name: 'MCA'})
CREATE (t)-[:TEACHES]->(c);

// Display teacher and course
MATCH (t:Teacher)-[:TEACHES]->(c:Course)
RETURN t.name, c.course_name;

// MATCH (n)
// DETACH DELETE n;


// ============================================
// END OF NEO4J PRACTICALS
// ============================================
