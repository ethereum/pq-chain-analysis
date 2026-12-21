---
id: nftfi-88341d1a-entry-by-own-signature-only
format: 2
title: NFTfi borrowers and lenders with real code cannot start loans
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a borrower or lender moves its account to real code; open loans still repay and liquidate.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  name: NFTfi
  project: nftfi
  code: verified
  code_url: https://etherscan.io/address/0x88341d1a8f672d2780c8dc725902aae72f143b0c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before unpausing, tell users that accounts with real code cannot start loans; repaying and liquidating need
  no signature.
evidence_level: source
checks:
- id: ecrecover
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  line: 458
  has: return ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: borrower-sig
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  line: 564
  has: return (messageWithEthSignPrefix.recover(_borrowerSignature) == _borrower);
  says: the borrower's signature must recover to the borrower's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: lender-sig
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  line: 664
  has: return (messageWithEthSignPrefix.recover(_lenderSignature) == _lender);
  says: the lender's signature must recover to the lender's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: begin-borrower-call
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  lines:
  - 1626
  - 1633
  has: msg.sender,      //borrower,
  says: beginLoan checks the borrower signature against the caller and then the lender signature
  for:
  - evidence-1
  - what
- id: pause-guard
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  line: 1583
  has: ) public whenNotPaused nonReentrant {
  says: beginLoan runs only while the contract is not paused
  for:
  - evidence-2
  - what
- id: unpause
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  line: 218
  has: function unpause() public onlyPauser whenPaused {
  says: a pauser can unpause
  for:
  - action
  - evidence-3
- id: whitelist-guard
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  lines:
  - 1611
  - 1612
  has: require(nftContractIsWhitelisted[loan.nftCollateralContract]
  says: the loan currency and the NFT collection must be whitelisted
  for:
  - evidence-2
- id: cap-guard
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  line: 1655
  has: require(totalActiveLoans <= maximumNumberOfActiveLoans
  says: a new loan must keep the active loans within the cap
  for:
  - evidence-2
- id: repay-direct
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  lines:
  - 1703
  - 1715
  has: require(msg.sender == loan.borrower, 'Only the borrower can pay back a loan and reclaim the underlying NFT');
  says: payBackLoan is not pausable and checks only that the caller is the borrower, no signature
  for:
  - action
  - justification
  - what
- id: liquidate-direct
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  lines:
  - 1791
  - 1808
  has: address lender = ownerOf(_loanId);
  says: liquidateOverdueLoan is not pausable, takes no signature and pays the current note holder
  for:
  - action
  - justification
  - what
- id: team
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  line: 345
  has: return "NFTfi Promissory Note";
  says: the contract's name() returns NFTfi Promissory Note
  for:
  - project
- id: no-1271
  bytecode: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - evidence-1
  - what
- id: paused
  call: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  fn: paused()(bool)
  args: []
  is: true
  says: the contract is paused at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  fn: owner()(address)
  args: []
  is: '0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31'
  says: the owner at the block
  for:
  - evidence-3
- id: owner-pauser
  call: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  fn: isPauser(address)(bool)
  args:
  - '0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31'
  is: false
  says: the owner is not a pauser
  for:
  - evidence-3
- id: active
  call: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  fn: totalActiveLoans()(uint256)
  args: []
  is: 73
  says: 73 loans are open at the block
  for:
  - evidence-2
- id: cap
  call: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  fn: maximumNumberOfActiveLoans()(uint256)
  args: []
  is: 2000
  says: the active loan cap is 2,000
  for:
  - evidence-2
- id: weth-ok
  call: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  fn: erc20CurrencyIsWhitelisted(address)(bool)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: true
  says: WETH is an allowed loan currency
  for:
  - evidence-2
- id: ck-ok
  call: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  fn: nftContractIsWhitelisted(address)(bool)
  args:
  - '0x06012c8cf97BEaD5deAe237070F9587f8E7A266d'
  is: true
  says: CryptoKitties is an allowed collateral collection
  for:
  - evidence-2
- id: pauser
  call: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  fn: isPauser(address)(bool)
  args:
  - '0x44ddf3e35cd2d629d78674ff6bf5b953e2b069fe'
  is: true
  says: 0x44dd…69fe holds the pauser role
  for:
  - evidence-3
- id: pauser-code
  code: '0x44ddf3e35cd2d629d78674ff6bf5b953e2b069fe'
  is: empty
  says: the pauser is a key account with no code
  for:
  - evidence-3
- id: borrower-msg
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  line: 555
  has: _nftCollateralId,
  says: the borrower signs the NFT it pledges (id, nonce, collection, its address, chain id)
  for:
  - what
- id: lender-msg
  source: '0x88341d1a8f672d2780c8dc725902aae72f143b0c'
  file: NFTfi.sol
  line: 648
  has: _loanPrincipalAmount,
  says: the lender signs the loan terms
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88341d1a-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to entry-by-own-signature-only, INFORMATIONAL PQ-21 (confirmed):
    NFTfi borrowers and lenders with real code cannot start loans; no direct way to start one. Dormant: paused,
    a codeless pauser can unpause. The first refuter disagreed on what the borrower signs; after its answer (kept
    as refute-before-edit.json) the card says the lender signs the terms and the borrower the NFT, with checks of
    lines 555 and 648; a second refuter agreed; the card check accepted. project nftfi rests on a source check of
    name().'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: beginLoan (NFTfi.sol 1570-1683) requires borrower==msg.sender (564) and lender (664) ECDSA recovers, no 1271; paused()=true read; payBackLoan/liquidateOverdueLoan unpausable, signature-free"
  claims: "253f258d764d70b3738e0dd00c4823c77919029d955e05b37f60dbdd7ac0134b"
related: []
---

## What happens

NFTfi starts a loan only if the lender signed the terms and the borrower, who calls it, signed the NFT it pledges, both with ECDSA. An account with real code cannot sign here; an EIP-7702 delegation still can. New loans are paused; open loans repay and liquidate without a signature.

## Evidence

- [beginLoan](https://etherscan.io/address/0x88341d1a8f672d2780c8dc725902aae72f143b0c#code) requires the caller's and the lender's ECDSA signatures; there is no ERC-1271 check.
- The [contract](https://etherscan.io/address/0x88341d1a8f672d2780c8dc725902aae72f143b0c#readContract) is paused with 73 loans open (cap 2,000); WETH and CryptoKitties stay allowed.
- A [pauser](https://etherscan.io/address/0x44ddf3e35cd2d629d78674ff6bf5b953e2b069fe), a key account, can unpause it; the owner is not a pauser.

## Reviewer notes

### Mechanism

beginLoan (lines 1570-1683) is whenNotPaused; it sets the borrower to msg.sender, checks the duration, the currency and NFT whitelists, marks both nonces used, then requires isValidBorrowerSignature (recovered == msg.sender, line 564) and isValidLenderSignature (recovered == _lender, line 664). ECDSA.recover calls ecrecover with all gas (line 458). It then requires totalActiveLoans <= maximumNumberOfActiveLoans and pulls the NFT and the principal. No function starts a loan without both signatures. payBackLoan (caller must be the borrower) and liquidateOverdueLoan (pays the note holder) take no signature and are not pausable. The owner sets whitelists, duration and cap; pausers pause and unpause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A direct twin: the borrower calls beginLoan itself and must still sign (line 564 compares with msg.sender); a lender has no function that lends by a plain call.
- Ruled out: Own funds behind a signature: the exits of an open loan, payBackLoan and liquidateOverdueLoan, need no signature (lines 1703-1847).
- Ruled out: A signature relied on earlier: each is checked in the same call that uses it.
- Ruled out: Fixed gas: ecrecover is called with all remaining gas (line 458).
- Ruled out: ERC-1271: the runtime code holds neither 0x1626ba7e nor its one-bit shift.
- Ruled out: The longest-term guard (maximumLoanDuration, owner setter line 384) was not read; the path is already dormant on the pause.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
