---
id: crownpositionexchange-17897f6a-entry-by-own-signature-only
format: 2
title: Order makers whose accounts take real code lose signed orders on this exchange
status: confirmed
severity: INFORMATIONAL
justification: Only a maker whose account takes real code loses signed orders here; its tokens stay in its wallet.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  name: CrownPositionExchange
  code: verified
  code_url: https://etherscan.io/address/0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e1764e8a1cb252e36221d13e82203b947c30b1f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to have open orders filled or cancel them before moving their accounts to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: code
  code: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  is: contract
  bytes: 17405
  says: the address holds the exchange's 17,405-byte verified code at the block
  for:
  - what
- id: fill-fn
  source: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  file: CrownPositionExchange.sol
  line: 139
  has: function fillOrder(Order calldata order, bytes calldata signature, uint256 fillAmount) external nonReentrant
    {
  says: fillOrder is the public entry that fills a signed order
  for:
  - evidence-2
  - what
- id: verify-order
  source: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  file: CrownPositionExchange.sol
  lines:
  - 413
  - 419
  has: address signer = ECDSA.recover(orderHash, signature);
  says: _verifyOrder recovers the order signer with ECDSA and requires it to equal order.maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maker-match
  source: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  file: CrownPositionExchange.sol
  line: 418
  has: 'require(signer == order.maker, "EX: bad signature");'
  says: the recovered signer must equal the order's maker
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-precompile
  source: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA recovers the signer through the ecrecover precompile
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 193
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: an empty recovery is treated as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts when the signature recovers no address
  for:
  - what
- id: no-1271
  bytecode: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sell-transfer
  source: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  file: CrownPositionExchange.sol
  line: 190
  has: conditionalTokens.safeTransferFrom(order.maker, taker, positionId, fillAmount, "");
  says: a sell fill moves the maker's position tokens straight to the taker
  for:
  - evidence-2
  - justification
  - what
- id: buy-pull
  source: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  file: CrownPositionExchange.sol
  line: 186
  has: uint256 actualIn = _pullCollateral(collateralToken, order.maker, address(this), collateralPortion);
  says: a buy fill pulls the maker's collateral in the same call
  for:
  - evidence-2
  - justification
  - what
- id: cancel-direct
  source: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  file: CrownPositionExchange.sol
  lines:
  - 134
  - 137
  has: nonceUsed[msg.sender][nonce] = true;
  says: cancelOrder marks the caller's own nonce used with no signature
  for:
  - action
  - evidence-2
- id: match-verify
  source: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  file: CrownPositionExchange.sol
  lines:
  - 308
  - 316
  has: bytes32 hashTaker = _verifyOrder(takerOrder, takerSig);
  says: the operator-only matchOrders also verifies each order's ECDSA signature
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  is: 0
  says: the exchange holds no ETH at the block
  for:
  - notes
- id: owner
  call: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  fn: owner()(address)
  is: '0x8e1764e8a1cb252e36221d13e82203b947c30b1f'
  says: the owner at the block is 0x8e1764e8a1cb252e36221d13e82203b947c30b1f
  for:
  - notes
- id: owner-code
  code: '0x8e1764e8a1cb252e36221d13e82203b947c30b1f'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x8e1764e8a1cb252e36221d13e82203b947c30b1f'
  is: 389
  says: the owner has sent 389 transactions, so the owner key is live
  for:
  - notes
- id: setters
  source: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  file: CrownPositionExchange.sol
  lines:
  - 96
  - 124
  has: function setOperator(address newOperator) external onlyOwner {
  says: the owner-only setters change the operator, fees and batch length
  for:
  - notes
- id: no-upgrade
  selector: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-pause
  selector: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: impl-slot
  storage: '0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-17897f6a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Refuter agreed; moved to entry-by-own-signature-only (PQ-21 INFORMATIONAL): CrownPositionExchange
    _verifyOrder recovers ECDSA and requires signer == order.maker on every fill path with no ERC-1271 path; a maker
    whose account takes real code loses signed orders; cancelOrder marks the caller''s own nonce used; tokens stay
    in the maker''s wallet; no upgrade or pause. Card crownpositionexchange-17897f6a-entry-by-own-signature-only.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks reproduce at block 26438999: CrownPositionExchange _verifyOrder recovers ECDSA and compares to order.maker with no ERC-1271 path, every fill path requires the signature, cancelOrder is a direct caller nonce cancel, and the contract holds nothing; PQ-21 INFORMATIONAL notice is right."
  claims: "9e6a097858d1d583d2eb62b5a528fb64665ad845a6279969784e0ec3e721f5db"
related: []
---

## What happens

This exchange fills conditional-token orders a maker signs with ECDSA; a taker submits one and the fill moves the maker's tokens or collateral. A maker whose account takes real code can no longer have orders filled; an EIP-7702 delegation still works, and the maker's tokens stay in its wallet.

## Evidence

- [CrownPositionExchange](https://etherscan.io/address/0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb#code) recovers each order's signer with ECDSA and requires it to equal order.maker; no ERC-1271 check.
- [fillOrder](https://etherscan.io/address/0x17897f6a1b5fc57e531bb2f0073b65b26bb3c3fb#code) moves the maker's tokens or collateral; cancelOrder marks the caller's own nonce used without a signature.

## Reviewer notes

### Mechanism

_verifyOrder (CrownPositionExchange.sol, lines 413-419) checks expiry and the maker's nonce, hashes the order with EIP-712 and recovers the signer with ECDSA.recover (line 417); it requires signer == order.maker (line 418). ECDSA.recover calls ecrecover (ECDSA.sol line 190), treats an empty result as invalid (lines 191-193) and reverts with ECDSAInvalidSignature (line 277). Every fill path uses _verifyOrder: fillOrder (line 139), fillOrders, fillOrderETH, fillOrdersETH and the operator-only matchOrders (lines 316, 342), with no msg.sender == order.maker exemption. _executeFill (lines 171-196) moves the maker's position tokens to the taker (line 190) or pulls its collateral (line 186) in the same call. No function places an order without a signature; cancelOrder (lines 134-137) marks the caller's own nonce used. Neither ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns nothing for an account with real code, so a maker's orders stop filling; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with real code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and _verifyOrder (lines 413-419) has only the ECDSA recovery.
- Ruled out: a direct call that places a maker's order: no function accepts an order from msg.sender without a signature; a maker's own call to fillOrder still goes through _verifyOrder (lines 172, 413-419). A user with real code can still trade as the taker of another's signed order, but cannot post its own order.
- Ruled out: a stored or fixed signer key: the recovered address is compared with order.maker, the maker named in the order, not a key the contract keeps.
- Ruled out: a signature another party relied on earlier: it is checked in the same fill call that moves the tokens (lines 172, 186-192).
- Ruled out: a fixed gas amount: ECDSA.recover calls the ecrecover builtin, which forwards all gas; the dossier lists no replays and the code has no capped call.
- Ruled out: a closed path or a pause: no pause and no upgrade function; the owner 0x8e1764e8a1cb252e36221d13e82203b947c30b1f (no code, nonce 389) has no setter for the signature check; its setters change the operator, fees and batch length (lines 96-124).
- Ruled out: dormancy: the row records 0 transactions in the 90 days to the block and the exchange holds 0 ETH; the owner key is live and any taker can fill a signed order, so the path is not closed.
- Ruled out: a separate rated gas finding beside the notice: the dossier lists no replay and the code forwards all gas to the recovery, so none is claimed.
- Ruled out: copies: the dossier lists no other address running this code; this address runs its own verified code, is not a proxy (the EIP-1967 slot is empty) and is not an implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
