---
id: hub2eth-897c27fa-rotate-signer-before-migrating
format: 2
title: "Users' tokens stay locked if the bridge's only validator takes real code"
status: confirmed
severity: CRITICAL
justification: "Users' deposits would be locked for good: only the validator's own signature pays them or names a new validator."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x897c27fa372aa730d4c75b1243e7ea38879194e2'
  name: Hub2Eth
  code: verified
  code_url: https://etherscan.io/address/0x897c27fa372aa730d4c75b1243e7ea38879194e2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 43357
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Sign a new validator set with updateValset, adding other keys, before the one validator's account takes real code."
evidence_level: source
checks:
- id: ecdsa
  source: '0x897c27fa372aa730d4c75b1243e7ea38879194e2'
  file: Hub2Eth.sol
  line: 641
  has: return _signer == ecrecover(messageDigest, _v, _r, _s);
  says: a signature counts only if ECDSA recovers the listed validator
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x897c27fa372aa730d4c75b1243e7ea38879194e2'
  file: Hub2Eth.sol
  lines:
  - 702
  - 705
  has: cumulativePower > _powerThreshold,
  says: signing validators must hold more than the threshold power
  for:
  - what
- id: rotate
  source: '0x897c27fa372aa730d4c75b1243e7ea38879194e2'
  file: Hub2Eth.sol
  lines:
  - 714
  - 781
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: updateValset installs a new validator set signed by the current one
  for:
  - action
- id: deposit
  source: '0x897c27fa372aa730d4c75b1243e7ea38879194e2'
  file: Hub2Eth.sol
  line: 1035
  has: IERC20(_tokenContract).safeTransferFrom(msg.sender, address(this), _amount);
  says: transferToChain pulls the depositing user's tokens into the bridge
  for:
  - what
  - whose
- id: events-now
  call: '0x897c27fa372aa730d4c75b1243e7ea38879194e2'
  fn: state_lastEventNonce()(uint256)
  is: '2104'
  says: 2,104 events at the block
  for:
  - what
- id: events-25m
  call: '0x897c27fa372aa730d4c75b1243e7ea38879194e2'
  fn: state_lastEventNonce()(uint256)
  at: 25000000
  is: '1885'
  says: 1,885 events at block 25,000,000
  for:
  - what
- id: valset-now
  logs: '0x897c27fa372aa730d4c75b1243e7ea38879194e2'
  topic: '0xb119f1f36224601586b5037da909ecf37e83864dddea5d32ad4e32ac1d97e62b'
  topics:
  - '0x00000000000000000000000000000000000000000000000000000000000000e5'
  from: 25904431
  to: 25904431
  has: 0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000363bb8fec4e54a686aeb29d7e1368b081487416a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ffffffff
  says: valset 229 is one validator, 0x363bb8fe…, with power 0xffffffff
  for:
  - action
  - justification
  - what
- id: valset-last-update
  call: '0x897c27fa372aa730d4c75b1243e7ea38879194e2'
  fn: state_lastValsetNonce()(uint256)
  is: '229'
  says: valset 229 is the current set at the block
  for:
  - action
  - what
- id: valset-before
  call: '0x897c27fa372aa730d4c75b1243e7ea38879194e2'
  fn: state_lastValsetNonce()(uint256)
  at: 25904430
  is: '228'
  says: valset 229 was installed at block 25,904,431
  for:
  - notes
- id: threshold
  call: '0x897c27fa372aa730d4c75b1243e7ea38879194e2'
  fn: state_powerThreshold()(uint256)
  is: '2863311530'
  says: the threshold is below the single validator's power and above zero
  for:
  - justification
  - what
- id: "x-batch-tx"
  tx: "0xafeb2794881ca26ecdf974a4668de4ceb1edf7b28f82256f826f84293d349e05"
  to: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  ok: true
  says: "a signed batch was paid in the window, so validators' public keys are on chain"
  for:
  - what
  - justification
  - notes
- id: "x-guardian-halt"
  source: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  file: "Hub2Eth.sol"
  line: 1073
  has: "require(msg.sender == guardian, \"permission denied\");"
  says: "only the guardian can call panicHalt, which sends chosen tokens to a safe address"
  for:
  - what
  - justification
  - notes
- id: "x-guardian-sweeps"
  source: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  file: "Hub2Eth.sol"
  line: 1077
  has: "token.safeTransfer(_safeAddress, token.balanceOf(address(this)));"
  says: "panicHalt sends the whole balance of each named token to the address the guardian gives"
  for:
  - what
  - justification
  - notes
- id: "x-guardian"
  call: "0x897c27fa372aa730d4c75b1243e7ea38879194e2"
  fn: "guardian()(address)"
  is: "0x70ad4814d105bfacc2426deb15b89626e9af53dd"
  says: "the guardian at the block"
  at: 26588000
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-897c27fa, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: there are no other validators: the current set (nonce 229) is one EOA, 0x363bb8fe…,
    with all the power (0xffffffff > 2,863,311,530); if it migrates unprepared nobody can replace it and only the
    guardian''s panicHalt moves the tokens. It should say the bridge''s only validator must rotate before migrating.;
    what-1 and title: they describe a set of validators above a threshold; the card should say one validator holds
    all the signing power, so its migration alone stops every batch, log (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hub2Eth (verified; the copy in use of the Hub2 code of 0x1c03d454): batches, logic calls and
    validator-set updates pass when validators above state_powerThreshold sign with ECDSA. A validator that takes
    real code stops counting: a migration notice (PQ-17), INFORMATIONAL (a row added in review). In use: 219 events
    since block 25,000,000. The refuter objected that the current set (nonce 229, installed at block 25,904,431,
    read from its ValsetUpdatedEvent) is one validator, 0x363bb8fe, holding all the power (0xffffffff, threshold
    2,863,311,530), so if it migrates unprepared nothing passes and no other validator can replace it; the reader
    agreed and rewrote the title, justification, action and first sentence with the refuter''s four checks, and
    removed the author''s open question that this answers. Impact stays liveness: the guardian can still move tokens
    out with panicHalt, no signature.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (Hub2Eth.sol:641) gates all paths; stored checkpoint equals valset 229 of one EOA 0x363bb8fe with power above threshold; updateValset (714-781) can rotate it"
  claims: "187781fb550985a09086a1e5e65739cf953de4741054176b67c504a772a368d7"
- who: "skylenet:T-01a2bcfc-a34a-7287-9ed6-e41bfd97c075, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One validator holds all power and signs updateValset; guardian panicHalt can send funds to a chosen address; no upgrade path; CRITICAL."
  claims: "c0b86c37933c8ff95494bbfbe43c803041a1bf88424fefcc215550caef09703e"
related: []
---

## What happens

The bridge holds users' tokens and pays them out only when validators above the threshold sign; one validator holds all the power. If its account takes real code, payouts stop, and so does the only way to name another validator. The guardian can move the tokens, but only to an address it chooses.

## Evidence

- [verifySig](https://etherscan.io/address/0x897c27fa372aa730d4c75b1243e7ea38879194e2#code) compares each validator's address with the address ECDSA recovers from its signature.

## Reviewer notes

### Mechanism

checkValidatorSignatures (Hub2Eth.sol, lines 667-707) calls verifySig (lines 632-642), which requires ecrecover to return the listed validator, and sums powers until above state_powerThreshold (2,863,311,530 at the block). updateValset (lines 714-781), submitBatch and submitLogicCall use it. updateValset stores a new validator checkpoint signed by the current set (line 777), so a key can be replaced without a code change. transferToChain pulls users' tokens into the contract (line 1035). state_lastEventNonce is 2,104 at the block and 1,885 at block 25,000,000; the valset nonce is 229. A relayer brings the validator's signature; users wait for the payout. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). No update path: the contract is not upgradeable, and only the validator's own signature changes the set. The guardian's panicHalt sends the tokens to an address it names. An owner's or guardian's own choice to pay is no way out for users (the census on #6055). CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: verifySig has none (lines 632-642).
- Ruled out: a direct call by a validator instead of a signature: updateValset, submitBatch and submitLogicCall require signatures whoever calls them.
- Ruled out: the guardian (an account with 52 transactions, no code) as an alternative: panicHalt (lines 1072-1079) only sends tokens to an address the guardian chooses; it replaces no validator and needs no signature, so users can't count on it.
- Ruled out: the quantum-exposure card hub2eth-897c27fa-validator-signatures is a different issue on this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: INFORMATIONAL to CRITICAL: the guardian's panicHalt pays the guardian's choice, not users, and nothing else replaces the validator (#6055).
