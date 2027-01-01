---
id: contract-e4e68870-fixed-signer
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
  address: '0xe4e688706efdb0c544c46a25b025b34fd6826457'
  code: decompiled
  code_url: code/0x74d6d5ed3fded9a451967c0c2cd847d03e4c420235981fa0036f6a6b8ab540d7.sol
  copies: 2
  family: 'deda0007486168ed000b809d9c8b446c'
  upgradeable: 'no'
  admin: '0x656cf63f4b3843814c0b14c175844958d9c0cc86'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 44
impact: liveness
unfixed: no-vouch
action: Deploy a paymaster with a new signer, and withdraw this deposit with the owner key, before the signer account
  takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xe4e688706efdb0c544c46a25b025b34fd6826457'
  fn: verifyingSigner()(address)
  is: '0x4f07bca86b62f43b191ee6c79be730bc86879aa8'
  says: verifyingSigner() returns the signer 0x4f07bca8…
  for:
  - justification
  - what
- id: const
  bytecode: '0xe4e688706efdb0c544c46a25b025b34fd6826457'
  has: 0000000000000000000000004f07bca86b62f43b191ee6c79be730bc86879aa8
  says: the signer is fixed in the runtime code as an immutable
  for:
  - action
  - evidence-1
  - justification
- id: ecdsa
  bytecode: '0xe4e688706efdb0c544c46a25b025b34fd6826457'
  has: 63f645eedf
  says: the code carries OpenZeppelin's ECDSAInvalidSignature error, so it recovers with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xe4e688706efdb0c544c46a25b025b34fd6826457'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - justification
  - what
- id: sel-validate
  bytecode: '0xe4e688706efdb0c544c46a25b025b34fd6826457'
  has: 6352b7512c
  says: the code has validatePaymasterUserOp for EntryPoint v0.7
  for:
  - what
- id: signer-eoa
  code: '0x4f07bca86b62f43b191ee6c79be730bc86879aa8'
  is: empty
  says: the signer account has no code today
  for:
  - what
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe4e688706efdb0c544c46a25b025b34fd6826457'
  is: '3663618764536524'
  says: the paymaster holds 0.0037 ETH deposited at EntryPoint v0.8
  for:
  - what
  - whose
- id: owner
  storage: '0xe4e688706efdb0c544c46a25b025b34fd6826457'
  slot: '0x0'
  is: '0x000000000000000000000000656cf63f4b3843814c0b14c175844958d9c0cc86'
  says: slot 0 holds the owner 0x656cf63f…
  for:
  - action
  - what
  - whose
- id: owner-eoa
  nonce: '0x656cf63f4b3843814c0b14c175844958d9c0cc86'
  min: 26
  says: the owner is a plain account that has sent transactions
  for:
  - action
- id: owner-only
  call: '0xe4e688706efdb0c544c46a25b025b34fd6826457'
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
  selector: '0xe4e688706efdb0c544c46a25b025b34fd6826457'
  fn: setVerifyingSigner(address)
  absent: true
  says: no setVerifyingSigner function in the code
  for:
  - notes
- id: no-set-signer
  selector: '0xe4e688706efdb0c544c46a25b025b34fd6826457'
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
- who: r-e4e68870, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified paymaster: verifyingSigner 0x4f07bca8 is baked into the bytecode with no setter, so
    sponsorship stops if it takes code: a migration notice; the live owner withdraws the 0.0037 ETH deposit without
    a signature. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "84d9dcd1ad5696a4d2f346d4e458958e0c7b5704f12859d94481211ba52a2364"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer is an immutable/constant with no setter: no-set-verifying-signer and no-set-signer are absent (ok); only a new deployment replaces it; validation runs in the bundler, so no-vouch holds"
  claims: "52b0ae8c3395c1ca6872218f9cb9fa14debaf63ada95ae2a290b0409852c4e51"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verifying signer is an immutable without code; no setter; the EntryPoint deposit is as stated, and only the owner, another plain key, can take it out."
  claims: "8f3b123af95858b30ede9fb81d9d7b312068cf724d38ee4543cc8f25343e9627"
related: []
---

## What happens

This ERC-4337 paymaster pays for user operations that a fixed signer approves with ECDSA, from a 0.0037 ETH EntryPoint v0.8 deposit. The signer is a plain account; once it takes real code, no operation is sponsored, and no vouch can be set in the bundler's validation. The owner can still withdraw.

## Evidence

- The [runtime code](https://etherscan.io/address/0xe4e688706efdb0c544c46a25b025b34fd6826457#code) holds the signer as a constant, uses OpenZeppelin ECDSA errors and has no ERC-1271 selector.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0x52b7512c), callable only by EntryPoint v0.8 (0x4337084d), hashes the operation with validUntil/validAfter from paymasterAndData, recovers the signature with OpenZeppelin ECDSA and compares it with verifyingSigner, fixed at deployment as an immutable (0x4f07bca8…) in the runtime code. No function writes it. Owner (slot 0) functions: withdrawTo (0x205c2878), addStake, unlockStake, withdrawStake, transferOwnership, renounceOwnership.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a setter for the signer: it is an immutable in the runtime code and the decompiled functions write only the owner slot.
- Ruled out: ERC-1271 on a signer with code: never asked; the recovered address is compared directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: stays no-vouch under the census ruling of #5704: key fixed in code, no direct-call setter behind an owner check.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
