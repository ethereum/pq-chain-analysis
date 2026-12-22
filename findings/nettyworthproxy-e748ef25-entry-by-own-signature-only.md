---
id: nettyworthproxy-e748ef25-entry-by-own-signature-only
format: 2
title: Loan offers stop being accepted when the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The counterparty sends the acceptance call; a lender or borrower whose account takes real code cannot
  vouch there.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe748ef255d765ee82c2526fdbdcc0c371ae6e2e5'
  name: NettyWorthProxy
  code: verified
  code_url: https://etherscan.io/address/0xe748ef255d765ee82c2526fdbdcc0c371ae6e2e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfe78e8aa8f4b9f616e05a94604ab86a7b192f456'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell lenders and borrowers to finish accepting loans before moving their accounts to real code, or accept
  ERC-1271.
evidence_level: source
checks:
- id: caller-offer
  source: '0xe748ef255d765ee82c2526fdbdcc0c371ae6e2e5'
  file: src/contracts/NettyWorthProxy.sol
  line: 181
  has: require(msg.sender == loanOffer.borrower, "Unauthorized sender");
  says: acceptLoanOffer requires the borrower as caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller-request
  source: '0xe748ef255d765ee82c2526fdbdcc0c371ae6e2e5'
  file: src/contracts/NettyWorthProxy.sol
  line: 155
  has: require(msg.sender != loanRequest.borrower, "Unauthorized sender");
  says: acceptLoanRequest forbids the borrower as caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-offer
  source: '0xe748ef255d765ee82c2526fdbdcc0c371ae6e2e5'
  file: src/contracts/library/SignatureUtils.sol
  line: 92
  has: return _verifyHashSignature(loanOffer.lender, keccak256(
  says: the offer acceptance validates the lender signature
  for:
  - action
  - evidence-1
  - what
- id: sig-request
  source: '0xe748ef255d765ee82c2526fdbdcc0c371ae6e2e5'
  file: src/contracts/library/SignatureUtils.sol
  line: 84
  has: return _verifyHashSignature(loanRequest.borrower, candidateHash, signature);
  says: the request acceptance validates the borrower signature
  for:
  - action
  - evidence-1
  - what
- id: verify
  source: '0xe748ef255d765ee82c2526fdbdcc0c371ae6e2e5'
  file: src/contracts/library/SignatureUtils.sol
  lines:
  - 135
  - 137
  has: return secret == _signer;
  says: _verifyHashSignature requires the recovered signer to equal the named party
  for:
  - what
- id: ecrecover
  source: '0xe748ef255d765ee82c2526fdbdcc0c371ae6e2e5'
  file: src/contracts/library/SignatureUtils.sol
  line: 135
  has: _signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with all gas
  for:
  - what
- id: no-1271
  bytecode: '0xe748ef255d765ee82c2526fdbdcc0c371ae6e2e5'
  has: 1626ba7e
  says: the runtime code holds no ERC-1271 isValidSignature selector
  absent: true
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xe748ef255d765ee82c2526fdbdcc0c371ae6e2e5'
  has: 20c13b0b
  says: the runtime code holds no legacy isValidSignature selector
  absent: true
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - evidence-2
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e748ef25, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NettyWorthProxy (verified source): acceptLoanOffer requires the borrower as caller and validates
    the lender signature; acceptLoanRequest forbids the borrower as caller and validates the borrower signature;
    acceptLoanCollectionOffer validates the lender. SignatureUtils._verifyHashSignature compares ecrecover with
    the named party. The counterparty sends, so the signer cannot vouch. PQ-21 INFORMATIONAL, liveness, unfixed
    third-party. Author and refuter agreed; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "45a29281e25d45adde1844cb03f047c6d8ce174be43613fa42738d8c2f4e36b6"
related: []
---

## What happens

NettyWorth accepts a loan offer or request only when the signature recovers to the lender or borrower named in it. The counterparty sends the call: acceptLoanOffer requires the borrower as caller and acceptLoanRequest forbids it, so the signer cannot vouch. A 7702 delegation still works.

## Evidence

- [acceptLoanOffer](https://etherscan.io/address/0xe748ef255d765ee82c2526fdbdcc0c371ae6e2e5#code) requires the borrower as caller and checks the lender signature; acceptLoanRequest does the reverse.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

acceptLoanOffer (NettyWorthProxy.sol 173-209) requires msg.sender == loanOffer.borrower (181) and calls SignatureUtils._validateSignatureApprovalOffer (SignatureUtils.sol 87-106), which compares the recovered lender (92) with loanOffer.lender. acceptLoanRequest (135-171) requires msg.sender != loanRequest.borrower (155) and validates the borrower signature (84). acceptLoanCollectionOffer validates the lender (59). _verifyHashSignature (110-138) recovers with ecrecover (135) and returns secret == _signer (137). The signer is never the sender. No ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code
- Ruled out: Direct path: accepting a loan needs the other party signature; no unsigned acceptance function
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that creates the loan
- Ruled out: Unused implementation: this is the contract in use, verified source, not a proxy
- Ruled out: Fixed gas (PQ-14): _verifyHashSignature calls the ecrecover builtin with all gas

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
