---
id: trecena-bc073b8e-fixed-signer
format: 2
title: Trecena's approval key cannot be replaced if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed key''s account takes real code, warriors lose their approvals; they cannot make it vouch or replace it.'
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
action: 'Keep the approval key''s account free of real code, or deploy a new contract with an approval key that can be replaced.'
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
  - justification
  - notes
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
- id: approves-param
  source: '0xbc073b8e677da81bb516c7a3142c006746a9343a'
  file: Trecena.sol
  line: 406
  has: approvedUntilCycle[kycApprovedAddress] = trecenaCycleId + APPROVAL_CYCLE_COUNT - 1;
  says: the approved wallet is a separate argument, not the caller
  for:
  - justification
  - notes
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
  note: 'kept: Trecena approves bettors by a signature of an immutable key. PQ-17 notice, INFORMATIONAL, liveness,
    covered (no unfixed). Correction by the reader: the first settlement kept third-party against the refuter, who
    was right. The approval call has no caller gate and names the approved wallet apart from the caller, so the
    key holder can send each approval and vouch, as the other Trecena cards on main read (#4348).'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok; ReadyObsidianKnife has no caller gate and approves a separate wallet argument, so the key holder can send it and vouch: covered, no unfixed"
  claims: "37580d706caa0d0862d858f80d0d0209bcdde4278f4d638c80da87704b862846"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the warrior or bettor sends the fixed key's approval and loses the entry; nobody who loses can make the immutable key vouch, and no function replaces it"
  claims: "6a12b3af2e94a172439323fa6b40058b6a7ecf1ba0497bebd83a7d5976095605"
related: []
---

## What happens

Trecena takes USDC bets only from wallets approved by a signature of one key, fixed at deployment. If that key's account takes real code, the approvals bettors send fail: they lose the entry, the key does not, and they cannot make it vouch. No bet was ever placed; it holds no USDC.

## Evidence

- [ReadyObsidianKnife](https://etherscan.io/address/0xbc073b8e677da81bb516c7a3142c006746a9343a#code) approves a wallet only when the signature recovers to the immutable TemploMayor key.

## Reviewer notes

### Mechanism

ReadyObsidianKnife, DisarmObsidianKnife and RearmObsidianKnife (Trecena.sol, lines 381-481) build an EIP-712 digest that binds msg.sender, the warrior, the cycle and an expiry, recover it with OpenZeppelin ECDSA.recover and require the result to equal TemploMayor, an immutable set in the constructor (lines 34, 151) to 0xb3920e6acdcd0dda351b629db678951fe865feff. Ready sets approvedUntilCycle, which _executeOffering (line 605) requires before SunOffering or MoonOffering takes USDC. Nothing restricts the caller. ReceiveRewards (lines 664-704) pays a bettor's own winnings or refund to msg.sender with no signature, so funds already staked are not locked by the key. At the block totalHistoricalVolume is 0, the USDC balance is 0, and the key's account has no code and nonce 0. Amended text: the warrior submits the approval and loses the entry when it fails; the key does not lose. The key's account could send approvals itself and vouch, but no warrior can make it do so, and no function replaces the key: unfixed third-party (patterns.md PQ-17; #4883).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: the three knife functions call only ECDSA.recover and compare with TemploMayor (lines 401, 430, 471); no other function sets approvedUntilCycle.
- Ruled out: a setter or upgrade for the key: TemploMayor is immutable (line 34) and the address is not a proxy.
- Ruled out: locked funds: ReceiveRewards pays winnings to msg.sender without a signature (lines 678-701), and the contract holds 0 USDC and 0 ETH.
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA.recover, which forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
