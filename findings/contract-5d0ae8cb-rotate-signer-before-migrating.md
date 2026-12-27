---
id: contract-5d0ae8cb-rotate-signer-before-migrating
format: 2
title: Voucher paymaster stops sponsoring if its issuer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the issuer's account takes real code; the owner can add a new issuer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  code: decompiled
  code_url: code/0xa78ff87161c2d0b2dca146bcdfb0c9eb4e531fef02e14c7abf3a442e0a4db278.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xc87d11ae8c11a4c5a7ba3ea48827bffaecae1920'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 5672
impact: liveness
action: Add a new issuer key and remove the old one before the issuer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  has: 5b6020600160806000855afa5191503d610d6a57638baa579f6000526004601cfd
  says: the recovery calls the ECDSA precompile with all gas and reverts InvalidSignature when it returns nothing
  for:
  - evidence-1
  - what
- id: flow
  bytecode: '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  has: 60006107278b8585610934565b905060006107358284610ce7565b9050610740816109a7565b61076657
  says: validation hashes the operation, recovers the signer and passes it to the issuer-active check
  for:
  - evidence-1
  - justification
  - what
- id: active
  call: '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  fn: isIssuerActive(address)(bool)
  args:
  - '0xcacafea9f0b06f64b627582bea21bfbac114ee32'
  is: true
  says: the issuer recovered in recent operations is active
  for:
  - evidence-1
- id: issuer
  call: '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  fn: issuers(address)(bool,uint32,uint48)
  args:
  - '0xcacafea9f0b06f64b627582bea21bfbac114ee32'
  is:
  - true
  - 3600
  - 0
  says: the issuer is stored as active with a grace of 3600 seconds and no removal time
  for:
  - notes
- id: issuercode
  code: '0xcacafea9f0b06f64b627582bea21bfbac114ee32'
  is: empty
  says: the issuer account has no code today
  for:
  - notes
- id: addsel
  bytecode: '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  has: 566f75636865725061796d61737465723a2069737375657220616c7265616479
  says: 'the code has the add-issuer function, with its ''VoucherPaymaster: issuer already'' active message'
  for:
  - action
  - justification
  - what
- id: removesel
  selector: '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  fn: removeIssuer(address)
  says: the code has removeIssuer
  for:
  - action
- id: withdrawsel
  selector: '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  fn: withdrawDeposit(address,uint256)
  says: the code has withdrawDeposit for the EntryPoint deposit
  for:
  - whose
- id: owner
  call: '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  fn: owner()(address)
  is: '0xc87d11ae8c11a4c5a7ba3ea48827bffaecae1920'
  says: the owner that can add and remove issuers
  for:
  - action
  - justification
  - what
  - whose
- id: ownernonce
  nonce: '0xc87d11ae8c11a4c5a7ba3ea48827bffaecae1920'
  is: 11
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  is: 133014538538421158
  says: the paymaster's gas deposit at the EntryPoint is about 0.133 ETH
  for:
  - whose
- id: use
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  from: 26344097
  to: 26344097
  topics:
  - null
  - null
  - '0x0000000000000000000000005d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  min: 1
  says: the EntryPoint logged a user operation paid by this paymaster in that block
  for:
  - evidence-2
  - what
- id: usetx
  tx: '0xd28999bf6ace5ebd71fe195f9e1c8a630b03882cea01c14b79de39748b5d871c'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the transaction that carried that operation succeeded
  for:
  - evidence-2
- id: no1271
  selector: '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: validate-sel
  bytecode: '0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb"
  data: "0xfb2a7e83000000000000000000000000abababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000e10"
  from: "0xc87d11ae8c11a4c5a7ba3ea48827bffaecae1920"
  is: "0x"
  says: the owner replaces the signer by a direct call (0xfb2a7e83 (add an issuer)), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb"
  data: "0xfb2a7e83000000000000000000000000abababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000e10"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5d0ae8cb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x5d0ae8cb is an unverified ERC-4337 paymaster: it sponsors user operations carrying a voucher
    that ECDSA recovers to an active issuer (one active at the block, no code), with no ERC-1271 path; the owner,
    a live key with nonce 11, adds and removes issuers. A failed voucher only fails validation, so it is a migration
    notice. PQ-17, INFORMATIONAL (re-rated from LOW), candidate on bytecode; the EntryPoint deposit is the operator''s.
    Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: issuer-key claim settled: bytecode recovers the voucher signer and compares it with stored issuers (flow, active); owner can rotate (addsel, owner); no ERC-1271 path (no1271)"
  claims: "4e04019cb53f39333eb4dad215db7ba21188ea603f4cd4917f367ec394f2eb39"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "4ff53536925bd5964fb580d6a399122c95a0ee5d849ad116497eddddb510d89f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "3a9407c574bcccf816581fddd51ba586f86fb5b5f322667baea0260fa831f242"
related: []
---

## What happens

This paymaster pays gas for user operations that carry a voucher signed with ECDSA by an active issuer. If the issuer's account takes real code, its vouchers fail and sponsoring stops until the owner adds a new issuer; no vouch can be set in the bundler's validation.

## Evidence

- The [contract code](https://etherscan.io/address/0x5d0ae8cbad6a88eda0fbe5e916992f9aed417bbb#code) recovers the voucher signer with ECDSA and accepts it only if it is an active issuer.
- A [user operation](https://etherscan.io/tx/0xd28999bf6ace5ebd71fe195f9e1c8a630b03882cea01c14b79de39748b5d871c) sponsored by this paymaster.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. validatePaymasterUserOp (0x52b7512c) copies a 65-byte signature from paymasterAndData, hashes the operation (internal 0x0934), recovers the signer with a Solady-style ECDSA routine (0x0ce7: staticcall to precompile 1 with all gas, revert InvalidSignature 0x8baa579f when nothing returns), then calls the issuer check (0x09a7): the issuer is active, or it was removed less than its grace period ago. A failed check returns validation data 1. Under EIP-8151 a recovery of an issuer with real code returns nothing and the validation reverts. The owner (Solady Ownable, an EOA with nonce 11 at the block) adds an issuer with 0xfb2a7e83(address,uint32 grace) and removes one with removeIssuer; both are owner-only in the decompiled code. The issuer 0xcacafea9 is active, grace 3600 s, and has no code and nonce 0. The paymaster's EntryPoint deposit (about 0.133 ETH) is withdrawable by the owner only (withdrawDeposit).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an issuer with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall forwards GAS (all gas).
- Ruled out: a rechecked signature that another party already relied on: a voucher only buys gas sponsorship for the same operation, checked at its validation; nothing is held or released later.
- Ruled out: a tight paymaster verification gas limit under the new recovery price: no replay is listed for this code, so that is not measured here and is not claimed.
- Covered: the owner 0xc87d…1920 replaces the signer by 0xfb2a7e83 (add an issuer), a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
