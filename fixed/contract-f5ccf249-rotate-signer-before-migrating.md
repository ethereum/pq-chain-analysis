---
id: contract-f5ccf249-rotate-signer-before-migrating
format: 2
title: Referral claims stop if the verifier key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier key's account takes real code, and the owner can set a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  code: bytecode
  code_url: https://etherscan.io/address/0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x683e97c578ad9de065da7b8998b565f42cfc9e88'
value:
  usd: 8
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new verifier with setVerifier before the current verifier key's account takes real code.
evidence_level: bytecode
checks:
- id: verifier
  storage: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  slot: 1
  is: '0xfb4dda0132542fd547db5a70a57c50daf2415a6c'
  says: slot 1, the verifier the recovered address is compared with, holds 0xfb4d...6a6c
  for:
  - action
  - evidence-1
  - what
- id: verifier-code
  code: '0xfb4dda0132542fd547db5a70a57c50daf2415a6c'
  is: empty
  says: the verifier account has no code at the block
  for:
  - notes
- id: verifier-nonce
  nonce: '0xfb4dda0132542fd547db5a70a57c50daf2415a6c'
  is: 34
  says: the verifier account has sent 34 transactions, so its key is live
  for:
  - notes
- id: sel-claim
  bytecode: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  has: 63698dd6ce
  says: the dispatcher routes selector 0x698dd6ce, the claim function (name unknown)
  for:
  - what
- id: ecrecover
  bytecode: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  has: 5b6000600186868686604051
  says: the signature is passed to the ecrecover precompile at address 1
  for:
  - evidence-1
  - what
- id: allgas
  bytecode: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  has: 855afa15
  says: the precompile call forwards all remaining gas (GAS STATICCALL)
  for:
  - notes
- id: compare
  bytecode: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  has: 5b6001549091506001600160a01b038083169116146106cb57
  says: the recovered address is compared with the value in slot 1, and the claim reverts when they differ
  for:
  - evidence-1
  - justification
  - what
- id: sigstr
  bytecode: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  has: 526566657272616c3a20696e76616c6964207369676e6174757265
  says: 'the revert reason on a mismatch is ''Referral: invalid signature'''
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - notes
- id: sel-set
  selector: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  fn: setVerifier(address)
  says: setVerifier is in the dispatcher
  for:
  - action
  - evidence-2
- id: setwrite
  bytecode: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  has: 5b600180546001600160a01b03838116
  says: setVerifier writes the new address into slot 1
  for:
  - action
  - evidence-2
- id: setter-ok
  call: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  data: '0x5437988d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x683e97c578ad9de065da7b8998b565f42cfc9e88'
  is: 0x
  says: the owner can call setVerifier at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-refused
  call: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  data: '0x5437988d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused
  for:
  - evidence-2
- id: owner
  call: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  fn: owner()(address)
  is: '0x683e97c578ad9de065da7b8998b565f42cfc9e88'
  says: the owner at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x683e97c578ad9de065da7b8998b565f42cfc9e88'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x683e97c578ad9de065da7b8998b565f42cfc9e88'
  is: 4
  says: the owner account has sent transactions
  for:
  - notes
- id: withdraw-owner
  call: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  data: '0xf3fef3a30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f950b33fc2000'
  from: '0x683e97c578ad9de065da7b8998b565f42cfc9e88'
  is: 0x
  says: the owner can withdraw the whole ETH balance without a signature
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  is: 4386000000000000
  says: the contract holds 0.004386 ETH
  for:
  - whose
- id: claim-tx
  tx: '0x94154b5e9c73d6f95aa605283970a5d3d0fc957bb37d9e2f53a6dbbf1c0b9909'
  to: '0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e'
  ok: true
  says: a real claim through the signed function succeeded in block 14,853,330
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f5ccf249, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified referral payout contract: a claim pays only when its ECDSA signature recovers the
    verifier in slot 1; the owner (a different live EOA) can setVerifier and withdraw the ETH without a signature.
    INFORMATIONAL PQ-17 notice, not LOW; whose operator. Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: slot 1 holds the verifier, the bytecode compares the recovered address with it and reverts 'Referral: invalid signature', and only the owner can call setVerifier"
  claims: "991b55c43a31f935ea0e50b5ece5e6dc319c0ac3d1fdd19d0bcf00ed2ceeaec4"
related: []
---

## What happens

This referral contract pays a claim only when one verifier key, kept in storage, has signed it with ECDSA. If that key's account takes real code, claims fail until the owner sets a new verifier; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xf5ccf2493fd3fe7386343dd908c6a13a511b6d6e#code) recovers the claim signature and reverts with "Referral: invalid signature" unless it is the stored verifier.
- The [owner](https://etherscan.io/address/0x683e97c578ad9de065da7b8998b565f42cfc9e88), an account without code, can replace the verifier with setVerifier; other callers are refused.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The claim function (selector 0x698dd6ce, name unknown) hashes this address, the caller, the token and amount arrays, the caller's withdrawn amount per token (mapping in slot 3) and two numbers, wraps it in the eth_sign prefix, recovers the 65-byte signature through the ecrecover precompile with all remaining gas, and requires the result to equal the verifier in slot 1 (0xfb4d...6a6c, an account without code, nonce 34), else 'Referral: invalid signature'. It then checks a nonce against a per-caller mapping (slot 2) and a deadline against the block time, and pays each token, or ETH for the zero address, to the caller, adding to the withdrawn mapping. setVerifier (0x5437988d) is onlyOwner and writes slot 1. The owner (slot 0, 0x683e...9e88, an account without code, nonce 4) can also take any balance with withdraw(address,uint256) without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a verifier with code: the code has no 0x1626ba7e or 0x20c13b0b and no call other than the precompile, the ETH transfer and the token transfer.
- Ruled out: A fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so nothing breaks at activation by itself.
- Ruled out: A signature rechecked later (a voucher users hold): the owner can already void any unclaimed claim without migrating, by setting another verifier or withdrawing the balance (both eth_calls from the owner succeed at the block).
- Ruled out: Key unset or already code: slot 1 holds 0xfb4d...6a6c, which has no code at the block.
- Ruled out: A direct path for users: claiming needs the verifier's signature; only the owner moves funds without one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
