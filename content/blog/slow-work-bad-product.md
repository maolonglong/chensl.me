---
title: 慢工出烂活
description: 业务没想清楚就先搭宏大平台、追最新技术栈，换再先进的 Agent 也救不了连 60 分都没有的产品。
pubDate: 2026-11-29T20:53:00+08:00
draft: false
creation:
  mode: ai-assisted
---

最近 X 中文圈又吵起一个问题：企业里是不是还在用 LangChain、LangGraph 这种过时的技术栈。类似的流量话题这几年看过太多了，Docker 已死、前端已死、某某框架已死，换个名词隔阵子就能再来一轮。

现在让我新开项目，大概也不会从最基础的 LangChain 或 LangGraph 起步。Deep Agents 可以考虑，但更可能直接看 OpenAI Agents SDK、Claude Agent SDK 或者 Pi。我对这类营销号话题很反感，一方面是反复消费焦虑，另一方面是它们总把注意力拽到技术栈上。真到做 Agent 产品时，大多数项目做砸跟框架过不过时关系不大，反倒是在错的地方太讲究，最后慢工出烂活。

## 喊“已死”好赚流量，现实没那么非黑即白

2020 年底 Kubernetes 1.20 宣布弃用 `dockershim` 时，满屏都在传“Docker 已死”。动静太大，Kubernetes 官方专门发了篇 *Don't Panic: Kubernetes and Docker* 辟谣[^k8s-docker]：弃用的只是 `kubelet` 里那层兼容垫片，符合 OCI 标准的镜像照常运行，本地 `docker build` 该怎么用还怎么用。几年过去，Docker 依然躺在绝大多数开发者的机器里。

今天的 LangChain 讨论走的是同一个剧本。2023 年那种厚胶水式的 LangChain 用法，在新项目里确实少见了，但把它压缩成一句“LangChain 已死”，离真实情况差得有点远。官方早就把开源项目拆成三层：LangGraph 做有状态运行时，LangChain 缩成薄框架，Deep Agents 做开箱即用的 harness，连官方文章都建议新项目直接从 Deep Agents 起步[^lc-layers]。商业上，LangChain 公司的重心也挪到了框架无关的可观测与治理平台 LangSmith。2026 年 11 月宣布 3 亿美元 C 轮融资时，按官方给的数据，已有 7000 多家组织在用 LangSmith，案例名单里有 Workday、Toyota、Lyft 这些大公司[^lc-series-c]。官方客户故事自带宣传成分，不能当成行业普查，但至少说明大企业里跑在 LangGraph 和 LangSmith 上的项目依然不少。

营销号需要情绪和站队，把“新项目不首选早期厚胶水”写成“框架凉透”，转发才高。工程师跟着吵完一轮，回头看手里的业务，还是一个问题没解决。

## 业务还没想清楚，先把架子铺满

做 Agent 产品时，比选错框架更常见的坑，是业务还没想清楚，团队先把架子铺得很大。很多企业里，几个团队同时赛马做 AI，大家很少先蹲下来看业务流程卡在哪、哪一步最值得用 AI 提效，反而一上来就搞 skill 市场、MCP 市场、prompt 配置平台，接上 sandbox，再配一套宏大的平台蓝图、微服务拆分和留足余量的可扩展架构。搞个 Agent，接个 sandbox，搭几个配置平台，就是个 Agent 产品了？

这套做法在传统软件工程里早就踩过坑。Martin Fowler 在 2015 年的 *MonolithFirst* 里总结过，成功跑起来的微服务几乎都是从单体慢慢拆出来的，绿地项目一上来就切微服务，大多会在还没看清真实业务边界时先把团队拖慢[^monolith-first]。十来年过去，微服务换成了 Agent 平台、MCP 市场和编排层，套路没变。大家花几个月磨技术方案、追求架构完美，业务方最后拿到一个流程别扭、用不顺手的东西。

Gartner 在 2025 年 6 月的新闻稿里预测，到 2027 年底，超过 40% 的 agentic AI 项目会被取消，主因是成本上升、业务价值不清和风险控制不足，并指出很多场景压根不需要做成 Agent，却硬套了一层概念[^gartner]。连 LangChain 自己拿来宣传的 Workday 客户案例里，也有一句很诚实的话：4 人平台组用 LangGraph 和 LangSmith 把内部 Agent 平台搭好之后，留给业务团队的唯一问题变成了“这个 Agent 到底做什么”[^workday]。平台能把接入和合规铺平，但替你想不清楚业务。

## 业务连 60 分都没有，换 Codex 也救不了

慢工搭出来的系统不好用，团队常走的下一步还是不动业务逻辑，反倒把账算在底层不够先进上，再拉起一轮重构。我曾见过一个 B 端 Agent 系统，上层业务逻辑烂透了，整个产品设计本身就不成立，团队给出的方案却是为了用上更先进的 Agent 去重构，以为换成 Codex 就能把前面的问题全解决掉。

这种想法把底层 Agent 的作用估得太高了。换成公开的 coding agent 评测看，虽然测的是软件工程任务，不能直接等同于 B 端业务，也能看出底层 harness 的实际发力区间。2026 年 2 月 METR 发过一份对比笔记，把 Claude Code、Codex 和默认用的 ReAct、Triframe 脚手架放在一起测 Opus 4.5 和 GPT-5 的任务时长上限，结果 Claude Code 和 Codex 并没有跑出显著优势[^metr]。2026 年 9 月 Arena 的 HarnessTax 测了 Claude Code、Codex CLI 和 Pi 等 21 组搭配，不同 harness 对成功率的影响只在几个百分点以内，SWE-bench Lite 在 ±2% 内，Terminal-Bench 2.0 大约 ±5%，真正拉开几倍差距的反而是成本账单，同一模型下 Claude Code 的开销大约是 Pi 的两倍[^harnesstax]。

放到业务产品里看，从手写一个最基础的 ReAct 循环换到 Codex 这类成熟 harness，最多是在评测边缘场景里把 90 分抠到 95 分。如果业务逻辑、交互流程和产品设计本身连 60 分及格线都没摸到，换再强的框架、换再新的 Agent 引擎，系统照样难用。

## 业务方只关心提效，顺序别搞反

业务方和不深入了解 AI 的用户，根本不关心你底下用了 LangChain 还是原生 SDK，也不在乎你拆没拆微服务、做没做 MCP 市场。他们只看两件事：这东西能不能接进日常工作流，用完之后活是不是少干了。把业务本身想清楚、把 AI 提效的环节找准，底层细节在很多场景里反而没那么决定生死。

不过，不同场景对底层细节的敏感度确实不一样。做底层基础设施、电商交易或者支付核心系统，架构稳定、性能和边界条件照样要死磕。即便是做 Agent，等某个业务场景跑通、要扛住复杂生产流量时，状态持久化、断点续跑、人工审批、权限隔离和审计这些工程问题也绕不开。这也是 LangGraph 这类有状态运行时至今仍有企业买单的原因。

关键还是先后顺序。Anthropic 在 *Building Effective Agents* 里也建议，先用最简单的原生 API 和可组合的工作流把事做通，真撞上明确的复杂度瓶颈，再往自主 Agent 和重框架上加[^anthropic]。

做 Agent 产品也是同一个道理。先把业务流程拆明白，用改动成本最低的办法跑出一个 60 分以上的可用闭环，让业务方真用起来、拿到反馈，再顺着暴露出来的痛点补平台、抠细节，或者在 90 分的基础上琢磨怎么提那最后 5 分。顺序反了，时间花得越久，越容易做出没人用的东西。

[^k8s-docker]: Kubernetes Blog，[Don't Panic: Kubernetes and Docker](https://kubernetes.io/blog/2020/12/02/dont-panic-kubernetes-and-docker/)，2020 年 12 月 2 日。
[^lc-layers]: Sydney Runkle，[Deep Agents vs. LangChain vs. LangGraph](https://www.langchain.com/blog/deep-agents-vs-langchain-vs-langgraph)，LangChain Blog，2026 年 8 月 6 日。
[^lc-series-c]: Harrison Chase，[LangChain Series C](https://www.langchain.com/blog/series-c)，LangChain Blog，2026 年 11 月 13 日。
[^monolith-first]: Martin Fowler，[MonolithFirst](https://martinfowler.com/bliki/MonolithFirst.html)，2015 年 6 月 3 日。
[^gartner]: Gartner 新闻稿，[Gartner Predicts Over 40% of Agentic AI Projects Will Be Canceled by End of 2027](https://www.gartner.com/en/newsroom/press-releases/2025-06-25-gartner-predicts-over-40-percent-of-agentic-ai-projects-will-be-canceled-by-end-of-2027)，2025 年 6 月 25 日。
[^workday]: LangChain Blog，[How Workday built an enterprise-scale AI agent platform with LangGraph and LangSmith](https://www.langchain.com/blog/how-workday-built-an-enterprise-scale-ai-agent-platform-with-langgraph-and-langsmith)，2026 年 11 月 10 日。
[^metr]: Nikola Jurkovic，[Measuring Time Horizon Using Claude Code and Codex](https://metr.org/notes/2026-02-13-measuring-time-horizon-using-claude-code-and-codex/)，METR，2026 年 2 月 13 日。
[^harnesstax]: Arena（Pan 等人），[Coding Agents Harness Tax](https://arena.ai/blog/coding-agents-harness-tax)，2026 年 9 月 16 日。
[^anthropic]: Anthropic，[Building effective agents](https://www.anthropic.com/engineering/building-effective-agents)，2024 年 12 月 19 日。
