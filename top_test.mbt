///|
test "is qualified" {
  assert_eq(is_qualified(Student::{ id: "0", score: 50.0 }, 60.0), Fail)
  assert_eq(is_qualified(Student::{ id: "1", score: 60.0 }, 60.0), Pass)
  assert_eq(is_qualified(Student::{ id: "2", score: 13.0 }, 7.0), Pass)
}

///|
test "count qualified students" {
  let students: Array[@moonbit_demo.Student] = [
    { id: "0", score: 10.0 },
    { id: "1", score: 50.0 },
    { id: "2", score: 61.0 },
  ]
  let criteria1 = fn(student) { @moonbit_demo.is_qualified(student, 10) }
  let criteria2 = fn(student) { @moonbit_demo.is_qualified(student, 50) }
  assert_eq(@moonbit_demo.count_qualified_students(students, criteria1), 3)
  assert_eq(@moonbit_demo.count_qualified_students(students, criteria2), 2)
}
