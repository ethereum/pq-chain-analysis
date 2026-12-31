---
id: contract-db33b6de-fixed-signer
format: 2
title: Paymaster stops sponsoring once its fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code; the signer is fixed at deployment with
  no setter.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee'
  code: decompiled
  code_url: code/0xc75860c57e782469a5a50a7f1a4dde1d9dca52fafa7528cb83f4681d8188e611.sol
  copies: 3
  family: 3543a91baca584af8a9ab2b0e60864b5
  admin: '0x61df70b7943fe1aacb8cf17e16927c718a79acdf'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 31
impact: liveness
unfixed: no-vouch
action: Deploy a paymaster with a new signer before the signer account takes real code; the owner can still call
  withdrawTo.
evidence_level: bytecode
checks:
- id: signer
  call: '0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee'
  fn: verifyingSigner()(address)
  is: '0x61df70b7943fe1aacb8cf17e16927c718a79acdf'
  says: verifyingSigner() returns the signer 0x61df70b7…
  for:
  - justification
  - what
- id: const
  bytecode: '0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee'
  has: 00000000000000000000000061df70b7943fe1aacb8cf17e16927c718a79acdf
  says: the signer is fixed in the runtime code as an immutable
  for:
  - action
  - evidence-1
  - justification
- id: ecdsa
  bytecode: '0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee'
  has: 7ff645eedf
  says: the code carries OpenZeppelin's ECDSAInvalidSignature error, so it recovers with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - justification
  - what
- id: sel-validate
  bytecode: '0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee'
  has: 6352b7512c
  says: the code has validatePaymasterUserOp for EntryPoint v0.7
  for:
  - what
- id: signer-eoa
  code: '0x61df70b7943fe1aacb8cf17e16927c718a79acdf'
  says: the signer account holds only an EIP-7702 delegation today
  is: delegation
  for:
  - what
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee'
  is: '836121037479905'
  says: the paymaster holds 0.00084 ETH deposited at EntryPoint v0.8
  for:
  - what
  - whose
- id: owner
  storage: '0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee'
  slot: '0x0'
  is: '0x00000000000000000000000061df70b7943fe1aacb8cf17e16927c718a79acdf'
  says: slot 0 holds the owner 0x61df70b7…
  for:
  - action
  - what
  - whose
- id: owner-eoa
  nonce: '0x61df70b7943fe1aacb8cf17e16927c718a79acdf'
  min: 269
  says: the owner is a plain account that has sent transactions
  for:
  - action
- id: owner-only
  call: '0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee'
  data: '0x205c2878000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: withdrawTo reverts for an address other than the owner
  for:
  - action
  - what
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: no-set-verifying-signer
  selector: '0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee'
  fn: setVerifyingSigner(address)
  absent: true
  says: no setVerifyingSigner function in the code
  for:
  - notes
- id: no-set-signer
  selector: '0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-db33b6de, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified paymaster: the constant signer is also the owner 0x61df70b7 (EIP-7702 delegated today);
    validatePaymasterUserOp is EntryPoint-only and needs its signature, with no direct path for sponsoring (so PQ-17,
    not PQ-19); the owner withdraws the 0.00084 ETH deposit directly. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter
    agreed.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "0a14ae043c1ded647f759ea31a61bad737e85f92a79a7c914b852c8d10403875"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer is an immutable/constant with no setter: no-set-verifying-signer and no-set-signer are absent (ok); only a new deployment replaces it; validation runs in the bundler, so no-vouch holds"
  claims: "64466115b204c60224ef26bfe5b3e4f517836ec3f16e996a667c788a90bc3cb4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verifying signer is an immutable and also the owner, today a 7702 delegation, which still recovers; no setter; the owner can still take the deposit out."
  claims: "4c6a1d9d9a3de597a80ae232e06cdaf97c369b2862f95c1556d6635c72d0d065"
related: []
---

## What happens

This ERC-4337 paymaster pays for user operations a fixed signer approves with ECDSA, from a 0.00084 ETH EntryPoint deposit. The signer is also the owner; once it takes real code, nothing is sponsored, and no vouch can be set in the bundler's validation. The owner can still withdraw.

## Evidence

- The [runtime code](https://etherscan.io/address/0xdb33b6dec9bad3ce5669d358a651a4e5b52505ee#code) holds the signer as a constant, uses OpenZeppelin ECDSA errors and has no ERC-1271 selector.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0x52b7512c), callable only by EntryPoint v0.8 (0x4337084d), hashes the operation with validUntil/validAfter from paymasterAndData, recovers the signature with OpenZeppelin ECDSA and compares it with verifyingSigner, fixed at deployment as an immutable (0x61df70b7…) in the runtime code. No function writes it. Owner (slot 0) functions: withdrawTo (0x205c2878), addStake, unlockStake, withdrawStake, transferOwnership, renounceOwnership. Here the signer and the owner are the same account, which holds an EIP-7702 delegation; the owner functions check the caller, so they still work once that account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a setter for the signer: it is an immutable in the runtime code and the decompiled functions write only the owner slot.
- Ruled out: ERC-1271 on a signer with code: never asked; the recovered address is compared directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: stays no-vouch under the census ruling of #5704: key fixed in code, no direct-call setter behind an owner check.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
