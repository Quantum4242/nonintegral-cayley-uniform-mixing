# PC-91354: redacted AI research trajectory

**Quantum4242 | Independent research | Prepared 30 December 2026**

This supplement responds to the [revision request](https://github.com/OpenRSI-Foundation/physics-commons/issues/14391#issuecomment-8213733890) for contemporaneous AI-session evidence. The submitted result concerns exact operator return at a multiple of an instantaneous uniform-mixing time. The mathematical submission, documentation and machine-checked proof remain at the [pinned public version](https://github.com/Quantum4242/nonintegral-cayley-uniform-mixing/tree/0469f87c9f67e0ddb5342252c0ba88c8794ad275).

## 1. Coverage and limitations

- **Session A (ChatGPT Dot):** one selected earlier research-direction excerpt from 26 December and original user-visible messages, 29 December 2026, 17:17–18:31 UTC (original discovery), and subsequent handoff and verification messages through 23:53 UTC. Original Chinese is retained; the English lines are explanatory summaries added for this supplement, not contemporaneous messages.
- **Session B (ChatGPT Work):** original user prompt at 23:19:00 UTC. The saved conversation record returns the prompt but an empty assistant message at 23:27:45 UTC; the full activity/search transcript could not be exported via the available conversation reader. Three contemporaneous screenshots, sent by the researcher at 23:29:17.785 UTC, preserve visible assistant progress text and activity labels. They are reproduced below in cropped form; no missing conversations or searches have been invented.
- **Supporting archives:** selected extracts from the two original timestamped mathematical notes, the initial exact-check output, and historical commit identifiers. These corroborate the transcript but are not represented as session exports. The repository containing the historical development files remains private; short identifiers are reference markers only.
- **Redactions:** bracketed Chinese notices mark omitted private repository URLs, private branch names, personal forms of address, subscription/account details and unrelated project updates. Whole unrelated messages are excluded. Screenshots retain only the relevant activity panel and the local clock. No raw private chat links, identity information, or other private research artifacts are included. This is a partial, selectively redacted record, not a complete native transcript export.

All timestamps in the transcript and commit table are UTC. The original device clock was UTC+08:00 (30 December 07:28/07:29). The screenshots' date and time are shown separately as unmodified cropped pixels; individual activity events within each screenshot do not expose their own exact timestamps.

### Technical development in brief (editorial summary)

The initial attempts sought obstructions to uniform mixing: constant rational-orbit density, three-value linear-functional restrictions, and a code/matroid density condition. A construction was then found in the opposite direction. A scalar-weighted permutation Fourier exponent is represented as a sum of *distinct* projective-line indicators by replacing coefficients using planes through each line. Greedy selection avoids repetitions. Because the inner Fourier sum selects a unique frequency in the second block, an added vertical antipodal pair changes an eigenphase but not the uniform probabilities.

The later Work session replaced this greedy selection by explicit cyclic lines with successor s(i)=i+1 mod n. Injectivity follows from the first-coordinate support and entries; then the second-coordinate entries recover the remaining parameters. The same modular weight identity gives the Fourier cancellation. This is a different graph with the same order, valency and mixing time. In the original p=5 example the witness eigenvalue had integer offset 0; the final cyclic example has offset 150, as stated in the public submission. The screenshots and the two archival notes distinguish these stages.

The Fourier mechanism is classical Maiorana–McFarland; see [Çeşmelioğlu, Meidl and Pott (2013)](https://doi.org/10.1016/j.ffa.2013.06.001). The specific simple-graph realization is the construction under review. The eventual result is an infinite family, not proof by finite example enumeration. Neither the evidence package nor formal replay constitutes independent journal peer review.

## 2. Original chat excerpts

The following original message excerpts are rendered in chronological order. The bracketed notices are redactions made for this supplement. The English summaries are newly added and are not transcript quotations.

### 2026-12-26 14:49:43.152035 UTC · Researcher

**Prior research direction.** The researcher directs the wider program toward transferring methods between specific examples and general results, and applying established results. The following is a selected original excerpt from that earlier conversation, not a reconstruction of the later problem-selection prompt.

> [略] 你能否从特殊到一般找找具体灵感，或者我们从一般到特殊看看是否可以推出或应用在已有成果，等等启发一下 [略]

### 2026-12-29 17:17:18.842627 UTC · Dot assistant

**Literature search and target.** The assistant locates Godsil–Zhan Q3 and notes that the authors suggest q=5; Cao–Luo's recent cyclic-group work does not cover the high-dimensional elementary abelian case. The recommended plan starts at F₅ and generalizes.

> 我对照了原始论文。[略]
>
> 它问的是：在任意维数的 \((\mathbb Z/q\mathbb Z)^d\) 上，如果一个 Cayley 图能够瞬时均匀混合，那么它的邻接矩阵特征值是否必定全为整数？作者还特意指出 q=5 是寻找反例的重要方向。[原始问题](https://arxiv.org/html/1504.00721v3#S12)
>
> [略]
>
> 尤其值得注意：12 月 23 日 Cao 和 Luo 的[最新预印本](<https://arxiv.org/abs/2612.38598?utm_source=chatgpt.com>)已经报告解决所有循环图的整数谱问题，但尚不覆盖一般高维阿贝尔 Cayley 图。我也没有查到上述 2017 年一般问题已经被完整解决的报告。
>
> **我的建议是先攻克 Godsil–Zhan 问题 3，从五元向量空间切入，再推广到一般 q 和 d。** [略]

### 2026-12-29 17:47:49.326236 UTC · Researcher

**Human direction.** The researcher asks to continue the research.

> 那你就继续科研

### 2026-12-29 17:47:54.674536 UTC · Dot assistant

**Research start.** The assistant starts with the five-element vector space.

> 好，[无关项目已删除]，我转向 Godsil–Zhan 的整数谱问题，先从五元向量空间攻坚。

### 2026-12-29 17:53:32.214979 UTC · Dot assistant

**Initial obstruction route.** The assistant reports a candidate constant-rational-orbit-density obstruction and a low-dimensional F₅² case reduction; it expressly does not yet settle the general question.

> 这轮有一个很值得继续的突破。
>
> 我找到了一个新的候选解析定理：如果阿贝尔 Cayley 图在每个非零有理轨道上选取连接边的密度相同，那么规模≥5时就不存在瞬时均匀混合。它一次覆盖任意维数、任意奇素数域上具有这种结构的无限图族。
>
> 进一步，用同一方法将五元二维空间的25顶点 Cayley 图压缩成28种直线数量参数，24种由两套独立精确多项式计算排除，余下4种通过结构定理排除。因此得到了 **F₅² 全体普通 Cayley 图无瞬时均匀混合**的候选证明。
>
> [私库证明与验证代码：私库链接已删除；提交 ccb76ba]
>
> 这是 Godsil–Zhan 2017年第12节问题3的实质性部分进展。还没有证明任意维数的完整猜想，也尚未 Lean 认证。我会优先寻找可将这个障碍推广到任意连接密度的方法。

### 2026-12-29 18:04:13.243813 UTC · Dot assistant

**Structural obstruction.** A three-level linear-functional restriction is investigated using Newton polytopes and Minkowski indecomposability.

> 而且刚刚又推进了一步：我把新的五元空间障碍推广到了**任意奇素数 p≥5、任意维数 d** 的一大类 Cayley 图。
>
> 只要连接集合被某个非零线性函数映射到三个取值（0、±a），就不能发生瞬时均匀混合。证明把相位多项式的 Newton 多面体变成不同方向的交叉多面体，再利用 Minkowski 不可分解性产生矛盾。整个无限族不需要枚举。
>
> 上一轮的二次公因子消元核心也已完成83行 Lean 形式化，3个声明全部通过内核重放，仅含标准公理。新的多面体定理仍是解析证明。
>
> [本轮研究归档：私库链接已删除；提交 25fc51c]
>
> [略]

### 2026-12-29 18:08:20.260969 UTC · Researcher

**Human direction.** Continue.

> 继续

### 2026-12-29 18:13:04.925276 UTC · Dot assistant

**Coding-theory approach.** A necessary two-basis packing/density condition is reported for F₅ Cayley graphs.

> 这轮找到了一个很实用的跨领域联系：把 Cayley 图的连接向量变成线性码，用 Shannon 容量和拟阵基打包理论排除瞬时混合。特别是对任意维数 d 的五元 Cayley 图，**如果能够瞬时均匀混合，连接向量必须包含两组互不重叠的基，顶点度至少为 4d。** 不满足条件的整个无限图族可以直接排除，甚至不需要生成 5^d 阶哈密顿量。解析证明已[归档：私库链接已删除；提交 f9f1aac]，正在核验其中有限域核心的 Lean 证明。

### 2026-12-29 18:14:23.592251 UTC · Dot assistant

**Finite-field lemma and remaining obstacle.** Chevalley–Warning is reused; the dense case remains open at this stage.

> 有限域核心也完成了：直接复用 Mathlib 的 Chevalley–Warning 定理，64 行 Lean 就证明了任意维数的三值码字存在性，编译、官方 LeanChecker、公理审计全部通过。[源码及证据：私库链接已删除；提交 2fd3e90]
>
> 全体 Cayley 图的整数谱猜想仍未闭合，下一步重点是满足双基打包条件的高密度图。[无关项目状态已删除]

### 2026-12-29 18:16:15.173536 UTC · Researcher

**Human direction.** Continue.

> 继续

### 2026-12-29 18:16:17.747216 UTC · Dot assistant

**Next attempted route.** The assistant proposes attacking dense cases that satisfy the two-basis condition.

> 继续攻双基打包之后剩下的稠密情形，看看能否把整数谱猜想进一步缩减。

### 2026-12-29 18:18:41.190318 UTC · Dot assistant

**Discovery announcement.** The direction reverses: a simple nonintegral Cayley graph is constructed. The first p=5, n=3 instance has 15,625 vertices and valency 602. The reported eigenvalue belongs to the initial greedy graph, not the later cyclic graph.

> [称呼已删除]，这一轮出现了非常大的转折！我反过来构造出一个**非整数谱、却能发生精确全局瞬时均匀混合的简单 Cayley 图**。这正是 Godsil–Zhan 2017 年第 3 个开放问题要求判断的反例。
>
> 第一个实例有 15625 个顶点、602 度，混合时刻为 2π/25，含非整数特征值 (√5−1)/2。精确有限域验证和独立 FFT 验证均通过，最大概率误差约 5.3×10⁻¹⁹。更重要的是，构造的解析证明可推广到任意奇素数 p≥5、任意偶数维数≥6。我先立即归档完整证明，然后严格审查并形式化。

### 2026-12-29 18:20:01.394744 UTC · Dot assistant

**Scope and first archival proof.** The same example also negates the non-root-of-unity question; the initial proof and exact checks are recorded before complete formalization.

> 再确认了一点：同一个反例还直接否定了 Coutinho–Guo 2024 年的 **开放问题 3.1（均匀混合时演化矩阵的特征值是否必为单位根）**。这是两个明确编号的开放问题，不只是某个图族分类。
> [完整解析证明、602 条连接向量和验证代码已经提交私库：私库链接已删除；提交 59af45b]。目前尚未完成全部 Lean 认证，先保留在私库，避免过早发表。

### 2026-12-29 18:21:14.116190 UTC · Researcher

**Human direction.** Continue the work.

> 继续努力

### 2026-12-29 18:25:24.492944 UTC · Dot assistant

**Formal identities.** Four modules are reported: projective-plane replacement, inverse pairing, Fourier selection, and matrix-exponential flatness.

> 形式化推进得很顺：已经有 4 个通过官方 LeanChecker 的模块，共 304 行，分别证明有限域平面替换、逆元配对恒等式、Fourier 精确选频，以及真实 0/1 邻接矩阵的矩阵指数平坦性。[已认证源码：私库链接已删除；提交 86356b9]
> [略] 剩下的重点是把实际连接集合的构造和谱相位归约接上，最终得到完整的反例定理。

### 2026-12-29 18:31:53.965545 UTC · Dot assistant

**Graph and spectral bridge.** The actual Cayley adjacency spectral formula, clock phase reduction and non-root-of-unity eigenphase criterion are connected.

> 又接通了三个关键环节：真实 Cayley 图的谱公式、时钟 (2π/25) 下的精确相位归约、以及非单位根的特征值判据。现在连实际邻接矩阵和实际演化矩阵的特征向量桥接也通过了 LeanChecker，共 8 个认证模块。[最新归档：私库链接已删除；提交 3238546]
> 最终 602 条连接的具体证书正在编译；不再增加新研究目标，先闭合这两个反例。

### 2026-12-29 23:01:38.659688 UTC · Researcher

**Request for a handoff prompt.** The researcher asks for a prompt for the next Work session.

> 给个提示词

### 2026-12-29 23:01:48.020169 UTC · Dot assistant

**Work handoff prompt.** The assistant supplies a prompt focusing on end-to-end formalization, statement matching and originality review.

> 接手私库 [私库地址已删除] 的 [私有分支名已删除] 分支，读取最新归档。优先完成非整数谱 Cayley 图瞬时均匀混合反例的端到端 Lean 认证，独立核查其是否严格解决 Godsil–Zhan Q3 与 Coutinho–Guo OP3.1，并完成原创性审查。[略]允许改变路线，充分复用已有数学和形式化资产，避免重复研究与枚举堆砌。有实质进展立即提交私库，不修改已公开成果。

### 2026-12-29 23:19:00.088366 UTC · Researcher (ChatGPT Work)

**Original Work session prompt.** The actual Work-session user prompt is preserved, but the saved conversation reader returned no assistant text.

> 接手私库 [私库地址已删除] 的 [私有分支名已删除] 分支，读取最新归档。优先完成非整数谱 Cayley 图瞬时均匀混合反例的端到端 Lean 认证，独立核查其是否严格解决 Godsil–Zhan Q3 与 Coutinho–Guo OP3.1，并完成原创性审查。[略]允许改变路线，充分复用已有数学和形式化资产，避免重复研究与枚举堆砌。有实质进展立即提交私库，不修改已公开成果。

### 2026-12-29 23:28:17.497253 UTC · Dot assistant

**Contemporaneous cyclic-construction report.** The assistant reports that the 6.3 Work session replaced greedy line selection by an explicit cyclic construction; five commits were inspected and final integrated certification was still pending.

> 6.3 这轮推进得非常好。刚核对了新增 5 次提交。
>
> 它把我凌晨的贪心选线构造改成了显式循环构造，不需要枚举，直接覆盖所有素数 p≥5、维数 2n≥6 的 Cayley 图。
>
> - 已提交一般混合定理、非整数特征值及无限阶演化特征相位的 Lean 证明源码。
> - 已接通 Mathlib 的实际简单图、邻接矩阵和连通性。
> - 剩下最终总定理整合、完整编译与内核审计记录。我暂时不把这四个新模块算作已独立认证。
>
> 如果通过，就不只是解决五元特例，而是以一个无限图族同时否定两项正式开放问题。
>
> [最新提交 44522f9：私库链接已删除；提交 44522f9]
>
> [无关项目状态已删除]

### 2026-12-29 23:29:46.561349 UTC · Dot assistant

**Evidence from screenshots and handoff.** The assistant reports seeing the screenshots, notes verification of the general mixing theorem, highlights the Cao withdrawal and identifies the remaining final theorem.

> [账户及额度信息已删除]
>
> 截图还确认它已实际编译并重放了整个无限图族的混合定理。最后的 CayleyAnswer 总定理尚未提交。
>
> 我也核实了 [Cao 的原预印本](https://arxiv.org/abs/1911.07495)，确实于 2026 年 6 月 19 日撤回。这一点论文里需要准确交代，不能误称撤稿直接证明我们的原创性。
>
> 接下来从 44522f9 接手即可，不用重做前面的证明，[账户信息已删除]。

### 2026-12-29 23:33:46.890631 UTC · Dot assistant

**End-to-end theorem.** The assistant reports completing the final theorem and the standard-axiom audit.

> 好消息！Cayley 反例的最终总定理已经通过 Lean 编译和官方 LeanChecker，公理审计只有三项标准公理。现在认证的是所有 p≥5 的素数、n≥3 的无限图族，不是单个有限证书。
>
> [已提交完整定理与日志：私库链接已删除；提交 e76b4ca]
>
> [无关项目状态已删除]

### 2026-12-29 23:37:12.701346 UTC · Dot assistant

**Independent clean replay.** The assistant reports 14/14 modules and clarifies the scope of the three problems.

> **Cayley 这条线已经完整闭环。** 14/14 模块在空目录重新编译并通过官方内核重放，主定理没有新增公理，且完全不依赖有限图枚举。
>
> 严格对应三个问题：Mullin 2013 猜想 9.1.1、Godsil–Zhan 2017 问题 3、Coutinho–Guo 2024 开放问题 3.1。注意 Mullin 9.1.2 是关于混合时间的另一条猜想，本文没有解决它。
>
> 《具有瞬时均匀混合的非整数谱 Cayley 图》中英论文初稿已编译和排版核查，全部归档私库。
>
> [中文论文：私库链接已删除；提交 825c214] · [英文论文：私库链接已删除；提交 825c214] · [完整复验日志：私库链接已删除；提交 825c214]
>
> [无关项目状态已删除]

### 2026-12-29 23:46:17.714372 UTC · Dot assistant

**Final manuscript and graph parameters.** The assistant reports the updated 15-module replay, literature check and verified graph order/valency.

> 第二版已完成，比初稿扎实不少。中英论文各 4 页，保留原题准确的标题。
>
> - 重新核对三项开放问题原文，补引 12 月 23 日的循环 Cayley 图研究，明确其与我们的区别。
> - 新增图构造和 Fourier 选择机制示意图，以及原题与结论对照表。
> - 阐明物理意义：位置概率可以完全均匀，但相干演化仍然具有无限阶谱相位。
> - 连实际顶点数与度数也补充了 Lean 认证，现为 **15/15 模块全新编译及官方重放通过**。
>
> 本轮查新暂未发现相同成果，[略] 不过仍不等同于外部同行评审。
>
> [中文论文第二版：私库链接已删除；提交 1c3d51d] · [英文论文第二版：私库链接已删除；提交 1c3d51d] · [完整审查记录：私库链接已删除；提交 1c3d51d]
>
> 目前仍保存在私库，[无关项目状态已删除]。

### 2026-12-29 23:53:26.010307 UTC · Dot assistant

**Matching PC-91354.** The assistant compares the graph and time-return assumptions with the newly identified platform problem.

> 就是这题，完全一致。它要求普通无权无向图、零在位能、同一个时刻全局混合，随后询问是否必有正整数倍精确回归。我们的 15625 顶点、602 度 Cayley 图逐项满足前提，且无理特征值严格排除任何这样的正整数倍。题面指数用负号也没影响，取复共轭即可。
>
> 这不是相关特例，而是对原题的完整反例。

## 3. Retained Work session screenshots

These are the three screenshots retained from the original user-visible Work conversation. The researcher sent all three at **2026-12-29 23:29:17.785 UTC**. The panel includes reports about the cyclic line injectivity and weight identities, graph properties, literature checks, and visible activity labels, including an explicit 14-website search indicator. The screenshots are not a precise transcript of the search queries or a complete recording of the 23:21 construction step. The Work session’s earliest assistant progress text describing the choice of cyclic packing is not available from the conversation reader.

The images have been cropped to remove navigation, account/subscription information and unrelated chat titles. Each clock image is a separate crop of the same screenshot. The original-capture SHA-256 values are supplied as provenance markers, not as claims that the redacted crops are identical to full originals.

### Screenshot 1

Cyclic line injectivity and modular weight certification (8894057); further graph and literature work.

![](work-screen-1-clock.png){width=42%}

![](work-screen-1.png){width=100%}

Original crop coordinates: (695, 145, 1900, 982); clock crop: (36, 8, 330, 45). Original image SHA-256: `47bd6c4d8942327239a2e4c377b656ba9bdca10821e31e92b5f0fbdf0f2607b8`.

### Screenshot 2

Graph symmetry, looplessness, degree and global mixing (55e4a57), and the Cao-withdrawal literature check.

![](work-screen-2-clock.png){width=42%}

![](work-screen-2.png){width=100%}

Original crop coordinates: (695, 165, 1900, 982); clock crop: (36, 8, 330, 45). Original image SHA-256: `096e468d6023a15099e316f2aa975a4d74d6c126fcae6c7c5bc65635f284615e`.

### Screenshot 3

Subsequent graph readout, matrix-exponential API checks, CayleyAnswer build and visible 14-website search indicator.

![](work-screen-3-clock.png){width=42%}

![](work-screen-3.png){width=100%}

Original crop coordinates: (695, 145, 1900, 982); clock crop: (36, 8, 330, 45). Original image SHA-256: `d603010a687c6593c1dd5977b3147cd74486313afd1ba3e8dbef371dec3ed7d8`.

## 4. Mathematical archive extracts (supplementary, not session transcript)

These are original document passages at the indicated historical commit times. Their function is to supply the actual proof transition whose full live Work-session text is inaccessible. They do not replace the session evidence above.

### 4.1 First construction: projective-plane replacement

**2026-12-29 18:19:51 UTC; 59af45b, THEOREM.md, section 2.** Verbatim extract from the original mathematical note.

Fix a projective line L and any 2-dimensional subspace P containing it. In F_p,
    sum_{K <= P, dim K=1, K != L} b_K(j) = -b_L(j).
In fact, if j is zero on P then all indicators vanish; otherwise its kernel in P is one projective line and exactly p of the p+1 projective lines have indicator one. Thus the sum over the entire P vanishes modulo p. Equivalently the p other lines are spanned by w+t v, t in F_p, for w independent of v. If j(v)=0, their indicators are all equal; if j(v)!=0, exactly p-1 are nonzero.

Replace each coefficient a in the target expression with p-a such planes through L_{i,a}, using only their p other lines. Reserve all n(p-1) target lines, and also reserve the line L_* spanned by e_{n+1}. Choose the planes greedily, so every new set of p lines avoids all reserved and previously used lines. Such choices always exist: the number of planes through a fixed line is (p^{2n-1}-1)/(p-1), since they are lines of the quotient by L. Every forbidden projective line other than L forbids at most one such plane, namely its span with L. The total number of forbidden lines never exceeds
    n(p-1)+1 + p * n p(p-1)/2
      = n(p-1)(1+p^2/2)+1.
This is less than p^{2n-2} for p>=5,n>=3: at n=3 use 3(p-1)(1+p^2/2)+1 < (3/2)p^3+3p+1 < p^4; as n increases the left quantity grows by a factor less than (n+1)/n, while the right grows by p^2. Hence there is always an available plane. All chosen lines are distinct and none is L_*. The number of resulting lines is m=p * n p(p-1)/2. Their mod-p indicator sum is precisely F, because replacing a by p-a copies of -b_L gives a b_L.

Let S_0 be the union of the nonzero vectors of these m lines. It is a set, not a multiset; S_0=-S_0 and 0 is excluded. Let S = S_0 union {w,-w}, w=e_{n+1}. The reserved line ensures these are two new connections. All edges are unweighted, and the Cayley graph has no loops or multiple edges, with adjacency spectrum
    Lambda(x,y)= (p-1)m-p W(x,y)+2 cos(2 pi y_1/p).
This is the exact adjacency spectrum, not an abstract Hamiltonian with freely chosen eigenvalues.

**Same archive, section 3.** Verbatim extract: why the added irrational phase does not disturb the probabilities.

Put zeta=exp(2 pi i/p), t=2 pi/p^2, and gamma=exp(i t (p-1)m). At the proposed time the eigenphases are
    exp(i t Lambda(x,y))
       = gamma zeta^{-x dot inv(y)} g(y),
    g(y)=exp(i t 2 cos(2 pi y_1/p)).
Each g has modulus one. For a vertex displacement (a,b) in V, Fourier inversion gives the propagator entry
    U_{0,(a,b)}(t)
      = gamma/p^{2n} sum_y zeta^{b dot y} g(y)
                            sum_x zeta^{x dot (a-inv(y))}.
The inner sum is p^n if a=inv(y) and zero otherwise, by elementary character orthogonality. Exactly one y survives, y=inv(a), so
    U_{0,(a,b)}(t)
      = gamma p^{-n} zeta^{b dot inv(a)} g(inv(a)).
(The alternate Fourier convention changes the displacement signs only.) Every modulus squared is p^{-2n}=1/|V|, independently of a and b. The Cayley structure implies every row has the same distribution translated to its start. Thus exact instantaneous globally uniform mixing holds. This also implies connectivity: a disconnected graph's propagator has zeros between components.

In fact the argument works with **any** unit-modulus multiplier g(y). Thus adding a translation-invariant real symmetric Hamiltonian acting on the second coordinate block does not change the flatness at t once the first block's Fourier cancellations select a unique y. This explains why irrational phases are allowed: the probability never compares different surviving y phases at a fixed output. It is the complex-phase extension of Maiorana--McFarland's elementary Fourier calculation, rather than a new cryptographic bent construction.

**Same archive, nonintegral.log.** Original check output for the first graph, not the final cyclic graph.

```text
p=5 n=3 N=15625 lines=150 degree=600 exact weight identity PASS; all Fourier histogram identities PASS
witness spectrum: 0 + (sqrt(5)-1)/2
FFT direct edge kernel: max probability error 5.285e-19
Exact grouping certificate: unique surviving y for each a; Fourier sum = p^n times unimodular phase. PASS
```

### 4.2 Replacement by an explicit cyclic construction

**2026-12-29 23:21:44 UTC; 4276aec, EXPLICIT.md.** Verbatim extract from the first cyclic construction note.

Private working note, 2026-12-30. Analytic proof. This replaces the greedy packing in THEOREM.md for certification. It constructs a different graph with the same order, valency and mixing time. No lookup table or search is needed.

Let $p\ge5$ be prime, $n\ge3$, $X=Y=\mathbb F_p^n$, and $s(i)=i+1\bmod n$. Write $e_i$ for coordinate vectors. For $a,t\in\mathbb F_p$, let $0\le r<[-a]_p$ with least nonnegative residues. Use the full punctured lines spanned by

$$v_{i,a,r,t}=(e_{s(i)}+t e_i,\quad a e_{s(i)}+(r+ta)e_i).$$

The first component of a nonzero multiple $c v$ never vanishes. Its support is a singleton giving $s(i)$, or an edge $\{i,s(i)\}$ with unique orientation since $s$ is a permutation without fixed points or two-cycles. Its two entries give $c,t$. The second component now gives $a,r$, and the interval for $r$ injects into the field. Thus every connection appears exactly once, and the entire vertical block $\{0\}\times Y$ is available for extra edges.

For a frequency $(x,y)$ the dot product is $x_{s(i)}+a y_{s(i)}+r y_i+t(x_i+a y_i)$. Summing its nonzero indicator over $t$ gives $-[x_i+a y_i\ne0]$ modulo $p$. The $r$ copies turn the minus sign into coefficient $a$. Summing over $a,i$ gives $\sum_i x_i y_i^{-1}$ by the inverse-pairing identity, with $0^{-1}=0$. This proves the exact hypothesis of BentPhase.actual_flat after adding $\pm(0,e_0)$. There are $np^2(p-1)/2$ lines. Connectivity also follows directly, as the differences between the $t=1$ and $t=0$ generators give $(e_i,a e_i)$ for every nonzero $a$. Taking two different slopes generates both coordinate vectors.

In fact any simple undirected vertical Cayley connection set works. Its eigenvalue depends only on $y$, and its exponential is unimodular. The same calculation works at every $2\pi k/p^2$ for $p\nmid k$ by replacing inversion by $k$ times inversion. These extensions are analytic unless otherwise recorded. The single pair gives an irrational eigenvalue at $y=e_0$, an integer plus $2\cos(2\pi/p)$. Do not transfer the numerical eigenvalue of the older JSON graph without recomputing its integer offset.

## 5. Corroborating archival timestamps

These are supporting Git records, not a replacement for Sections 2–3. The historical records are private; the final proof and replay are public.

| UTC (29 Dec 2026) | Commit | Recorded change |
|---|---|---|
| 17:53:21 | `ccb76ba` | Derive constant rational spectrum obstruction and F5 plane classification |
| 18:04:03 | `25fc51c` | Prove cross-polytope obstruction for three-layer Cayley families; verify quadratic core |
| 18:12:41 | `f9f1aac` | Derive quotient code density and matroid packing obstructions for prime-field Cayley mixing |
| 18:13:57 | `2fd3e90` | Verify ternary-code kernel lemma via existing Chevalley-Warning theorem |
| 18:19:51 | `59af45b` | Construct nonintegral simple Cayley graphs with exact instantaneous uniform mixing |
| 18:25:04 | `86356b9` | Certify projective line identities and exact Cayley propagator Fourier bridge |
| 18:27:50 | `276883e` | Certify actual Cayley spectrum and clock phase reduction |
| 18:29:16 | `48953e2` | Verify irrational eigenvalue and non-root-of-unity clock obstruction |
| 18:31:43 | `3238546` | Certify adjacency and physical exponential eigenvectors |
| 23:21:44 | `4276aec` | Replace greedy line packing by an explicit cyclic construction and check Q3 / OP 3.1 |
| 23:23:40 | `8894057` | Prove the cyclic line packing is injective and has the inverse weight in every prime dimension block n ≥ 3 |
| 23:24:44 | `55e4a57` | Certify zero-free symmetric Cayley sets, exact degrees and flat adjacency exponentials for all odd primes |
| 23:26:14 | `9bb0085` | Prove irrationality and exhibit physical eigenvectors of infinite phase order for every prime p ≥ 5 |
| 23:26:43 | `44522f9` | Connect exact uniform probabilities to Mathlib addCayley and prove graph connectivity from evolution |
| 23:33:39 | `e76b4ca` | Close both Cayley open problems with one end-to-end Lean theorem; replay all new modules |
| 23:36:48 | `825c214` | Archive 14-module clean replay and bilingual Cayley counterexample manuscript |
| 23:45:50 | `1c3d51d` | Refine bilingual manuscript, audit prior art and original problem scopes, verify graph order and valency |

Only the relevant Cayley construction and verification path is included here.

Public proof and replay: [repository](https://github.com/Quantum4242/nonintegral-cayley-uniform-mixing/tree/0469f87c9f67e0ddb5342252c0ba88c8794ad275), [English paper](https://github.com/Quantum4242/nonintegral-cayley-uniform-mixing/blob/0469f87c9f67e0ddb5342252c0ba88c8794ad275/paper/cayley-en.pdf), [attribution](https://github.com/Quantum4242/nonintegral-cayley-uniform-mixing/blob/0469f87c9f67e0ddb5342252c0ba88c8794ad275/REFERENCES.md), [verification](https://github.com/Quantum4242/nonintegral-cayley-uniform-mixing/actions/runs/52643243255).
