---
id: trecenav3-3ec389a8-fixed-signer
format: 2
title: Trecena player approvals stop if its approval key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed key''s account takes real code, warriors lose their approvals; they cannot make it vouch or replace it.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  name: TrecenaV3
  code: verified
  code_url: https://etherscan.io/address/0x3ec389a8def9119b443bfdd75106d023aa4eab58#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the approval key''s account free of real code, or deploy a new contract with an approval key that can be replaced.'
evidence_level: source
checks:
- id: recover
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 2296
  has: if (ECDSA.recover(digest, signature) != TemploMayor) {
  says: ReadyObsidianKnife accepts an approval only when the ECDSA signer is TemploMayor
  for:
  - evidence-1
  - justification
  - what
- id: recover2
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 2324
  has: if (ECDSA.recover(digest, signature) != TemploMayor) {
  says: DisarmObsidianKnife accepts a revocation only when the ECDSA signer is TemploMayor
  for:
  - what
- id: recover3
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 2364
  has: if (ECDSA.recover(digest, signature) != TemploMayor) {
  says: RearmObsidianKnife accepts a renewal only when the ECDSA signer is TemploMayor
  for:
  - what
- id: immutable
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 1882
  has: address public immutable TemploMayor;
  says: the approval key is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 2044
  has: TemploMayor = _TemploMayor;
  says: the constructor sets the approval key
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 2301
  has: approvedUntilCycle[kycApprovedAddress] = trecenaCycleId + APPROVAL_CYCLE_COUNT - 1;
  says: a signed approval lets a warrior play for 13 cycles
  for:
  - what
- id: gate
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 2609
  has: revert WarriorNotApprovedForTrecenaCycle();
  says: an offering reverts unless the warrior's approval covers the cycle
  for:
  - evidence-2
  - what
- id: relay
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  lines:
  - 2272
  - 2274
  has: relayer may submit a KMS-signed approval
  says: any relayer submits the key's approvals
  for:
  - justification
  - notes
  - what
- id: relay2
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 1831
  has: Knife (KYC) approvals are TemploMayor-signed and relayable.
  says: the approvals are signed by TemploMayor and relayed by others
  for:
  - notes
- id: kms
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 1836
  has: KMS signing address for knife approvals
  says: the constructor comment calls TemploMayor the KMS signing address for knife approvals
  for:
  - action
- id: pull
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 2627
  has: usdcToken.safeTransferFrom(warriorAddress, address(this), _amount);
  says: the USDC held comes from warriors' offerings
  for:
  - whose
- id: fee
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 2665
  has: pendingVemanaBalance += vemanaFee;
  says: the prize seed is a fee kept from warriors' offerings
  for:
  - whose
- id: pay
  source: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  file: Trecena.sol
  line: 2710
  has: usdcToken.safeTransfer(warriorAddress, reward);
  says: the held USDC is paid out to warriors
  for:
  - whose
- id: mayor
  call: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  fn: TemploMayor()(address)
  is: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  says: the approval key at the block
  for:
  - evidence-2
- id: mayorcode
  code: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  is: empty
  says: the approval key's account has no code at the block
  for:
  - evidence-2
- id: mayornonce
  nonce: '0x76e5880b48a963b1a5e10307e03cf1e75e29163f'
  is: 0
  says: the approval key has sent no transaction; it signs off chain
  for:
  - notes
- id: cycle
  call: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  fn: getCurrentCycleId()(uint256)
  is: 118
  says: the game is in cycle 118 at the block
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  is: 1270300
  says: the contract holds 1.2703 USDC
  for:
  - evidence-3
- id: volume
  call: '0x3ec389a8def9119b443bfdd75106d023aa4eab58'
  fn: totalHistoricalVolume()(uint256)
  is: 20444600
  says: net offerings of 20.4446 USDC in all
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3ec389a8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: totalHistoricalVolume counts offerings net of Templo, Vemana and relayer fees (line
    2658), so the card should say ''net offerings of 20.44 USDC'', not that the contract has taken 20.44 USDC of
    offerings in all (the card was edited after this answer)'
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TrecenaV3 (verified, not a proxy): Ready, Disarm and RearmObsidianKnife record a player''s approval
    only when ECDSA recovers the immutable TemploMayor (no code, nonce 0); offerings need an approval in force;
    claims need none. PQ-17 fixed-signer, INFORMATIONAL, impact liveness, whose users. Kept as covered, with no
    unfixed, under the lead''s interim of 2026-12-21 (#4194, #209): the knife functions have no caller check and
    the approval is stored, so the key holder can send its own approvals and vouch in that transaction. Corrections
    by the reader: the author set unfixed: third-party (anyone may relay) and the refuter agreed on that; I removed
    it under the ruling and rewrote the second sentence of What happens and the justification. The refuter''s one
    objection (evidence-3: net offerings) is applied.'
- who: "reader-192"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: Ready, Disarm and RearmObsidianKnife accept only signatures that ECDSA recovers to the immutable TemploMayor, offerings need an approval in force, and approvals may be relayed by anyone. Since nothing stops the key holder from sending its own approvals, its wallet can vouch in that transaction, so the card carries no unfixed (the lead's ruling of 2026-12-21 on #4194: covered when the signer can send the checking transaction itself)."
  claims: "affee32b1a3ed3624011da0fa7654ddba43884020fe82f948712efb97ab46ee5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the warrior or bettor sends the fixed key's approval and loses the entry; nobody who loses can make the immutable key vouch, and no function replaces it"
  claims: "b314e888a36cdb7a9a63ff6020fff24d4bd419ed1b966282c0934171b2d8cad3"
related: []
---

## What happens

Trecena lets a player offer USDC only while an approval by one key, fixed at deployment, is in force; anyone may relay it. If that key's account takes real code, approvals fail: players lose the entry, the key does not, and neither they nor a relayer can make it vouch. Payouts need no approval.

## Evidence

- [ReadyObsidianKnife](https://etherscan.io/address/0x3ec389a8def9119b443bfdd75106d023aa4eab58#code) requires the ECDSA signer to be TemploMayor, an immutable set only in the constructor.
- [TemploMayor](https://etherscan.io/address/0x76e5880b48a963b1a5e10307e03cf1e75e29163f) is an account without code at the block; an offering reverts unless the player's approval is in force.
- [The contract](https://etherscan.io/address/0x3ec389a8def9119b443bfdd75106d023aa4eab58#code) is in cycle 118 at the block, holds 1.27 USDC and has taken net offerings of 20.44 USDC in all.

## Reviewer notes

### Mechanism

ReadyObsidianKnife, DisarmObsidianKnife and RearmObsidianKnife (lines 2277-2375) build an EIP-712 digest that binds only the warrior, cycle and expiry, recover the signer with ECDSA (lines 2296, 2324, 2364) and revert unless it equals TemploMayor. TemploMayor is an immutable (line 1882) assigned only in the constructor (line 2044); the contract is not a proxy and has no setter. Ready and Rearm set approvedUntilCycle to the cycle plus 12 (lines 2301, 2369); Disarm revokes a warrior for 13 cycles. _executeOffering, used by SunOffering, MoonOffering and OfferingWithAuthorization, reverts with WarriorNotApprovedForTrecenaCycle unless the approval covers the cycle (line 2609). The comments (lines 1831, 2272-2274) say any relayer submits these KMS-signed approvals. Under EIP-8151 a TemploMayor account with real code recovers nothing, so no new warrior can be approved, no approval renewed and no warrior revoked until a new contract is deployed. Claims (ReceiveRewards, lines 2675-2713) check no approval, so offerings already made stay claimable. At the block TemploMayor is 0x76e5880b48a963b1a5e10307e03cf1e75e29163f with no code and nonce 0 (it signs off chain); the current cycle is 118. Amended text: warriors lose their entry and the key does not; neither they nor a relayer can make it vouch, and no function replaces it: unfixed third-party (patterns.md PQ-17; #4883).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the knife functions call ECDSA.recover directly (lines 2296, 2324, 2364), which calls ecrecover (line 1211).
- Ruled out: a way to replace the key: TemploMayor is immutable (line 1882), assigned only in the constructor (line 2044); the tool found no proxy, no DELEGATECALL and no owner or admin.
- Ruled out: an unset or migrated key: TemploMayor reads 0x76e5880b48a963b1a5e10307e03cf1e75e29163f, which has no code and nonce 0 at the block; a key that never sent a transaction is presumed live.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a dormant contract: getCurrentCycleId reads 118 and totalHistoricalVolume 20,444,600 (20.44 USDC); deployment block Nahui_Ollin is 25,582,747.
- Ruled out: funds locked: claims need no approval (ReceiveRewards checks only the warrior's offerings), so the effect is on new and renewed play, not on what was offered.
- Ruled out: the warriors' own signed paths (OfferingWithAuthorization, ReceiveRewardsFor) are signed shortcuts beside direct calls (SunOffering, MoonOffering, ReceiveRewards), a separate notice not folded into this card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
