---
id: simplepaymentlinkv3-f4e361fc-signed-shortcut-lost
format: 2
title: Payment link depositors lose signed claims if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor takes real code; it can already reclaim its deposit itself, so migrating
  locks nothing.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  name: SimplePaymentLinkV3
  project: bitcoin-com
  code: verified
  code_url: https://etherscan.io/address/0xf4e361fccf42525b8bb4ca8141c55523cfcb1758#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2194
  whose: users
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Let recipients claim open direct links, or wait for their deadline, before moving a depositor account to
  real code.
evidence_level: source
checks:
- id: author
  source: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  file: contract/SimplePaymentLinkV3.sol
  line: 13
  has: /// @author Bitcoin.com
  says: the verified source names Bitcoin.com as its author
  for:
  - project
  - what
- id: recipient
  source: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  file: contract/SimplePaymentLinkV3.sol
  line: 239
  has: if (recipient != msg.sender) revert NotAuthorizedRecipient();
  says: the caller must be the recipient named in the claim; nothing excludes the depositor
  for:
  - evidence-1
  - justification
  - what
- id: selfclaim
  source: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  file: contract/SimplePaymentLinkV3.sol
  lines:
  - 239
  - 252
  has: if (signer != dep.depositor) revert InvalidSignature();
  says: claimDirect checks the caller and the signer but never that the recipient differs from the depositor
  for:
  - justification
- id: feerate
  call: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  fn: feeRateBps()(uint16)
  is: '0'
  says: no fee is taken on a claim at the block
  for:
  - justification
- id: feecap
  source: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  file: contract/SimplePaymentLinkV3.sol
  line: 741
  has: if (_feeRateBps > 500) {
  says: the fee can never exceed 5%
  for:
  - justification
- id: expire
  source: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  file: contract/SimplePaymentLinkV3.sol
  line: 247
  has: if (block.timestamp > depDeadline) revert Expired();
  says: a direct claim works only until the deposit's deadline
  for:
  - notes
- id: recover
  source: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  file: contract/SimplePaymentLinkV3.sol
  line: 251
  has: address signer = ECDSA.recover(digest, signature);
  says: the claim's signature is recovered with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  file: contract/SimplePaymentLinkV3.sol
  line: 252
  has: if (signer != dep.depositor) revert InvalidSignature();
  says: the recovered address must be the depositor, else the claim reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  file: contract/SimplePaymentLinkV3.sol
  lines:
  - 280
  - 289
  has: if (block.timestamp <= dep.deadline) {
  says: the depositor takes an unclaimed deposit back by a direct call after the deadline
  for:
  - action
  - evidence-2
  - justification
  - what
- id: anon
  source: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  file: contract/SimplePaymentLinkV3.sol
  line: 498
  has: if (keccak256(abi.encodePacked(_secret)) != dep.commitment) {
  says: anonymous links are claimed with a secret, not a signature
  for:
  - evidence-3
- id: nextdirect
  call: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  fn: nextDirectId()(uint256)
  is: '0'
  says: no direct deposit has been made at the block
  for:
  - evidence-3
  - what
- id: nextanon
  call: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  fn: nextAnonId()(uint256)
  is: '86'
  says: 86 anonymous deposits have been made
  for:
  - evidence-3
- id: reserved
  call: '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  fn: totalReservedETH()(uint256)
  is: '80205360000000000'
  says: deposits reserve 0.0802 ETH
  for:
  - evidence-3
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  is: '80205360000000000'
  says: the ETH balance equals what deposits reserve
  for:
  - evidence-3
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4e361fccf42525b8bb4ca8141c55523cfcb1758'
  is: '2051324100'
  says: the contract holds 2,051.32 USDT
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f4e361fc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: taken-back: the depositor can already void a recipient''s claim without migrating by signing
    Claim(id, itself, deadline) and calling claimDirect itself before the deadline (no check recipient != depositor;
    fee 0), so the card should be a migration notice (INFORMATIONAL, PQ-19 as the old row), not PQ-15 CRITICAL;
    justification and what-2: migrating is not what lets the depositor take the deposit back; the self-claim already
    does, so the recipient never had a claim the depositor could not void (the card was edited after this answer)'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SimplePaymentLinkV3 (Bitcoin.com): direct links are claimed with the depositor''s ECDSA signature.
    The author first rated it PQ-15 CRITICAL; the refuter showed the depositor can already sign a claim naming itself
    and take the deposit back (fee 0, cap 5%), so migrating adds nothing. Reader corrected it back to an INFORMATIONAL
    PQ-19 notice with self-claim checks; no direct link exists at the block.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimDirect requires ECDSA.recover == depositor with no ERC-1271 (SimplePaymentLinkV3.sol:251-252); withdrawDirect (271-310) repays the depositor directly after the deadline; nextDirectId is 0."
  claims: "c6126fbdd7ba2a7b9fd886bd03d92f507920196dc0d861774e5ab7eb8f92ceee"
related: []
---

## What happens

Bitcoin.com's payment links pay a recipient from a deposit when the depositor's ECDSA-signed claim names it. A depositor whose account takes real code loses signed claims, but still withdraws by a direct call after the deadline. No direct link exists at the block.

## Evidence

- [claimDirect](https://etherscan.io/address/0xf4e361fccf42525b8bb4ca8141c55523cfcb1758#code) pays the caller named in the claim only if the depositor's ECDSA signature recovers; it has no ERC-1271 path.
- [withdrawDirect](https://etherscan.io/address/0xf4e361fccf42525b8bb4ca8141c55523cfcb1758#code) returns an unclaimed deposit to its depositor by a direct call once the deadline has passed.
- [The contract](https://etherscan.io/address/0xf4e361fccf42525b8bb4ca8141c55523cfcb1758#readContract) holds 0.08 ETH and 2,051 USDT from 86 anonymous links, which need no signature; it has no direct link.

## Reviewer notes

### Mechanism

claimDirect (lines 230-269) requires the caller to be the recipient (line 239), the deposit unclaimed and not past its deadline (line 247), then recovers the EIP-712 Claim(id, recipient, deadline) signature with OpenZeppelin ECDSA.recover (line 251) and requires the depositor (line 252). Nothing requires the recipient to differ from the depositor, so before the deadline a depositor can sign a claim naming itself and take the deposit back, less the fee, which is 0 at the block and capped at 5% (line 741). A recipient holding a signed link therefore never relies on a deposit the depositor could not already take back without migrating; migrating adds nothing for the depositor. Under EIP-8151 a depositor whose account has real code recovers to nothing: its links stop paying recipients and its self-claim stops, while withdrawDirect (lines 271-310) still returns the deposit by a direct call after the deadline (line 288). The contract is not upgradeable; admin roles only set the fee and rescue ETH beyond totalReservedETH (lines 784-786). At the block nextDirectId is 0: no direct deposit has ever been made; all 86 deposits are anonymous, claimed by a secret (line 498) with no signature. totalReservedETH equals the ETH balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated signature-rechecked finding: before the deadline the depositor can already self-claim (claimDirect has no recipient != depositor check, lines 239-252; fee 0 at the block), so a recipient relies on nothing the depositor cannot take back without migrating.
- Ruled out: an ERC-1271 or code-size path for a depositor with code: claimDirect only calls ECDSA.recover (line 251) and compares with the depositor (line 252).
- Ruled out: funds locked: withdrawDirect pays the depositor by a direct call with all gas after the deadline (lines 288, 840-842).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover as a plain Solidity call with all gas (ECDSA.sol line 148); the scanner found no gas constant and the dossier lists no replay.
- Ruled out: the anonymous links: they are claimed by revealing a secret (line 498) and need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
