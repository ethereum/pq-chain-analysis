---
id: withdrawal-08b0fe0d-rotate-signer-before-migrating
format: 2
title: TUBES withdrawals stop if one signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code; the owner can replace the signers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08b0fe0d231c2974b2495176e52fe375f630a0dc'
  name: Withdrawal
  code: verified
  code_url: https://etherscan.io/address/0x4bc51018b1da8d7bebcc5e7e68b0f468dbad6128#code
  proxy_of: '0x4bc51018b1da8d7bebcc5e7e68b0f468dbad6128'
  copies: 2
  family: f019b9471b3f0b0f84479c43df1a120b
  upgradeable: 'yes'
  admin: '0xe7d44b7d21a273f651e06188af61e92b59e58ae4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any signer key with setSigners before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4bc51018b1da8d7bebcc5e7e68b0f468dbad6128'
  file: project:/contracts/Withdrawal.sol
  line: 62
  has: address recovered = ecrecover(permitTxHash, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4bc51018b1da8d7bebcc5e7e68b0f468dbad6128'
  file: project:/contracts/Withdrawal.sol
  lines:
  - 63
  - 64
  has: if (recovered > lastAddr && _mapSigners[recovered])
  says: a recovered address counts only if it is a stored signer, in ascending order
  for:
  - evidence-1
  - what
- id: all
  source: '0x4bc51018b1da8d7bebcc5e7e68b0f468dbad6128'
  file: project:/contracts/Withdrawal.sol
  line: 67
  has: require(verifiedSigners == _signers.length, "Invalid signers");
  says: every stored signer must sign
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x4bc51018b1da8d7bebcc5e7e68b0f468dbad6128'
  file: project:/contracts/Withdrawal.sol
  line: 72
  has: tubesToken.safeTransfer(msg.sender, amount);
  says: a valid claim sends TUBES to the caller
  for:
  - what
- id: setter
  source: '0x4bc51018b1da8d7bebcc5e7e68b0f468dbad6128'
  file: project:/contracts/Withdrawal.sol
  lines:
  - 81
  - 86
  has: function setSigners(address[] memory signers_) external virtual onlyOwner {
  says: the owner replaces the whole signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x08b0fe0d231c2974b2495176e52fe375f630a0dc'
  fn: owner()(address)
  is: '0x985ba524b8570ebea6afa8b113a5f2bba10fdb27'
  says: the owner that can call setSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x985ba524b8570ebea6afa8b113a5f2bba10fdb27'
  is: empty
  says: the owner is an account without code, not a dead address
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x985ba524b8570ebea6afa8b113a5f2bba10fdb27'
  is: 219
  says: the owner has sent 219 transactions
  for:
  - what
- id: s0
  storage: '0x08b0fe0d231c2974b2495176e52fe375f630a0dc'
  slot: '0xe08ec2af2cfc251225e1968fd6ca21e4044f129bffa95bac3503be8bdb30a367'
  is: '0x000000000000000000000000bf500de868b519548dca4bbd462a6f14c6a185f4'
  says: first stored signer
  for:
  - what
- id: s1
  storage: '0x08b0fe0d231c2974b2495176e52fe375f630a0dc'
  slot: '0xe08ec2af2cfc251225e1968fd6ca21e4044f129bffa95bac3503be8bdb30a368'
  is: '0x000000000000000000000000330a563671bcc098fd56a29d4700ce0b6f5f98e5'
  says: second stored signer
  for:
  - what
- id: s2
  storage: '0x08b0fe0d231c2974b2495176e52fe375f630a0dc'
  slot: '0xe08ec2af2cfc251225e1968fd6ca21e4044f129bffa95bac3503be8bdb30a369'
  is: '0x00000000000000000000000092ee453f8d70f3e334eacf1c2ba1322154cce002'
  says: third stored signer
  for:
  - what
- id: slen
  storage: '0x08b0fe0d231c2974b2495176e52fe375f630a0dc'
  slot: '0xff'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: three signers are stored
  for:
  - what
- id: c0
  code: '0xbf500de868b519548dca4bbd462a6f14c6a185f4'
  is: empty
  says: the first signer has no code
  for:
  - action
- id: c1
  code: '0x330a563671bcc098fd56a29d4700ce0b6f5f98e5'
  is: empty
  says: the second signer has no code
  for:
  - action
- id: c2
  code: '0x92ee453f8d70f3e334eacf1c2ba1322154cce002'
  is: empty
  says: the third signer has no code
  for:
  - action
- id: bal
  call: '0xfcc24ec0cce31306a9541bfbfe45ff8a0f34f36e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08b0fe0d231c2974b2495176e52fe375f630a0dc'
  is: '299999000000000000000000'
  says: the contract holds 299,999 TUBES (18 decimals)
  for:
  - evidence-2
- id: token
  call: '0x08b0fe0d231c2974b2495176e52fe375f630a0dc'
  fn: tubesToken()(address)
  is: '0xfcc24ec0cce31306a9541bfbfe45ff8a0f34f36e'
  says: the token it pays out
  for:
  - evidence-2
  - what
- id: total
  call: '0x08b0fe0d231c2974b2495176e52fe375f630a0dc'
  fn: totalWithdrawal()(uint256)
  is: '1000000000000000000'
  says: 1 TUBES has been withdrawn in all
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-08b0fe0d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A transparent proxy running Withdrawal: claimWithdrawal pays TUBES to the caller only when every
    one of three stored signers signs with ECDSA (ecrecover, no ERC-1271 path); the live owner (219 transactions,
    no code) replaces the list with setSigners. Re-rated LOW to INFORMATIONAL, PQ-17: nothing breaks unless a signer''s
    account takes real code; not PQ-15, since a withdrawal id is spent only on payment and a new signer set can
    sign it again. Holds 299,999 TUBES (unpriced); whose stays empty. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWithdrawal requires ecrecover matches for all 3 stored signers (Withdrawal.sol:62-67); live owner 0x985b..., no code, nonce 219, can call setSigners (81-86)"
  claims: "336e809981e3d8996e0c5105e40e61d3b6e8c58e8c01f9724bd8664fb66effc2"
related: []
---

## What happens

This contract pays out TUBES tokens to a caller only when all three stored signer keys sign the withdrawal with ECDSA. If one signer's account moves to real code, its signature stops counting and every withdrawal fails until the owner replaces the signers.

## Evidence

- The [verified source](https://etherscan.io/address/0x4bc51018b1da8d7bebcc5e7e68b0f468dbad6128#code) recovers each signature with ecrecover and requires a match for every stored signer.
- The [owner](https://etherscan.io/address/0x985ba524b8570ebea6afa8b113a5f2bba10fdb27) can replace the signer list with setSigners; the contract holds 299,999 TUBES.

## Reviewer notes

### Mechanism

The address is a transparent proxy running Withdrawal. claimWithdrawal (lines 37-75) hashes the caller, this address, the amount and a fresh withdrawal id, recovers each (v, r, s) with ecrecover (line 62), counts recovered addresses that are in ascending order and in the signer map (lines 63-64), requires the count to equal the number of stored signers (line 67), then sends TUBES to the caller (line 72). setSigners (lines 81-86, onlyOwner) replaces the whole list. At the block three signers are stored (slots keccak(255)+0..2), none has code, the owner is an account without code, and the proxy admin is owned by the same account. totalWithdrawal is 1 TUBES (1e18).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: claimWithdrawal has none (lines 61-67).
- Ruled out: a rated re-check of a held voucher: a withdrawal id is marked used only when it pays (line 68), so a new signer set installed by the owner can sign the same withdrawal again; nothing a voucher holder relied on is lost while the owner is live.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call that forwards gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
