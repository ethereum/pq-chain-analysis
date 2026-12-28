---
id: degens-888888e8-fixed-signer
format: 2
title: 'Bettors lose winnings if a match''s graders take real code'
status: candidate
severity: CRITICAL
justification: 'If too many graders take real code, winners get only the cancel price; they can''t make one vouch and none can change.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x888888e88e027e5585fa504954dad6246271aa81'
  name: Degens
  project: degens
  code: verified
  code_url: https://etherscan.io/address/0x888888e88e027e5585fa504954dad6246271aa81#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
unfixed: third-party
action: Submit each open match's graded result with claim before a grader's account takes real code, and name other
  graders for new matches.
evidence_level: source
checks:
- id: matchid
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 330
  has: uint matchId = uint(keccak256(abi.encodePacked(witness, graderQuorum, graderFee, graders)));
  says: the graders are hashed into the match id, so they are fixed for the match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: grader-sig
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 348
  has: address signer = ecrecoverPacked(messageHash, sigs[i][0], sigs[i][1]);
  says: each grader signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: grader-match
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 349
  has: require(signer == graders[i], "DERR_BAD_GRADER_SIG");
  says: the recovered signer must equal the grader named in the match
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 355
  has: require(validated >= graderQuorum, "DERR_INSUFFICIENT_GRADERS");
  says: the result needs the grader quorum
  for:
  - justification
  - what
- id: claim-open
  call: '0x888888e88e027e5585fa504954dad6246271aa81'
  fn: claim(bytes32,uint256,uint256,address[],uint32,uint256[2][],uint256[])
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1
  - 0
  - - '0x0000000000000000000000000000000000000001'
  - 0
  - - - 1
      - 0
  - []
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: DERR_BAD_GRADER_SIG
  says: a non-grader caller reaches the grader signature check and reverts on a bad signature
  for:
  - action
  - justification
  - what
- id: recover
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  lines:
  - 380
  - 392
  has: m.finalPrice = uint32(cancelPrice);
  says: after its recovery time a match settles at its cancel price with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: process
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 369
  has: processClaims(matchId, targets);
  says: claim finalizes the match and then pays its positions
  for:
  - what
- id: payout
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 427
  has: require(IERC20Token(token).transfer(addr, uint(delta)), "DERR_TOKEN_TRANSFER_FAIL");
  says: a position is paid by transferring tokens to its holder
  for:
  - justification
  - what
- id: no-1271
  selector: '0x888888e88e027e5585fa504954dad6246271aa81'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  selector: '0x888888e88e027e5585fa504954dad6246271aa81'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x888888e88e027e5585fa504954dad6246271aa81'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-3
- id: no-proxy
  storage: '0x888888e88e027e5585fa504954dad6246271aa81'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so the address is not a proxy
  for:
  - notes
- id: project
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 1
  has: Degens Protocol (C) degens.com
  says: the verified source names Degens Protocol and degens.com
  for:
  - project
- id: no-owner
  selector: '0x888888e88e027e5585fa504954dad6246271aa81'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: no-admin
  selector: '0x888888e88e027e5585fa504954dad6246271aa81'
  fn: admin()
  absent: true
  says: the code has no admin function
  for:
  - notes
- id: ecrecover
  source: '0x888888e88e027e5585fa504954dad6246271aa81'
  file: Degens.sol
  line: 679
  has: return ecrecover(hash, uint8(27 + (sv >> 255)), bytes32(r), bytes32(sv & ((1<<255) - 1)));
  says: the recovery calls the precompile directly with all gas
  for:
  - notes
- id: "who-sends"
  source: "0x888888e88e027e5585fa504954dad6246271aa81"
  file: "Degens.sol"
  line: 329
  has: "function claim(bytes32 witness, uint256 graderQuorum, uint256 graderFee, address[] calldata graders, uint32 finalPrice, uint256[2][] calldata sigs, uint256[] calldata targets) external {"
  says: "claim has no gate on its sender: a bettor brings the graders' signatures"
  for:
  - what
  - justification
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-888888e8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the match settles at its cancel price only if the quorum fails without the migrated grader
    and only after its recovery time; with enough other graders claim still finalizes at the graded finalPrice (Degens.sol
    355), and recoverFunds waits for recoveryTime (387). Say ''if the quorum fails, the match settles at its cancel
    price after its recovery time''.; title: ''if a grader takes real code'' overstates it; the loss needs the grader
    to be needed for the quorum, since claim accepts any validat (the card was edited after this answer)'
- who: reader-196, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Degens is a PQ-17 migration notice (INFORMATIONAL, liveness): claim settles a match when a quorum
    of the graders fixed in its matchId sign the result with ECDSA; bettors submit the signatures and cannot make
    a migrated grader vouch (unfixed third-party), and if the quorum then fails the match settles at its cancel
    price after its recovery time. Refuter disagreed on what-1, title and justification (the loss needed the quorum-fails
    and recovery-time condition); I corrected all three and cited the recover check. Refuter''s answer kept as refute-before-edit.json.
    A maker-order path is a separate notice (entry by own signature), row added.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim settles on a quorum of fixed graders' ECDSA signatures; if a needed grader's account has real code the quorum fails and the match settles at cancel price after recovery time; checks pass."
  claims: "69940a63282d84ec45eac6a3440d1d0e8a5e8fd0fe672a19bcdaa21beafeb229"
- who: "skylenet:T-01a2bcc5-a7da-72ae-b313-1e44bd3df342, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Degens.sol hashes graders into matchId, recovers each with ecrecoverPacked and requires quorum; recoverFunds settles at cancelPrice after recoveryTime, with no setter or upgrade."
  claims: "1a47dc954ae8c2a8a8b6b877ad7befd1c6f0e8ffa6c429a0906853434c176273"
related: []
---

## What happens

Degens pays a match out when enough of the graders named in it sign the result with ECDSA. If too many of them take real code, no result counts, and after its recovery time the match settles at its cancel price: winners lose the rest. Bettors can't make a grader vouch, and none can be replaced.

## Evidence

- [claim](https://etherscan.io/address/0x888888e88e027e5585fa504954dad6246271aa81#code) recovers each grader signature with ECDSA and requires it to equal the grader named in the match id.
- [recoverFunds](https://etherscan.io/address/0x888888e88e027e5585fa504954dad6246271aa81#code) lets a bettor settle an unfinalized match at its cancel price after its recovery time, with no signature.
- [The deployed code](https://etherscan.io/address/0x888888e88e027e5585fa504954dad6246271aa81#code) has no ERC-1271 signature check and no upgrade function.

## Reviewer notes

### Mechanism

claim (Degens.sol 329-370) hashes witness, graderQuorum, graderFee and the graders list into matchId (line 330), so a match's graders are fixed when its orders are signed. It recovers each non-empty grader signature over (contract, matchId, finalPrice) with ecrecoverPacked (348) and requires it to equal graders[i] (349), then requires validated >= graderQuorum (355). processClaims pays positions by token transfer (369, 491, 427). If graders whose accounts took real code leave the quorum short, recoverFunds (380-395) lets a caller finalize the match at cancelPrice once recoveryTime has passed (387, 391). The contract has no owner, no upgrade function and no ERC-1271 path. Rated CRITICAL: people who did nothing would lose money they had won, and no update path exists. What the contract holds today doesn't set the rating. degens-88888888 is the same design.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for graders with code: claim recovers with ecrecoverPacked directly (348) and the code has no isValidSignature selector.
- Ruled out: funds locked for good: recoverFunds needs no signature and settles an unfinalized match at cancelPrice after its recovery time (380-395).
- Ruled out: a signature others already acted on (PQ-15): the grader signature is used in the same claim call that pays; until then a grader can withhold it without migrating.
- Ruled out: a setter that replaces a match's graders: matchId commits the graders list (330), no function changes it, and the code has no upgrade function.
- Ruled out: order makers: unpackOrder requires each order's signature to recover to its maker (170) with no ERC-1271; a maker whose account takes real code loses only the signed order and cannot fill its own order through trade() (534), a separate notice (entry by own signature).
- Ruled out: the address is the contract itself, not a proxy: the EIP-1967 implementation slot is zero and no upgrade function exists.
- Ruled out: a caller gate: claim is external and takes no access control; a non-grader caller reaches the grader signature check (claim-open).
- Ruled out: an EIP-7702 delegation at a grader: EIP-8151 still recovers a delegation indicator, so only real code at the grader's account fails the check.
- Ruled out: the amended vouch: only the grader's own code can write it, and a bettor's claim never calls the grader's account (346-353); a grader that sends claim itself could vouch, but the bettor who submits the claim cannot make it do so, so the card is unfixed: third-party.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL: winners who did nothing lose what they won, and nothing replaces a grader (#6011).
