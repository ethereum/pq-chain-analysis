---
id: trecena-7bdd0e44-fixed-signer
format: 2
title: Trecena stops approving players if its fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed approval key takes real code; players who submit its signatures cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  name: Trecena
  code: verified
  code_url: https://etherscan.io/address/0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 20
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new contract with a replaceable signer if the approval key's account is to take real code.
evidence_level: source
checks:
- id: immutable
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: contracts/Trecena.sol
  line: 31
  has: address public immutable TemploMayor;
  says: the approval key is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: contracts/Trecena.sol
  line: 142
  has: TemploMayor = _TemploMayor;
  says: the key is set once, in the constructor
  for:
  - action
  - what
- id: recover
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: contracts/Trecena.sol
  line: 359
  has: address signer = ECDSA.recover(digest, signature);
  says: the approval signature is recovered with ECDSA
  for:
  - what
- id: check
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: contracts/Trecena.sol
  line: 360
  has: if (signer != TemploMayor) {
  says: ReadyObsidianKnife reverts unless the signer is TemploMayor
  for:
  - evidence-1
  - justification
  - what
- id: disarm
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: contracts/Trecena.sol
  line: 393
  has: if (signer != TemploMayor) {
  says: DisarmObsidianKnife reverts unless the signer is TemploMayor
  for:
  - evidence-1
  - what
- id: rearm
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: contracts/Trecena.sol
  line: 427
  has: if (signer != TemploMayor) {
  says: RearmObsidianKnife reverts unless the signer is TemploMayor
  for:
  - evidence-1
  - what
- id: approve
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: contracts/Trecena.sol
  line: 366
  has: trecenaCycles[trecenaCycleId + i].isApproved[kycApprovedAddress] = true;
  says: a valid signature approves the player for the following cycles
  for:
  - what
- id: gate
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: contracts/Trecena.sol
  line: 466
  has: if (!trecenaCycles[trecenaCycleId].isApproved[warriorAddress]) revert WarriorNotApprovedForTrecenaCycle();
  says: an offering needs the player's approval for the current cycle
  for:
  - what
- id: caller
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: contracts/Trecena.sol
  lines:
  - 346
  - 349
  has: msg.sender,
  says: the signed message names the caller, and no check limits who the caller is
  for:
  - justification
  - what
- id: ozzero
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty recovery is an error, never a match
  for:
  - what
- id: receive
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: contracts/Trecena.sol
  line: 522
  has: address warriorAddress = msg.sender;
  says: ReceiveRewards pays the caller's own offerings, with no signature
  for:
  - evidence-3
  - whose
- id: pay
  source: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  file: contracts/Trecena.sol
  line: 545
  has: usdcToken.safeTransfer(warriorAddress, reward);
  says: the reward or refund is sent to the caller
  for:
  - evidence-3
- id: mayor
  call: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  fn: TemploMayor()(address)
  is: '0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97'
  says: the approval key at the block
  for:
  - evidence-2
- id: mayorcode
  code: '0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97'
  is: empty
  says: the approval key's account has no code
  for:
  - evidence-2
- id: mayornonce
  nonce: '0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97'
  is: 0
  says: the approval key's account has never sent a transaction, so others submit its signatures
  for:
  - evidence-2
  - justification
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  is: 19800000
  says: the contract holds 19.8 USDC
  for:
  - evidence-2
  - whose
- id: volume
  call: '0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb'
  fn: totalHistoricalVolume()(uint256)
  is: 19800000
  says: net offerings so far total 19.8 USDC, the amount held
  for:
  - evidence-2
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7bdd0e44, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trecena approves, disarms and rearms players only on a signature that recovers to the immutable TemploMayor
    key (lines 360, 393, 427); the signed message names the caller and nothing restricts who calls. PQ-17 INFORMATIONAL
    liveness notice, unfixed third-party per the 2026-12-19 ruling on users who submit a fixed key''s signatures.
    No funds lock: ReceiveRewards pays the caller with no signature. Refuter agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: immutable TemploMayor in all three approval functions, no caller gate, ReceiveRewards pays without signature, 19.8 USDC as read."
  claims: "121919241006a7b92795108d47f4e5a2f8788121406e1f3f303a143512d86a05"
related: []
---

## What happens

Only approved players can offer USDC, and only a signature of one key fixed at deployment approves, disarms or rearms a player. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Players submit its signatures and cannot make it vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb#code) compares the recovered signer with the immutable TemploMayor in all three approval functions.
- The [approval key](https://etherscan.io/address/0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97) has no code and has sent no transaction; the contract holds 19.8 USDC of offerings.
- [ReceiveRewards](https://etherscan.io/address/0x7bdd0e44f9e8ac6a620da5968c11d244d0a241bb#code) pays a player's offerings back to the caller with no signature.

## Reviewer notes

### Mechanism

ReadyObsidianKnife, DisarmObsidianKnife and RearmObsidianKnife (lines 338-437) hash an EIP-712 message naming msg.sender as caller, the player, the cycle and an expiry block, recover it with OpenZeppelin ECDSA.recover and revert unless the signer equals the immutable TemploMayor, set once in the constructor (lines 31, 142). Ready and Rearm set isApproved for 13 cycles; Disarm clears it and sets isRevoked. SunOffering and MoonOffering (via _executeOffering, line 466) require isApproved for the current cycle. No other function writes isApproved or isRevoked, and the contract has no owner, setter or upgrade path. ReceiveRewards (lines 508-548) pays msg.sender its offering or winnings after the cycle ends, with no signature. Under EIP-8151, once TemploMayor's account has real code, ecrecover returns nothing, ECDSA.recover reverts on the zero address (ECDSA.sol line 149), and no new approval, disarm or rearm passes. At block 26,438,999 TemploMayor is 0x3602...fd97, an account with no code and nonce 0; the current cycle is 390; the contract holds 19,800,000 USDC units, equal to totalHistoricalVolume, so offerings were made and are unclaimed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the three functions call only ECDSA.recover (lines 359, 392, 426).
- Ruled out: an empty answer taken as a match: ECDSA.recover reverts when ecrecover returns the zero address (ECDSA.sol line 149), and TemploMayor is not zero.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards the available gas, so nothing breaks with nobody migrating.
- Ruled out: locked funds: ReceiveRewards returns offerings to the player's own call without any signature (lines 522, 545), so only new approvals and revocations stop.
- Ruled out: a way to replace the key: TemploMayor is immutable and the source has no owner, setter or upgrade function; the tool read no proxy slot and no owner().
- Ruled out: covered by the vouch: nothing gates who sends an approval, and the key's account has nonce 0, so players send them; the key holder could send an approval itself naming its own address as caller and vouch, but the card follows the ruling for users who submit a fixed key's signatures (third-party).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
