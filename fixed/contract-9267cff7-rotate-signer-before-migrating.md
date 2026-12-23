---
id: contract-9267cff7-rotate-signer-before-migrating
format: 2
title: xBank loan orders stop working if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9267cff7720439457d16679c839f62984017672e'
  code: bytecode
  code_url: https://etherscan.io/address/0x9267cff7720439457d16679c839f62984017672e#code
  proxy_of: '0x4d9dd9fe19832a56a8ad0e554eab7e74b7f98809'
  copies: 1
  upgradeable: 'yes'
  admin: '0xad07ad6ecea005529dd2a4b1f60f641bc79ffb9b'
value:
  usd: 180
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x4d9dd9fe19832a56a8ad0e554eab7e74b7f98809'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x4d9dd9fe19832a56a8ad0e554eab7e74b7f98809'
  has: 5b610133546001600160a01b039182169116149056
  says: the recovered address is compared with the signer address stored in slot 0x133
  for:
  - evidence-1
  - justification
  - what
- id: verify-1
  bytecode: '0x4d9dd9fe19832a56a8ad0e554eab7e74b7f98809'
  has: 61085b9186612337565b1561090d57
  says: the order function 0x92378447 runs the signature check and reverts when it fails
  for:
  - what
- id: verify-2
  bytecode: '0x4d9dd9fe19832a56a8ad0e554eab7e74b7f98809'
  has: 610da49185612337565b1561090d57
  says: the order function 0x7856b93e runs the same signature check and reverts when it fails
  for:
  - what
- id: reject
  bytecode: '0x4d9dd9fe19832a56a8ad0e554eab7e74b7f98809'
  has: 5b60405163165eb9f160e11b8152600490fd
  says: a failed signature check reverts
  for:
  - what
- id: signer
  call: '0x9267cff7720439457d16679c839f62984017672e'
  fn: signer()(address)
  is: '0x548e863ddd17f63342fe5d54c9f1b356ec608321'
  says: the stored signer key is set
  for:
  - action
  - what
- id: setter
  bytecode: '0x4d9dd9fe19832a56a8ad0e554eab7e74b7f98809'
  has: 5b346103365760203660031901126103365761105f611d95565b611067611f51565b6101338054
  says: setSigner (0x6c19e783) runs the owner check and writes slot 0x133, the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  bytecode: '0x4d9dd9fe19832a56a8ad0e554eab7e74b7f98809'
  has: 5b6067546001600160a01b03163303611f6557565b6064
  says: the owner check requires the caller to be the owner stored in slot 0x67
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x9267cff7720439457d16679c839f62984017672e'
  fn: owner()(address)
  is: '0xad07ad6ecea005529dd2a4b1f60f641bc79ffb9b'
  says: the owner is set
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xad07ad6ecea005529dd2a4b1f60f641bc79ffb9b'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xad07ad6ecea005529dd2a4b1f60f641bc79ffb9b'
  min: 1
  says: the owner has sent transactions
  for:
  - action
  - justification
- id: no1271
  bytecode: '0x4d9dd9fe19832a56a8ad0e554eab7e74b7f98809'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9267cff7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: xBank proxy (unverified implementation 0x4d9dd9fe, bytecode): both signed order functions (0x92378447,
    0x7856b93e) reject orders not signed by the stored signer (no code, never sent a tx); open, no pause, no ERC-1271;
    only the custody EOA records loans without a signature. The owner (6 txs) can replace the key with setSigner.
    Candidate. PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: xBank proxy (unverified implementation 0x4d9dd9fe, bytecode): both signed order functions (0x92378447, 0x7856b93e) reject orders not signed by the stored signer (no code, never sent a tx); open, no..."
  claims: "1d4ae229a6357854161e4f0180239bac59dbf3968f0d163cab9861a6f4416140"
related: []
---

## What happens

This xBank lending contract accepts a loan order from a user only when the order carries an EIP-712 signature from one stored signer key. If that key's account takes real code, every order is refused; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- The [contract code](https://etherscan.io/address/0x4d9dd9fe19832a56a8ad0e554eab7e74b7f98809#code) recovers each order's signer and compares it with the stored signer key; the owner's setSigner replaces that key.

## Reviewer notes

### Mechanism

The proxy delegates to implementation 0x4d9dd9fe (unverified). Two payable entry points, selectors 0x92378447 (dispatch 0x07c7) and 0x7856b93e (dispatch 0x0d3a), take an order struct and a signature. After a reentrancy guard, a used-order flag (mapping at slot 0x130) and a flag field, each calls the routine at 0x2337: it builds an EIP-712 digest (domain xBank 1.0), recovers with OpenZeppelin tryRecover (STATICCALL to precompile 1 with all gas, 0x27a9) and returns signer == recovered, where signer is slot 0x133 (0x25ef). A false result reverts with error 0x2cbd73e2 (0x090d). 0x92378447 then requires the caller to be the order's party, marks the order used and forwards the ETH to custody (slot 0x132). setSigner (0x6c19e783, dispatch 0x1046) checks msg.sender == owner (slot 0x67, routine 0x1f51) and writes slot 0x133. At the block the signer is EOA 0x548e…8321 (no code, nonce 0) and the owner is EOA 0xad07…fb9b (no code, nonce 6).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature selector (0x1626ba7e).
- Ruled out: a pause or closed sale: the guards before the signature check are a reentrancy lock, the order's used flag, the payment amount and a flag field; no pause flag is read on either signed path.
- Ruled out: an unset key: slot 0x133 holds 0x548e863ddd17f63342fe5d54c9f1b356ec608321.
- Ruled out: a direct path: the custody-only function 0x78fef564 records loans without a signature, but it is the custody's act, not the user's order; users have no unsigned way to submit an order.
- Ruled out: a rated issue: the recovery forwards all gas (GAS before STATICCALL), so nothing fails under the change with nobody migrating.
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
