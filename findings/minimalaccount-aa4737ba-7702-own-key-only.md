---
id: minimalaccount-aa4737ba-7702-own-key-only
format: 2
title: Account's funds lock if it takes its MinimalAccount logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa4737ba58625f442d0ca6018ea04e3830537984'
  name: MinimalAccount
  code: verified
  code_url: https://etherscan.io/address/0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b#code
  copies: 2472
  family: '0xc4406669e5ec67ab7c9dd3eecbb68bad43fb06ef50a92e3d075d53419f8ebc35'
value:
  usd: 180
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move to logic with another key, before the account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xaa4737ba58625f442d0ca6018ea04e3830537984'
  is: delegation
  target: '0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b'
  says: the account's code is an EIP-7702 delegation to the verified MinimalAccount logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xaa4737ba58625f442d0ca6018ea04e3830537984'
  is: 1
  says: 'the account has nonce 1: an EOA that signed its delegation'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaa4737ba58625f442d0ca6018ea04e3830537984'
  is: '100000000000000000'
  says: the account holds 0.1 ETH
  for:
  - evidence-3
- id: name
  source: '0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b'
  file: MinimalAccount.sol
  line: 53
  has: contract MinimalAccount is EIP712, IERC721Receiver, IERC1155Receiver {
  says: the verified logic is MinimalAccount
  for:
  - action
  - name
  - what
- id: rec
  source: '0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b'
  file: MinimalAccount.sol
  line: 236
  has: address recovered = digest.recover(signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b'
  file: MinimalAccount.sol
  lines:
  - 233
  - 240
  has: if (recovered != eoa) {
  says: a signer other than the account itself must pass the session-key checks
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: sessown
  source: '0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b'
  file: MinimalAccount.sol
  lines:
  - 219
  - 225
  has: revert InvalidSignature(msg.sender, eoa);
  says: a session key is created only on a signature recovering to the account
  for:
  - evidence-2
  - what
- id: self
  source: '0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b'
  file: MinimalAccount.sol
  lines:
  - 80
  - 83
  has: if (msg.sender != address(this)) {
  says: the unsigned batch skips the session checks only for the account itself
  for:
  - action
  - evidence-2
  - what
  - whose
- id: nosess
  storage: '0xaa4737ba58625f442d0ca6018ea04e3830537984'
  slot: '0xfb37eb07b0ad1fa079d7d2d6f6888e94e2ca37e485fb19204392e14b0f04d05f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the account's session signer set is empty
  for:
  - action
  - evidence-1
  - what
- id: badsig
  call: '0xaa4737ba58625f442d0ca6018ea04e3830537984'
  data: '0xba61557d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f90fb87b31bcf5c53de2772eaba96967b26e1c05974913965bbc4dbe4f1e59032cf55eb1ad64e4fc4fab06d892f3a300dff36aa3392a9a1f71dc7bfa740bc5151b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x1fd05a4a'
  says: a signed batch whose signature recovers to another address reverts SessionExpired
  for:
  - evidence-1
  - what
- id: selfno
  call: '0xaa4737ba58625f442d0ca6018ea04e3830537984'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x1fd05a4a'
  says: the unsigned batch reverts SessionExpired for another caller
  for:
  - evidence-2
  - what
- id: selfok
  call: '0xaa4737ba58625f442d0ca6018ea04e3830537984'
  data: '0x3f707e6b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xaa4737ba58625f442d0ca6018ea04e3830537984'
  is: 0x
  says: the unsigned batch succeeds when the account calls itself
  for:
  - evidence-2
  - what
- id: btx
  tx: '0x81158915c0233a66276782cdceb29fde2b0a57890b2aa2e1ea24c739cd47a7ad'
  to: '0xaa4737ba58625f442d0ca6018ea04e3830537984'
  ok: true
  says: a relayer's transaction to the account succeeded
  for:
  - evidence-3
- id: blog
  logs: '0xaa4737ba58625f442d0ca6018ea04e3830537984'
  topic: '0xe26fcec4ab1e98d1d33faa5211c038088ae0266201cceb05f6585062df0678b6'
  from: 24683704
  to: 24683704
  topics:
  - '0x000000000000000000000000aa4737ba58625f442d0ca6018ea04e3830537984'
  - '0x000000000000000000000000aa4737ba58625f442d0ca6018ea04e3830537984'
  count: 1
  says: in that block the account logged one Executed with itself as signer
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-aa4737ba-own, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 accounts on MinimalAccount 0x3e51...f35b (verified; 2,473 addresses): signed batches
    skip session checks only when the recovery is the account itself, execute only on a self-call; no session key
    exists (only the account''s own signature adds one); no ERC-1271. As real code the 0.1 ETH here has no exit.
    Last relayed batch found at 24,683,704. LOW -> INFORMATIONAL PQ-20, funds-locked, users. The reader corrected
    ''neither sign nor send'' before refutation; the refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2,472, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "174b2fcb438bbb5d8536ba6889883ca40e665383b231798c0395caa6068848fc"
related: []
---

## What happens

This account runs MinimalAccount logic by EIP-7702 delegation, which keeps working. Its batches run on a signature recovering to the account itself, or on a self-call; it has no session keys. As real code its signatures would recover nothing and it could not send transactions: its funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b#code) runs a signed batch without a session key only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b#code) runs for the account itself or a session key, and session keys are added only on the account's own signature.
- The [account](https://etherscan.io/address/0xaa4737ba58625f442d0ca6018ea04e3830537984) holds 0.1 ETH; the last relayed batch found is [this one](https://etherscan.io/tx/0x81158915c0233a66276782cdceb29fde2b0a57890b2aa2e1ea24c739cd47a7ad).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1, from its EIP-7702 authorization) whose code is the delegation indicator to MinimalAccount 0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b (verified, no owner, not upgradeable). executeWithSig (lines 90-98, 228-243) recovers the EIP-712 digest with Solady ECDSA.recover, which forwards all gas and reverts on a failed recovery; a signer other than address(this) must hold an unexpired session (lines 245-258), else SessionExpired. execute (lines 80-88) runs for address(this) or a session key. createSessionWithSig (lines 211-226) adds a session key only when the signature recovers to address(this). isValidSignature (lines 110-134) answers for the own key or a wildcard session key. The account's session signer set is empty at the block (its root slot is zero), so the own key is the only key. As a delegation the account keeps signing under EIP-8151; as real code ecrecover returns nothing for it and EIP-3607 stops it sending, so its 0.1 ETH has no exit. Relayer 0xa4daacd3f28dc60e4c37e9c04b5bed5c8e0c3ff8 sent the last batch found (block 24,683,704), which logged Executed with the account as signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2,472 accounts delegate to this code.
- Ruled out: stored key to rotate: the session signer set is empty at the block, and session keys can only be added with the account's own signature; the rotate-signer row on this address is not affected and points here.
- Ruled out: erc1271 for signers with code: executeWithSig and createSessionWithSig recover with ECDSA only and never ask a signer's code.
- Ruled out: breaks-by-itself: Solady ECDSA.recover forwards all gas; the family's replay 0xab62e10ca6d9ff6cf8a09f1fd62b79ad2f11ae7d16ee1faf2b56fd4171f0c468 (another account of this code) succeeds under EIP-8151 with the delegation in place.
- Ruled out: unused: the account holds 0.1 ETH; it had no calls in the 90-day window, its last relayed batch found is at block 24,683,704; EIP-7702 accounts get no per-copy rows; the dossier counts 2,473 accounts with this code, of which 0x7850bfe5b2295be4842b24c821385284c85f787f is the richest.
- Ruled out: old card: filed LOW; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 2,473 -> 2,472, every account on the delegate at block 26,438,999 (#3670).
