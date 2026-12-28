// MONGODB - COMPLETE QUERIES


// 1. DATABASE OPERATIONS

// Display all databases
show dbs

// Create or switch database
use CollegeDB

// Display current database
db

// Display collections
show collections

// 2. CREATE COLLECTION

// Create collection
db.createCollection("students")

// Create another collection
db.createCollection("courses")

// 3. INSERT OPERATIONS (CREATE)

// Insert one document
db.students.insertOne({
    name: "Manas",
    age: 22,
    city: "Pune",
    marks: 85
})

// Insert multiple documents
db.students.insertMany([
    {
        name: "Rahul",
        age: 21,
        city: "Mumbai",
        marks: 78
    },
    {
        name: "Priya",
        age: 23,
        city: "Pune",
        marks: 92
    },
    {
        name: "Amit",
        age: 22,
        city: "Nashik",
        marks: 65
    },
    {
        name: "Sneha",
        age: 21,
        city: "Mumbai",
        marks: 88
    }
])

// 4. READ OPERATIONS

// Display all documents
db.students.find()

// Display in readable format
db.students.find().pretty()

// Display only one document
db.students.findOne()

// Display specific fields
db.students.find(
    {},
    { name: 1, marks: 1, _id: 0 }
)

// 5. FILTERING OPERATIONS

// Students from Pune
db.students.find({ city: "Pune" })

// Students having marks greater than 75
db.students.find({ marks: { $gt: 75 } })

// Marks greater than or equal to 80
db.students.find({ marks: { $gte: 80 } })

// Marks less than 80
db.students.find({ marks: { $lt: 80 } })

// Marks less than or equal to 80
db.students.find({ marks: { $lte: 80 } })

// Marks not equal to 85
db.students.find({ marks: { $ne: 85 } })

// AND operator
db.students.find({
    $and: [
        { marks: { $gt: 70 } },
        { age: { $gt: 21 } }
    ]
})

// OR operator
db.students.find({
    $or: [
        { city: "Pune" },
        { city: "Mumbai" }
    ]
})

// NOT operator
db.students.find({
    marks: { $not: { $gt: 80 } }
})

// IN operator
db.students.find({
    city: { $in: ["Pune", "Mumbai"] }
})

// NIN operator
db.students.find({
    city: { $nin: ["Pune", "Mumbai"] }
})

// 6. SORTING OPERATIONS

// Ascending order (1)
db.students.find().sort({ marks: 1 })

// Descending order (-1)
db.students.find().sort({ marks: -1 })

// Sort by name
db.students.find().sort({ name: 1 })

// Sort by age descending
db.students.find().sort({ age: -1 })

// 7. LIMIT AND SKIP

// Display first 2 documents
db.students.find().limit(2)

// Skip first 2 documents
db.students.find().skip(2)

// Skip 1 and display next 2
db.students.find().skip(1).limit(2)

// 8. UPDATE OPERATIONS

// Update one document
db.students.updateOne(
    { name: "Manas" },
    { $set: { marks: 95 } }
)

// Update multiple documents
db.students.updateMany(
    { city: "Mumbai" },
    { $set: { status: "Active" } }
)

// Increment marks by 5
db.students.updateOne(
    { name: "Rahul" },
    { $inc: { marks: 5 } }
)

// Rename a field
db.students.updateOne(
    { name: "Manas" },
    { $rename: { city: "location" } }
)

// Remove a field
db.students.updateOne(
    { name: "Rahul" },
    { $unset: { status: "" } }
)

// Replace complete document
db.students.replaceOne(
    { name: "Amit" },
    {
        name: "Amit",
        age: 23,
        city: "Delhi",
        marks: 80
    }
)

// 9. DELETE OPERATIONS

// Delete one document
db.students.deleteOne({ name: "Amit" })

// Delete multiple documents
db.students.deleteMany({ city: "Mumbai" })

// Delete all documents
// WARNING: Deletes all student records.
// db.students.deleteMany({})

// 10. COUNT DOCUMENTS

// Count all students
db.students.countDocuments()

// Count students from Pune
db.students.countDocuments({ city: "Pune" })

// 11. DISTINCT

// Display unique cities
db.students.distinct("city")

// 12. AGGREGATE FUNCTIONS

// Count students
db.students.aggregate([
    { $count: "total_students" }
])

// Calculate average marks
db.students.aggregate([
    {
        $group: {
            _id: null,
            average_marks: { $avg: "$marks" }
        }
    }
])

// Find maximum marks
db.students.aggregate([
    {
        $group: {
            _id: null,
            maximum_marks: { $max: "$marks" }
        }
    }
])

// Find minimum marks
db.students.aggregate([
    {
        $group: {
            _id: null,
            minimum_marks: { $min: "$marks" }
        }
    }
])

// Calculate total marks
db.students.aggregate([
    {
        $group: {
            _id: null,
            total_marks: { $sum: "$marks" }
        }
    }
])

// 13. GROUP BY USING AGGREGATION

// Count students city-wise
db.students.aggregate([
    {
        $group: {
            _id: "$city",
            total_students: { $sum: 1 }
        }
    }
])

// Average marks city-wise
db.students.aggregate([
    {
        $group: {
            _id: "$city",
            average_marks: { $avg: "$marks" }
        }
    }
])

// 14. PROJECTION

// Display name and age only
db.students.find(
    {},
    { name: 1, age: 1, _id: 0 }
)

// Hide marks field
db.students.find(
    {},
    { marks: 0 }
)

// 15. EXISTS OPERATOR

// Documents having city field
db.students.find({
    city: { $exists: true }
})

// Documents without city field
db.students.find({
    city: { $exists: false }
})

// 16. ARRAY OPERATIONS

// Insert student with subjects array
db.students.insertOne({
    name: "Karan",
    age: 22,
    subjects: ["SQL", "Python", "MongoDB"]
})

// Find students studying SQL
db.students.find({
    subjects: "SQL"
})

// Add a subject
db.students.updateOne(
    { name: "Karan" },
    { $push: { subjects: "Neo4j" } }
)

// Remove a subject
db.students.updateOne(
    { name: "Karan" },
    { $pull: { subjects: "Python" } }
)

// 17. INDEX OPERATIONS

// Create index
db.students.createIndex({ name: 1 })

// Create descending index
db.students.createIndex({ marks: -1 })

// Display indexes
db.students.getIndexes()

// Drop index
db.students.dropIndex("name_1")

// 18. DELETE COLLECTION

// Delete students collection
// db.students.drop()

// Delete database
// db.dropDatabase()


// ============================================
// END OF MONGODB PRACTICALS
// ============================================
