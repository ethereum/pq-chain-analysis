---
id: burnorborn-162aaa4a-signed-shortcut-lost
format: 2
title: BurnOrBorn holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses delegateBySig only by moving its account to real code, and delegate still does the
  same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  name: BurnOrBorn
  code: verified
  code_url: https://etherscan.io/address/0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x211368b88254d728d28a4f061aa73f1961c2e16a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell BurnOrBorn holders whose accounts will take real code to delegate votes by calling delegate; delegateBySig
  stops for them.
evidence_level: source
checks:
- id: recover
  source: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 144
  - 160
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer of the delegation message with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-use
  source: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 161
  - 162
  has: _delegate(signer, delegatee);
  says: delegateBySig moves the recovered signer's votes to the delegatee
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: delegate
  source: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 136
  - 139
  has: _delegate(account, delegatee);
  says: delegate moves the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-call
  call: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc80ded6b332336d71b1413678a6060e5dec6b985'
  is: 0x
  says: a holder's direct delegate call succeeds at the block
  for:
  - evidence-2
  - what
- id: sel-bysig
  selector: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has delegateBySig
  for:
  - what
- id: sel-delegate
  selector: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  fn: delegate(address)
  says: the runtime code has delegate
  for:
  - what
- id: no-1271
  selector: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: auto-delegate
  source: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  file: contracts/BurnOrBorn.sol
  lines:
  - 487
  - 489
  has: _delegate(to, to);
  says: a receiver with no delegate is self-delegated on transfer or mint
  for:
  - whose
- id: holder-51
  call: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  fn: ownerOf(uint256)(address)
  args:
  - '51'
  is: '0xc80DeD6B332336d71b1413678A6060E5deC6b985'
  says: token 51 belongs to 0xc80d…, not the owner
  for:
  - whose
- id: holder-51-code
  code: '0xc80ded6b332336d71b1413678a6060e5dec6b985'
  is: empty
  says: that holder is a plain key account
  for:
  - whose
- id: minted
  call: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  fn: totalMinted()(uint256)
  is: '558'
  says: 558 tokens are minted at the block
  for:
  - notes
- id: not-paused
  call: '0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de'
  fn: paused()(bool)
  is: false
  says: the collection is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-162aaa4a, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 is ''Fixed by: vouch'' and the card has no unfixed; the signer who loses can vouch,
    and anyone, the holder''s own wallet included, may send delegateBySig, so the card is covered and belongs in
    fixed/; what-2/title/action: ''loses the signed way'' and ''delegateBySig stops for them'' ignore the amended
    vouch; they should say this happens only for a wallet that does not vouch'
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The refuter confirms the code, state and rating. Its objection is only about the folder: the card
    carries no unfixed, so the sweep moves it to fixed/ like every covered card'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ECDSA only; delegate moves the caller's own votes by a direct call: PQ-19, INFORMATIONAL."
  claims: "bde1f5e53679aa2f376e069470dd17c618df580b0aee3c693d5c2c2e522878ff"
related: []
---

## What happens

BurnOrBorn (BOB) is an NFT collection whose holders delegate their votes by a signed message or by calling delegate. A holder whose account takes real code loses the signed way and keeps delegate; an EIP-7702 delegation keeps it working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de#code) recovers the signer with ECDSA and moves that signer's votes to the delegatee.
- [delegate](https://etherscan.io/address/0x162aaa4a08866410bb2d4205fb1bcfbeff3a36de#code) moves the caller's own votes with no signature.

## Reviewer notes

### Mechanism

Votes.delegateBySig (Votes.sol lines 144-163) recovers the signer of the EIP-712 Delegation message with ECDSA.recover (lines 155-160, which calls ecrecover at ECDSA.sol line 190), uses the signer's nonce and calls _delegate(signer, delegatee). There is no ERC-1271 path. Votes.delegate (lines 136-139) does the same for msg.sender with no signature, so the act stays open by a direct call. BurnOrBorn._update (BurnOrBorn.sol lines 487-489) also self-delegates any receiver that has no delegate, so holders get their votes without any signature. Under EIP-8151 ecrecover returns no address for an account with real code, so such a holder loses delegateBySig; an EIP-7702 delegation still recovers. Under the amended text the holder's wallet can vouch in the same transaction. At the block the collection is live: 558 minted of 10,000, not paused, not sold out. ECDSA.recover forwards all gas to the precompile.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a closed path: paused() is false at the block and delegate is not gated by the pause.
- Ruled out: a proxy or upgrade path: the tool found no proxy slot and no upgrade selector; the code is not upgradeable.
- Ruled out: a signature rechecked later: delegateBySig checks the signature in the same call that moves the votes.
- Ruled out: a rated issue beside the notice: no fixed gas amount; ecrecover is called with all gas.
- Ruled out: other signature paths: delegateBySig is the only ECDSA.recover call in the verified source; the ERC-721 has no permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
