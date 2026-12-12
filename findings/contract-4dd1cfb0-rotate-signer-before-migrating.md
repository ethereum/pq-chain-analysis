---
id: contract-4dd1cfb0-rotate-signer-before-migrating
format: 2
title: Vault token's co-signer stops working if two signers' accounts take code
status: confirmed
severity: INFORMATIONAL
justification: Moves need two of three stored signers; the set re-keys itself only with its own quorum, so it must rotate first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Re-key the signer list with 0xcab80044, signed by the current quorum, before any signer's account takes code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout, with a second precompile call site beside it
  for: [what, evidence-1]
- id: signer-list
  call: "0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552"
  data: "0xd24df893"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002d9adbe827b8501dfb71e1b740f443cf38337b830000000000000000000000005b1ea69c8d8e909d6bed3e2363cae89614c1f78f0000000000000000000000008972724215d38e6b8bd3b82b4737221f9945af34"
  says: the stored signer list holds three addresses at the block
  for: [what, evidence-2]
- id: threshold
  call: "0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552"
  fn: threshold()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: two of the three signers must approve each vault operation
  for: [what, justification]
- id: signers-plain
  code: "0x2d9adbe827b8501dfb71e1b740f443cf38337b83"
  is: empty
  says: the first signer's account is a plain key today, as are the other two
  for: [justification]
- id: epoch
  call: "0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552"
  fn: epoch()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the spending epoch has not started at the block
  for: [what]
- id: guardian
  call: "0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552"
  fn: guardian()(address)
  is: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  says: the guardian that manages limits at the block
  for: [admin, justification]
- id: move-ok
  call: "0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552"
  data: "0x07a1d61d547078ddffc4ae8db3b90ec5a20d9c3bdb6e780c1c672d3a196bc1516e6c79da0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c4e5bb484f97a99169732931fcc0b5ab503a798d000000000000000000000000000000000000000000000000006a94d74f430000000000000000000000000000000000000000000000000000000000006b0779f0000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000410b4235da20d58a5f54ac4b5852c99b20998dd49b79a3c2470c16ce67837440b00092d7856856c2f864d39dce8fb49e6780fc3bc6f1d642dea4876e343fd6684b1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e4dca9d49dabb6f0a1a86f5781d248eb802c793a3d3d8bcde51f4852a23d96bd43b2d6d48d26fc881c95accc7a10d898f3ba89c06f1176bfd11938111561b7191b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412dedf4c6a852530633ed5c8a11c43dc18e7178ca1956b9dc2001015bfdefa47727baae57c1900e7d7e52c03acbd44f40f23c6e7f4aa9245786f3771ae799f1c71c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa0542ebbbfa315f806abff2f0f394144b7affba0"
  at: 26495416
  is: "0x"
  says: a real signed move (selector 0x07a1d61d, tx 0xb05ef757 at block 26,495,417) runs when replayed a block earlier
  for: [notes]
- id: move-badsig
  call: "0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552"
  data: "0x07a1d61d547078ddffc4ae8db3b90ec5a20d9c3bdb6e780c1c672d3a196bc1516e6c79da0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c4e5bb484f97a99169732931fcc0b5ab503a798d000000000000000000000000000000000000000000000000006a94d74f430000000000000000000000000000000000000000000000000000000000006b0779f0000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000004111111111111111111111111111111111111111111111111111111111111111110092d7856856c2f864d39dce8fb49e6780fc3bc6f1d642dea4876e343fd6684b1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e4dca9d49dabb6f0a1a86f5781d248eb802c793a3d3d8bcde51f4852a23d96bd43b2d6d48d26fc881c95accc7a10d898f3ba89c06f1176bfd11938111561b7191b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412dedf4c6a852530633ed5c8a11c43dc18e7178ca1956b9dc2001015bfdefa47727baae57c1900e7d7e52c03acbd44f40f23c6e7f4aa9245786f3771ae799f1c71c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa0542ebbbfa315f806abff2f0f394144b7affba0"
  at: 26495416
  reverts_with: "0xf645eedf"
  says: the same move with one signature's r changed reverts ECDSAInvalidSignature(), so 0x07a1d61d consumes the signer list's signatures
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L482
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: rekey-entry
  bytecode: '0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552'
  has: '63cab80044'
  says: the dispatcher carries 0xcab80044, the entry that replaces the signer list and threshold and advances the epoch
  for: [justification, action, notes]
- id: guardian-limits-only
  call: '0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552'
  fn: setLimits(address,uint256,uint256)()
  args: ['0x000000000000000000000000000000000000beef', 1, 1]
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xef6d0f02'
  says: the guardian's functions set limits and refuse other callers; none of them writes the signer list
  for: [justification, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a real move runs and a changed signature reverts (move-ok, move-badsig); the re-key entry 0xcab80044 is in the dispatcher; the guardian's setter refuses others; three plain-key signers, threshold 2"
  claims: "4d51db9317042ebe50a4ca178b8f684d0638fe060c6c17c9a4f2990c65889dfd"
related: []
---

## What happens

An unverified vault token credits deposits and moves them only on operations approved by two of three stored signers, recovered with the ecrecover precompile against the stored list. The three signers are plain keys at the block and the epoch has not started.

## Evidence

- The [code](https://etherscan.io/address/0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552#code) carries `signerList()`, `threshold()`, `deposit`, `sweep`, unnamed selectors for its signed moves and re-key (0x07a1d61d, 0xcab80044) and an ecrecover callsite.
- `signerList()` reads three plain-key addresses and `threshold()` reads 2 at block 26,590,000 ([the account](https://etherscan.io/address/0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552)).

## Reviewer notes

### Mechanism

A third deployment of the same vault-token design as 0x4d8710f7 and 0x561426b8: deposits credit deposited/assets per depositor, and moves (0x07a1d61d and the other order entries) carry an order id and need signatures from threshold() of the stored signerList() addresses, recovered with ecrecover by a shared quorum check, with per-address daily limits and an epoch guard. The only runtime writer of the signer list is 0xcab80044: it takes a new list, a threshold, a deadline and signatures, runs the same quorum check over a digest of the chain, the contract, the new list and the threshold, then stores the list (non-zero, distinct, threshold between 1 and its length) and advances the epoch. The guardian 0xc4e5bb48 only proposes and sets limits. So the set re-keys itself, and only while a quorum can still sign: under EIP-8151, once two signers' accounts take real code, nothing moves and the list can no longer change.

### Checks

- eth_getCode at block 26,590,000: 17,680 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source.
- deposited() and extensions() read 0; paused() false; value $0.
- The move entry point 0x07a1d61d consumes the signatures: a real move replayed a block earlier runs, and the same call with a changed signature reverts ECDSAInvalidSignature().
- The re-key entry and its quorum check come from the bytecode; the guardian's limit setter refuses other callers on the node.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the re-key entry is 0xcab80044, signed by the current quorum (not the guardian); the shared signer set and guardian are facts, not a question; question closed.
