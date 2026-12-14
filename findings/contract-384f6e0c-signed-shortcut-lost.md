---
id: contract-384f6e0c-signed-shortcut-lost
format: 2
title: FORT holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  code: bytecode
  code_url: https://etherscan.io/address/0x384f6e0c98de722e4163e81f286335b96aa8b178#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  fn: name()(string)
  is: FortToken
  says: the token at this address is named FortToken
  for:
  - what
- id: symbol
  call: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  fn: symbol()(string)
  is: FORT
  says: the token's symbol is FORT
  for:
  - what
- id: supply
  call: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  fn: totalSupply()(uint256)
  is: '21000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: bysig-fn
  selector: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ecrecover-shape
  bytecode: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  has: 60019261024280840193601f198301929081900390910190855afa
  says: a STATICCALL to address 1 (ecrecover) that forwards all gas (GAS then STATICCALL)
  for:
  - evidence-1
  - what
- id: bysig-invalid
  call: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: 'FORT::delegateBySig: invalid signature'
  says: delegateBySig refuses a signature whose recovery returns no address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-nonce
  call: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: 'FORT::delegateBySig: invalid nonce'
  says: delegateBySig recovers an address and checks that address's nonce, so the signer is the delegator
  for:
  - evidence-1
  - what
- id: delegate-direct
  call: '0x384f6e0c98de722e4163e81f286335b96aa8b178'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  is: 0x
  says: a direct delegate call by an arbitrary address succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-384f6e0c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by bytecode checks and simulated calls: delegateBySig and delegate selectors are present, a signature recovering no address is refused and a recovered signer has its nonce checked, a direct delegate call succeeds, the recovery forwards all gas, and no ERC-1271 selector is present; name and symbol read FortToken and FORT. It stays a candidate on unverified code."
  claims: "827f333b9d4245249270aba16a13b8d3731ab2bab939fd102577dbb61f2ac5db"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with an all-gas STATICCALL to address 1 and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the 6,375-byte code, so a signer with code is never asked; a zero recovery reverts FORT::delegateBySig: invalid signature and a nonce mismatch invalid nonce, so the recovered address is the delegator; a direct delegate from an arbitrary address succeeds with no signature; totalSupply 21M shows the token is in use"
  claims: "827f333b9d4245249270aba16a13b8d3731ab2bab939fd102577dbb61f2ac5db"
related: []
---

## What happens

The FORT token lets a holder delegate its votes with an ECDSA-signed message (delegateBySig) or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x384f6e0c98de722e4163e81f286335b96aa8b178#code) recovers the signer with ECDSA and checks that signer's nonce; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0x384f6e0c98de722e4163e81f286335b96aa8b178#code) is open to any holder by a direct call, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (6,375 bytes) and was read from bytecode and calls at block 26,438,999. Its selectors match a Compound-style governance token with burn and burnFrom: delegate, delegateBySig, getCurrentVotes, getPriorVotes, checkpoints, nonces, DELEGATION_TYPEHASH (equal to keccak of Delegation(address delegatee,uint256 nonce,uint256 expiry)). The single STATICCALL goes to address 1 (ecrecover) and forwards all gas. delegateBySig reverts with 'FORT::delegateBySig: invalid signature' when the recovery returns zero, and with 'invalid nonce' when the nonce does not match the recovered address's, so the recovered address is the delegator. Neither isValidSignature selector is in the code, so a holder with real code is never asked. delegate by a direct call from any address succeeds. Under EIP-8151 the recovery returns nothing for an account with real code, so delegateBySig reverts as invalid signature for it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 is preceded by GAS, so it forwards all gas.
- Ruled out: a closed path: delegateBySig reaches the recovery and the nonce check at the block; the code has no pause, owner or admin selector.
- Ruled out: a missing direct path: delegate succeeds by a direct call from an arbitrary address at the block.
- Ruled out: an unused address: the token has a supply of 21,000,000 FORT at this address and 11 calls in the 90 days to the block (lead from the study's data).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
