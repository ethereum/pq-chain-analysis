---
id: contract-1c6ad754-rotate-signer-before-migrating
format: 2
title: Paymaster's verifying signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifying signer moves to real code; the owner can replace it with one call first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  code: bytecode
  code_url: https://etherscan.io/address/0x1c6ad754810b4385ec3c46b0340e2954350c3e00#code
  copies: 1
  admin: '0xbe4c70a00dcc0c0757257740e4e6f3f57d9a7c85'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new verifying signer with setVerifyingSigner before moving the current signer's account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  has: 60015afa
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  fn: verifyingSigner()(address)
  is: '0x7e416860b6bbb0db05563116ce3750798c01e825'
  says: the verifying signer at the block
  for:
  - what
- id: owner
  call: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  fn: owner()(address)
  is: '0xbe4c70a00dcc0c0757257740e4e6f3f57d9a7c85'
  says: the owner
  for:
  - action
  - justification
- id: ownerc
  code: '0xbe4c70a00dcc0c0757257740e4e6f3f57d9a7c85'
  is: empty
  says: the owner is a plain account
  for:
  - justification
- id: rot
  call: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  data: '0x05b1737e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xbe4c70a00dcc0c0757257740e4e6f3f57d9a7c85'
  is: 0x
  says: the owner can set a new verifying signer
  for:
  - action
  - evidence-1
  - justification
- id: rotx
  call: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  data: '0x05b1737e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-1
  - justification
- id: dep
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  is: 0
  says: the paymaster's EntryPoint deposit is zero
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  is: 0
  says: the contract holds no ETH
  for:
  - what
  - whose
- id: signerc
  code: '0x7e416860b6bbb0db05563116ce3750798c01e825'
  is: empty
  says: the verifying signer has no code today
  for:
  - what
- id: validate-sel
  bytecode: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  has: 'f465c77e'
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
  call: "0x1c6ad754810b4385ec3c46b0340e2954350c3e00"
  data: "0x05b1737e000000000000000000000000abababababababababababababababababababab"
  from: "0xbe4c70a00dcc0c0757257740e4e6f3f57d9a7c85"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x1c6ad754810b4385ec3c46b0340e2954350c3e00"
  data: "0x05b1737e000000000000000000000000abababababababababababababababababababab"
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
- who: r-1c6ad754, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Paymaster''s verifying signer must be replaced before it takes real code. This paymaster sponsors
    user operations that carry an ECDSA signature of its stored verifying signer. If that signer''s account takes
    real code, sponsorship stops; an EIP-7702 delegation keeps working. Its deposit and balance are zero at the
    block. Set a new verifying signer with setVerifyingSigner before moving the current signer''s account to real
    code. INFORMATIONAL PQ-17 (candidate), moved from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "b3e646a85b29da5e4fea7b6804ec61267da953fd0278b4ca63a38679cbe2b6c6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "6bf8cfea727a31e86cd8af8e0d825e55443df69016b6870ec5661f9cf5b2c959"
related: []
---

## What happens

This paymaster sponsors user operations that carry an ECDSA signature of its stored verifying signer. If that signer's account takes real code, sponsorship stops until the owner sets a new signer by a direct call. Its deposit and balance are zero at the block.

## Evidence

- [Bytecode](https://etherscan.io/address/0x1c6ad754810b4385ec3c46b0340e2954350c3e00#code) calls the ecrecover precompile and has an owner-only setter for the verifying signer.

## Reviewer notes

### Mechanism

Unverified code; the decompiled reading is a lead. validatePaymasterUserOp (0xf465c77e) requires the EntryPoint 0x5ff137d4 as caller and an allowed tx.origin, then checks an ECDSA signature against verifyingSigner (0x7e41...e825, no code). Under EIP-8151 a verifying signer with real code no longer recovers, so every sponsored operation is refused. setVerifyingSigner (0x05b1737e) is owner-only; the owner 0xbe4c...7c85 is a plain account and a simulated call from it succeeds. The EntryPoint deposit and ETH balance are zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed key: the owner replaces the verifying signer with one call (simulated).
- Ruled out: funds locked: the deposit and balance are zero.
- Ruled out: quantum forgery of the verifying signer key: the separate first-study card on this address.
- Covered: the owner 0xbe4c…7c85 replaces the signer by setVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
