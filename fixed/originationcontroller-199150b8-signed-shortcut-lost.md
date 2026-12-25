---
id: originationcontroller-199150b8-signed-shortcut-lost
format: 2
title: A signer with real code loses the counterparty-submitted loan start
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the counterparty sends and loses the loan, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x199150b87ca83f8672e092baacb6fecba7e7dd0a'
  name: OriginationController
  code: verified
  code_url: https://etherscan.io/address/0x199150b87ca83f8672e092baacb6fecba7e7dd0a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have signers start loans before their account takes real code, or call initializeLoan themselves with the
  counterparty's signature.
evidence_level: source
checks:
- id: sender
  source: '0x199150b87ca83f8672e092baacb6fecba7e7dd0a'
  file: contracts/OriginationController.sol
  line: 42
  has: 'require(_msgSender() == lender || _msgSender() == borrower, "Origination: sender not participant");'
  says: only the lender or the borrower may call initializeLoan
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rec
  source: '0x199150b87ca83f8672e092baacb6fecba7e7dd0a'
  file: contracts/OriginationController.sol
  line: 55
  has: address externalSigner = ECDSA.recover(typedLoanHash, v, r, s);
  says: initializeLoan recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x199150b87ca83f8672e092baacb6fecba7e7dd0a'
  file: contracts/OriginationController.sol
  line: 57
  has: 'require(externalSigner == lender || externalSigner == borrower, "Origination: signer not participant");'
  says: the recovered signer must be the lender or borrower
  for:
  - action
  - evidence-1
  - justification
  - what
- id: neq
  source: '0x199150b87ca83f8672e092baacb6fecba7e7dd0a'
  file: contracts/OriginationController.sol
  line: 58
  has: 'require(externalSigner != _msgSender(), "Origination: approved own loan");'
  says: the recovered signer must differ from the caller
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: pull-lender
  source: '0x199150b87ca83f8672e092baacb6fecba7e7dd0a'
  file: contracts/OriginationController.sol
  line: 60
  has: IERC20(loanTerms.payableCurrency).safeTransferFrom(lender, address(this), loanTerms.principal);
  says: the principal moves from the lender's wallet by transferFrom
  for:
  - evidence-2
- id: pull-borrower
  source: '0x199150b87ca83f8672e092baacb6fecba7e7dd0a'
  file: contracts/OriginationController.sol
  line: 62
  has: IERC721(assetWrapper).transferFrom(borrower, address(this), loanTerms.collateralTokenId);
  says: the collateral moves from the borrower's wallet by transferFrom
  for:
  - evidence-2
- id: ecdsa
  source: '0x199150b87ca83f8672e092baacb6fecba7e7dd0a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover directly
  for:
  - evidence-1
  - what
- id: direct-call
  call: '0x199150b87ca83f8672e092baacb6fecba7e7dd0a'
  fn: initializeLoan((uint256,uint256,uint256,uint256,address),address,address,uint8,bytes32,bytes32)
  args:
  - - 1
    - 0
    - 0
    - 0
    - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0x1111111111111111111111111111111111111111'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 28
  - '0xfe9a18f96b91665a70ae16d1af27d6930d44fb3b08e7f81842070af200a25a02'
  - '0x3a05d9c4f199f863b4e8f8da8ffc990b5d37d7e863955b8d0996605b9c9dcaf0'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'ERC721: operator query for nonexistent token'
  says: a borrower calling with the lender's signature passes the sender and signer checks and reaches the collateral
    transfer
  for:
  - action
  - evidence-3
  - what
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-199150b8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from entry-by-own-signature-only (PQ-21) to signed-shortcut-lost (PQ-19) INFORMATIONAL: initializeLoan
    requires the caller to be the lender or borrower and recovers one ECDSA signature from the other party (OriginationController.sol
    42, 55-58). A signer with real code cannot vouch in the counterparty''s call, so that signed path stops; the
    same participant can still call initializeLoan itself with the counterparty''s signature (direct-call check
    with a signature valid for this contract''s EIP-712 domain passes the sender and signer checks and reaches the
    collateral transfer), so the act stays open and the pattern is PQ-19. Impact liveness, unfixed no-vouch. Draft
    corrected as for the sibling OriginationController 0x0585a675 before the refuter ran; refuter agreed.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: initializeLoan takes one ECDSA signature from the non-calling participant; the signed path stops for a migrated signer but it can still call itself with the counterparty's signature; checks pass."
  claims: "0683245768dc1e385f102c775fa572e511064c3a5b0bfad72b1db796d9953e3f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the counterparty sends the call and loses the loan when the signer's signature fails, so it calls the signer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The counterparty sends the call and loses the loan if the signer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "5e4de3958df8bf6af6bc760ba3bf3dd2e5466d5be23fe65d74ade5e8fbc42a5e"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sender and neq show the counterparty sends initializeLoan and loses the loan when the other's signature fails, so it calls that wallet first: covered"
  claims: "5e4de3958df8bf6af6bc760ba3bf3dd2e5466d5be23fe65d74ade5e8fbc42a5e"
related: []
---

## What happens

One participant signs loan terms and the other calls initializeLoan, which requires the recovered signer to be the lender or the borrower. The caller loses the loan if that fails, so it can call the signer's wallet first, which vouches. The signer can also call it itself.

## Evidence

- [initializeLoan](https://etherscan.io/address/0x199150b87ca83f8672e092baacb6fecba7e7dd0a#code) recovers the signer with ECDSA and requires it to be the lender or borrower, different from the caller.
- [initializeLoan](https://etherscan.io/address/0x199150b87ca83f8672e092baacb6fecba7e7dd0a#code) pulls the principal from the lender and the collateral from the borrower by transferFrom.
- [initializeLoan](https://etherscan.io/address/0x199150b87ca83f8672e092baacb6fecba7e7dd0a#code) admits either participant as the caller, so a signer with real code can still call it with the counterparty's signature.

## Reviewer notes

### Mechanism

initializeLoan requires the caller to be the lender or the borrower, hashes the loan terms, and recovers externalSigner = ECDSA.recover(typedLoanHash, v, r, s), which calls ecrecover. It requires externalSigner to be the lender or the borrower and to differ from the caller, then pulls the principal from the lender and the collateral from the borrower by transferFrom, creates the loan in loanCore and starts it. One participant signs and the other calls. The counterparty sends the call and loses the loan when the signer's signature fails, so it can call the signer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call that needs no signature at all: initializeLoan still needs the other participant's ECDSA signature; the migrated participant can call it itself with the counterparty's signature, which is the direct path that remains (PQ-19).
- Ruled out: Signer funds locked: assets stay in the signer's wallet and move by transferFrom only when the loan starts.
- Ruled out: State at the block: the contract has no pause; fresh loan terms are open to the counterparty.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
