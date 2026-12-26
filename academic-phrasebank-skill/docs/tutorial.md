# 把一段 Results 写稳：一次受约束的修改

修改论文时，最容易走错的路是从同义词开始。句子变长了，语气变强了，数字却可能被改动，关联也可能被写成因果。

下面只做一件事：把一段示意 Results 改到“表达顺、证据不越界”。示例中的数字、人名和研究对象都是演示材料。

## 1. 先确定这段话要让读者相信什么

开始前先回答三个问题：

1. 这段属于 Introduction、Methods、Results、Discussion 还是 Conclusion？
2. 读者应该带走一个观察、一个解释，还是一个有条件的推论？
3. 哪些内容绝对不能改变？

对科学手稿，第三个问题通常包括数字、单位、变量、方向、样本量、方法名称、引用和不确定性。先列出这些内容，后面的语言变化才可检查。

## 2. 把句子按功能拆开

示意原文：

> We analyzed 248 households. The intervention group had a higher recycling rate than the control group (β = 0.18, 95% CI 0.07–0.29, p = 0.002). The association remained after adjustment for income and household size. This proves that the intervention caused the increase in recycling, and the effect should apply to all urban households.

逐句看，它实际上包含四个动作：

- 样本和分析对象；
- 组间差异及统计量；
- 调整变量后关联仍然存在；
- 因果判断和普遍推广。

前三个动作属于 Results。最后一个动作超出了这段材料能支持的范围。问题因此不是“哪个词不够地道”，而是证据层级混在了一起。

## 3. 把约束写进提示词

不要只说“帮我润色”。把任务、位置、保护条件和禁止事项一次写清楚：

```text
$academic-phrasebank-skill
Polish this Results paragraph for a concise SCI manuscript.
Preserve 248 households, β = 0.18, 95% CI 0.07–0.29, p = 0.002,
the direction of the association, and the adjustment variables.
Do not add citations, mechanisms, or new results.
Replace unsupported causal or universal claims with wording that matches
an association observed in this sample. Return the revised paragraph and
two short sentences describing the meaning-preservation checks.
```

这里有四种约束：

- **任务**是 Results 段润色，不是重新分析结果。
- **保护内容**列出了样本、统计量、方向和调整变量。
- **禁止新增**把引用、机制和新结果挡在外面。
- **目标修正**明确要求收回因果和普遍化，而不是笼统地“更谨慎”。

## 4. 先看改后版本，再逐项对账

一版合格的结果可以是：

> Among the 248 households, the intervention group had a higher recycling rate than the control group (β = 0.18, 95% CI 0.07–0.29, p = 0.002). This association remained after adjustment for income and household size.

**修改说明**

The revision preserves the group comparison, reported statistics and adjustment variables. It limits the finding to the observed association in this sample because the supplied evidence establishes neither causation nor generalisability to all urban households.

现在对照原文核查：

1. 样本量仍然是 248 个家庭吗？
2. β、置信区间和 p 值的数值、符号和方向是否完全保留？
3. 干预组高于对照组的关系有没有被反转？
4. income 和 household size 是否仍然存在？
5. 是否还把 association 写成 causes、proves 或 will apply？

原文只说调整后关联仍然存在，没有说明这组统计量是否来自调整后的分析，因此不能补上 “remained statistically significant”。如果作者只要求修语法，保留原来的科学判断，在允许附注时指出证据不足。这里作者明确要求收窄结论，所以正文只保留观察，修改理由放在附注里。

## 5. 同一套方法可以用于翻译

中文示意材料：

> 本研究采用随机森林（random forest, RF）评估城市热岛强度。结果显示，夜间地表温度与建筑密度呈正相关（r = 0.62，p < 0.001），但该结果不能证明建筑密度导致热岛增强。由于样本仅覆盖夏季的三个城区，结论能否推广到其他季节和地区仍需进一步验证（见[REF]）。

提示词可以这样写：

```text
$academic-phrasebank-skill
Translate this paragraph into concise academic English.
Preserve random forest (RF), urban heat-island intensity,
nighttime land-surface temperature, building density, r = 0.62,
p < 0.001, the non-causal limitation, the three summer districts,
the uncertainty about generalisation, and [REF].
Do not invent authors, years, or references. Return only the translation,
followed by one short note if an ambiguity must remain visible.
```

可能的译文：

> This study used a random forest (RF) to assess urban heat-island intensity. The results showed a positive correlation between nighttime land-surface temperature and building density (r = 0.62, p < 0.001), but this correlation does not establish that building density causes stronger heat-island effects. Because the sample covered only three districts in summer, whether the findings generalise to other seasons and regions requires further validation (see [REF]).

译文里 used、showed 和 requires 分别承担方法、结果和遗留不确定性的措辞。翻译检查的是信息关系是否保留，不是逐词对应。

## 6. Discussion 先分动作，再修句子

一段 Discussion 可能同时包含结果、解释、局限和应用建议。看这段示例原稿。

> Our model reduced prediction error by 22% (RMSE 4.1 versus 5.3). Therefore, the attention layer captures the true causal structure of the system. This agrees with Lee et al. (2021), although our study used one region and one season [REF]. The model will work in every region and can replace field measurements. We did not test transfer to other seasons or regions, but this limitation is not important because the improvement is large.

这里的 “This” 有歧义。它可能指误差降低，也可能指因果机制。下例假设作者已确认前者。没有这一信息时，应保留歧义或只问清引文指向。

```text
$academic-phrasebank-skill
Restructure this Discussion passage into four moves: observed result,
possible interpretation, limitation, and implication.
Keep 22%, RMSE 4.1 versus 5.3, one region, one season,
Lee et al. (2021), and [REF] unchanged.
Lee et al. (2021) refers to the reduction in prediction error.
Keep [REF] with the one-region, one-season limitation.
Treat the attention layer as a possible explanation, not a demonstrated
causal mechanism. Do not claim universal transfer or replacement of field measurements.
```

重构后的逻辑应当是：

> The model reduced prediction error by 22% (RMSE 4.1 versus 5.3), consistent with the reduction reported by Lee et al. (2021). The attention layer may have contributed to this improvement, but the results do not establish that it captures the system's causal structure. The analysis covered only one region and one season [REF]. Transfer to other regions or seasons remains untested. Further evaluation is needed before the model can be considered as a substitute for field measurements.

改后逐条检查。Lee et al. (2021) 仍与误差降低放在一起，不能用来证明注意力层识别了因果结构。`[REF]` 仍跟随研究覆盖范围，不能挪到替代实地测量的建议后面。

## 7. 处理整篇手稿时，从高层往下走

按这个顺序检查：

1. **诊断结构。** 研究问题、空白、目标、方法、发现和贡献是否连得起来？
2. **重构章节。** Results 是否只报告结果？Discussion 是否承担解释和局限？
3. **修复段落。** 每段只保留一个主动作，并补上证据到结论的桥。
4. **润色句子。** 再处理语法、清晰度、连接和学术语域。
5. **统一全文。** 最后检查术语、缩写、单位、图表引用、时态和谨慎程度。

例如，原稿写的是 “We sampled two regions. Both regions lie on the coast.” 作者只把调查总数更正为三个地区。可改成 “The survey covered three regions. Two were reported to be coastal.” 原稿只提供了两个地区的地理信息，第三个地区是否沿海仍未说明。原稿里另一个“每次试验重复两次”也应原样保留。

如果只想知道问题在哪里，明确要求 diagnose 且暂不改写：

```text
$academic-phrasebank-skill
Diagnose this manuscript section. Identify structural, paragraph,
sentence, and phrase-level problems with their locations.
Do not rewrite the text yet. Preserve all numbers, citations,
placeholders, and uncertainty markers.
```

## 8. 五个常见误区

- **只说“帮我润色”。** 没有章节、目标和保护条件，结果很难验收。
- **把模板当成结论。** X、Smith 和 Jones 是示例，不是你的研究对象或作者。
- **用强词掩盖证据不足。** proves、causes 和 will work in every region 都需要相应设计支持。
- **让语言工具猜文献。** 缺文献就保留 [REF]，再走可核查的检索流程。
- **句子不顺就换词。** 根因可能是段落把结果和讨论混在一起；先提高处理层级。

## 9. 可复制的任务模板

```text
$academic-phrasebank-skill
Task: [draft / translate / revise / polish / restructure / diagnose]
Section: [Introduction / Methods / Results / Discussion / Conclusion]
Audience or journal style: [optional]

Preserve exactly:
- numbers, units, variables, statistical notation
- terminology, abbreviations, named methods
- citations and placeholders such as [REF]
- uncertainty and evidence strength

Do not:
- invent references, results, methods, mechanisms, or statistics
- strengthen association into causation
- generalise beyond the stated sample or design

Return: [revised text / diagnosis / revised text plus concise change note]
Text:
[paste the passage here]
```

## 10. 最后的五个问题

1. 所有数字、符号、方向、单位和样本量是否与原文一致？
2. 结果、解释、机制、建议和推广是否使用了不同强度的措辞？
3. 引用和 [REF] 是否都可追溯？
4. 同一个概念是否始终使用同一个术语和缩写？
5. 这段文字是否仍属于目标章节？

如果有一项答不上来，就把问题交回作者或相应的科学工作流。这个 skill 能让已有证据更清楚、更连贯、更可审查，但不能替代研究判断。

## 离线核对

已有两份 UTF-8 纯文本时，可以在安装后的技能目录运行下列命令。脚本只需要 Python 3.9 或更高版本的标准库，读取本地文本，结果输出到终端。请只比较对应的正文，排除提示词和修改说明。直接粘贴的短文可以逐句核对，无须另存文件。

```bash
python3 scripts/check_preservation.py original.txt revised.txt
```

脚本比较每个标记的出现次数，并给出差异所在行。可识别数字、常用单位和统计表达式、简单作者年份引文、方括号编号、常见 LaTeX 引文、DOI 和 `[REF]`。可重复使用 `--protect RF` 这样的参数指定原文中确实存在的术语，区分大小写。一个输入路径可用 `-` 代表标准输入。

**段落改序时，用相同编号标记同一项主张。** 下列两份示例每行由编号、一个制表符和正文组成。编号可用字母、数字、下划线、点、短横线或冒号，每份文件中各出现一次。

原稿 `original.tsv`

```tsv
comparison	The reduction agrees with Lee et al. (2021).
scope	The analysis covered one region and one season [REF].
```

改稿 `revised.tsv`

```tsv
scope	The analysis covered one region and one season.
comparison	The reduction agrees with Lee et al. (2021) [REF].
```

```bash
python3 scripts/check_preservation.py original.tsv revised.tsv --claims
```

全文中 `[REF]` 仍出现一次。逐条比对会指出 `scope` 少了一处、`comparison` 多了一处。把它移回覆盖范围那句，就可以保留新的句序。编号需要按实际含义配对，脚本不会猜测哪两句在说同一件事。

加 `--json` 可获得结构化输出。退出码 `0` 表示检测到的标记一致，`1` 表示发现差异或缺少可比较的标记，`2` 表示输入有误。已授权的更正也会报告差异，请对照作者要求逐项确认。

脚本不解析英文数词、跨行引文或复杂公式。对上面地区扩大的例子，可以用 `--protect Both` 提醒自己复核 “Both” 的改动。即使退出码为 `0`，也要检查组别、方向、否定、频率和因果强度。例如 “may increase” 变为 “increases” 不会改变数字。
