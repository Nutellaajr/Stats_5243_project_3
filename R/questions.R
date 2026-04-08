choices <- c("A", "B", "C", "D")

questions <- list(
  list(
    id = 1,
    prompt = "17 + 26 = ?",
    options = c(A = "41", B = "42", C = "43", D = "44"),
    correct = "C"
  ),
  list(
    id = 2,
    prompt = "15 x 4 + 10 = ?",
    options = c(A = "60", B = "65", C = "70", D = "75"),
    correct = "C"
  ),
  list(
    id = 3,
    prompt = "2, 5, 9, 14, 20, ?",
    options = c(A = "25", B = "26", C = "27", D = "28"),
    correct = "C"
  ),
  list(
    id = 4,
    prompt = "7, 14, 12, 24, 22, ?",
    options = c(A = "30", B = "40", C = "44", D = "36"),
    correct = "C"
  ),
  list(
    id = 5,
    prompt = "1123, 2436, 3547, 4759, ?",
    options = c(A = "6880", B = "5970", C = "5879", D = "7327"),
    correct = "A"
  ),
  list(
    id = 6,
    prompt = "Which number is largest?",
    options = c(A = "0.5", B = "0.05", C = "0.55", D = "0.505"),
    correct = "C"
  ),
  list(
    id = 7,
    prompt = "Which one does not belong?",
    options = c(A = "49", B = "25", C = "36", D = "45"),
    correct = "D"
  ),
  list(
    id = 8,
    prompt = "4, 5, 7, 8, 13, ?",
    options = c(A = "10", B = "11", C = "12", D = "13"),
    correct = "B"
  ),
  list(
    id = 9,
    prompt = "Which one does not belong?",
    options = c(A = "Apple", B = "Banana", C = "Carrot", D = "Orange"),
    correct = "C"
  ),
  list(
    id = 10,
    prompt = "Bird is to Sky as Fish is to ___",
    options = c(A = "Tree", B = "Sea", C = "Land", D = "Air"),
    correct = "B"
  ),
  list(
    id = 11,
    prompt = "1, 4, 27, 16, 125, 36, ?",
    options = c(A = "271", B = "512", C = "400", D = "343"),
    correct = "D"
  ),
  list(
    id = 12,
    prompt = "3, 6, 9, 12, ?",
    options = c(A = "13", B = "14", C = "15", D = "16"),
    correct = "C"
  ),
  list(
    id = 13,
    prompt = "Which one does not belong?",
    options = c(A = "Triangle", B = "Square", C = "Pentagon", D = "Sphere"),
    correct = "D"
  ),
  list(
    id = 14,
    prompt = "Glove : Hand :: ( ? )",
    options = c(
      A = "Shoe : Leg",
      B = "Sock : Foot",
      C = "Hat : Arm",
      D = "Coat : Head"
    ),
    correct = "B"
  ),
  list(
    id = 15,
    prompt = "Key : Lock :: ( ? )",
    options = c(
      A = "Button : Screen",
      B = "Handle : Drawer",
      C = "Plug : Socket",
      D = "Password : Account"
    ),
    correct = "D"
  ),
  list(
    id = 16,
    prompt = "Newspaper : Magazine :: ( ? )",
    options = c(
      A = "Chef : Menu",
      B = "Bank : Money",
      C = "Radio : Television",
      D = "Teacher : Textbook"
    ),
    correct = "C"
  ),
  list(
    id = 17,
    prompt = "You have 9 balls, all look identical. One is heavier than the rest. Using a balance scale only twice, which strategy finds the heavy ball?",
    options = c(
      A = "Split into groups of 4, 4, and 1 - weigh 4 vs 4 first",
      B = "Split into groups of 3, 3, and 3 - weigh 3 vs 3 first",
      C = "Split into groups of 2, 2, and 5 - weigh 2 vs 2 first",
      D = "Weigh 1 ball against another repeatedly"
    ),
    correct = "B"
  ),
  list(
    id = 18,
    prompt = "Alex, Bob, and Cara are three people. One always tells the truth, one always lies, and one alternates. \n\nAlex says \"I am the truth-teller.\" \nBob says \"Alex is lying.\" \nCara says \"I am the liar.\" \n\nWho always tells the truth?",
    options = c(A = "Alex", B = "Bob", C = "Cara", D = "Cannot be determined"),
    correct = "B"
  ),
  list(
    id = 19,
    prompt = "Three students - Alex, Bob, and Cara - each make a statement. Exactly one of them forgot their homework, and that person is lying. The other two did their homework and are telling the truth. \n\nAlex says: \"I did my homework.\" \nBob says: \"Alex is telling the truth.\" \nCara says: \"Bob forgot his homework.\" \n\nWho did not finish the homework?",
    options = c(A = "Alex", B = "Bob", C = "Cara", D = "Can't be Determined"),
    correct = "C"
  ),
  list(
    id = 20,
    prompt = "Among the employees at the headquarters of a multinational company: \n\n(1) All employees who know English are not proficient in Chinese. \n(2) Some employees who know English are not proficient in Spanish. \n(3) Some employees who know Korean are proficient in Chinese. \n(4) All employees who know Korean are proficient in Spanish. \n(5) Some employees who know Korean are proficient in English. \n\nWhich of the following conclusions is NOT correct?",
    options = c(
      A = "Some employees who know Korean are not proficient in Chinese.",
      B = "Some employees who know Chinese are not proficient in Spanish.",
      C = "Some employees who know Korean are not proficient in English.",
      D = "Some employees who know English are not proficient in Korean."
    ),
    correct = "B"
  )
)
