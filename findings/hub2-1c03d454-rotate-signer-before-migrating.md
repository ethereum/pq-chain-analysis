---
id: hub2-1c03d454-rotate-signer-before-migrating
format: 2
title: "Deposits to this bridge stay locked if enough of its validators take real code"
status: confirmed
severity: CRITICAL
justification: "Users' deposits would be locked for good: a payout and a new validator set both need the same validators to sign."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  name: Hub2
  code: verified
  code_url: https://etherscan.io/address/0x1c03d454272382aaff97b46fe0f6cd66a65857c1#code
  copies: 2
  family: dc0e406338c9b926bb8b1a017ac235b3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Sign new keys into the set with updateValset before the validators' accounts take real code, or retire the bridge."
evidence_level: source
checks:
- id: ecdsa
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  line: 599
  has: return _signer == ecrecover(messageDigest, _v, _r, _s);
  says: a signature counts only if ECDSA recovers the listed validator
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  lines:
  - 660
  - 663
  has: cumulativePower > _powerThreshold
  says: signing validators must hold more than the threshold power
  for:
  - what
- id: rotate
  source: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  file: Hub2.sol
  lines:
  - 672
  - 743
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: updateValset installs a new validator set signed by the current one
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: events-now
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: state_lastEventNonce()(uint256)
  is: '2'
  says: one event since deployment at the block
  for:
  - what
- id: events-2022
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: state_lastEventNonce()(uint256)
  at: 14000000
  is: '2'
  says: the same count in January 2022
  for:
  - what
- id: events-before
  call: '0x1c03d454272382aaff97b46fe0f6cd66a65857c1'
  fn: state_lastEventNonce()(uint256)
  at: 13727844
  is: '1'
  says: no event before block 13,727,845, the valset update
  for:
  - what
- id: "x-sweep-fn"
  source: "0x1c03d454272382aaff97b46fe0f6cd66a65857c1"
  file: "Hub2.sol"
  line: 1030
  has: "function panicHalt(address[] memory _tokenContracts, address _safeAddress) public {"
  says: "panicHalt takes the tokens and the address, and requires the guardian"
  for:
  - what
  - justification
  - notes
- id: "x-sweep"
  source: "0x1c03d454272382aaff97b46fe0f6cd66a65857c1"
  file: "Hub2.sol"
  line: 1035
  has: "token.safeTransfer(_safeAddress, token.balanceOf(address(this)));"
  says: "panicHalt sends the whole balance of each listed token to an address the guardian names"
  for:
  - what
  - justification
  - notes
- id: "x-sweep-call"
  call: "0x1c03d454272382aaff97b46fe0f6cd66a65857c1"
  fn: "panicHalt(address[],address)()"
  args: [["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"], "0x000000000000000000000000000000000000bebe"]
  from: "0x70ad4814d105bfacc2426deb15b89626e9af53dd"
  is: []
  says: "the guardian calls panicHalt at the block and the call succeeds"
  at: 26700000
  for:
  - what
  - justification
  - notes
- id: "x-sweep-no"
  call: "0x1c03d454272382aaff97b46fe0f6cd66a65857c1"
  fn: "panicHalt(address[],address)()"
  args: [["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"], "0x000000000000000000000000000000000000bebe"]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "permission denied"
  says: "panicHalt reverts for an account that is not the guardian"
  at: 26700000
  for:
  - what
  - justification
  - notes
- id: open-deposit
  source: "0x1c03d454272382aaff97b46fe0f6cd66a65857c1"
  file: "Hub2.sol"
  lines: [986, 1004]
  has: "IERC20(_tokenContract).safeTransferFrom(msg.sender, address(this), _amount);"
  says: "any user can deposit; the function has no pause and no end"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c03d454, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hub2, a Gravity-style bridge: batches, logic calls and validator-set updates pass when validators
    above the power threshold sign with ECDSA, and updateValset replaces keys. A validator that takes real code
    stops counting: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL. Dormant: it holds no
    ETH and its validator set changed once, at block 13,727,845, with nothing since; the row''s value belongs to
    its copy 0x897c27fa, which is a row of its own. The guardian can only move tokens out with panicHalt. The refuter
    agreed (checkpoint recomputed from the last ValsetUpdated log). Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (Hub2.sol:599) compares each stored validator with ecrecover; updateValset (672-743) replaces the set; valset nonce 0 to 3 at block 13,727,845, event nonce 2 since"
  claims: "64abdb5ca6fae76638c61d433cf33cdf4c7ecbf50cf8ca2af04a860ce8596e31"
- who: "skylenet:T-01a2bd51-1456-749d-95db-52eea9b75d1c, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig ecrecover threshold; updateValset needs same signers; no deposits yet; panicHalt guardian-only; PQ-5 card is a different issue."
  claims: "141c18b5c68a868a684b481d0599ffcec41830f2cf67c14fa57474de35380df2"
related: []
---

## What happens

Anyone can deposit tokens into this bridge, and it pays out only when validators above the power threshold sign. A new set needs the same signatures. If too many take real code, both stop for good. It has had no deposit yet, but deposits are open. The guardian can move the tokens, to its own choice.

## Evidence

- [verifySig](https://etherscan.io/address/0x1c03d454272382aaff97b46fe0f6cd66a65857c1#code) compares each validator's address with the address ECDSA recovers from its signature.

## Reviewer notes

### Mechanism

checkValidatorSignatures (Hub2.sol, lines 625-667) calls verifySig (lines 590-600), which requires ecrecover to return the listed validator, and sums the powers until above state_powerThreshold. updateValset (lines 672-743) and submitBatch use it; updateValset stores a new validator checkpoint signed by the current set, so a key can be replaced without a code change. state_lastEventNonce is 2 at the block and at block 14,000,000, and 1 just before block 13,727,845: one valset update, no batch or deposit since. A relayer brings the validators' signatures; users wait for the payout. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). No update path: the contract is not upgradeable, and only signatures change the set. The guardian's panicHalt sends tokens to an address it names. An owner's or guardian's own choice to pay is no way out for users (the census on #6055). Empty today, but transferToChain has no pause or end, so the next deposit is caught: rated like the same design in use, CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for validators with code: verifySig has none (lines 590-600).
- Ruled out: a guardian bypass of signatures: panicHalt only sends tokens to a safe address chosen by the guardian; it does not replace validators.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: INFORMATIONAL to CRITICAL: deposits are open, and the guardian's panicHalt is no way out for users (#6055).
