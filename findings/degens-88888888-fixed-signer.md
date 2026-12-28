---
id: degens-88888888-fixed-signer
format: 2
title: 'Bettors lose winnings if a match''s graders take real code'
status: confirmed
severity: CRITICAL
justification: 'If too many graders take real code, winners get only the cancel price; they can''t make one vouch and none can change.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  name: Degens
  project: degens
  code: verified
  code_url: https://etherscan.io/address/0x8888888883585b9a8202db34d8b09d7252bfc61c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 39730
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-loss
unfixed: third-party
action: Submit graded results of open matches with claim before a grader's account takes real code, and name other
  graders for new matches.
evidence_level: source
checks:
- id: grader-sig
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  lines:
  - 365
  - 366
  has: require(signer == graders[i], "DERR_BAD_GRADER_SIG");
  says: each grader signature is recovered with ECDSA and must equal the grader named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: matchid
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  line: 347
  has: uint matchId = uint(keccak256(abi.encodePacked(witness, graderQuorum, graderFee, graders)));
  says: the graders are part of the match id, so they are fixed for the match
  for:
  - action
  - evidence-1
  - what
- id: quorum
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  line: 372
  has: require(validated >= graderQuorum, "DERR_INSUFFICIENT_GRADERS");
  says: the result needs the grader quorum
  for:
  - justification
  - what
- id: recover
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  lines:
  - 408
  - 412
  has: m.finalPrice = uint32(cancelPrice);
  says: after the recovery time an unfinalized match settles at its cancel price without signatures
  for:
  - evidence-2
  - justification
  - what
- id: payout
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  line: 448
  has: IERC20Token(token).transfer(addr, uint(delta))
  says: positions are paid out to the bettors from the contract's tokens
  for:
  - what
  - whose
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  is: '39681566210418844119782'
  says: the contract holds about 39,682 DAI
  for:
  - whose
- id: project
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  line: 1
  has: Degens Protocol (C) degens.com
  says: the verified source names Degens
  for:
  - project
  - what
- id: claim-recover
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  lines:
  - 351
  - 366
  has: address signer = ecrecoverPacked(messageHash, sigs[i][0], sigs[i][1]);
  says: an unfinalized match's grader signatures are recovered when claim is called
  for:
  - action
- id: claim-open
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  lines:
  - 344
  - 345
  has: emit LogRequestClaim(msg.sender);
  says: claim is external with no caller check
  for:
  - action
- id: recover-final
  source: '0x8888888883585b9a8202db34d8b09d7252bfc61c'
  file: Degens.sol
  lines:
  - 407
  - 412
  has: m.finalPrice = uint32(cancelPrice);
  says: after the recovery time anyone finalizes the match at its cancel price
  for:
  - justification
- id: "who-sends"
  source: "0x8888888883585b9a8202db34d8b09d7252bfc61c"
  file: Degens.sol
  line: 344
  has: "function claim(bytes32 witness, uint256 graderQuorum, uint256 graderFee, address[] calldata graders, uint32 finalPrice, uint256[2][] calldata sigs, uint256[] calldata targets) external {"
  says: "claim has no gate on its sender: a bettor brings the graders' signatures"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88888888, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title and action: signing results before migrating is not enough, because claim checks the grader
    signature when the result is submitted (lines 351-366); the card should say to finalize open matches on chain
    with claim before a grader''s account takes code; justification: bettors do not only wait; after the recovery
    time the match pays at its cancel price instead of the graded result (lines 412, 496), so winners get less than
    the result would pay (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Degens (verified): a match pays out when a quorum of the graders fixed in its match id sign the
    result, recovered with ECDSA when claim is called (lines 351-366); there is no ERC-1271 path. A grader that
    takes real code stops counting: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL; nothing
    is locked, since after its recovery time anyone finalizes a match at its cancel price. The refuter objected
    that signing results before migrating is not enough (claim recovers the signatures at submission) and that bettors
    do not just wait (they get the cancel price, not the result). The reader agreed and corrected the title, justification
    and action with the refuter''s three checks. Order makers'' signatures are also ECDSA-only but makers can trade
    as takers; noted under ruled out. The last recovery was near block 22,704,885 by the dossier''s lead, which
    no check backs, so the card says nothing of dormancy.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ecrecover == graders[i] fixed in matchId (Degens.sol 347, 365-366) and the quorum (372); recoverFunds (399-417) settles only at cancelPrice after recoveryTime"
  claims: "4c29ff9b322e9dc77eb7c6c0e059c1d39d0a44d395aed1ab13d20081e5e7973a"
- who: "skylenet:T-01a2bcfc-a34a-7287-9ed6-e41bfd97c075, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Graders fixed in matchId; recoverFunds settles at cancel price so winners lose the remainder; no owner/upgrade; DAI 39,681.57; CRITICAL."
  claims: "a04ff1b8d13bcfccc063862db8699297acdf17ec05e5515e459428a4156fb633"
related: []
---

## What happens

Degens holds bettors' stakes and pays a match out when enough of the graders named in it sign the result with ECDSA. If too many of them take real code, no result counts, and after a while the match settles at its cancel price: winners lose the rest. Bettors can't make a grader vouch.

## Evidence

- [claim](https://etherscan.io/address/0x8888888883585b9a8202db34d8b09d7252bfc61c#code) recovers each grader signature with ECDSA and requires it to match the grader named in the match id.
- [recoverFunds](https://etherscan.io/address/0x8888888883585b9a8202db34d8b09d7252bfc61c#code) lets anyone settle an ungraded match at its cancel price once its recovery time has passed.

## Reviewer notes

### Mechanism

claim (Degens.sol 344-387) hashes witness, graderQuorum, graderFee and the graders list into the matchId (line 347), so a match's graders are fixed when its orders are signed and no function changes them. It recovers each non-empty grader signature over (contract, matchId, finalPrice) and requires it to equal graders[i] (365-366), then requires validated >= graderQuorum (372). processClaims pays positions out by transfer (448). If graders that moved to real code leave the quorum short, recoverFunds (399-417) lets anyone finalize the match at cancelPrice once recoveryTime has passed. The contract has no owner and no upgrade path. It held 39,681.57 DAI at the block. A bettor brings the graders' signatures. The graders are part of the match id, so no function replaces one: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: people who did nothing lose money they had won, and no update path exists. degens-888888e8 is the same design, still rated INFORMATIONAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for graders with code: claim has none (lines 363-370).
- Ruled out: funds locked: recoverFunds needs no signature and settles any unfinalized match after its recovery time (lines 399-417).
- Ruled out: a signature others already acted on (PQ-15): the grader signature is used in the same claim call that pays; until then a grader can withhold it without migrating.
- Ruled out: order makers: each order must recover to its maker (line 176) with no ERC-1271; a maker with real code loses only the signed order, and can still trade directly as taker through trade(). A separate notice if the reader wants one.
- Ruled out: the latest call in the dossier (tx 0x36a8a9a04341442037784408e1d6ea5c2ea35a427b2f8d599fc984ea28afd114, claimFinalized) succeeded and made no recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
