---
id: contract-6a524fab-rotate-signer-before-migrating
format: 2
title: Fork Bridge USDT v2 oracle must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: One stored oracle key signs every bridge and fork operation; the owner can replace it before its
  account takes code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  code: bytecode
  code_url: https://etherscan.io/address/0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe47c3e290303feff8893b6cc49538c6757286450'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Set a new oracle with setOracle before the oracle account takes real code; an EIP-7702 delegation can keep
  the same key.
evidence_level: bytecode
checks:
- id: oracle
  call: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  fn: oracle()(address)
  is: '0xe47c3e290303feff8893b6cc49538c6757286450'
  says: the trusted signer address stored by the contract reads back as this key holder
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  fn: owner()(address)
  is: '0xe47c3e290303feff8893b6cc49538c6757286450'
  says: the same key holder is also the contract's owner
  for:
  - action
  - evidence-2
  - what
- id: slot1
  storage: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  slot: '0x01'
  is: '0x000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450'
  says: the signer address sits in the low 160 bits of storage slot 1, with the pause and reentry flags clear
  for:
  - notes
- id: paused
  call: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  fn: paused()(bool)
  is: false
  says: the signed operations are not paused at the block
  for:
  - evidence-2
  - what
- id: name
  call: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  fn: name()(string)
  is: Fork Bridge USDT V2
  says: the token's own name, read from the contract
  for:
  - notes
- id: setoracle-sel
  selector: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  fn: setOracle(address)
  says: the code has the selector of a function whose signature is setOracle(address)
  for:
  - action
  - justification
  - what
- id: erc1271-absent
  selector: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract never asks a signer's account through ERC-1271
  for:
  - notes
- id: eip191
  bytecode: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a'
  says: signatures are checked over the personal-sign hash of the message
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: one call to the ecrecover precompile in the whole code, with all remaining gas forwarded and no fixed gas
    amount
  for:
  - evidence-1
  - what
- id: badoracle
  bytecode: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  has: '0x426164206f7261636c6520736967'
  says: the revert string 'Bad oracle sig' is in the code for a recovered address that does not match
  for:
  - evidence-1
  - what
- id: gate
  call: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  data: '0xd9252d8100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Bad oracle sig
  says: calling a live signed operation with a 65-byte signature that recovers to another address reverts 'Bad oracle
    sig'
  for:
  - what
- id: setoracle-owner
  call: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  data: '0x7adbf9730000000000000000000000000000000000000000000000000000000000000001'
  from: '0xe47c3e290303feff8893b6cc49538c6757286450'
  is: 0x
  says: a simulated setOracle call from the owner key holder succeeds
  for:
  - action
  - justification
- id: setoracle-gate
  call: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  data: '0x7adbf9730000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: Not owner
  says: the same simulated call from any other address reverts 'Not owner'
  for:
  - action
- id: signer-eoa
  code: '0xe47c3e290303feff8893b6cc49538c6757286450'
  is: empty
  says: the key holder is a plain externally owned account with no code today
  for:
  - evidence-2
  - what
- id: in-use
  tx: '0x75bc7dc1a0615d91520219d9b8cc2955aabd58d0168b0231a090aabea981fd20'
  to: '0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58'
  ok: true
  says: the token was called successfully in the 90 days before the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6a524fab, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token with bridge and fork operations gated on one stored oracle key (bytecode evidence;
    card stays a candidate): every signed operation recovers with raw ecrecover and reverts ''Bad oracle sig'' unless
    the recovered address equals the stored oracle in slot 1 — the single recovery in 11,185 bytes, with no ERC-1271
    selector and no code-size branch. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — the operations stop
    once the oracle''s account takes real code, until the owner stores another address; oracle() and owner() return
    the same codeless live EOA, so the holder can rotate first; an EIP-7702 delegation keeps working. The path is
    live at the block (not paused, oracle set; a wrong-recovering signature was rejected end to end) but no oracle-signed
    call is on record (bridge-lock counter zero; recent traces used only transfer and approveAndCall), which the
    card states. Two questions kept: who operates the key and which team is behind the token (no check can show
    it). Author and refuter agree (15 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims check out on re-read: one ecrecover site compares the stored oracle (slot 1), setOracle is owner-gated, path live and unpaused, no ERC-1271 or owner path moves tokens, no other card filed."
  claims: "45b7576508021d26f63fd9e1700a83374957580a99a7d3a0960aa00ff6b35029"
related: []
---

## What happens

The token's bridge and fork operations run only when a signature recovers to one stored oracle address. When the oracle account takes real code, they revert 'Bad oracle sig' until the owner stores another address. Oracle and owner are the same key holder at the block; the operations are not paused.

## Evidence

- [Runtime code](https://etherscan.io/address/0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58#code) recovers the signer with ecrecover and reverts 'Bad oracle sig' on a mismatch with the stored oracle.
- At the block [the token](https://etherscan.io/address/0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58#code) has the same key holder as oracle and owner, a plain account with no code, and nothing is paused.

## Reviewer notes

### Mechanism

setOracle(address) (selector 0x7adbf973; the code compares the caller with the owner kept in storage slot 0) writes a new address into the low 160 bits of storage slot 1, which oracle() reads back. Four functions (selectors 0xc51b8088, 0xd9252d81, 0x11a3fa52, 0x449a52f8) share the same check: they hash their parameters under a 'BRIDGE_LOCK' or 'FORK_STATE' tag, wrap the hash in the EIP-191 personal-sign prefix, recover the signer with the precompile (one call site in the whole code, gas forwarded, no fixed gas amount), and require the recovered address to equal the stored oracle, else revert 'Bad oracle sig'. Called at the block with a signature that recovers elsewhere, one of the four reverted 'Bad oracle sig'. After the check the signed call moves tokens: it reads a per-user collateral record, updates balances and marks the message processed, so a signature is checked in the same call that uses it. When the oracle account takes real code the precompile returns nothing and all four revert until the owner - the same key holder at the block - stores a different oracle address; it can do that only while its account can still send transactions. An EIP-7702 delegation still recovers and needs no rotation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the final ERC-1271 selector is absent from the runtime code (checked).
- Ruled out: A fixed gas amount on the recovery: the only precompile call in the code forwards all remaining gas, and the study's scan recorded no constant gas for this code.
- Ruled out: A direct owner path that does the same without a signature: the owner check appears three times in the code, guarding only the pause, the oracle replacement and the owner replacement; none moves user tokens.
- Ruled out: A closed path: the operations are not paused, the oracle is set, and the owner can set another (a simulated call from the owner succeeds, from any other address it reverts 'Not owner').
- Ruled out: A rated PQ-15 shape: each signature is checked in the same call that acts on it, so no party has already relied on it on chain.
- Ruled out: The study's tables list no replay for this code family, and the recent traced transactions used transfer and approveAndCall, not the signed operations.

### Questions

- Who operates the oracle key is not shown by the chain or by verified source (the code is unverified), so no project is filed for the token.
- Whether any oracle-signed operation ever succeeded is unknown here: the bridge-lock counter read zero at the block and the study's trace reads show no recovery by this contract, but log reads were not possible in this review.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
