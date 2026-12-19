---
id: contract-a7736bcf-rotate-signer-before-migrating
format: 2
title: Treasury's signed withdrawals stop if its signer keys take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; governance can set new signers first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa7736bcf03c03026b3cb62c55c815a411fcccb1e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa7736bcf03c03026b3cb62c55c815a411fcccb1e#code
  proxy_of: "0xea60c5dbe2bf3de3ea3a3e0f7d13c018ea38bf41"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set new keys with setTeeSigner and setRiskSigner before a current signer's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xa7736bcf03c03026b3cb62c55c815a411fcccb1e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ea60c5dbe2bf3de3ea3a3e0f7d13c018ea38bf41'
  says: the EIP-1967 slot names the logic 0xea60c5db
  for:
  - what
- id: tee
  call: '0xa7736bcf03c03026b3cb62c55c815a411fcccb1e'
  fn: teeSigner()(address)
  is: '0x7d00ab2d0fb00fea0b335d49b727d08286d8a6e1'
  says: the treasury stores a teeSigner, 0x7d00...a6e1
  for:
  - what
  - evidence-1
- id: risk
  call: '0xa7736bcf03c03026b3cb62c55c815a411fcccb1e'
  fn: riskSigner()(address)
  is: '0x8a35798f79037d2ac1ad6b8e93cfd961416b017e'
  says: and a riskSigner, 0x8a35...017e
  for:
  - what
  - evidence-1
- id: tee-code
  code: '0x7d00ab2d0fb00fea0b335d49b727d08286d8a6e1'
  is: empty
  says: the teeSigner has no code today
  for:
  - justification
- id: risk-code
  code: '0x8a35798f79037d2ac1ad6b8e93cfd961416b017e'
  is: empty
  says: the riskSigner has no code today
  for:
  - justification
- id: no-1271
  bytecode: '0xea60c5dbe2bf3de3ea3a3e0f7d13c018ea38bf41'
  has: 631626ba7e
  absent: true
  says: the logic never calls isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L6613
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
  - evidence-1
- id: set-tee-gov
  call: '0xa7736bcf03c03026b3cb62c55c815a411fcccb1e'
  fn: setTeeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xb5acf4b305d205eabfefac10acfee45983016702'
  is: []
  says: governance can replace the teeSigner
  for:
  - justification
  - action
  - evidence-2
- id: set-risk-gov
  call: '0xa7736bcf03c03026b3cb62c55c815a411fcccb1e'
  fn: setRiskSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xb5acf4b305d205eabfefac10acfee45983016702'
  is: []
  says: governance can replace the riskSigner
  for:
  - justification
  - action
  - evidence-2
- id: set-other
  call: '0xa7736bcf03c03026b3cb62c55c815a411fcccb1e'
  fn: setTeeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x08fb769bf1bd0ba23ec2201252aec793c7b3921f'
  reverts_with: '0x988d1f03'
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: governance
  call: '0xa7736bcf03c03026b3cb62c55c815a411fcccb1e'
  fn: governance()(address)
  is: '0xb5acf4b305d205eabfefac10acfee45983016702'
  says: governance is 0xb5ac...6702
  for:
  - evidence-2
- id: upgrade-fn
  selector: '0xea60c5dbe2bf3de3ea3a3e0f7d13c018ea38bf41'
  fn: upgradeToAndCall(address,bytes)
  says: the logic has an upgrade entry, upgradeToAndCall
  for:
  - upgradeable
- id: upgrade-gate
  call: '0xa7736bcf03c03026b3cb62c55c815a411fcccb1e'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0xea60c5dbe2bf3de3ea3a3e0f7d13c018ea38bf41'
  - 0x
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x988d1f03'
  says: a stranger's upgrade call is refused (NotGovernance)
  for:
  - upgradeable
- id: upgrade-governance
  call: '0xa7736bcf03c03026b3cb62c55c815a411fcccb1e'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0xea60c5dbe2bf3de3ea3a3e0f7d13c018ea38bf41'
  - 0x
  from: '0xb5acf4b305d205eabfefac10acfee45983016702'
  reverts_with: '0xb5972c35'
  says: governance's call passes the gate and finds no staged upgrade (UpgradeNotProposed)
  for:
  - upgradeable
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: teeSigner caller gate and signer map read from the decompile; governance-gated upgrade probed; card matches."
  claims: "1b5af8892fcc0c150928aecb5529c43b3e5c2fe4fb55f591a84e7057787f4bde"
related: []
---

## What happens

This treasury pays out withdrawal requests that carry ECDSA signatures checked against stored keys, teeSigner and
riskSigner. If a signer's account takes real code, those withdrawals stop until governance sets another key. An
EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0xea60c5dbe2bf3de3ea3a3e0f7d13c018ea38bf41#code) compares an ecrecover result with stored keys (teeSigner 0x7d00...a6e1, riskSigner 0x8a35...017e), with no ERC-1271 path.
- Governance 0xb5ac...6702 can replace both keys on the [treasury](https://etherscan.io/address/0xa7736bcf03c03026b3cb62c55c815a411fcccb1e#code); others are refused.

## Reviewer notes

### Mechanism

The address is a UUPS proxy for unverified logic 0xea60c5db. In the decompiled logic, selector 0xbd117017 (token,
receiver, amount, nonce, signer, signature, deadline) requires teeSigner to be set, recovers a signer with
ecrecover and checks it before recording a withdrawal; finalizedWithdrawals and cancelWithdrawal follow.
setTeeSigner and setRiskSigner answer only governance. The withdrawal entries (0xbd117017, 0x1c49e8c4) also
answer only the teeSigner as caller (a custom error names the rejected caller); inside, after ecrecover, the
recovered signer must be set in a stored map (custom error 0xcab3e794). riskSigner's exact role is not pinned; it
sits in a packed slot with its own setter (RiskSignerUpdated events). The implementation is upgradeable:
upgradeToAndCall answers only governance (a stranger call reverts NotGovernance; governance's call reaches the
staged-upgrade state machine, UpgradeNotProposed with nothing staged). Under EIP-8151 a key whose account has real
code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 133 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xea60c5dbe2bf3de3ea3a3e0f7d13c018ea38bf41
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xa7736bcf03c03026b3cb62c55c815a411fcccb1e: verified, name FortuneFiProxy
- Sourcify/Blockscout for 0xea60c5dbe2bf3de3ea3a3e0f7d13c018ea38bf41: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing priced; not paused; governance is a Safe with threshold 1 that sent four calls in the last 20,000 blocks.
- Read from the decompiled logic (heimdall); no signed withdrawal was found in the last 20,000 blocks to trace.
- upgradeToAndCall probes at block 26,590,000: a stranger's call reverts NotGovernance(0x...beef); the governance Safe's call reaches the staged-upgrade state machine and reverts UpgradeNotProposed (nothing staged).
- The decompiled withdrawal entries require msg.sender == teeSigner (custom error 0xfa891e4e naming the rejected caller) and, after ecrecover, require the recovered signer in a stored map (custom error 0xcab3e794).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 171).
- 2026-12-10: confirmed on a second reading; answered which key signs (the teeSigner, with the recovered signer checked against a stored map) and read the governance-gated upgrade path, probed at block 26590000 (task #849).
