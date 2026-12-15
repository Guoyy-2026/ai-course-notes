# 第 4 课：Skills 实战——土壤与树体养分分析

> **授课日期：** 2026 年 12 月 14 日
>
> **案例来源：** [Guoyy-2026/digitalskill](https://github.com/Guoyy-2026/digitalskill)

## 课程目标

1. 把第 3 课学到的 Skill 机制用于一个真实科研工作流。
2. 理解土壤与树体/叶片养分数据中的组成数据问题。
3. 掌握稳健中心对数比 `rclr`、稳健 Aitchison 距离、PCA/RDA、PERMANOVA、`betadisper`、`envfit` 和变异分解的用途与边界。
4. 学会写“只陈述证据能够支持的结论”的可重复分析报告。

## 1. 案例任务

本次实践围绕云南怒江流域芒果园的土壤与树体养分研究，先整理方法学，再把流程封装成可复用 Codex 技能：

```text
项目数据 → 数据审计 → 组成转换 → 多元统计
→ 可视化与证据表 → 受限结论 → 可复现报告
```

目标技能名称为 `soil-tree-nutrient-analysis`，源码入口为 [SKILL.md](https://github.com/Guoyy-2026/digitalskill/blob/main/SKILL.md)。

由于当时没有真实芒果检测数据，演示使用 [R](https://www.r-project.org/) 包 [vegan](https://vegandevs.github.io/vegan/) 自带的 `dune` 与 `dune.env`：

- `dune`：20 个样地、30 个物种的覆盖度矩阵。
- `dune.env`：A1 土层厚度、Moisture、Management、Use、Manure。

`dune` 在本案例中只作为组成响应矩阵的结构替代物，**不是土壤或树体养分数据**。

## 2. Skill 怎样封装分析流程

[完整工作流说明](https://github.com/Guoyy-2026/digitalskill/blob/main/references/workflow.md)把任务拆成固定步骤：

1. 检查样本 ID、单位、分组、重复测量和解释变量。
2. 审计缺失值、零值、负值、常量列和样本自由度。
3. 对含零值的非负组成数据执行 `rclr` 转换。
4. 使用稳健 Aitchison 距离表示样本间组成差异。
5. 运行 PCA、约束 RDA 和环境变量拟合。
6. 运行 PERMANOVA，并用 `betadisper` 检查组内离散度。
7. 对环境变量 p 值执行 Benjamini–Hochberg 多重校正。
8. 用 `varpart` 分解不同解释块的调整解释比例。
9. 自动输出审计表、结果表、图、RDS 对象、报告和 `sessionInfo()`。

这就是第 3 课所说的 Skill：Agent 不靠临场猜测步骤，而是加载一套经过审验的专业流程；实际执行时仍会调用 R、文件系统等工具。

## 3. 组成数据为什么要转换

树体或叶片养分浓度通常受到总量闭合约束：某个元素比例升高，可能使其他元素比例相对下降。直接对原始浓度做相关或普通 PCA，可能产生虚假相关。

本案例采用官方函数：

```r
data(dune)

dune_rclr <- vegan::decostand(
  dune,
  method = "rclr",
  impute = TRUE
)

dune_dist <- vegan::vegdist(
  dune,
  method = "robust.aitchison"
)
```

两个核心概念：

| 名称 | 作用 |
| --- | --- |
| `rclr` | 稳健中心对数比转换，允许非负数据含零值，并避免为每个零值随意加伪计数 |
| `robust.aitchison` | 处理非负且含零数据的组成距离；与对 `rclr` 数据计算欧氏距离等价 |

注意：pH、CEC、质地、海拔、坡度、树龄和管理方式不是树体养分组成的内部成分，应放在独立的解释变量块中。

## 4. 完整统计流程

### 4.1 数据审计与探索

至少记录：

- 完整样本数与剔除样本数。
- 缺失、零值、负值、重复和异常值。
- 各变量单位与检测方法。
- 响应矩阵、土壤解释块和协变量块的列划分。
- 随机种子、置换次数、软件和包版本。

演示数据在转换前包含 20 个样本、30 列、600 个单元，其中 403 个零值，占 67.17%。

### 4.2 PCA 与约束排序

- 对 `rclr` 数据做无约束 `rda()`，相当于主成分分析。
- 以土壤和协变量作为解释矩阵时，可用 `rda()` 或 `cca()` 做约束排序。
- 报告解释率、约束整体检验和各解释项检验。
- 必须检查解释项数量与样本量、残差自由度是否匹配。

### 4.3 PERMANOVA 与离散度

`adonis2()` 用来检验分组或解释项与样本间多元距离的关系；`betadisper()` 与 `permutest()` 用来检查各组内部离散度是否不同。

PERMANOVA 显著可能来自：

1. 各组中心位置不同；
2. 各组内部离散度不同；
3. 两者同时存在。

因此禁止只报告 `adonis2()` 而不检查 `betadisper()`。存在重复采样或样地嵌套时，还应考虑 `strata` 限制置换。

### 4.4 环境拟合与多重校正

`envfit()` 给出排序空间中环境变量与响应组成的最优线性方向。拟合多个变量时，应报告经 Benjamini–Hochberg 校正的 p 值。它仍是排序空间中的关联摘要，不是独立效应或因果效应。

### 4.5 变异分解

`varpart()` 把解释比例分为：

```text
唯一解释 A + 唯一解释 B + 共享解释 + 残差
```

应报告调整 R²。调整后的唯一解释可能为负值，表示模型复杂度惩罚后没有可辨识的独立增量贡献，不能为了“好看”改写成正值。

## 5. 演示结果怎样正确解读

本次官方示例的演示结果为：

| 分析 | 演示结果 | 当前证据能说明什么 |
| --- | --- | --- |
| PCA | PC1 55.43%，PC2 26.63%，累计 82.06% | 前两轴概括了大部分组成变异 |
| 约束 RDA | 调整 R² = 0.3800，F = 2.1645，p = 0.0350 | 约束变量整体与响应组成相关 |
| Moisture 边际项 | F = 2.9410，p = 0.0230 | 控制模型中的其他项后仍有边际关联证据 |
| Management PERMANOVA | F = 2.3528，R² = 0.3061，p = 0.0400 | 分组中心存在差异证据，解释约 30.61% 的距离平方和 |
| 组内离散度 | p = 0.1020 | 没有组内离散度显著不同的证据 |
| A1 调整唯一解释 | -2.54% | 调整模型复杂度后没有可辨识的独立增量贡献 |
| Moisture/Use/Manure 协变量块 | 唯一解释 25.27%，共享解释 15.27% | 该块具有独立与共享的调整解释 |
| `envfit` + BH 校正 | Moisture、A1 的调整 p 均为 0.024 | 二者与 PCA 排序空间相关，但不是因果证明 |

完整数值表、图和方法记录见[12 月 14 日分析报告](https://github.com/Guoyy-2026/digitalskill/blob/main/notes/2026-12-14/analysis/final_report.md)。

## 6. 可重复性与版本边界

本案例做了非常严格的官方示例复现：

- 对照 `vegan` 官方保存输出，30 项确定性指标全部通过，0 项失败。
- 固定随机种子 `20261214` 后，4 次固定种子复跑结果完全一致。
- 置换次数为 999，并记录 R 与包版本。
- 官方复现报告把一处 CCA 非约束特征值差异明确标记为 `VERSION_DIFFERENCE`，没有伪装成完全一致。
- 官方文档输出未记录历史随机种子，因此不能要求历史置换 p 值与新运行逐位相同。

复现资料：[官方复现报告](https://github.com/Guoyy-2026/digitalskill/blob/main/notes/2026-12-14/analysis/official_reproduction/official_reproduction_report.md)。

## 7. 结论边界：哪些话不能说

本次结果**不能**支持以下结论：

- 不能说任何芒果营养元素缺乏、过量或存在某种限制顺序。
- 不能给出施肥量或推荐施肥方案。
- 不能把 Management、Moisture 或 A1 的统计关联写成因果关系。
- 不能把 `dune` 的物种覆盖度结果写成树体养分结论。
- 不能声称 [vegan](https://github.com/vegandevs/vegan) 原生提供 DRIS、CND、临界营养范围或肥料推荐。

原因有三层：

1. 演示数据不是芒果检测数据。
2. 观测数据中的关联不自动等于因果。
3. `vegan` 解决多元统计问题，不等于完成了农学营养诊断模型。

## 8. 本课实践清单与自测

- [ ] 能区分养分组成变量和 pH、海拔、管理等外生协变量。
- [ ] 能解释为什么含零值组成数据使用 `rclr` 与稳健 Aitchison 距离。
- [ ] 能说明为什么 PERMANOVA 后必须检查组内离散度。
- [ ] 能说明 `envfit` 为什么需要多重校正，且不能直接解释为因果。
- [ ] 能正确解释负的调整变异分解比例。
- [ ] 能列出至少三种当前数据无法支持的农学结论。
- [ ] 能通过固定随机种子和版本清单说明分析可重复性。

自测题：

1. `rclr` 与直接对原始浓度做 PCA 有什么差别？
2. Management 的 PERMANOVA 显著、`betadisper` 不显著，说明什么？
3. 为什么 A1 的调整唯一解释为负值时不能直接改成 0%？
4. 为什么 30 项官方指标复现通过仍不能推出芒果施肥建议？
5. Skill 中为什么必须把“不能支持的结论”与允许结论一起写入？

## 9. 官方资源与原始材料

- [digitalskill 仓库](https://github.com/Guoyy-2026/digitalskill)
- [12 月 14 日工作笔记](https://github.com/Guoyy-2026/digitalskill/blob/main/notes/2026-12-14/README.md)
- [技能入口 SKILL.md](https://github.com/Guoyy-2026/digitalskill/blob/main/SKILL.md)
- [完整工作流](https://github.com/Guoyy-2026/digitalskill/blob/main/references/workflow.md)
- [vegan 官方方法映射](https://github.com/Guoyy-2026/digitalskill/blob/main/references/vegan-official-method-map.md)
- [vegan 官方文档](https://vegandevs.github.io/vegan/)
- [vegan 官方源码](https://github.com/vegandevs/vegan)
- [R 官方网站](https://www.r-project.org/)
