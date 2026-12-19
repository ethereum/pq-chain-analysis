---
id: contract-ad873500-worker-signer
format: 2
title: Game's worker signature needs ERC-1271 once the worker's account has code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a worker moves its account to real code and its code does not answer ERC-1271.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xad87350040158c33c78bdda40dad638ffc63cd61"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xad87350040158c33c78bdda40dad638ffc63cd61#code
  proxy_of: "0xde889f5236eb085785d72fdf64507fcdad6ba510"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: order
  bytecode: '0xde889f5236eb085785d72fdf64507fcdad6ba510'
  has: 5b611f21611f1b368486612e2c565b826146f8565b5060048195929510156120445715938461202e575b508315611fbd57
  says: the worker check recovers with ECDSA first and only then branches to the code check
  for:
  - what
  - evidence-1
  - justification
- id: codecheck
  bytecode: '0xde889f5236eb085785d72fdf64507fcdad6ba510'
  has: 5b843b15159350909183611fd657
  says: on a mismatch it checks whether the worker has code
  for:
  - what
  - evidence-1
- id: erc1271
  bytecode: '0xde889f5236eb085785d72fdf64507fcdad6ba510'
  has: 630b135d3f60e11b
  says: it then calls isValidSignature on the worker
  for:
  - what
  - evidence-1
- id: worker-str
  bytecode: '0xde889f5236eb085785d72fdf64507fcdad6ba510'
  has: 5265646f3a206e6f74207369676e65642062792069747320776f726b6572
  says: "the logic rejects a claim with 'Redo: not signed by its worker'"
  for:
  - what
  - evidence-2
sources:
- who: "parithosh:01a257b2-5531 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25f62-29b9-7341-9ed1-802fd8536ac0, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader-stream glm-5.3-flash-uncensored {prompt} {folder}: node confirmed all four bytecode checks in logic 0xde889f52: ECDSA-first worker recover, extcodesize on mismatch, isValidSignature selector, 'Redo: not signed by its worker' revert"
  claims: "9114ee32f26074a1eb09cee4641b96dcc37fee41bdd96669ab91188c2a204b4e"
related: []
---

## What happens

This DineRedo game accepts a claim's answer only when it is signed by its worker, checked with ECDSA before any code check. If the worker's account takes real code, its signature counts only if that code answers ERC-1271; an EIP-7702 delegation keeps working.

## Evidence

- The [game logic](https://etherscan.io/address/0xde889f5236eb085785d72fdf64507fcdad6ba510#code) recovers the worker with ECDSA first and asks a worker with code through ERC-1271 only after a mismatch.
- The [game logic](https://etherscan.io/address/0xde889f5236eb085785d72fdf64507fcdad6ba510#code) reverts with "Redo: not signed by its worker" when neither passes.

## Reviewer notes

### Mechanism

The proxy runs unverified logic 0xde889f52 (heimdall 0.9.2 disassembly). Its only ecrecover call (pc 0x4e92) is reached from one routine (pc 0x1f0d) that recovers the signer, and on a mismatch checks the worker's code (pc 0x1fbf) and calls isValidSignature (pc 0x2015), OpenZeppelin 4.x/5.0 SignatureChecker order. Today a worker whose account has code still passes by ECDSA; under EIP-8151 it must answer ERC-1271. Row 191, 0x8f4e53e139beccf3a26b404678f461fd91e21757 (logic 0x4165128d), runs the same code with different built-in addresses.

### Checks

- eth_getCode at block 26,590,000: 794 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xde889f5236eb085785d72fdf64507fcdad6ba510
- EIP-1967 admin slot at block 26,590,000: 0x4841eb2b445e1ee2da4d88756f3a08f24f33376f
- Sourcify/Blockscout for 0xad87350040158c33c78bdda40dad638ffc63cd61: not verified
- Sourcify/Blockscout for 0xde889f5236eb085785d72fdf64507fcdad6ba510: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: not affected. LESSONS.md (2026-12-09, reader-27): an ECDSA-first checker changes behavior for accounts with code under EIP-8151.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #1042), replacing a not-affected line that missed the ECDSA-first order.
- 2026-12-10: second reading (task #1121): kept a candidate; the worker check reads as stated, and who the workers are and what a signed claim pays are not decoded.

### Questions

- Who are the workers, how is a worker set or replaced, and can a worker act by a direct call instead? The functions are unverified and not decoded.
- What does a signed claim decide or pay? The game holds nothing at the block, and its only call before it was a setup through the factory.
