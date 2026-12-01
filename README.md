# ZJUT-Report-Typst
这里是专为北邮同学们打造的实验报告模板～（是根据DSP实验制作的！）

首页自带北邮LOGO和优雅的个人信息栏，~~不过LOGO有点糊，~~找机会在更新吧……😅

LOGO已经改了！

> [!IMPORTANT]
> 虽然已经尽量按照学校的Word模板来排版啦，但细微处可能有偏差……
> 如果老师是细节控本控，使用时请多留意哦～

字体基本格式
- [x] 一级标题，黑体+Times New Roman，四号，加粗
- [x] 二级标题，黑体+Times New Roman，小四号，加粗
- [x] 正文，宋体+Times New Roman，小四号，多倍行距1.2，首行缩进2字符，两端对齐等
- [x] 题注仿宋+Times New Roman，小五号

我的补充(主要是对照docx格式补充的)
- [x] 二级标题的缩进
- [x] 代码的缩进
- [x] 标题行间距相关情况
- [x] 长公式与右侧编号的间距

Fix:
- [x] 在插入图片/表格时出现缩进重置的问题

块级公式默认使用 11pt 数学字号，为右侧公式编号预留空间；如果单行公式仍然过长，
请使用 `&` 对齐点分行，避免公式正文与编号重叠。

## 封面支持个人报告 / 小组报告

0.3.0 起封面由 `mode` 决定字段布局，默认 `"individual"`（即上游 0.1.1 的原版语义：
专业班级 / 姓名 / 学号）。**空字段整行跳过，且不做任何借用回退**——`class` 不会顶替
`course`，`student-id` 也不会顶替 `group`。字段写错的表现是「少一行」，而不是把学号
静默印到「小组」那一栏。

个人报告（默认，可省略 `mode`）：
```typst
#import "@preview/simple-zjut-report:0.3.0": experiment-report

#show: doc => experiment-report(
  title: "《计算物理》课程作业 2",
  semester: "2026-2027学年第一学期",
  course: "计算物理",
  class: "应用物理基地班2401",
  name: "张三",
  student-id: "2021123456",
  date: "2026年10月25日",
  doc
)
```
封面依次为：课　　程 / 专业班级 / 姓　　名 / 学　　号 / 报告日期。

小组报告：
```typst
#show: doc => experiment-report(
  mode: "group",
  title: "任务1 第一个稳定光学谐振腔",
  semester: "2026-2027学年第一学期",
  course: "激光原理与技术",
  name: "张三 李四 王五",
  group: "5",
  date: "2026年10月19日",
  doc
)
```
封面依次为：课　　程 / 专业班级 / 成　　员 / 小　　组 / 报告日期（`class` 留空就不印）。
`title / semester / class / name / student-id / date` 六个参数仍是位置参数，老的位置写法照样编译。

使用样例：
```typst
#import "@preview/simple-zjut-report:0.3.0": experiment-report

#show: doc => experiment-report(
  title: "《信号处理实验》实验报告",
  semester: "2024-2025学年第二学期",
  class: "2023211113",
  name: "张三",
  student-id: "2021123456",
  date: "2024年4月14日",
  doc
)
...(表示正文内容)
```

祝你实验顺利啦～✨

>（PS：如果遇到排版错误，欢迎来issue区和我分享）
