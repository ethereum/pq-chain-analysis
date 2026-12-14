---
id: miracleteletoken-b363a3c5-entry-by-own-signature-only
format: 2
title: MiracleTele holders whose accounts take real code can no longer opt in
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; its tokens stay movable by direct transfer.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb363a3c584b1f379c79fbf09df015da5529d4dac'
  name: MiracleTeleToken
  code: verified
  code_url: https://etherscan.io/address/0xb363a3c584b1f379c79fbf09df015da5529d4dac#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a9e54056ea941b6a85e44d0c11b5c51028810d7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to sign any delegation or revocation they want before their accounts take real code.
evidence_level: source
checks:
- id: recover-delegate
  source: '0xb363a3c584b1f379c79fbf09df015da5529d4dac'
  file: MiracleTeleToken.sol
  line: 289
  has: address allowes = ecrecover(getPrefixedHash(signer), _v, _r, _s);
  says: delegate recovers the holder from an ECDSA signature over the signer's address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-delegate
  source: '0xb363a3c584b1f379c79fbf09df015da5529d4dac'
  file: MiracleTeleToken.sol
  line: 291
  has: delegations[allowes]=1;
  says: the recovered address is marked delegated
  for:
  - evidence-1
  - justification
  - what
- id: recover-undelegate
  source: '0xb363a3c584b1f379c79fbf09df015da5529d4dac'
  file: MiracleTeleToken.sol
  line: 300
  has: address allowes = ecrecover(getPrefixedHash(signer), _v, _r, _s);
  says: unDelegate recovers the holder the same way
  for:
  - action
  - evidence-1
  - what
- id: clear-delegate
  source: '0xb363a3c584b1f379c79fbf09df015da5529d4dac'
  file: MiracleTeleToken.sol
  line: 302
  has: delegations[allowes]=0;
  says: unDelegate clears the recovered address's delegation
  for:
  - evidence-1
- id: transfer-delegated
  source: '0xb363a3c584b1f379c79fbf09df015da5529d4dac'
  file: MiracleTeleToken.sol
  lines:
  - 340
  - 349
  has: require(delegations[_from]==1);
  says: transferDelegated moves tokens only for a delegated holder
  for:
  - evidence-2
  - what
- id: contribute
  source: '0xb363a3c584b1f379c79fbf09df015da5529d4dac'
  file: MiracleTeleToken.sol
  lines:
  - 360
  - 373
  has: contributions[_from] = contributions[_from].add(_value);
  says: contributeDelegated pools a delegated holder's tokens as a contribution
  for:
  - evidence-2
  - what
- id: transfer
  source: '0xb363a3c584b1f379c79fbf09df015da5529d4dac'
  file: MiracleTeleToken.sol
  lines:
  - 211
  - 216
  has: return _transfer(msg.sender, _to, _value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - evidence-2
  - justification
- id: signer
  call: '0xb363a3c584b1f379c79fbf09df015da5529d4dac'
  fn: signer()(address)
  is: '0x5a9e54056ea941b6a85e44d0c11b5c51028810d7'
  says: the operator key is 0x5a9e54056ea941b6a85e44d0c11b5c51028810d7
  for:
  - what
- id: signer-code
  code: '0x5a9e54056ea941b6a85e44d0c11b5c51028810d7'
  is: empty
  says: the operator account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x5a9e54056ea941b6a85e44d0c11b5c51028810d7'
  min: 429254
  says: the operator account has sent 429,254 transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b363a3c5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the signed delegation path has seen no recovery since block 9,186,906 (2019); the card
    should say it is dormant but the operator key 0x5a9e54056ea941b6a85e44d0c11b5c51028810d7 can still use it, instead
    of only ''the path is live'' (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Moved to entry-by-own-signature-only (PQ-21), INFORMATIONAL: MiracleTele delegated functions
    need the holder''s ECDSA signature and no direct call sets delegation; transfer stays open. Refuter''s one objection
    (dormant, not live) was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2ccdfebad640a88422761bfa51d26f373bea6faf6eef0d8e7ca9cfdf8208cbaf"
related: []
---

## What happens

MiracleTele's operator takes a holder's ECDSA signature as consent to move or pool its tokens. A holder whose account takes real code cannot opt in or out; an EIP-7702 delegation keeps working. The path is dormant, but operator 0x5a9e54056ea941b6a85e44d0c11b5c51028810d7 (no code) can still use it.

## Evidence

- [delegate](https://etherscan.io/address/0xb363a3c584b1f379c79fbf09df015da5529d4dac#code) recovers the holder from a signature over the operator's address and marks it delegated; unDelegate clears it.
- [transferDelegated and contributeDelegated](https://etherscan.io/address/0xb363a3c584b1f379c79fbf09df015da5529d4dac#code) act only for delegated holders; a holder's own transfer needs no signature.

## Reviewer notes

### Mechanism

delegate(v,r,s) and unDelegate(v,r,s) are onlySigner (lines 285-305): the stored signer submits a holder's signature over the prefixed hash of the signer's own address; the recovered address gets delegations=1 or 0. Nothing else writes delegations, and there is no ERC-1271 path. transferDelegated (340-350) and contributeDelegated (360-376) require delegations[_from]==1 and are onlySigner. Under EIP-8151 a holder whose account has real code recovers to nothing, so the operator can neither enrol nor un-enrol it by signature; ecrecover returning zero only writes delegations[0x0], whose balance is zero at the block. The holder keeps transfer, approve and transferFrom (lines 146-239). The signer and owner are the same account, 0x5a9e54056ea941b6a85e44d0c11b5c51028810d7, with no code; onlySigner compares msg.sender, so the operator moving to code does not break it. Leads, not on the card: the public recovery table shows 31,512 recoveries between blocks 5,409,704 and 9,186,906; a Delegate log exists at block 9,186,906 (tx 0x98adc1a8958e1aff3403f62eb1e9dff876b568147be64d469ef85629050d8984); the one call in the last 90 days (block 26,325,921) was a plain Transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct way to opt in: no function sets delegations for the caller; approve plus transferFrom gives the operator a transfer, but contributeDelegated has no direct equivalent, so this is entry by own signature rather than a lost shortcut.
- Ruled out: a gas failure with nobody migrating: ecrecover is called with all gas (Solidity 0.4 builtin), and no replays are listed for this code.
- Ruled out: a signature checked later by another party: the signature is used in the same call that records it.
- Ruled out: a pause or kill switch: the contract has none; the signer is set and the owner can replace it with transferSignership (line 26).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
