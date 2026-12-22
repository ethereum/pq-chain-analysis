---
id: contract-1116151d-signed-shortcut-lost
format: 2
title: Coin treasury's agent loses relayed signing if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the agent moves its account to real code; it can still act by calling the treasury
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1116151d1557da1ff32049a3864ce32ee121cccb'
  name: "CoinTreasury"
  code: verified
  code_url: https://etherscan.io/address/0x1116151d1557da1ff32049a3864ce32ee121cccb#code
  copies: 10
  family: 0f21f074470342c27d50953f2075a319
value:
  usd: 8
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Send module proposals, credit payments and cancels from the agent's own address once it takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xd10ca8c8a5cf3f2d5750f4486713350d7cf17459'
  file: src/CoinTreasury.sol
  line: 722
  has: if (ECDSA.recover(keccak256(abi.encodePacked("\x19\x01", domainSeparator(), structHash)), sig) != a) {
  says: a relayed call needs an ECDSA signature that recovers the agent
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xd10ca8c8a5cf3f2d5750f4486713350d7cf17459'
  file: src/CoinTreasury.sol
  line: 720
  has: if (msg.sender != a) {
  says: the signature is checked only when the caller is not the agent itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: propose
  source: '0xd10ca8c8a5cf3f2d5750f4486713350d7cf17459'
  file: src/CoinTreasury.sol
  lines:
  - 656
  - 657
  has: _agentAuth(keccak256(abi.encode(PROPOSE_TYPEHASH, m, nonce, deadline)), deadline, sig);
  says: proposeModule is authorised by the agent's call or signature
  for:
  - action
  - what
- id: credits
  source: '0xd10ca8c8a5cf3f2d5750f4486713350d7cf17459'
  file: src/CoinTreasury.sol
  lines:
  - 703
  - 704
  has: _agentAuth(keccak256(abi.encode(CREDITS_TYPEHASH, amount, runId, nonce, deadline)), deadline, sig);
  says: payCredits is authorised by the agent's call or signature
  for:
  - action
  - what
- id: cancel
  source: '0xd10ca8c8a5cf3f2d5750f4486713350d7cf17459'
  file: src/CoinTreasury.sol
  line: 733
  has: if (msg.sender != FACTORY.guardian()) _agentAuth(
  says: cancelPending is authorised by the guardian, or by the agent's call or signature
  for:
  - action
  - what
- id: bump
  source: '0xd10ca8c8a5cf3f2d5750f4486713350d7cf17459'
  file: src/CoinTreasury.sol
  line: 726
  has: ++nonce;
  says: every authorised agent act, direct or signed, increments the nonce
  for:
  - evidence-2
  - what
- id: clone
  bytecode: '0x1116151d1557da1ff32049a3864ce32ee121cccb'
  has: 363d3d373d3d3d363d73d10ca8c8a5cf3f2d5750f4486713350d7cf174595af4
  says: the address is an EIP-1167 clone of the CoinTreasury code
  for:
  - notes
- id: agent
  call: '0x1116151d1557da1ff32049a3864ce32ee121cccb'
  fn: agent()(address)
  is: '0x91feee07626045d088cce6d86f3f31fcf6bd5bb8'
  says: the agent at the block
  for:
  - evidence-2
  - what
- id: creator
  call: '0x1116151d1557da1ff32049a3864ce32ee121cccb'
  fn: creator()(address)
  is: '0x91feee07626045d088cce6d86f3f31fcf6bd5bb8'
  says: the creator is the same address as the agent
  for:
  - what
- id: agent-code
  code: '0x91feee07626045d088cce6d86f3f31fcf6bd5bb8'
  is: empty
  says: the agent's account has no code at the block
  for:
  - evidence-2
- id: agent-nonce
  nonce: '0x91feee07626045d088cce6d86f3f31fcf6bd5bb8'
  is: 7
  says: the agent's key has sent transactions, so it is live
  for:
  - notes
- id: nonce
  call: '0x1116151d1557da1ff32049a3864ce32ee121cccb'
  fn: nonce()(uint256)
  is: '0'
  says: no agent act has been authorised on this treasury yet
  for:
  - evidence-2
  - what
- id: module
  call: '0x1116151d1557da1ff32049a3864ce32ee121cccb'
  fn: module()(address)
  is: '0x0fca06761ac135f7216ee53afd54d69f8490c86e'
  says: the treasury is initialized with a live module
  for:
  - notes
- id: unpaused
  call: '0x1116151d1557da1ff32049a3864ce32ee121cccb'
  fn: pausedUntil()(uint64)
  is: '0'
  says: the module is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1116151d1557da1ff32049a3864ce32ee121cccb'
  is: '4465559999999997'
  says: the treasury holds about 0.0045 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1116151d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Hookereum CoinTreasury clone (verified implementation 0xd10ca8c8): proposeModule, payCredits and
    cancelPending check a relayed ECDSA signature of the fixed agent only when the caller is not the agent; the
    agent can call directly, no ERC-1271, no setter. Agent has no code. Nothing locks. PQ-19, INFORMATIONAL. Refuter
    agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Hookereum CoinTreasury clone (verified implementation 0xd10ca8c8): proposeModule, payCredits and cancelPending check a relayed ECDSA signature of the fixed agent only when the caller is not the age..."
  claims: "2abd0c784359d0e005c30032e763862f8a4f4b9b58af323adef7fdbce540cb35"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the agent's ECDSA-only relay path, its direct-call alternative, the live module and the agent's code-less account are checked at the block"
  claims: "c42e2fc060a1a3abb3dbd49df42dd0110a96eb8d6ed99c8ea5dafc43cb3bf6d3"
related: []
---

## What happens

This Hookereum coin treasury lets its agent propose a module, pay AI credits or cancel a change by an ECDSA signature anyone relays, or by calling it directly. If the agent's account takes real code, relayed signatures fail; direct calls still work. The agent, also the creator, has not acted yet.

## Evidence

- [_agentAuth](https://etherscan.io/address/0xd10ca8c8a5cf3f2d5750f4486713350d7cf17459#code) skips the signature when the agent calls itself, else requires that ECDSA recovers the agent.
- The [agent](https://etherscan.io/address/0x91feee07626045d088cce6d86f3f31fcf6bd5bb8) is an account without code, and the treasury's signature counter is still zero.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of CoinTreasury (0xd10ca8c8...) whose clone arguments carry the creator and the agent, both 0x91feee07...; init (lines 273-288) reads them once. proposeModule (656-664), payCredits (703-715) and cancelPending (731-739, which the factory's guardian may also call without a signature) all pass through _agentAuth (717-727): if msg.sender is the agent, no signature is checked; otherwise the deadline must not have passed and ECDSA.recover of the EIP-712 digest must equal the agent. Both branches increment nonce. Under EIP-8151 an agent account with real code makes ECDSA.recover return another address, so only the relayed branch fails; the direct branch keeps every act open. At block 26,438,999 the agent is set, has no code and has sent 7 transactions; the treasury's nonce is 0, its module is live (not paused) and it holds about 0.0045 ETH of fee income.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for an agent with code: _agentAuth has none (lines 717-727), but the direct call from the agent's address does the same act, so nothing is locked.
- Ruled out: a closed path: the agent is set and the treasury is initialized with a live module at the block, so the signed path is open.
- Ruled out: an unused clone: this address is initialized (token, creator, agent and module set) and was called 3 times in the 90 days before the block; the study lists 9 other addresses running this code (richest 0x3c50c855c939febfcb6e66e963c47927e62d19d4), each its own row.
- Ruled out: a rated issue: the code gives the recovery no fixed gas, no signature here is held and acted on by another party, and no replay is listed for this code.
- Ruled out: a project slug: the source names the product Hookereum in its EIP-712 domain and comments but has no author or copyright line, so the project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
