---
id: contract-9935ec74-rotate-signer-before-migrating
format: 2
title: ETH claim signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner, a live account, can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  code: bytecode
  code_url: https://etherscan.io/address/0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x24ae8539a06455b0bf6bf7e641b33e6d22399b8a'
value:
  usd: 217
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new claim signer with the owner's setter before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  has: 610a5e565b6007549091506001600160a01b0380831691161461072d5760405162461bcd60e51b815260206004820152600c60248201526b29b4b3b732b91022b93937b9
  says: after the recovery the code compares the recovered address with storage slot 7 and otherwise reverts with
    "Signer Error"
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  has: 6080810185905260019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so a signer with code is never asked through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector either
  for:
  - notes
- id: setsigner
  bytecode: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  has: 5b6000546001600160a01b031633146104a55760405162461bcd60e51b815260040161049c906113eb565b60405180910390fd5b600780546001600160a01b0319166001600160a01b0392909216919091179055
  says: function 0x55837757 checks that the caller is the owner (slot 0) and writes the new address into slot 7,
    the signer
  for:
  - action
  - justification
  - what
- id: setsigner-call
  call: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  data: '0x558377570000000000000000000000000000000000000000000000000000000000001234'
  from: '0x24ae8539a06455b0bf6bf7e641b33e6d22399b8a'
  is: 0x
  says: the owner can call the signer setter at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setsigner-other
  call: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  data: '0x558377570000000000000000000000000000000000000000000000000000000000001234'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other account is refused by the signer setter
  for:
  - evidence-3
- id: signer-slot
  storage: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  slot: 7
  is: '0x5c6ae82e819b2821e17dfcb161639f6ec5aea484'
  says: the stored signer is 0x5c6ae82e819b2821e17dfcb161639f6ec5aea484
  for:
  - action
  - evidence-3
- id: signer-code
  code: '0x5c6ae82e819b2821e17dfcb161639f6ec5aea484'
  is: empty
  says: the signer's account has no code, so its signatures count today
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x5c6ae82e819b2821e17dfcb161639f6ec5aea484'
  is: 0
  says: the signer's account has never sent a transaction; it only signs vouchers
  for:
  - notes
- id: owner
  call: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  fn: owner()(address)
  is: '0x24ae8539a06455b0bf6bf7e641b33e6d22399b8a'
  says: the owner is 0x24ae8539a06455b0bf6bf7e641b33e6d22399b8a
  for:
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x24ae8539a06455b0bf6bf7e641b33e6d22399b8a'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x24ae8539a06455b0bf6bf7e641b33e6d22399b8a'
  is: 253
  says: the owner has sent 253 transactions, so its key is in use
  for:
  - evidence-3
- id: claim-live
  call: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  data: '0x716042d9000000000000000000000000a10c651a39b7e4867317e53c33f992817b1aa29800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000075bcd150000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b3c86cefa968f241e07d5eaf75fa3a98945ce0b8af0f54cdf7115c7b383e8d0530000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa10c651a39b7e4867317e53c33f992817b1aa298'
  reverts_with: Signer Error
  says: a claim with a fresh nonce and future deadline passes the other guards and fails only at the signer comparison
  for:
  - evidence-1
  - what
- id: claim-tx
  tx: '0x100f7f3c25996f3935efeeb710b320acbb30591fa3905ff7675369544bbd8e67'
  to: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  ok: true
  says: a real call to this contract succeeded
  for:
  - evidence-2
- id: claim-log
  logs: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  topic: '0x5d04e422e280d1b0e02bf0f728d844830c13358650cbdb9f083860f6b5d23662'
  from: 17540071
  to: 17540071
  count: 1
  has: a10c651a39b7e4867317e53c33f992817b1aa298
  says: that transaction emitted the claim event that the signed path emits after paying, naming the claiming user
  for:
  - evidence-2
  - what
- id: owner-withdraw
  call: '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  data: '0xf14210a600000000000000000000000000000000000000000000000001ab67110d138c69'
  from: '0x24ae8539a06455b0bf6bf7e641b33e6d22399b8a'
  is: 0x
  says: the owner can withdraw the whole ETH balance to itself without any signature
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0'
  is: 120303137986940009
  says: the contract holds about 0.12 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9935ec74, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETH claims need vouchers signed by the key in slot 7 (no code), which the owner (no code, 253
    txs) can replace; no ERC-1271 path. Claims idle since early 2024 but the path is open. INFORMATIONAL PQ-17 migration
    notice; candidate because judged from bytecode; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp/no-1271 show ECDSA recovery compared only with slot 7; setsigner(-call) and owner-code show a live codeless owner can replace it; claim-tx/claim-log show the path used"
  claims: "267b12c99c17e70c7a11d6b8a1ebd11f3f5a73802c1689b847c1193faf1bd9b8"
related: []
---

## What happens

Users claim ETH from this contract with a voucher signed by one stored signer key, checked with ECDSA; the owner can replace that key. If the signer's account moves to real code, claims fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0x9935ec747068fb42a9c1c0941c7ac3e7fde3e3e0#code) recovers the voucher's signer and reverts with "Signer Error" unless it is the stored signer.
- [A user's claim](https://etherscan.io/tx/0x100f7f3c25996f3935efeeb710b320acbb30591fa3905ff7675369544bbd8e67) went through this signed path and paid out.
- The [owner](https://etherscan.io/address/0x24ae8539a06455b0bf6bf7e641b33e6d22399b8a), an account without code, can set a new signer; the current signer has no code yet.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. Function 0x716042d9 takes a user, an amount, a nonce, a deadline and (v, r, s). It requires the caller to be that user, the deadline not passed, the nonce unused and the user not banned, marks the nonce used, builds an EIP-712 digest and recovers the signer with an ECDSA library (STATICCALL to 0x01 with all remaining gas, s and v checked). It reverts with "Signer Error" unless the recovered address equals storage slot 7, then sends the amount in ETH to the user and records it. Slot 7 holds 0x5c6ae82e819b2821e17dfcb161639f6ec5aea484, an account with no code and nonce 0. Function 0x55837757(address) writes slot 7 and is guarded by the Ownable owner check; the owner (slot 0) is 0x24ae8539a06455b0bf6bf7e641b33e6d22399b8a, an account without code that has sent 253 transactions. A simulated call from the owner succeeds; from another account it reverts "Ownable: caller is not the owner". The owner can also withdraw the contract's ETH to itself with 0xf14210a6(uint256): a simulated withdrawal of the whole balance succeeds. At the block the claim path is open: a call with a fresh nonce and a future deadline passes every guard and stops only at the signer comparison.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither ERC-1271 selector is in the code, and the only check of the recovered address is equality with slot 7.
- Ruled out: a closed or paused path: a simulated claim at the block reaches the signer comparison and fails only there ("Signer Error").
- Ruled out: an unset or migrated signer: slot 7 holds an account with no code.
- Ruled out: a rated issue: the recovery forwards all remaining gas, so no fixed gas amount breaks it; the dossier lists no replays.
- Ruled out: a direct path for users: the owner's withdrawal sends ETH only to the owner itself, so users have no claim without the signer's voucher.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
