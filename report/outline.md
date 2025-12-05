# Formal Specification and Verification of a VQA Message Pipeline

## 1. Introduction
- Motivation: TrinityNS-style VQA on tactical networks
- Black-box treatment of the neural model
- Focus on system-level message flow and timing

## 2. Literature Review (30%)
- VQA systems and failure modes (latency, stale data, corruption)
- Formal verification of CPS / perception pipelines
- Model checking with NuSMV/nuXmv
- Timed properties and retries in distributed systems
- Summary: gap = lack of formal specs around VQA message orchestration

## 3. System Model and nuXmv Specification
- State machine: idle → capture → inference → format → transmit → ack_wait → idle/error
- Timing variables and bounds
- Retry logic and error state
- Assumptions about the environment (ideal vs lossy)

## 4. Experiment Design and Rationale (20%)
- Research questions:
  - Does the pipeline always terminate (no deadlocks)?
  - Are retries bounded even with lossy network and corruption?
  - Are corrupted/malformed messages ever accepted as successful?
- Two experimental modes: `ideal` vs `lossy`
- Justification for chosen properties (mission impact of each)

## 5. Source Code, Properties, and Setup (25%)
- nuXmv model (`model.smv`) listing and explanation
- Explanation of each INVARSPEC and LTLSPEC
- scripts/run_experiments.sh and how to reproduce
- Optional: simulator.py for generating mock traces

## 6. Results and Analysis (part of 25% + 25%)
- Summaries of `ideal.txt` and `lossy.txt` runs
- Which properties hold in both modes
- Where counterexamples appear in lossy mode
- Screenshots of nuXmv output and traces
- Interpretation in terms of VQA pipeline robustness

## 7. Conclusion and Future Work
- What the formal model reveals about the system
- How this could be integrated with real TrinityNS logs
- Extensions: probabilistic modeling, timed automata, real TAK messages
