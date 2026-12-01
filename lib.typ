// 设置页面格式
#import "cover.typ": generate-cover

// 三线表：顶线 1.2pt、表头分隔线 0.5pt、底线 1.2pt，无竖线；
// 单元格内容自动垂直居中（horizon），水平对齐可传单个值或按列数组。
// 用法：
//   #three-line-table(
//     columns: (auto, 1fr),
//     head: ([*文件*], [*作用*]),
//     [task2_foxli.py], [全部计算],
//   )
// 注意：参数都带默认值才能按名传参（columns: …、head: …）；
// 无默认值的参数是位置参数，写成 header: 会报 "argument is positional"。
#let three-line-table(
  columns: auto,
  head: (),
  align: start,
  inset: (x: 6pt, y: 4pt),
  ..rows,
) = table(
  columns: columns,
  stroke: none,
  inset: inset,
  align: (x, y) => (
    if type(align) == array { align.at(x, default: start) } else { align }
  ) + horizon,
  table.hline(stroke: 1.2pt),
  table.header(..head),
  table.hline(stroke: 0.5pt),
  ..rows,
  table.hline(stroke: 1.2pt),
)

// 个人报告 / 小组报告共用：mode 取 "individual"（默认）或 "group"。
// 空字段整行跳过，不做 class↔course、student-id↔group 的借用回退。
#let experiment-report(
  title: "",
  semester: "",
  name: "",
  student-id: "",
  class: "",
  date: "",
  mode: "individual",
  course: "",
  group: "",
  body,
) = {
  
  // 初始化相关页面、文本和段落样式
  set page(
    paper: "a4",
    margin: (top: 2.54cm, bottom: 2.54cm, left: 3.18cm, right: 3.18cm),
  )
  set text(
    font: ("Times New Roman", "Source Han Sans"),
    size: 12pt,
    weight: "regular",
    lang: "zh"
  )
  set par(first-line-indent: (amount:2em,all:true), leading: 1.2em)

  // 表格内文字比正文小一号（正文 12pt、图注 9pt）
  show table: set text(size: 10pt)
  // 公式编号独占右侧位置；略缩小公式，避免长单行公式与编号重叠。
  show math.equation: set text(size: 11pt)
  
  // 封面页
  generate-cover(
    title,
    semester,
    class,
    name,
    student-id,
    date,
    mode: mode,
    course: course,
    group: group,
  )

  // 图表标题样式
  show figure.caption: it => {
    text(font: ("Times New Roman", "FZFangSong-Z02"), size: 9pt)[#it.body]
  }

  // 一级标题样式
  show heading.where(level: 1): it => [
    #align(center)[
      #v(12pt)
      #par(first-line-indent: (amount:0em,all:true))[
        #text(font: ("Times New Roman", "Source Han Sans"), size: 16pt, weight: "bold")[#it.body]
      ]
      #v(20pt)
    ]
  ]

  // 二级标题样式
  show heading.where(level: 2): it => [
    // 计算二级标题的编号
    #counter(heading.where(level: 2)).step()
    #counter(heading.where(level: 3)).update(0)
    #let num = counter(heading.where(level: 2)).get().at(0) + 1
    
    // 二级标题样式具体设置
    #align(left)[
      #par(first-line-indent: (amount:0em,all:true))[
        #text(font: ("Times New Roman", "Source Han Sans"), size: 14pt, weight: "bold")[
          #numbering("一、", num)
          #it.body
        ]
      ]
    ]
  ]

  // 三级标题样式
  show heading.where(level: 3): it => [
    // 计算三级标题的编号
    #counter(heading.where(level: 3)).step()
    #let two_head = counter(heading.where(level: 2)).get().at(0)
    #let num = counter(heading.where(level: 3)).get().at(0) + 1

    // 三级标题样式具体设置
    #align(left)[
      #par(first-line-indent: (amount:2em,all:true))[
        #text(font: ("Times New Roman", "Source Han Sans"), size: 12pt, weight: "bold")[
          #numbering("1.1", two_head, num)
          #it.body
        ]
      ]
    ]
  ]

  // 代码块样式
  show raw.where(block: true): it => {
    set text(font: "Sarasa Mono SC", size: 8.5pt)
    set par(leading: 1.55em)
    block(
      width: 100%,
      fill: rgb("#f6f8fa"),
      stroke: (
        top: .5pt + rgb("#dfe3e7"),
        right: .5pt + rgb("#dfe3e7"),
        bottom: .5pt + rgb("#dfe3e7"),
        left: 2.5pt + rgb("#1f5c8b"),
      ),
      radius: 2pt,
      inset: (x: .85em, y: .62em),
      // 长代码块不许跨页时会把整页顶空，这里放开成 true。
      breakable: true,
    )[
      #align(left)[#it]
    ]
  }

  // 主体文档
  body
}
