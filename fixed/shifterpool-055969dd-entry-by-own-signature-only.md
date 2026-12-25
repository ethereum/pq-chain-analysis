---
id: shifterpool-055969dd-entry-by-own-signature-only
format: 2
title: ShifterPool borrowers lose keeper loans if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a borrower with real code; the keeper sends and earns a fee on the loan, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x055969dd6a3e87b280f263a2e317f1fd0ddde331'
  name: ShifterPool
  code: verified
  code_url: https://etherscan.io/address/0x055969dd6a3e87b280f263a2e317f1fd0ddde331#code
  copies: 1
  admin: '0xd40edc4bab85d2eb618b4ba75b9ddb0f58c90c34'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell borrowers to open their loans before their account takes real code; only a keeper sends executeBorrow.
evidence_level: source
checks:
- id: keeper
  source: '0x055969dd6a3e87b280f263a2e317f1fd0ddde331'
  file: contracts/ShifterPool.sol
  line: 145
  has: require(isolate.isKeeper[msg.sender], "only can be called by keeper");
  says: only a keeper can call executeBorrow
  for:
  - action
  - evidence-1
  - justification
  - what
- id: borrow
  source: '0x055969dd6a3e87b280f263a2e317f1fd0ddde331'
  file: contracts/ShifterPool.sol
  line: 138
  has: function executeBorrow(ShifterBorrowProxyLib.LiquidityRequestParcel memory liquidityRequestParcel, uint256
    bond, uint256 timeoutExpiry) public payable {
  says: executeBorrow is the external loan entry point
  for:
  - evidence-1
  - what
- id: sig
  source: '0x055969dd6a3e87b280f263a2e317f1fd0ddde331'
  file: contracts/ShifterPool.sol
  line: 117
  has: liquidityRequestParcel.validateSignature(
  says: _executeBorrow validates the borrower's signature
  for:
  - evidence-1
  - what
- id: lib
  source: '0x055969dd6a3e87b280f263a2e317f1fd0ddde331'
  file: contracts/ShifterBorrowProxyLib.sol
  line: 93
  has: return parcel.request.borrower == ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), parcel.signature);
  says: validateSignature requires the recovered signer to equal request.borrower
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x055969dd6a3e87b280f263a2e317f1fd0ddde331'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 64
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover directly
  for:
  - evidence-3
  - what
- id: forbid
  source: '0x055969dd6a3e87b280f263a2e317f1fd0ddde331'
  file: contracts/ShifterPool.sol
  line: 110
  has: require(liquidityRequestParcel.request.forbidLoan == false, "is not a loan request, try using executeShiftSansBorrow");
  says: executeBorrow handles only loan requests
  for:
  - notes
- id: shift
  source: '0x055969dd6a3e87b280f263a2e317f1fd0ddde331'
  file: contracts/ShifterPool.sol
  lines:
  - 158
  - 201
  has: '} else if (parcel.liquidityRequestParcel.request.borrower == msg.sender) {'
  says: executeShiftSansBorrow is the non-loan path and can be sent by the borrower
  for:
  - notes
- id: proxy
  source: '0x055969dd6a3e87b280f263a2e317f1fd0ddde331'
  file: contracts/ShifterPool.sol
  line: 149
  has: proxyAddress.setupBorrowProxy(liquidityRequestParcel.request.borrower, liquidityRequestParcel.request.token,
    false);
  says: the loan proxy is set up for the borrower
  for:
  - evidence-3
- id: "pays"
  source: "0x055969dd6a3e87b280f263a2e317f1fd0ddde331"
  file: "contracts/ShifterPoolLib.sol"
  line: 84
  has: "uint256 baseKeeperFee = uint256(1 ether).div(100); // 1%"
  says: "the keeper earns 1% of each loan it funds"
  for:
  - what
  - justification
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
- who: r-055969dd, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ShifterPool, verified source: borrowers sign liquidity requests; executeBorrow requires isKeeper[msg.sender]
    and validateSignature recovers the borrower with ECDSA and requires it to equal request.borrower; the loan issues
    to a new proxy for the borrower. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: only a keeper sends
    executeBorrow, so the borrower cannot vouch; tokens stay in its wallet. executeShiftSansBorrow is the borrower''s
    own shift path and issues no loan (notes corrected to drop an unbacked forbidLoan parenthetical). Refuter agreed.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeBorrow requires isKeeper[msg.sender] and validateSignature requires ecrecover to equal request.borrower; only a keeper sends the loan path; checks pass."
  claims: "4752cc3e515d93f01a68305cfee7845f9282ac4b2ff36e3ae46d9ea4325daa19"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the keeper sends the call and earns a fee on the loan, so it calls the borrower's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The keeper sends the call and earns a fee on the loan, so by the sender ruling it can call the borrower's wallet first: covered."
  claims: "843b689c84d431a5175736d187671b16c4e0ba8abcc2502bbeaec881a6f25b66"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: keeper and pays show only a keeper sends executeBorrow and earns 1% of each loan it funds, so the sender is paid: covered"
  claims: "843b689c84d431a5175736d187671b16c4e0ba8abcc2502bbeaec881a6f25b66"
related: []
---

## What happens

A keeper opens a borrower's signed loan request through executeBorrow, which must recover the borrower with ECDSA. The keeper sends the call and earns a fee on the loan, so it loses if the signature fails and can call the borrower's wallet first, which vouches.

## Evidence

- [executeBorrow](https://etherscan.io/address/0x055969dd6a3e87b280f263a2e317f1fd0ddde331#code) requires isKeeper[msg.sender] and validates the borrower's signature through validateSignature.
- [validateSignature](https://etherscan.io/address/0x055969dd6a3e87b280f263a2e317f1fd0ddde331#code) returns borrower == ECDSA.recover of the signed hash.
- [ECDSA.recover](https://etherscan.io/address/0x055969dd6a3e87b280f263a2e317f1fd0ddde331#code) calls ecrecover; the loan issues to a new proxy for the borrower.

## Reviewer notes

### Mechanism

executeBorrow requires isolate.isKeeper[msg.sender] and calls _executeBorrow. _executeBorrow requires forbidLoan == false and gasRequested == msg.value, then requires validateSignature(computeLiquidityRequestHash()). ShifterBorrowProxyLib.validateSignature returns parcel.request.borrower == ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), parcel.signature), and ECDSA.recover calls ecrecover. The keeper sends the call and earns a fee on the loan, so it loses by a failure and can call the borrower's wallet first, whose code vouches. The borrower's tokens stay in its wallet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call by the borrower for a loan: executeBorrow requires isKeeper[msg.sender]; executeShiftSansBorrow is the borrower's own shift path and issues no loan.
- Ruled out: Borrower funds locked: the loan issues to a new proxy for the borrower; no borrower tokens sit in the pool before the call.
- Ruled out: State at the block: a fresh request with forbidLoan false, gasRequested equal to msg.value and an amount under maxLoan is open to a keeper.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
