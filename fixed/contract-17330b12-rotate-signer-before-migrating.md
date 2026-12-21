---
id: contract-17330b12-rotate-signer-before-migrating
format: 2
title: Deposit contract stops if its signer key moves to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Signatures stop only if the signer key's account takes real code; an admin or the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17330b12d286e2b48d71bf84cab4469cf970920a'
  code: bytecode
  code_url: https://etherscan.io/address/0x17330b12d286e2b48d71bf84cab4469cf970920a#code
  proxy_of: '0x4975703be16d324fad1d6d8ce108a76e21413423'
  copies: 2
  family: 04be25f8d72bf16e70f2d9b77658f7ad
  upgradeable: 'yes'
  admin: '0xaec51a9a5ef162805aa928e13f32794a160ab4d6'
value:
  usd: 6155
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with updateSignerAddress before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x17330b12d286e2b48d71bf84cab4469cf970920a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004975703be16d324fad1d6d8ce108a76e21413423'
  says: the proxy runs the implementation at 0x4975...3423
  for:
  - notes
- id: recover
  bytecode: '0x4975703be16d324fad1d6d8ce108a76e21413423'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x4975703be16d324fad1d6d8ce108a76e21413423'
  has: 60c9549091506001600160a01b0380831691161461
  says: the recovered address is compared for equality with the signer stored in slot 0xc9
  for:
  - evidence-1
  - justification
  - what
- id: cmp-msg
  bytecode: '0x4975703be16d324fad1d6d8ce108a76e21413423'
  has: 74496e76616c6964207369676e657241646472657373
  says: a mismatch reverts with Invalid signerAddress
  for:
  - notes
- id: nonce
  bytecode: '0x4975703be16d324fad1d6d8ce108a76e21413423'
  has: 33600090815260cc602052604090205486906117ff9060016124cc565b14
  says: the signed withdrawal check also requires withdrawNonce[msg.sender] + 1
  for:
  - what
- id: signer
  storage: '0x17330b12d286e2b48d71bf84cab4469cf970920a'
  slot: '0xc9'
  is: '0x000000000000000000000000369cf9e5b7076a31071cfc846e85de1649a8be93'
  says: the stored signer key at the block
  for:
  - evidence-1
- id: signer-eoa
  code: '0x369cf9e5b7076a31071cfc846e85de1649a8be93'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: setter
  bytecode: '0x4975703be16d324fad1d6d8ce108a76e21413423'
  has: 5b611028816112ab565b60c980546001600160a01b031916
  says: updateSignerAddress rejects the zero address and overwrites the signer in slot 0xc9
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  selector: '0x4975703be16d324fad1d6d8ce108a76e21413423'
  fn: updateSignerAddress(address)
  says: the code has updateSignerAddress
  for:
  - notes
- id: guard
  bytecode: '0x4975703be16d324fad1d6d8ce108a76e21413423'
  has: 5b80610fd15750610fd1600033611078565b80610fe657506033546001600160a01b03163314
  says: updateSignerAddress is open to holders of the admin roles or the owner stored in slot 0x33
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x17330b12d286e2b48d71bf84cab4469cf970920a'
  fn: owner()(address)
  is: '0x9FF182ff9f78B91f4eD016fe2075f1e43034A020'
  says: the owner that can replace the signer is a set, non-zero account
  for:
  - action
  - justification
- id: owner-admin
  call: '0x17330b12d286e2b48d71bf84cab4469cf970920a'
  fn: isAdmin(address)(bool)
  args:
  - '0x9FF182ff9f78B91f4eD016fe2075f1e43034A020'
  is: true
  says: the contract reports the owner as an admin
  for:
  - notes
- id: deposit
  tx: '0x8b43b81eae3a3e9dd677521691cd3db3ed2895cd208c5f6f1c328486a872f5c5'
  to: '0x17330b12d286e2b48d71bf84cab4469cf970920a'
  ok: true
  says: a user deposit of 0.05 ETH through the signed deposit function succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17330b12, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification / breaks-by-itself: the sample deposit had only 374 gas spare against ~3,100 extra
    for a cold recovery, so it fails under EIP-8151 as sent; ''breaks only if the key takes code'' is not established,
    and a PQ-18 gas-limit finding is likely missing (confirm with an eip8151 replay of 0x8b43...f5c5) (the card
    was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. The proxy (implementation
    0x4975...3423) accepts deposits and signed withdrawals only with an ECDSA signature from the one stored signer
    (slot 0xc9), with no ERC-1271 path; an admin or the owner can replace it with updateSignerAddress. Correction
    by the reader, on the refuter''s objection: the justification no longer says nothing else breaks, because the
    sample deposit 0x8b43... left 374 gas spare, less than the about 3,100 more a cold recovery costs under EIP-8151;
    that sender-gas-limits issue (PQ-18) is now its own row (added by reader-28), noted in ruled-out. Whose the
    3.01 ETH is stays open.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: implementation bytecode compares ecrecover output with signer slot 0xc9 (Invalid signerAddress), updateSignerAddress rewrites it under admin/owner guard; deposit tx 0x8b43 calls 0x3262ed3a with a 65-byte signature"
  claims: "1b55c99ad51880770bf5638ebc22dfa1dbaf729e5fa4466f9c4c04e417c3fa0f"
related: []
---

## What happens

Deposits and signed withdrawals here need an ECDSA signature that recovers to one stored signer key. If that key's account takes real code, those signatures stop counting until an admin or the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x4975703be16d324fad1d6d8ce108a76e21413423#code) compares each recovered address with the stored signer and reverts with "Invalid signerAddress".
- A [deposit](https://etherscan.io/tx/0x8b43b81eae3a3e9dd677521691cd3db3ed2895cd208c5f6f1c328486a872f5c5) carries the signer's signature; updateSignerAddress, open to admins and the owner, replaces the key.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy; its implementation is unverified bytecode. Two code paths load the signer from slot 0xc9 (signerAddress(), read here as 0x369c...be93) and require it to equal the address recovered by OpenZeppelin ECDSA (precompile 1, all gas forwarded), else revert "Invalid signerAddress". One is reached from the payable deposit selector 0x3262ed3a; the other is a shared check used by two withdrawal functions, which also checks a deadline, a non-zero amount and withdrawNonce[msg.sender] + 1 ("Nonce error"). updateSignerAddress(address) (0x8fa2a9f0) requires hasRole(ADMIN_ROLE, caller), hasRole(DEFAULT_ADMIN_ROLE, caller) or owner() == caller ("Admin only"), rejects zero, and writes slot 0xc9. owner() is 0x9ff1...a020, an account with no code and nonce 0 that isAdmin() reports as admin; a key that never sent a transaction is presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the comparison is a plain equality with the stored address, and the code has no isValidSignature call.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile forwards all remaining gas (GAS before STATICCALL).
- Ruled out: unset key: signerAddress() is a non-zero account with no code at the block.
- Ruled out: the other address running this code is not this card; it is a separate copy.
- Ruled out: A sender's tight gas limit: the sample deposit 0x8b43... left 374 gas spare, less than the about 3,100 more a cold recovery costs under EIP-8151, so such a transaction can fail with nobody migrating. That is the sender-gas-limits issue (PQ-18), filed as its own row, not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
