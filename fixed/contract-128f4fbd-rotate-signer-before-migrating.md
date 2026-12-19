---
id: contract-128f4fbd-rotate-signer-before-migrating
format: 2
title: Liquidity bank's order-signing key must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a verifying signer's account takes real code; the owner Safe can add another signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  code: decompiled
  code_url: code/0x717458112f954079fe7bbd92f057a22f20f404cfe1a3e44834c053693c984664.sol
  copies: 2
  family: 51d86b4832eb52ebb9cc75220dd9c6af
  admin: '0x6102c626c816184fb545fa75c595d9a7ddfd8f17'
value:
  usd: 1662
  basis: held
activity:
  txs_90d: 1401
impact: liveness
action: Add a new verifying signer with addVerifyingSigner from the owner Safe, and remove the old one, before that
  key's account takes real code.
evidence_level: bytecode
checks:
- id: rec-call
  bytecode: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  has: 600092839182805260015afa156138ed57
  says: the recovery is a STATICCALL to address 1 with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: rec-zero
  bytecode: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  has: 805173ffffffffffffffffffffffffffffffffffffffff8116156138e457
  says: a zero recovered address is treated as an error
  for:
  - evidence-1
  - justification
  - what
- id: dep-check
  bytecode: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  has: 16815260098c522054161561222e57
  says: the deposit path looks the recovered address up in mapping slot 9 and jumps to its revert when unset
  for:
  - evidence-1
  - justification
  - what
- id: dep-str
  bytecode: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  has: 496e76616c6964206465706f736974206f72646572
  says: that revert reads 'Invalid deposit order'
  for:
  - what
- id: rel-check
  bytecode: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  has: 168b526009885260ff898c20541615610bb957
  says: the release path makes the same slot-9 lookup
  for:
  - evidence-1
  - what
- id: rel-str
  bytecode: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  has: 496e76616c69642072656c65617365206f72646572
  says: its revert reads 'Invalid release order'
  for:
  - what
- id: ref-check
  bytecode: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  has: 166000526009855260ff86600020541615612fbc57
  says: the refund path makes the same slot-9 lookup
  for:
  - evidence-1
  - what
- id: ref-str
  bytecode: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  has: 496e76616c696420726566756e64206f72646572
  says: its revert reads 'Invalid refund order'
  for:
  - what
- id: no-1271
  bytecode: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: listed-9b80
  storage: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  slot: '0x217bfa02acc7ade23741b6bb6d6eeba13cfa7ac4cab8fc5a461594576fc5642d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x9b800f24…d307 is set in the verifying-signer mapping (slot 9)
  for:
  - evidence-2
  - what
- id: listed-call
  call: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  data: '0xa4e865d50000000000000000000000009b800f24469e7e54678615554d628efafd25d307'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the verifying-signer getter returns true for 0x9b800f24…d307
  for:
  - notes
- id: code-9b80
  code: '0x9b800f24469e7e54678615554d628efafd25d307'
  is: empty
  says: the verifying signer has no code
  for:
  - evidence-2
- id: owner
  call: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  fn: owner()(address)
  args: []
  is: '0x6102c626c816184fb545fa75c595d9a7ddfd8f17'
  says: the owner is 0x6102c626…8f17
  for:
  - action
  - justification
- id: safe-threshold
  call: '0x6102c626c816184fb545fa75c595d9a7ddfd8f17'
  fn: getThreshold()(uint256)
  args: []
  is: '2'
  says: the owner is a Safe with threshold 2
  for:
  - justification
- id: add-owner
  call: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  data: '0x451263f40000000000000000000000001111111111111111111111111111111111111111'
  from: '0x6102c626c816184fb545fa75c595d9a7ddfd8f17'
  is: 0x
  says: the owner can add a verifying signer
  for:
  - action
  - justification
  - what
- id: add-other
  call: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  data: '0x451263f40000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa70000000000000000000000002222222222222222222222222222222222222222'
  says: another address cannot
  for:
  - notes
- id: remove-owner
  call: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  data: '0x252fe48f0000000000000000000000009b800f24469e7e54678615554d628efafd25d307'
  from: '0x6102c626c816184fb545fa75c595d9a7ddfd8f17'
  is: 0x
  says: the owner can remove the current verifying signer
  for:
  - action
- id: paused
  call: '0x128f4fbde99e0628d822f5082c164c82d9516171'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the bank is not paused
  for:
  - notes
- id: tx-dep
  tx: '0x3524ee7460eb33cede39a08e792b20caf37176b400827c2602fbf4660fd35aa1'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: an ERC-4337 bundle whose operation deposits 15 USDT with an order signed by 0x9b800f24…d307 succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-128f4fbd, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: orders signed by the migrated key never pass again, even after a new signer is added;
    they must be signed again. Replace with: ''If that signer''s account takes real code, its orders revert and
    must be re-signed by a signer the owner adds; an EIP-7702 delegation keeps working.''; whose: can be established
    as operator. The bank''s balance is the operator''s float: its withdraw signer 0xede8ab9a…f2d4, an EOA still
    listed, takes any token out directly (54 withdrawals). Back it with checks ws-lis (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified LiquidityBank (2 addresses): deposit, release and refund orders must be signed by
    a listed verifying signer (ECDSA, no ERC-1271); users have no signature-free deposit or release, so not the
    automation ruling; orders signed by a migrated key must be re-signed; the owner Safe can add and remove signers;
    in use (1,218 releases). LOW -> INFORMATIONAL PQ-17, liveness, candidate. Refuter''s what-2 fix applied by the
    reader; its whose=operator suggestion declined (withdraw signers show control, and the balance includes users''
    order payments).'
related: []
---

## What happens

This liquidity bank takes deposit, release and refund orders only when their ECDSA signature recovers to a verifying signer the owner lists. If that signer's account takes real code, its orders revert and must be re-signed by a signer the owner adds; an EIP-7702 delegation keeps working.

## Evidence

- [The runtime code](https://etherscan.io/address/0x128f4fbde99e0628d822f5082c164c82d9516171#code) recovers each order signature and requires a listed verifying signer.
- [A real deposit](https://etherscan.io/tx/0x3524ee7460eb33cede39a08e792b20caf37176b400827c2602fbf4660fd35aa1) was signed by 0x9b800f24…d307, a listed signer with no code.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. The recovery helper at pc 0x38b1 STATICCALLs address 1 with no fixed gas amount and treats a zero result as an error (OpenZeppelin tryRecover shape). Deposit 0x101916e0 (pc 0x1dbd) looks the recovered address up in mapping slot 9 and reverts 'Invalid deposit order' when it is not set; release 0x863d51c9 (pc 0x8a6) reverts 'Invalid release order' and refund 0xc617b667 (pc 0x2c61, internal senders only) reverts 'Invalid refund order' on the same lookup. Slot 9 is the verifying-signer set: addVerifyingSigner 0x451263f4 and 0x252fe48f (remove) are owner-only (OwnableUnauthorizedAccount 0x118cdaa7). The owner is a Safe 1.4.1 with threshold 2 of 3. The 38 recoveries in the two-week window all returned 0x9b800f24…d307, whose slot-9 entry is 1. Deposits arrive as ERC-4337 operations through EntryPoint v0.6. Withdraw 0x3d6e16f5 lets a listed withdraw signer, as caller, move tokens with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 route: the code holds neither 0x1626ba7e nor 0x20c13b0b; each order check reads the recovered address in slot 9.
- Ruled out: A dead owner: the owner 0x6102c626…8f17 is a Safe 1.4.1 with threshold 2 and three owners; addVerifyingSigner succeeds from it and reverts from another address.
- Ruled out: Citing the replay of 0x3524ee74…5aa1: with code at the signer the bundle still succeeds and only its inner operation changes, so the replay's outcome alone does not show this check failing; the card rests on the bytecode.
- Ruled out: A sender-gas-limits fault: the bundle replayed under EIP-8151 alone still succeeds.
- Ruled out: A rated signature fault: a deposit's signature is checked in the same call that takes the deposit, and the owner can list a new signer to sign releases and refunds again.
- Ruled out: The withdraw-signer role: withdraw 0x3d6e16f5 checks the caller against a list and recovers nothing.
- Ruled out: Whose money: deposits arrive as order payments and listed withdraw signers can move any token, so the balance's owner is not shown; whose is left empty.
- Ruled out: The family's other code (another address with its own embedded address) holds about 33 USD by the study's figures; it is not this card.
- Ruled out: The old LOW rating: the signer holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
