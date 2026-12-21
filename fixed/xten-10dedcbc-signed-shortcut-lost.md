---
id: xten-10dedcbc-signed-shortcut-lost
format: 2
title: XTEN permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed permit stops for a holder whose account takes real code; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10dedcbc9601aec2a941edbb4d13fca7fc820f38'
  name: XTEN
  code: verified
  code_url: https://etherscan.io/address/0x93445d58937f1e0cad9b630cef299ef6f759374f#code
  proxy_of: '0x93445d58937f1e0cad9b630cef299ef6f759374f'
  copies: 2
  family: cbed293969498f4532cc0ad05ac0189c
  upgradeable: 'yes'
  admin: '0x2ee3bba5e5c32d4cc5efca1603cd9428dfa863ca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve through the direct call, not permit, before moving an account to real code.
evidence_level: source
checks:
- id: permit
  source: '0x93445d58937f1e0cad9b630cef299ef6f759374f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x93445d58937f1e0cad9b630cef299ef6f759374f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x10dedcbc9601aec2a941edbb4d13fca7fc820f38'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: a holder approves directly with a plain call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x10dedcbc9601aec2a941edbb4d13fca7fc820f38'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x10dedcbc, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: XTEN''s permit is ECDSA-only (no ERC-1271 on the implementation) while approve
    still works; dormant (total supply 0); the author names one more copy running the same code (not named); refuter
    agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and reverts unless signer == owner (ERC20PermitUpgradeable.sol:64-66); no 1271 selector; approve succeeds; supply 0 states dormant"
  claims: "e5f8eecb60c9bc19dd99d442a7e43b06beab867c7678f04e6f16ecda699d977b"
related: []
---

## What happens

The token's permit accepts a signature only if ECDSA recovery returns the owner; there is no ERC-1271 path. A holder whose account takes real code loses permit, but can still approve directly. The total supply is 0, so no one holds tokens yet and the path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x93445d58937f1e0cad9b630cef299ef6f759374f#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

permit recovers the signer with ECDSA and reverts unless it equals the owner argument. no1271 shows the implementation code has no ERC-1271 selector. approve is a plain call that succeeds from any sender. supply reads 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: no1271 shows the isValidSignature selector is absent from the implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
