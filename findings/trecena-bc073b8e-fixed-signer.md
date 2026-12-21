---
id: trecena-bc073b8e-fixed-signer
format: 2
title: Trecena rejects bettors' approvals once its approval key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the approval key's account takes real code; the key is fixed, so only a new deployment
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc073b8e677da81bb516c7a3142c006746a9343a'
  name: Trecena
  code: verified
  code_url: https://etherscan.io/address/0xbc073b8e677da81bb516c7a3142c006746a9343a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new Trecena with another approval key before the current key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbc073b8e677da81bb516c7a3142c006746a9343a'
  file: Trecena.sol
  line: 401
  has: if (ECDSA.recover(digest, signature) != TemploMayor) {
  says: ReadyObsidianKnife accepts only a signature that recovers to TemploMayor
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xbc073b8e677da81bb516c7a3142c006746a9343a'
  file: Trecena.sol
  line: 34
  has: address public immutable TemploMayor;
  says: the approval key is an immutable, with no setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xbc073b8e677da81bb516c7a3142c006746a9343a'
  file: Trecena.sol
  line: 151
  has: TemploMayor = _TemploMayor;
  says: the key is set once, in the constructor
  for:
  - action
  - justification
- id: mayor
  call: '0xbc073b8e677da81bb516c7a3142c006746a9343a'
  fn: TemploMayor()(address)
  is: '0xB3920E6ACDcD0DDa351B629db678951fe865FEFf'
  says: the approval key at the block
  for:
  - notes
- id: mayorcode
  code: '0xb3920e6acdcd0dda351b629db678951fe865feff'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: gate
  source: '0xbc073b8e677da81bb516c7a3142c006746a9343a'
  file: Trecena.sol
  line: 605
  has: revert WarriorNotApprovedForTrecenaCycle();
  says: an offering reverts unless the wallet was approved
  for:
  - what
- id: caller
  source: '0xbc073b8e677da81bb516c7a3142c006746a9343a'
  file: Trecena.sol
  has: ) external blockNotExpired(expiryBlock) onlyCurrentCycle(trecenaCycleId) {
  says: the digest binds whoever sends the call, and the function has no caller gate
  lines:
  - 381
  - 391
  for:
  - what
- id: payout
  source: '0xbc073b8e677da81bb516c7a3142c006746a9343a'
  file: Trecena.sol
  line: 701
  has: usdcToken.safeTransfer(warriorAddress, reward);
  says: ReceiveRewards pays a bettor's stake and winnings to the bettor itself
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbc073b8e677da81bb516c7a3142c006746a9343a'
  is: '0'
  says: the contract holds no USDC
  for:
  - what
  - whose
- id: volume
  call: '0xbc073b8e677da81bb516c7a3142c006746a9343a'
  fn: totalHistoricalVolume()(uint256)
  is: '0'
  says: no offering has ever been recorded
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc073b8e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title: the key holder can itself call ReadyObsidianKnife (no caller gate, caller = msg.sender
    is just signed) and vouch first, so approvals do not stop; unfixed: third-party does not hold; the signer can
    send the checking call, so the amended text covers it; pattern: PQ-17 is Fixed by vouch and nothing here is
    unfixed; the card belongs in fixed/ (the card was edited after this answer)'
- who: reader-199, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trecena approves bettors by a signature of an immutable key. PQ-17 notice, INFORMATIONAL, liveness.
    The refuter is right that the approval call has no caller gate, so the key holder could vouch and send approvals
    itself: I corrected the title, the second sentence, the caller check and the mechanism, which said approvals
    stop. Its second point, that this makes the card covered, does not follow: the owner''s 2026-12-19 ruling asks
    for a caller gate that reserves the call to the signers, and there is none, so unfixed third-party stays.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Trecena approves bettors by a signature of an immutable key. PQ-17 notice, INFORMATIONAL, liveness. The refuter is right that the approval call has no"
  claims: "a53a283a5433e6e3eaf31e044f5bd183165c1754159c2635f8c65f1b9b0a2b06"
related: []
---

## What happens

Trecena takes USDC bets only from wallets approved by a signature of one key fixed at deployment. If that key's account takes real code, the approvals bettors submit fail, and they cannot make it vouch. An EIP-7702 delegation still works. No bet was ever placed; it holds no USDC.

## Evidence

- [ReadyObsidianKnife](https://etherscan.io/address/0xbc073b8e677da81bb516c7a3142c006746a9343a#code) approves a wallet only when the signature recovers to the immutable TemploMayor key.

## Reviewer notes

### Mechanism

ReadyObsidianKnife, DisarmObsidianKnife and RearmObsidianKnife (Trecena.sol, lines 381-481) build an EIP-712 digest that binds msg.sender, the warrior, the cycle and an expiry, recover it with OpenZeppelin ECDSA.recover and require the result to equal TemploMayor, an immutable set in the constructor (lines 34, 151) to 0xb3920e6acdcd0dda351b629db678951fe865feff. Ready sets approvedUntilCycle, which _executeOffering (line 605) requires before SunOffering or MoonOffering takes USDC. Nothing restricts the caller: whoever the key names as caller sends the call. A bettor who submits a signature cannot make the key's account vouch, and no caller gate reserves the call to the key holder. The key holder could name itself as caller, vouch and send each approval itself; bettors depend on it doing so. ReceiveRewards (lines 664-704) pays a bettor's own winnings or refund to msg.sender with no signature, so funds already staked are not locked by the key. At the block totalHistoricalVolume is 0, the USDC balance is 0, and the key's account has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: the three knife functions call only ECDSA.recover and compare with TemploMayor (lines 401, 430, 471); no other function sets approvedUntilCycle.
- Ruled out: a setter or upgrade for the key: TemploMayor is immutable (line 34) and the address is not a proxy.
- Ruled out: locked funds: ReceiveRewards pays winnings to msg.sender without a signature (lines 678-701), and the contract holds 0 USDC and 0 ETH.
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA.recover, which forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
