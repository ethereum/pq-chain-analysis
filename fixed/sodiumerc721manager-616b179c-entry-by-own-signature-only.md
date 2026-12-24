---
id: sodiumerc721manager-616b179c-entry-by-own-signature-only
format: 2
title: Lenders whose accounts take real code can no longer have signed offers taken
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the borrower loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x616b179c6fbc931f2d3b9b6d5b4e107ec8c713df'
  name: SodiumERC721Manager
  code: verified
  code_url: https://etherscan.io/address/0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176#code
  proxy_of: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7ee4ac7436d3c07883e58609506bf9eb24008130'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Upgrade to ask lenders with real code through ERC-1271, or tell them that their signed offers here will
  stop working.
evidence_level: source
checks:
- id: impl
  storage: '0x616b179c6fbc931f2d3b9b6d5b4e107ec8c713df'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000065e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  says: the proxy runs the implementation 0x65e9d6c7
  for:
  - evidence-1
- id: recover
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  line: 441
  has: address lender = ECDSAUpgradeable.recover(digest, contribution_.v, contribution_.r, contribution_.s);
  says: the lender is the address recovered from the signed offer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 152
  - 154
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover and treats an empty answer as an invalid signature
  for:
  - justification
  - what
- id: invalid
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 23
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the call
  for:
  - what
- id: pull
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  line: 454
  has: _transferFromWETH(lender, msg.sender, amount_);
  says: the WETH moves from the recovered lender to the caller, who is the borrower
  for:
  - evidence-1
  - what
  - whose
  - justification

- id: borrower
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  lines:
  - 514
  - 515
  has: 'require(msg.sender == loan.borrower, "Sodium: msg.sender is not borrower");'
  says: the borrow call can be sent by the loan's borrower only
  for:
  - evidence-2
  - what
  - justification

- id: pre-meta
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  lines:
  - 140
  - 154
  has: _preBorrowLogic(loan);
  says: borrowFromMetaLenders runs the borrower check before it takes the signed offers
  for:
  - evidence-2
  - what
  - justification

- id: pre-mixed
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  lines:
  - 88
  - 124
  has: _preBorrowLogic(loan);
  says: borrowFromPoolsAndMetalenders runs the same borrower check before it takes the signed offers
  for:
  - evidence-2
  - what
  - justification

- id: validator-check
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  lines:
  - 527
  - 536
  has: 'require(signer == validator, "Sodium: signer is not validator");'
  says: the set of signed offers also needs the validator's signature
  for:
  - evidence-2
- id: validator-set
  storage: '0x616b179c6fbc931f2d3b9b6d5b4e107ec8c713df'
  slot: '0x131'
  is: '0x000000000000000000000000b0382b4ff05ec7b04bfae9c98aa4f891888bc3cb'
  says: a validator is set at the block (slot 305), so the signed path is open
  for:
  - notes
- id: set-validator
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  lines:
  - 372
  - 375
  has: function setValidator(address validator_) external onlyOwner {
  says: the owner replaces the validator by a direct call
  for:
  - notes
- id: pool-call
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  lines:
  - 393
  - 405
  has: uint256 APR = ISodiumPrivatePool(poolRequest_.pool).borrow(
  says: for a pool loan the contract calls the pool
  for:
  - evidence-3
- id: pool-lender
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  line: 409
  has: loan_.lenders.push(address(poolRequest_.pool));
  says: the pool is recorded as the lender
  for:
  - evidence-3
- id: repay
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  line: 156
  has: function repay(uint256 loanId_, uint256 amount_) external nonReentrant {
  says: repaying takes a loan id and an amount, no signature
  for:
  - justification
- id: repay-pays
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  lines:
  - 184
  - 201
  has: _transferFromWETH(msg.sender, lender, principal + interest);
  says: a repayment goes to the lender recorded in the loan
  for:
  - justification
- id: bid
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  line: 230
  has: _transferFromWETH(msg.sender, address(this), amount_);
  says: what the contract holds in an auction is the bidder's WETH
  for:
  - whose
- id: upgrade
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  line: 571
  has: function _authorizeUpgrade(address) internal view override onlyOwner {}
  says: the owner can upgrade the code
  for:
  - action
- id: owner
  call: '0x616b179c6fbc931f2d3b9b6d5b4e107ec8c713df'
  fn: owner()(address)
  is: '0x7ee4ac7436d3c07883e58609506bf9eb24008130'
  says: the owner is set at the block
  for:
  - action
- id: owner-safe
  call: '0x7ee4ac7436d3c07883e58609506bf9eb24008130'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a multisig that needs three signers
  for:
  - notes
- id: no-1271
  selector: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no-1271-legacy
  selector: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x616b179c6fbc931f2d3b9b6d5b4e107ec8c713df'
  is: 0
  says: the contract holds no WETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/228d4c21c1d263e25cab21825dea2ce6b8dfed69/studies/ecrecover-caller-census/results/tail.csv#L496
  says: the census counts 65 recoveries for this code, the last at block 17,548,137
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-616b179c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: "Breaks only if a lender''s account takes real code" is false. Both functions
    that take signed offers first recover the validator''s signature, so they also stop for every lender if the
    validator''s account takes real code, until the owner calls setValidator. Say "a lender''s or the validator''s
    account", or drop "only".; what-1: the card does not say whether the signed path is live, dormant or closed,
    and speaks as if it were in use. By the guards it is open at the block (validator se (the card was edited after
    this answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SodiumERC721Manager (proxy): the borrower sends the call that recovers the lender''s signed offer
    and pulls the lender''s WETH. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim).
    The validator''s key is replaced by a direct call, so it is covered and not this card. Corrections by the reader
    on the refuter''s two objections: the justification no longer says ''only'' a lender''s account breaks it, and
    the card says the path is open but idle.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. SodiumERC721Manager (proxy): the borrower sends the call that recovers the lender's signed offer and pulls the lender's WETH. PQ-21 INFORMATIONAL, live"
  claims: "9aa50b3a06b1b0541faa2d89aec77eb9a401a870b735d0e607cd4b15e14f84bd"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the borrower sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the borrower loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "581a64ae5ec1d8c75deada81108bb79cb263b528d079ad21316094c56cccb64a"

related: []
---

## What happens

Borrowers can take WETH from a lender's wallet with an offer the lender signed with ECDSA; the path is open but idle. Only the loan's borrower sends the call, and it loses the borrow if the lender's signature fails, so it can call the lender's wallet first.

## Evidence

- The [verified source](https://etherscan.io/address/0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176#code) recovers the lender from the offer, then moves that lender's WETH to the borrower.
- [Both functions that take signed offers](https://etherscan.io/address/0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176#code) accept only the loan's borrower as caller, and need a validator's signature too.
- [Loans from lending pools](https://etherscan.io/address/0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176#code) take another path: the contract calls the pool and records it as the lender.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy. borrowFromMetaLenders (SodiumManager.sol, 140-154) and borrowFromPoolsAndMetalenders (88-124) call _preBorrowLogic, which requires msg.sender == loan.borrower (515), and _checkValidation, which requires the stored validator's signature (532-534). _processMetaContribution (417-458) hashes the offer, recovers the lender with ECDSAUpgradeable.recover (441), checks that lender's nonce (444), records the loan and pulls WETH from the lender to the caller (454). The recovered address is not compared with a named lender: it becomes the lender. An empty recovery reverts in the library, so the whole borrow reverts. The borrower sends the call and loses by it (the borrow fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The signed path is open at the block: a validator is set and the two functions have no pause check. It looks unused lately: the census counts 65 recoveries for this code, the last at block 17,548,137. The validator is a separate stored key that the owner replaces by a direct call (setValidator, 372-375), so it is covered and not part of this card. The proxy holds no WETH at the block; WETH passes through it as auction bids (230).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for lenders with real code: line 441 is the lender check of the signed path and uses ECDSA recovery; both isValidSignature selectors are absent from the runtime code.
- Ruled out: a direct call for the same act: no function lets a caller place an offer from its own wallet. A pool contract can lend with no signature checked here (393-415), but that needs a separate contract that a borrower picks, so it is another way to lend, not the same act by a direct call.
- Ruled out: a signature relied on earlier and checked later: the offer is checked in the same call that moves the WETH (441, 454); repay, purchase and resolveAuction check no signature.
- Ruled out: a fixed gas amount: the library calls ecrecover with all remaining gas (152).
- Ruled out: an unused implementation: the row is the proxy, initialized, with its owner, validator and WETH set.
- Ruled out: a closed path: the validator slot is set, and the owner can set another.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
