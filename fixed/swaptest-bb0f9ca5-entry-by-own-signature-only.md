---
id: swaptest-bb0f9ca5-entry-by-own-signature-only
format: 2
title: Buyers whose accounts take real code cannot have signed orders filled here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the sender sends and is paid for the swap, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  name: SwapTest
  code: verified
  code_url: https://etherscan.io/address/0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb9423e8b7932beabab6c79aa98fa182b8e73fa7f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell buyers to finish signed orders here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  file: contracts/SwapTest.sol
  lines:
  - 290
  - 302
  has: return ECDSA.recover(digest, _v, _r, _s);
  says: recoverSignerSimple recovers the signer with ECDSA.recover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  file: contracts/SwapTest.sol
  lines:
  - 341
  - 363
  has: require(signer == orderWithSig.signer, 'Swap:Wrong signer!');
  says: validateOrder requires the recovered signer to equal order.signer
  for:
  - action
  - evidence-1
  - what
- id: p2p
  source: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  file: contracts/SwapTest.sol
  line: 163
  has: function p2pSwap(OrderEIP712.OrderSig[] calldata orders, uint256[][] calldata tokenIds) public nonReentrant
    payable  {
  says: p2pSwap is public and the taker sends it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: p2p-validate
  source: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  file: contracts/SwapTest.sol
  line: 173
  has: validateOrder(currentOrder, currentOrderHash, /* ignore check gas price */ true);
  says: p2pSwap validates each order signature
  for:
  - evidence-1
  - justification
  - what
- id: p2p-pull
  source: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  file: contracts/SwapTest.sol
  line: 203
  has: getEthFrom(currentOrder.signer, ethResult.add(fee));
  says: p2pSwap pulls the signer's WETH
  for:
  - evidence-2
- id: get-eth
  source: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  file: contracts/SwapTest.sol
  lines:
  - 336
  - 339
  has: weth.transferFrom(from, address(this), value);
  says: getEthFrom pulls WETH from the signer
  for:
  - evidence-2
  - what
- id: universal
  source: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  file: contracts/SwapTest.sol
  line: 114
  has: ) public onlyOperators nonReentrant returns (bool success){
  says: universalSwap is operator-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator-gate
  source: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  file: contracts/SwapTest.sol
  lines:
  - 75
  - 78
  has: 'require(operators[msg.sender], "Swap: access denied");'
  says: onlyOperators admits only operator addresses
  for:
  - evidence-2
  - what
- id: universal-pull
  source: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  file: contracts/SwapTest.sol
  line: 121
  has: getEthFrom(orderWithSig.signer, tokenPrice);
  says: universalSwap pulls the signer's WETH
  for:
  - what
- id: cancel
  source: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  file: contracts/SwapTest.sol
  line: 240
  has: require(signer == order.signer && signer == msg.sender, 'Swap:Wrong signer!');
  says: cancelOrder requires the signer to be the caller
  for:
  - evidence-3
  - what
- id: own-1271
  source: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  file: contracts/SwapTest.sol
  lines:
  - 365
  - 367
  has: magicValue = IERC1271.isValidSignature.selector;
  says: the contract's own isValidSignature answers other contracts' checks of this contract, not the signer
  for:
  - notes
- id: code
  code: '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  is: contract
  bytes: 14965
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 90 recoveries on this code, the last at block 16,596,823
  for:
  - notes
- id: "pays"
  source: "0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01"
  file: "contracts/SwapTest.sol"
  line: 159
  has: "(bool transaferSuccess,) = msg.sender.call{value: approxEthForGasUsageWithFee}('');"
  says: "universalSwap pays the operator its gas cost and the fee"
  for:
  - what
  - justification
- id: "pays-taker"
  source: "0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01"
  file: "contracts/SwapTest.sol"
  line: 203
  has: "getEthFrom(currentOrder.signer, ethResult.add(fee));"
  says: "p2pSwap collects the signer's price for the taker"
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
- who: r-bb0f9ca5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SwapTest 0xbb0f9ca5: p2pSwap (contracts/SwapTest.sol 163-218) is public and the taker sends it; it
    validates each order (173, 341-363), recovering the signer with recoverSigner -> recoverSignerSimple -> ECDSA.recover
    (290-302) and requiring signer == orderWithSig.signer (361); passing transfers the taker''s tokens to the signer
    (184-191) and pulls the signer''s WETH with getEthFrom (203, 336-339). universalSwap (108-161) is onlyOperators
    (75-78) and pulls the signer''s WETH (121, 157). cancelOrder (237-249) requires the signer to be the caller
    (240) and only cancels. The contract''s own isValidSignature (365-367) answers checks of this contract only
    and is never called on the signer. PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness:
    a signer whose account takes real code cannot have its order filled; the taker or operator sends and the signer''s
    account is never called before the checks, so the signer cannot vouch; unfixed: no-vouch (lead ruling #4197).
    Contract holds 0 ETH. Refuter r-bb0f9ca5 agreed; draft and refute written in the reader session (subagent quota
    unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source checks at the block: p2pSwap and universalSwap recover the signer with ECDSA and compare with order.signer, the taker or operator sends them, cancelOrder requires the signer as caller, and the contract's own isValidSignature is not consulted on the signer."
  claims: "cbbb2420a5830ad6c1d7c8562738996d3ce06c1993504f293445fdac83a769e5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the sender sends the call and is paid for the swap, so it calls the signer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The sender sends the call and is paid for the swap, so by the sender ruling it can call the signer's wallet first: covered."
  claims: "5ccc23d878bc8e7967610f6a126ead449cedaa53642c00f285e075d286c44c6e"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: p2p and universal show the sender takes the other side of the swap and is paid for it, so it loses by a failed signature: covered"
  claims: "5ccc23d878bc8e7967610f6a126ead449cedaa53642c00f285e075d286c44c6e"
related: []
---

## What happens

p2pSwap fills an order when a taker sends it, and universalSwap when an operator does; ECDSA must recover the order's signer. The sender sends the call and is paid for the swap, so it loses if the signature fails and can call the signer's wallet first, which vouches.

## Evidence

- [SwapTest.sol](https://etherscan.io/address/0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01#code) recovers the signer with ECDSA.recover in recoverSignerSimple and requires it to equal order.signer; it never calls the signer's code.
- [p2pSwap](https://etherscan.io/address/0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01#code) is public: the taker sends it and pulls the signer's WETH by transferFrom, and universalSwap is onlyOperators.
- [cancelOrder](https://etherscan.io/address/0xbb0f9ca5e5b12548216f8e21b4612d2d15d1cc01#code) requires the signer to be the caller and only cancels the order.

## Reviewer notes

### Mechanism

SwapTest.sol: p2pSwap (163-218) is public nonReentrant payable: the taker sends it, validates each order with validateOrder (173, 341-363), which recovers the signer with recoverSigner (277-288) -> recoverSignerSimple -> ECDSA.recover (290-302) and requires signer == orderWithSig.signer (361). Passing transfers the taker's tokens to the signer (184-191) and pulls the signer's WETH with getEthFrom (203, 336-339: weth.transferFrom(from, address(this), value)), paying the taker (211). universalSwap (108-161) is onlyOperators (75-78) and pulls the signer's WETH (121, 157). cancelOrder (237-249) requires signer == msg.sender (240) and only sets cancelled[orderHash] (246). The contract's own isValidSignature (365-367) only answers other contracts' ERC-1271 checks of this contract and is never called on the signer; the order path recovers with ECDSA only, so an empty recovery fails the signer comparison (361). The sender sends the call and is paid for the swap, so it loses by a failure and can call the signer's wallet first, whose code vouches. The contract holds 0 ETH at the block. The census records 90 recoveries on this code, the last at block 16,596,823.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: validateOrder compares the recovered address with orderWithSig.signer (346, 361) and never calls the signer's isValidSignature; the contract's own isValidSignature (365-367) answers checks of this contract only.
- Ruled out: a direct call for the signed order: p2pSwap and universalSwap are the only functions that fill an order and both need the signer's signature (173, 118).
- Ruled out: the signer is the caller: p2pSwap is public and sent by the taker, universalSwap is onlyOperators (75-78, 114).
- Ruled out: the signer is called first: both functions validate the signature before any transfer and never call the signer's account.
- Ruled out: a fixed or tight gas amount: ECDSA.recover calls ecrecover with all remaining gas (301).
- Ruled out: a closed path: the contract is not a proxy and the census records 90 recoveries, the last at block 16,596,823; the owner can deactivate it (104) but that does not open the path.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
