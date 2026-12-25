---
id: pawnmortgage-4eb4b724-entry-by-own-signature-only
format: 2
title: Lenders whose accounts take real code can no longer have loan offers taken
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a lender with real code; the borrower sends and loses the loan, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  name: PawnMortgage
  code: verified
  code_url: https://etherscan.io/address/0x4eb4b724dfab14759b81b08e9c2d79598a43c056#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8186033d9b8a2e176b89277cc278e5f13b8ac45b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell lenders that once their account takes real code, borrowers can no longer take their signed offers here.
evidence_level: source
checks:
- id: borrower-caller
  source: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  file: PawnMortgage.sol
  line: 176
  has: 'borrower: msg.sender //borrower'
  says: lend makes the caller the borrower
  for:
  - action
  - evidence-1
  - what
- id: borrower-recover
  source: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  file: PawnMortgage.sol
  line: 541
  has: return recoverSigner(ethSignedMessageHash, signature) == _borrower;
  says: the borrower's signature must recover to the borrower, which lend passes as msg.sender (line 217)
  for:
  - evidence-1
- id: lender-recover
  source: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  file: PawnMortgage.sol
  line: 523
  has: return recoverSigner(ethSignedMessageHash, signature) == _lender;
  says: the lender's offer counts only when ecrecover returns the lender named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: builtin
  source: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  file: PawnMortgage.sol
  line: 550
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the recovery is the ecrecover precompile with all remaining gas
  for:
  - what
- id: lender-pays
  source: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  file: PawnMortgage.sol
  lines:
  - 249
  - 253
  has: _lender,
  says: lend pulls the principal from the lender's wallet to the borrower by transferFrom
  for:
  - what
- id: payback-direct
  source: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  file: PawnMortgage.sol
  line: 285
  has: 'require(msg.sender == loan.borrower, "payback:: Unauthorized");'
  says: repayment is the borrower's own call, with no signature
  for:
  - justification
- id: liquidate-direct
  source: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  file: PawnMortgage.sol
  line: 332
  has: function liquidateLoan(uint256 _loanId) external nonReentrant {
  says: liquidation after maturity takes no signature
  for:
  - justification
- id: no-1271
  selector: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-magic
  bytecode: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 magic value appears nowhere in the code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 magic value appears nowhere in the code
  for:
  - notes
- id: not-paused
  call: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  fn: paused()(bool)
  is: false
  says: lend is not paused at the block
  for:
  - evidence-2
- id: wl-weth
  call: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  fn: erc20Whitelist(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: true
  says: WETH is an allowed loan token at the block
  for:
  - evidence-2
- id: wl-usdc
  call: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  fn: erc20Whitelist(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is an allowed loan token at the block
  for:
  - evidence-2
- id: owner
  call: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  fn: owner()(address)
  is: '0x8186033d9b8a2e176b89277cc278e5f13b8ac45b'
  says: the owner, who can pause and edit the whitelist, at the block
  for:
  - evidence-2
- id: owner-eoa
  code: '0x8186033d9b8a2e176b89277cc278e5f13b8ac45b'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
- id: owner-live
  nonce: '0x8186033d9b8a2e176b89277cc278e5f13b8ac45b'
  min: 1
  says: the owner account has sent transactions
  for:
  - evidence-2
- id: loans-made
  call: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  fn: totalLoans()(uint256)
  is: 1
  says: one loan has been opened here
  for:
  - notes
- id: loans-open
  call: '0x4eb4b724dfab14759b81b08e9c2d79598a43c056'
  fn: totalActiveLoans()(uint256)
  is: 0
  says: no loan is open at the block
  for:
  - notes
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
- who: r-4eb4b724, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-21 is ''Fixed by: vouch'' and the card has no unfixed nor any reason for one (the
    would-be entrants are the ones whose accounts vouch; $0 held, no open loan); it belongs in fixed/; what-2: under
    the amended text a code borrower (msg.sender) vouches in its own transaction and a code lender''s wallet can
    vouch when called first; ''can no longer open a loan'' is false; title: ''cannot open loans'' is false under
    the amended text for the same reason; action: should say a code account''s wallet m (the card was edited after
    this answer)'
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PawnMortgage: lend() is sent by the borrower and needs the named lender''s ECDSA offer (chain id,
    single-use nonce); repaying and liquidating need no signature. The card now speaks of the lender only: the borrower
    signs its own call, which its wallet can vouch for. The refuter''s earlier wording objection is answered by
    that change. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch, by the lead''s ruling
    of 2026-12-21 15:00 on #4194: the signer loses, and another party sends the checking call, which the card''s
    check names; until the owner rules, such rows do not move to fixed/. Corrected by the reader after the refuter:
    unfixed added and What happens rewritten to say who sends. Reviewer notes rewritten before filing so that none
    says the vouch covers the card.'
- who: "reader-183"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lend() needs ecrecover to return the named lender and the sending borrower; repay and liquidate need no signature; all checks ok; sender gate checked: PQ-21, unfixed no-vouch per lead ruling"
  claims: "bea57cffe8945f3dbfa73ffad43eeb706c6fb1822a9f32adef87651191e26a22"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the borrower sends the call and loses the loan when the lender's signature fails, so it calls the lender's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The borrower sends the call and loses the loan if the lender's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "b2aa86ac2f6cf819216a04cb6d2cde72a3fac2c6a751e2dda6d2ca7fbd5c36b4"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borrower-caller shows lend makes the caller the borrower, who loses the loan when the lender's signature fails, so it calls that wallet first: covered"
  claims: "b2aa86ac2f6cf819216a04cb6d2cde72a3fac2c6a751e2dda6d2ca7fbd5c36b4"
related: []
---

## What happens

A loan opens when the borrower calls lend with a lender's ECDSA-signed offer. The borrower sends the call and loses the loan if that signature fails, so it can call the lender's wallet first, which vouches. An EIP-7702 delegation works.

## Evidence

- [lend](https://etherscan.io/address/0x4eb4b724dfab14759b81b08e9c2d79598a43c056#code) needs ecrecover to return the named lender and the caller; the code has no ERC-1271 path.
- The [contract](https://etherscan.io/address/0x4eb4b724dfab14759b81b08e9c2d79598a43c056#code) is not paused and accepts WETH and USDC loans at the block; its owner has no code.

## Reviewer notes

### Mechanism

lend (PawnMortgage.sol lines 152-275, whenNotPaused) sets the borrower to msg.sender (line 176), requires the platform fee, a whitelisted ERC-20 (line 196) and unused nonces of both parties, then requires verifyBorrowerSign (212-221) and verifyLenderSign (223-237). Both hash the terms with this address and the chain id, add the eth_sign prefix and call recoverSigner, which calls the built-in ecrecover with no gas operand (line 550); the result must equal the caller (line 541) or the _lender argument (line 523). lend then moves the NFT from the borrower to the locker and the principal from the lender to the borrower by transferFrom (249-253) and mints the loan NFT to the lender. No other function opens a loan. payback (278-329) takes only the borrower's own call; liquidateLoan (332-371) takes no signature after maturity; cancelLoanBeforeLoanHasBegun (395-401) burns a nonce by a direct call. Under EIP-8151 a lender or borrower whose account has real code recovers nothing, so lend reverts. At block 26,438,999 the contract is not paused, totalLoans is 1 and totalActiveLoans 0, WETH and USDC are whitelisted, and the owner, who can pause and edit the whitelist, is an account without code with a transaction count of 18. The borrower sends the call and loses the loan when the lender's signature fails, so it can call the lender's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: a direct way to lend: the lender enters only by its signed offer, which the borrower submits; no function places an offer by the lender's own call.
- Ruled out: a signature relied on before and checked later: both signatures are checked inside lend, the call that opens the loan; a failed recovery only reverts that call, and the lender's funds stay in its wallet.
- Ruled out: funds that an open loan locks: totalActiveLoans is 0 at the block; repayment and liquidation take no signature (lines 285, 332).
- Ruled out: a fixed gas amount: line 550 calls the built-in ecrecover, which forwards all remaining gas; the dossier lists no replay.
- Ruled out: a path closed for good: the contract is not paused and WETH and USDC are whitelisted at the block; the owner is a live account without code.
- Ruled out: other code: the address runs its own 17,552-byte code; no proxy slots, no delegatecall; the dossier lists no copies.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
