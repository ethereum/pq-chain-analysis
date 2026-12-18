---
id: miladystrategy-ab1fd693-rotate-signer-before-migrating
format: 2
title: Milady strategy's backend key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab1fd693659c30795bb5f42734093512ab552969'
  name: MiladyStrategy
  code: verified
  code_url: https://etherscan.io/address/0xab1fd693659c30795bb5f42734093512ab552969#code
  copies: 3
  family: d1f8c591d334243a879398da8cf35d2d
  upgradeable: 'no'
  admin: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
value:
  usd: 43
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new backend key with setTrustedSigner before the account that signs permits moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xab1fd693659c30795bb5f42734093512ab552969'
  file: src/MiladyStrategy.sol
  lines:
  - 1051
  - 1052
  has: if (recovered == address(0) || recovered != trustedSigner) revert InvalidSignature();
  says: the permit is recovered with ecrecover and must come from the stored trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: unset
  source: '0xab1fd693659c30795bb5f42734093512ab552969'
  file: src/MiladyStrategy.sol
  line: 1028
  has: if (trustedSigner == address(0)) revert SignerNotSet();
  says: an unset key makes every permit call revert
  for:
  - evidence-1
- id: buy
  source: '0xab1fd693659c30795bb5f42734093512ab552969'
  file: src/MiladyStrategy.sol
  line: 497
  has: _verifyPermit(ACTION_BUY, deadline, backendSignature);
  says: createBuyOffer needs a backend permit
  for:
  - what
- id: fulfil
  source: '0xab1fd693659c30795bb5f42734093512ab552969'
  file: src/MiladyStrategy.sol
  line: 544
  has: _verifyPermit(ACTION_PROCESS_BUY_FULFILLMENT, deadline, backendSignature);
  says: processBuyFulfillment, which lists a bought NFT, needs a backend permit
  for:
  - what
- id: sale
  source: '0xab1fd693659c30795bb5f42734093512ab552969'
  file: src/MiladyStrategy.sol
  line: 609
  has: _verifyPermit(ACTION_PROCESS_SALE, deadline, backendSignature);
  says: processSale needs a backend permit
  for:
  - what
- id: twap
  source: '0xab1fd693659c30795bb5f42734093512ab552969'
  file: src/MiladyStrategy.sol
  line: 694
  has: _verifyPermit(ACTION_TWAP, deadline, backendSignature);
  says: processTokenTwap, which sends sale proceeds to staking, needs a backend permit
  for:
  - what
- id: storage-sale
  source: '0xab1fd693659c30795bb5f42734093512ab552969'
  file: src/MiladyStrategy.sol
  line: 843
  has: _verifyPermit(ACTION_PROCESS_SALE, deadline, backendSignature);
  says: processStorageSale needs a backend permit
  for:
  - what
- id: setter
  source: '0xab1fd693659c30795bb5f42734093512ab552969'
  file: src/MiladyStrategy.sol
  lines:
  - 436
  - 437
  has: trustedSigner = _trustedSigner;
  says: setTrustedSigner, onlyOwner, replaces the stored key
  for:
  - action
  - evidence-2
  - justification
- id: owner-check
  source: '0xab1fd693659c30795bb5f42734093512ab552969'
  file: lib/solady/src/auth/Ownable.sol
  line: 155
  has: if iszero(eq(caller(), sload(_OWNER_SLOT))) {
  says: onlyOwner compares the caller with the stored owner, so the owner acts by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xab1fd693659c30795bb5f42734093512ab552969'
  fn: trustedSigner()(address)
  is: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  says: the stored backend key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xab1fd693659c30795bb5f42734093512ab552969'
  fn: owner()(address)
  is: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  says: the owner is the same account as the backend key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  is: empty
  says: the key's account holds no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  min: 356
  says: the key's account has sent transactions, so it is live
  for:
  - evidence-2
- id: direct-sell
  source: '0xab1fd693659c30795bb5f42734093512ab552969'
  file: src/MiladyStrategy.sol
  line: 648
  has: function sellMiladyDirect(uint256 tokenId) external payable nonReentrant {
  says: anyone buys a listed NFT from the contract with no permit
  for:
  - what
- id: twap-never
  call: '0xab1fd693659c30795bb5f42734093512ab552969'
  fn: lastTwapTimestamp()(uint256)
  is: '0'
  says: no drip to staking has ever run
  for:
  - what
- id: profit-zero
  call: '0xab1fd693659c30795bb5f42734093512ab552969'
  fn: cumulativeProfit()(uint256)
  is: '0'
  says: no profitable sale has ever been recorded
  for:
  - what
- id: no-nft
  call: '0x5af0d9827e0c53e4799bb226655a1de152a425a5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab1fd693659c30795bb5f42734093512ab552969'
  is: '0'
  says: the contract holds no Milady
  for:
  - what
- id: no-orders
  call: '0xab1fd693659c30795bb5f42734093512ab552969'
  fn: activeBuyOrderCount()(uint256)
  is: '0'
  says: no buy offer is open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ab1fd693, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: speaks as if running; the card must state the dormancy (no calls in 90 days, no NFT held,
    no open order, no sale or drip ever recorded) while the live owner could restart it; what-1: ''sell ... only
    with a permit'' is wrong; sellMiladyDirect and sellStorageDirect sell without one, the permit calls only record
    sales and pay rewards (the card was edited after this answer)'
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The reward-paying calls need an ECDSA permit from trustedSigner, which is the owner''s own account
    (no code, nonce 356), replaceable with setTrustedSigner. Refuter objected that the card read as running and
    that NFTs can be sold directly without a permit; the reader rewrote the first line to state it is idle (no NFT
    held, no open offer, no sale recorded) and that the permit gates the rewards, adding the refuter''s checks.
    INFORMATIONAL PQ-17 migration notice.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyPermit (src/MiladyStrategy.sol:1027-1052) requires ecrecover == trustedSigner, onlyOwner setTrustedSigner (436) can rotate it, and the node shows signer = owner, a codeless live account"
  claims: "9d09b3ac8de7ec51e6e852843a9378f457d8d6aaca42ddbed15715fe8d4f69f7"
related: []
---

## What happens

This idle contract (no NFT held, no open offer, no sale recorded) pays rewards on buys, listings and sales only with a permit from a stored backend key. That key is the owner's own account. If it moves to real code, these calls stop; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xab1fd693659c30795bb5f42734093512ab552969#code) recovers the backend signature with ECDSA and requires it to equal the stored trustedSigner.
- In the [verified source](https://etherscan.io/address/0xab1fd693659c30795bb5f42734093512ab552969#code), setTrustedSigner lets the owner replace the key; the owner and the key are one account without code.

## Reviewer notes

### Mechanism

createBuyOffer, processBuyFulfillment, processSale, processTokenTwap and processStorageSale each start with _verifyPermit (lines 1027-1052). It reverts when trustedSigner is unset, builds an EIP-712 ActionPermit digest over the caller, action, the caller's nonce and a deadline, recovers it with ecrecover (all gas forwarded) and requires the result to equal trustedSigner. setTrustedSigner (lines 436-438) is onlyOwner; Solady's _checkOwner compares the caller with the stored owner, so the owner sets a new key by a direct call, no signature needed. At block 26,438,999 trustedSigner and owner() are both 0x36aa...b690, an account without code with nonce 356. The contract holds 0.024 ETH, equal to currentFees; ethToTwap is 0. Without a valid permit nobody earns the caller reward and the NFT cycle stalls; the owner can still cancel buy orders and withdraw ETH (transferEther).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyPermit has none (lines 1027-1052); the contract's own isValidSignature answers Seaport for its orders and never asks the signer.
- Ruled out: a gas amount fixed in the code: the recovery is Solidity's ecrecover, which forwards all gas; the token's Solady permit also forwards gas().
- Ruled out: the token's own ERC-20 permit (holders who move to real code lose it but keep approve) is a separate signed-shortcut notice, not this card.
- Ruled out: a closed path: the key is set and its owner is a live account without code (nonce 356), so the signed path can run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
