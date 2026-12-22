---
id: blindauction-fc9f6be3-rotate-signer-before-migrating
format: 2
title: 'BlindAuction: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The auction ended and it holds no ETH. If its owner reopens both signed paths, a signer with real code breaks them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  name: BlindAuction
  code: verified
  code_url: https://etherscan.io/address/0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xebdb7dff4b27164a56441ff770c42c3138bbcb5e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  file: BlindAuction.sol
  line: 962
  has: ECDSA.recover(
  says: checkValidity recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  file: BlindAuction.sol
  line: 967
  has: ) == signer,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  file: BlindAuction.sol
  line: 1019
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  fn: signer()(address)
  is: '0xd72bffc25bb9eec537b4cfef87a407aebf33cfb4'
  says: The signer it keeps in storage is 0xd72bffc25bb9eec537b4cfef87a407aebf33cfb4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd72bffc25bb9eec537b4cfef87a407aebf33cfb4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: winner-state-condition
  source: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  file: BlindAuction.sol
  line: 990
  has: require(auctionState == 2, "Auction not in concluding state");
  says: A winner's extra deposit admitted by signature needs auction state 2
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: refund-payout
  source: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  file: BlindAuction.sol
  line: 1015
  has: _withdraw(msg.sender, DEPOSIT_AMOUNT);
  says: A refund admitted by signature ends in an ETH payout of the deposit
  for:
  - what
  - evidence-1
  - notes
- id: payout-plain-call
  source: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  file: BlindAuction.sol
  line: 1039
  has: '(bool success, ) = _address.call{value: _amount}("");'
  says: The payout is a plain call that fails when the contract holds less ETH than the amount
  for:
  - what
  - notes
- id: auction-state
  call: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  fn: auctionState()(uint8)
  is: 3
  says: The auction is finished at the block, so signed winner deposits revert at the gate
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  is: 0
  says: The contract holds no ETH at the block, so signed refunds revert at the payout
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: state-setter
  source: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  file: BlindAuction.sol
  line: 1067
  has: function setAuctionState(uint8 state) external onlyOwner {
  says: The owner can move the auction back to a state that takes deposits
  for:
  - what
  - evidence-2
  - action
  - notes
- id: owner
  call: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  fn: owner()(address)
  is: '0xebdb7dff4b27164a56441ff770c42c3138bbcb5e'
  says: The owner is an account without code that can reopen the auction
  for:
  - what
  - evidence-2
  - action
  - notes
- id: owner-live
  nonce: '0xebdb7dff4b27164a56441ff770c42c3138bbcb5e'
  min: 1
  says: The owner's account has sent transactions, so it can act
  for:
  - notes
- id: deposit-refills
  source: '0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7'
  file: BlindAuction.sol
  line: 980
  has: function deposit() external payable {
  says: Anyone can deposit ETH while the auction takes bids, refilling the refund pool
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkValidity (BlindAuction.sol:962-967) compares the ECDSA recovery with the stored signer, which has no code; the live owner (EOA, nonce 11) can replace it with setSigner (line 1019)."
  claims: "d59c008d0c8329c8ca1ef38884c107085e1951b08437450d7f06a37bc1aa5c44"
- who: "parithosh:01a25af2-d710, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signed paths are shut at the block and reopenable: auctionState() is 3 so winnerDepositExtra's gate (BlindAuction.sol:990) fails, and refunds pay DEPOSIT_AMOUNT through a plain call (1015, 1039) while the contract holds 0 ETH; the live owner can setAuctionState (1067) and deposits refill."
  claims: "c958532f9e6ccb6fe0614774f78b482599d78dc8ec27c22d0bfc4345261a0c78"
related: []
---

## What happens

BlindAuction checks an ECDSA signature on winner deposits and refunds, but both are shut: the auction finished and it holds no ETH. The owner can reopen the auction; then a signer with real code breaks both. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [winnerDepositExtra and refund](https://etherscan.io/address/0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7#code) recover the signature with ECDSA against the stored signer; a winner's deposit needs auction state 2 and a refund pays the deposit out as ETH.
- [setAuctionState](https://etherscan.io/address/0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7#code) moves the auction back to a state that takes deposits; [deposit](https://etherscan.io/address/0xfc9f6be3f6c2e8d90c05e661ca8b6d2564a20de7#code) refills the refund pool. Only the owner can call them.
- The auction is finished and the contract holds no ETH at the block. The owner is [0xebdb…bcb5e](https://etherscan.io/address/0xebdb7dff4b27164a56441ff770c42c3138bbcb5e), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

checkValidity (BlindAuction.sol, line 956) recovers a signer on line 962 and tests it on line 967 against the signer it keeps in storage (signer() returns 0xd72bffc25bb9eec537b4cfef87a407aebf33cfb4). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (BlindAuction.sol, line 1019) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: auctionState() is 3, so winnerDepositExtra's require (BlindAuction.sol:990) fails for every signature; refund passes its state gate (2 or 3) but pays DEPOSIT_AMOUNT through a plain call (lines 1015, 1039) while the contract holds 0 ETH, so the payout fails. The owner 0xebdb7dff4b27164a56441ff770c42c3138bbcb5e, an account without code that has sent transactions (nonce 11 at the block), can setAuctionState (line 1067) back to 1 or 2; deposit() (line 980) then refills the pool. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the finished auction, the empty balance and the owner's way to reopen both signed paths; migration notice and rating stand.
