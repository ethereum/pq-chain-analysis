---
id: peggy-c735478e-rotate-signer-before-migrating
format: 2
title: Halted bridge's validators must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the validators' own signatures replace a key, and first the guardian has to lift the halt.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  name: Peggy
  code: verified
  code_url: https://etherscan.io/address/0xc735478ef7562ecc37662fc7c5e521eb835f9dab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Lift the halt with toggleHalt, then replace a validator's key with updateValset before its account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 66
  has: return _signer == ecrecover(messageDigest, _v, _r, _s);
  says: each validator signature is recovered with ecrecover and compared with the validator's address
  for:
  - evidence-1
  - what
- id: skip
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 110
  has: if (_v[i] != 0) {
  says: a validator with v = 0 is skipped and its power does not count
  for:
  - what
- id: nomatch
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 114
  has: '"Validator signature does not match."'
  says: a submitted signature that does not recover to the validator reverts the call
  for:
  - what
- id: threshold
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 129
  has: cumulativePower > _powerThreshold,
  says: the signing validators' power must exceed the threshold
  for:
  - evidence-1
  - what
- id: threshold-value
  call: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  fn: state_powerThreshold()(uint256)
  is: 2863311530
  says: the power threshold is 2,863,311,530
  for:
  - what
- id: batch-sigs
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 275
  has: checkValidatorSignatures(
  says: submitBatch checks the validator signatures
  for:
  - what
- id: valset-sigs
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 195
  has: checkValidatorSignatures(
  says: updateValset checks the current validators' signatures
  for:
  - evidence-2
  - justification
  - what
- id: payout
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 304
  has: IERC20(_tokenContract).safeTransfer(_destinations[i], _amounts[i]);
  says: submitBatch pays tokens to the batch's destinations
  for:
  - what
  - whose
- id: deposit
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 324
  has: IERC20(_tokenContract).safeTransferFrom(msg.sender, address(this), _amount);
  says: sendToHub pulls the depositing user's tokens into the bridge
  for:
  - whose
- id: anyone
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  lines:
  - 221
  - 222
  has: Anyone can call this function
  says: the source states that anyone may call submitBatch with the validators' signatures
  for:
  - what
- id: rotate
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 140
  has: function updateValset(
  says: updateValset takes a new validator set and the current set's signatures
  for:
  - evidence-2
- id: rotate-store
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 209
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: updateValset stores the new validator set's checkpoint
  for:
  - action
  - evidence-2
  - justification
- id: halted
  call: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  fn: halted()(bool)
  is: true
  says: the bridge is halted at the block
  for:
  - justification
  - what
- id: halt-guard
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 240
  has: require(!halted, "contract halted");
  says: submitBatch reverts while the bridge is halted
  for:
  - what
- id: valset-halt
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  line: 156
  has: require(!halted, "contract halted");
  says: updateValset reverts while the bridge is halted
  for:
  - action
  - justification
  - what
- id: toggle
  source: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  file: Peggy.sol
  lines:
  - 351
  - 355
  has: halted = !halted;
  says: toggleHalt lets the guardian flip the halt
  for:
  - action
  - justification
  - what
- id: guardian
  call: '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  fn: guardian()(address)
  is: '0x70ad4814d105bfacc2426deb15b89626e9af53dd'
  says: the guardian at the block
  for:
  - action
  - what
- id: guardian-code
  code: '0x70ad4814d105bfacc2426deb15b89626e9af53dd'
  is: empty
  says: the guardian is an account with no code
  for:
  - what
- id: guardian-nonce
  nonce: '0x70ad4814d105bfacc2426deb15b89626e9af53dd'
  is: 52
  says: the guardian has sent 52 transactions
  for:
  - action
  - what
- id: no-hub
  call: '0x8e9a29e7ed21db7c5b2e1cd75e676da0236dfb45'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  is: 0
  says: the bridge holds no HUB at the block
  for:
  - notes
- id: no-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  is: 0
  says: the bridge holds no USDT at the block
  for:
  - notes
- id: no-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc735478ef7562ecc37662fc7c5e521eb835f9dab'
  is: 0
  says: the bridge holds no WETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c735478e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action and justification: updateValset reverts while halted (line 156) and halted() is true;
    the card should say the guardian must lift the halt with toggleHalt before the set can rotate keys (the card
    was edited after this answer)'
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Peggy bridge; re-labelled from an upgrade-only signer to a set its own signatures replace, PQ-17,
    INFORMATIONAL, unfixed: third-party (#4627). Reader''s correction after the refuter: updateValset reverts while
    the bridge is halted, so the justification and the action now start with the guardian lifting the halt. The
    author''s questions are answered or dropped: the bridge holds none of the tokens an index lists except units
    of a test token, and an unknown team doesn''t hold a card back.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkValidatorSignatures compares ecrecover with each validator (66, 110-131); updateValset needs the set's signatures and reverts while halted (156)."
  claims: "f598c5818ba9636f5855391e1007df148283cb6c2dc3d26003843e764723a3fd"
related: []
---

## What happens

Payouts and validator set changes need ECDSA signatures of validators above a power threshold, and anyone may submit them. A validator whose account takes real code stops counting; users waiting on payouts cannot make it vouch. The bridge is halted; its guardian can restart it.

## Evidence

- The [verified source](https://etherscan.io/address/0xc735478ef7562ecc37662fc7c5e521eb835f9dab#code) compares each validator's address with ecrecover and needs their power to exceed the threshold.
- [updateValset](https://etherscan.io/address/0xc735478ef7562ecc37662fc7c5e521eb835f9dab#code) stores a new validator set when the current set signs it.

## Reviewer notes

### Mechanism

submitBatch (lines 223-314) and updateValset (140-217) are public with no caller check. Both require !halted, match the supplied valset against state_lastValsetCheckpoint and call checkValidatorSignatures (93-133): each validator with v != 0 goes through verifySig (56-67), which compares the stored validator address with ecrecover of the eth-signed hash and reverts on mismatch; powers must exceed state_powerThreshold (2,863,311,530). A submitter can pass v = 0 to skip a validator, so one whose account takes real code (ecrecover returns nothing) stops counting. submitBatch pays tokens to the batch's destinations (304); updateValset stores a new checkpoint signed by the current set (209), the only way to replace a validator. No proxy, no upgrade path. The guardian (an account with no code, nonce 52) can toggleHalt (351-355) and panicHalt (369-379), which halts and sends the full balance of listed tokens to an address it names. At the block halted and depositsStopped are both true. Under the amended text a validator could vouch only if its own code runs first in the submitter's transaction; the bridge users who wait on payouts are not the signers, so the card stays unfixed (third-party, ruling #4627: keys replaced only by the set's signatures).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for validators with code: verifySig is pure and only compares with ecrecover (line 66).
- Ruled out: Proxy or unused implementation: the tool reads no proxy slots and no DELEGATECALL; the contract has its own state (valset nonce 941,798, event nonce 2,311).
- Ruled out: Path closed for good: halted is true, but toggleHalt lets the guardian, an account with no code and 52 transactions, lift it.
- Ruled out: Direct path: no function pays tokens out without validator signatures except the guardian's panicHalt, which sweeps to the guardian's chosen address.
- Ruled out: Breaks by itself: no replay or fixed gas amount; the dossier has no scan data and the contract is halted, so no current transaction can fail under the change alone.
- Ruled out: Money at stake now: an index of token transfers lists 14 tokens sent to the bridge, the last in November 2021; at the block it holds none of 13 of them (HUB, USDT and WETH are checks here) and 10,000 units of a test token.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
