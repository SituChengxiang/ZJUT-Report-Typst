// 封面：个人报告与小组报告共用一套版式，用 mode 切换字段布局。
//
//   mode: "individual"（默认，对应上游 0.1.1 的原版语义）
//       课　　程 ← course    专业班级 ← class
//       姓　　名 ← name      学　　号 ← student-id
//       报告日期 ← date
//
//   mode: "group"
//       课　　程 ← course    专业班级 ← class
//       成　　员 ← name      小　　组 ← group
//       报告日期 ← date
//
// 字段为空就整行跳过，**不做任何借用回退**：class 不会顶替 course，
// student-id 也不会顶替 group。这样写错字段的后果是「少一行、肉眼立刻发现」，
// 而不是把学号静默印到「小组」那一栏。
// 前六个参数保持原来的位置顺序，老的位置写法照样编译。
#let generate-cover(
  title,
  semester,
  class,
  name,
  student-id,
  date,
  mode: "individual",
  course: "",
  group: "",
) = {
  let pairs = if mode == "group" {
    (
      ("课　　程", course),
      ("专业班级", class),
      ("成　　员", name),
      ("小　　组", group),
      ("报告日期", date),
    )
  } else {
    (
      ("课　　程", course),
      ("专业班级", class),
      ("姓　　名", name),
      ("学　　号", student-id),
      ("报告日期", date),
    )
  }

  // Typst 里 () 就是空数组，array() 反而是需要参数的类型转换函数
  let rows = ()
  for p in pairs {
    if p.at(1) != "" {
      rows.push(p)
    }
  }

  // 行数变多时收紧间距，免得封面被顶到第二页
  let gutter = if rows.len() > 4 { 1.4em } else { 2em }
  let gap = if rows.len() > 4 { 6em } else { 8em }

  align(center)[
    #v(4em)
    // 第一行：学年学期
    #text(size: 22pt, font: "FZXiaoBiaoSong-B05", weight: "bold")[#semester]

    // 第二行：实验报告标题
    #text(size: 22pt, font: "FZXiaoBiaoSong-B05", weight: "bold")[#title]
    #v(4.5em)

    // Logo
    #image("assets/zjut-logo.svg", width: 40%)
    #v(gap)

    // 学生信息表格
    #let info-row(label, content) = {
      grid(
        columns: (auto, auto),
        align(right)[
          #text(font: "Source Han Serif SC", size: 14pt)[#label]
        ],
        [
          #box(width: 240pt)[
            #box(width: 240pt)[
              #place(dx: 0pt, dy: 14pt)[
                #line(length: 240pt)
              ]
              #align(center)[
                #text(font: "Source Han Serif SC", size: 14pt)[#content]
              ]
            ]
          ]
        ],
      )
    }

    #grid(
      align: center,
      rows: rows.len(),
      row-gutter: gutter,
      ..rows.map(p => info-row(p.at(0), p.at(1))),
    )
  ]
  pagebreak()
}
