---
id: zenauction-6cd08900-entry-by-own-signature-only
format: 2
title: Dormant auction would not fill orders of traders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only the auction manager sends the rebalance and it earns nothing by an order, so a trader with real code cannot vouch.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  name: ZenAuction
  code: verified
  code_url: https://etherscan.io/address/0x6cd0890054d308264cd68b0b6ba38a36860593ec#code
  copies: 1
  upgradeable: 'no'
  admin: '0xafe66363c27eedb597a140c28b70b32f113fd5a8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Before restarting the auction, tell traders that once their account has real code, their signed orders no
  longer fill here.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  file: src/ZenAuction.sol
  line: 869
  has: address orderSigner = ECDSA.recover(hash, _order.v, _order.r, _order.s);
  says: each order's signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: match
  source: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  file: src/ZenAuction.sol
  line: 870
  has: require(orderSigner == _order.trader, "AB11");
  says: the recovered signer must be the trader named in the order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-call
  source: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  file: src/ZenAuction.sol
  line: 501
  has: _verifyOrder(_orders[i], _clearingPrice, _isDepositingInCrab);
  says: every order of a rebalance is verified before its funds move
  for:
  - action
  - what
- id: manager-only
  source: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  file: src/ZenAuction.sol
  line: 346
  has: require(msg.sender == auctionManager, "AB0");
  says: only the auction manager can send fullRebalance
  for:
  - evidence-2
  - what
- id: pull-weth
  source: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  file: src/ZenAuction.sol
  line: 825
  has: IERC20(weth).transferFrom(_order.trader, address(this), wethAmount);
  says: a buying trader's WETH is pulled from its own account at the fill
  for:
  - justification
- id: pull-sqth
  source: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  file: src/ZenAuction.sol
  line: 830
  has: IERC20(wPowerPerp).transferFrom(_order.trader, address(this), _order.quantity);
  says: a selling trader's wPowerPerp is pulled from its own account at the fill
  for:
  - justification
- id: cancel
  source: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  file: src/ZenAuction.sol
  lines:
  - 458
  - 460
  has: function useNonce(uint256 _nonce) external {
  says: a trader can cancel an order by a direct call that marks its nonce used
  for:
  - notes
- id: recover-lib
  source: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  file: lib/openzeppelin-contracts/contracts/cryptography/ECDSA.sol
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - notes
- id: no-1271
  selector: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value does not appear in the code
  for:
  - evidence-1
- id: valid-rebalance-call
  source: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  file: src/ZenAuction.sol
  line: 400
  has: _isValidRebalance();
  says: fullRebalance always ends in _isValidRebalance
  for:
  - evidence-2
  - what
- id: dtoken-read
  source: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  file: src/ZenAuction.sol
  line: 937
  has: IEulerDToken(dToken).balanceOf(address(bullStrategy));
  says: the delta and collateral check reads the strategy's Euler v1 USDC debt
  for:
  - evidence-2
  - what
- id: immutables
  source: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  file: src/ZenAuction.sol
  line: 89
  has: address private immutable dToken;
  says: the Euler dToken address is fixed in the code
  for:
  - notes
- id: euler-dtoken-reverts
  call: '0x84721a3db22eb852233aeae74f9bc8477f8bcc42'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb46fb07b0c80dbc3f97cae3bfe168acad46df507'
  reverts: true
  says: the Euler v1 USDC debt read of the strategy reverts at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zen-ratio-reverts
  call: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  fn: getCurrentDeltaAndCollatRatio()(uint256,uint256)
  reverts: true
  says: the auction's own delta and collateral read, which every fullRebalance runs at its end, reverts at the block
  for:
  - justification
  - what
- id: bull-controller
  call: '0xb46fb07b0c80dbc3f97cae3bfe168acad46df507'
  fn: powerTokenController()(address)
  is: '0x64187ae08781b09368e6253f9e94951243a493d5'
  says: the strategy's Squeeth controller
  for:
  - evidence-3
- id: controller-shutdown
  call: '0x64187ae08781b09368e6253f9e94951243a493d5'
  fn: isShutDown()(bool)
  is: 'true'
  says: the Squeeth controller is shut down
  for:
  - evidence-3
- id: crab-vault-empty
  call: '0xb46fb07b0c80dbc3f97cae3bfe168acad46df507'
  data: '0xd48540a8'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: getCrabVaultDetails() of the strategy is (0,0)
  for:
  - evidence-3
- id: bull-crab-zero
  call: '0xb46fb07b0c80dbc3f97cae3bfe168acad46df507'
  fn: getCrabBalance()(uint256)
  is: '0'
  says: the strategy holds no crab
  for:
  - evidence-3
- id: manager-is
  call: '0x6cd0890054d308264cd68b0b6ba38a36860593ec'
  fn: auctionManager()(address)
  is: '0xafe66363c27eedb597a140c28b70b32f113fd5a8'
  says: the auction manager is the owner's account
  for:
  - notes
- id: safe-version
  call: '0xafe66363c27eedb597a140c28b70b32f113fd5a8'
  fn: VERSION()(string)
  is: 1.3.0
  says: the manager is a Safe 1.3.0
  for:
  - notes
- id: safe-threshold
  call: '0xafe66363c27eedb597a140c28b70b32f113fd5a8'
  fn: getThreshold()(uint256)
  is: '1'
  says: the manager Safe needs one owner signature
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6cd08900, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: no-vouch is wrong: the manager Safe (1.3.0, threshold 1, MultiSend deployed) can call
    a migrated trader''s wallet first in the same transaction, so its vouch covers the fill; what-2: ''only the
    manager sends, so its wallet cannot vouch'' is false; a third-party sender that calls the signer''s wallet first
    is the case the amendment covers; pattern: PQ-21 is Fixed by vouch, and nobody here loses or gains from the
    failure apart from the sender and the signer; the liveness-only card belongs in  (the card was edited after
    this answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZenAuction: only the auction manager sends fullRebalance, which fills orders only when ECDSA recovers
    to the trader named; no ERC-1271. Dormant at the block: every rebalance ends in an Euler v1 read that reverts,
    and the Squeeth controller is shut down; whether either can come back is the card''s open question (candidate).
    PQ-21, INFORMATIONAL, liveness, unfixed: no-vouch. The refuter of this draft objected that the manager (a Safe
    with threshold 1) could batch a call to the trader''s wallet first, so the card belongs in fixed/. Not followed,
    by the lead''s ruling of 2026-12-21 (#4194): a signer that cannot send the checking call itself stays in findings/
    with no-vouch, whatever the sender could batch; the reader settles the disagreement under review/README.md.
    The card check then flagged a notes sentence that read against no-vouch; reworded.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unfixed: no-vouch holds: fullRebalance is manager-only (line 346) and _verifyOrder needs ECDSA to the trader (869-870); dormant shown by the reverting Euler v1 read and _isValidRebalance"
  claims: "31de50626e08847a7f110f69abd297be2c5e5556000b488ebcae2fb922db5b4d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The auction manager sends the call and earns nothing by an order, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "ef7d4e91e8173c8aacb82c254d6df987933b622d4e65fc1297eb926983483f4b"
related: []
---

## What happens

This auction fills ECDSA-signed trader orders in rebalances its manager sends. It is dormant: every rebalance ends in an Euler v1 read that reverts. If it restarts, the manager earns nothing by an order, so a trader with real code cannot vouch there. A 7702 delegation still can.

## Evidence

- [_verifyOrder](https://etherscan.io/address/0x6cd0890054d308264cd68b0b6ba38a36860593ec#code) recovers the order's signer with ECDSA and requires it to be the trader; the code has no ERC-1271 path.
- [fullRebalance](https://etherscan.io/address/0x6cd0890054d308264cd68b0b6ba38a36860593ec#code) is open to the manager only and ends by reading Euler v1's USDC debt, a read that reverts at the block.
- At the block the [Squeeth controller](https://etherscan.io/address/0x64187ae08781b09368e6253f9e94951243a493d5#code) behind the strategy is shut down and the strategy holds no crab.

## Reviewer notes

### Mechanism

fullRebalance (lines 337-405) requires msg.sender == auctionManager (line 346) and calls _pullFundsFromOrders (line 361), which runs _verifyOrder on each order (line 501). _verifyOrder (lines 842-872) marks the trader's nonce used, hashes the order with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (line 869, ecrecover at ECDSA.sol line 67) and requires it to equal _order.trader (line 870). The trader's WETH or wPowerPerp moves by transferFrom from its own account (lines 825, 830). useNonce (lines 458-460) only cancels. Every fullRebalance ends in _isValidRebalance (line 400), which reads the Euler v1 dToken balance of the strategy (line 937); at block 26,438,999 that read reverts, and so does getCurrentDeltaAndCollatRatio(). The strategy's Squeeth controller is shut down, its crab vault reads (0,0) and it holds no crab. The dToken and eToken addresses are immutables (lines 87-89); the owner's setters change only the manager, tolerances and bounds, so the auction restarts only if Euler v1 reads work again. Under EIP-8151 a trader whose account has real code gets no recovery, and its order reverts the rebalance with AB11. Only the auction manager can send fullRebalance. It is paid nothing by an order and can fill another trader's, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: closed for good: not shown. Revival rests on Euler v1 and the Squeeth controller, outside this contract; see the question.
- Ruled out: an ERC-1271 path: neither isValidSignature nor its magic value is in the code.
- Ruled out: a direct path: fullRebalance and leverageRebalance are manager-only and useNonce only cancels; no function places an order by a direct call.

### Questions

- Can anyone restore Euler v1's dToken and eToken reads for the strategy, or undo the Squeeth controller's shutdown? If neither can, the auction is closed for good and this row is not affected.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: the auction manager sends the call and earns nothing by an order, so it stays no-vouch.
