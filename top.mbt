///|
pub(all) struct Student {
  id : String
  score : Double
}

///|
pub(all) enum ExamResult {
  Pass
  Fail
} derive(Show)

///|
pub impl Eq for ExamResult with equal(self, other) {
  match (self, other) {
    (Pass, Pass) | (Fail, Fail) => true
    _ => false
  }
}

///|
pub fn is_qualified(student : Student, criteria : Double) -> ExamResult {
  if student.score >= criteria {
    Pass
  } else {
    Fail
  }
}

// fn count_qualified_students(
//   students : Array[Student],
//   is_qualified : (Student) -> ExamResult
// ) -> Int {
//   let mut count = 0
//   for student in students {
//     if is_qualified(student) == Pass { count += 1}
//   }
//   count
// }

///|
pub fn count_qualified_students(
  students : Array[Student],
  is_qualified : (Student) -> ExamResult,
) -> Int {
  students.iter().filter(fn(student) { is_qualified(student) == Pass }).count()
}
