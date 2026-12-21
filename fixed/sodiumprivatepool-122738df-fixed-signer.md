---
id: sodiumprivatepool-122738df-fixed-signer
format: 2
title: NFT loan pool stops oracle-priced loans if its oracle key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the oracle's holder moves it to real code; nothing can replace that key, but the owner
  can fix prices.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x122738dff257e2934cd2e15bdf6acad9928fdf86'
  name: SodiumPrivatePool
  code: verified
  code_url: https://etherscan.io/address/0x38905bc6c4b0aecbb3753a9acfa21574874360eb#code
  proxy_of: '0x38905bc6c4b0aecbb3753a9acfa21574874360eb'
  copies: 6
  family: e7ce5ed1b1e532e11600a23f0a23638e
  upgradeable: 'no'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the oracle key moves to real code, set fixed prices with setFixedValue or withdraw the WETH, as the
  key cannot be replaced.
evidence_level: source
checks:
- id: ecdsa
  source: '0x38905bc6c4b0aecbb3753a9acfa21574874360eb'
  file: contracts/SodiumPrivatePool.sol
  line: 288
  has: address signerAddress = ecrecover(
  says: the price message's signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0x38905bc6c4b0aecbb3753a9acfa21574874360eb'
  file: contracts/SodiumPrivatePool.sol
  line: 309
  has: return signerAddress == oracle;
  says: the recovered address must equal the stored oracle
  for:
  - evidence-1
  - what
- id: fixed-first
  source: '0x38905bc6c4b0aecbb3753a9acfa21574874360eb'
  file: contracts/SodiumPrivatePool.sol
  lines:
  - 230
  - 232
  has: if (fixedFloorPrice[collectionCollateral_] != 0) {
  says: a fixed price set by the owner is used before any signature is checked
  for:
  - action
  - justification
  - what
- id: set-fixed
  source: '0x38905bc6c4b0aecbb3753a9acfa21574874360eb'
  file: contracts/SodiumPrivatePool.sol
  line: 151
  has: function setFixedValue(address[] calldata collections_, uint256[] calldata fixedValues_) external onlyOwner
    {
  says: the owner sets fixed prices per collection
  for:
  - action
  - justification
- id: oracle-init
  source: '0x38905bc6c4b0aecbb3753a9acfa21574874360eb'
  file: contracts/SodiumPrivatePool.sol
  line: 48
  has: oracle = oracle_;
  says: oracle is written in initialize, the only place that writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initialized
  storage: '0x122738dff257e2934cd2e15bdf6acad9928fdf86'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the pool has been initialized, so initialize cannot run again
  for:
  - action
  - justification
  - what
- id: no-upgrade
  bytecode: '0x122738dff257e2934cd2e15bdf6acad9928fdf86'
  has: 363d3d373d3d3d363d7338905bc6c4b0aecbb3753a9acfa21574874360eb5af4
  says: the address is a minimal clone with the implementation fixed in its code, so it cannot be upgraded
  for:
  - justification
  - what
- id: oracle
  call: '0x122738dff257e2934cd2e15bdf6acad9928fdf86'
  fn: oracle()(address)
  is: '0xaeb1d03929bf87f69888f381e73fbf75753d75af'
  says: the oracle key the pool trusts
  for:
  - what
- id: oracle-code
  code: '0xaeb1d03929bf87f69888f381e73fbf75753d75af'
  is: empty
  says: the oracle has no code at the block
  for:
  - notes
- id: borrow-pay
  source: '0x38905bc6c4b0aecbb3753a9acfa21574874360eb'
  file: contracts/SodiumPrivatePool.sol
  lines:
  - 85
  - 89
  has: _transferWETH(address(this), borrower_, amount_);
  says: borrow prices the collateral, then pays the pool's WETH to the borrower
  for:
  - what
- id: deposit
  source: '0x38905bc6c4b0aecbb3753a9acfa21574874360eb'
  file: contracts/SodiumPrivatePool.sol
  line: 141
  has: function depositWETH(uint256 amount_) external onlyOwner {
  says: only the owner adds liquidity
  for:
  - what
  - whose
- id: withdraw
  source: '0x38905bc6c4b0aecbb3753a9acfa21574874360eb'
  file: contracts/SodiumPrivatePool.sol
  line: 146
  has: function withdrawWETH(uint256 amount_) external onlyOwner {
  says: the owner withdraws the WETH without a signature
  for:
  - action
  - evidence-2
  - whose
- id: owner-slot
  storage: '0x122738dff257e2934cd2e15bdf6acad9928fdf86'
  slot: 5
  is: '0x0000000000000000000000005df5fe90a065aaeb0c17184bc17c8d12945d334c'
  says: the pool's owner
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: owner-nonce
  nonce: '0x5df5fe90a065aaeb0c17184bc17c8d12945d334c'
  is: 51
  says: the owner is an account that has sent 51 transactions
  for:
  - action
- id: paused
  call: '0x122738dff257e2934cd2e15bdf6acad9928fdf86'
  fn: paused()(bool)
  is: false
  says: the pool is not paused
  for:
  - evidence-2
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x122738dff257e2934cd2e15bdf6acad9928fdf86'
  is: 100000000000000006
  says: the pool holds 0.1 WETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-122738df, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SodiumPrivatePool (verified minimal clone): oracle-priced loans need a floor price signed by the
    fixed oracle key 0xaeb1d039..., no setter. PQ-17, INFORMATIONAL; the live owner can set fixed prices (used before
    any signature) or withdraw the 0.1 WETH unsigned. Which collections have borrowing terms and who holds the key
    are open questions. Refuter agreed; no correction by the reader. Candidate.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SodiumPrivatePool (verified minimal clone): oracle-priced loans need a floor price signed by the fixed oracle key 0xaeb1d039..., no setter. PQ-17, INFORMATIONAL; the live owner can set fixed prices..."
  claims: "270bb3b9a9fc477b48fcca591c1d27d98929cf702cf600021fd5cd9f834a379f"
related: []
---

## What happens

This private pool lends its owner's WETH against NFTs, priced by a floor price that one oracle key signs, unless the owner set a fixed price. The key is set once and nothing can replace it. If its holder moves it to real code, oracle-priced loans fail; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x38905bc6c4b0aecbb3753a9acfa21574874360eb#code) recovers the price signature with ecrecover and accepts it only from the oracle set at initialisation.
- The pool is not paused and holds 0.1 WETH, which the [owner](https://etherscan.io/address/0x5df5fe90a065aaeb0c17184bc17c8d12945d334c) can withdraw without a signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of SodiumPrivatePool (no upgrade path). borrow (lines 71-95) is callable only by the two Sodium manager contracts and only while not paused; it reads the collection's terms (LTV must be non-zero), then _getPriceAndVerify (225-249) returns the owner's fixed price if one is set, else calls _verifyMessage (251-310): the id must match, the timestamp must be within floorPriceLifetime (1,800 s at the block), and ecrecover over the EIP-191 wrapped struct hash must equal oracle. oracle is written only in initialize (line 48), which the initializer guard lets run once; slot 0 shows it ran. No function writes oracle. The owner (slot 5, an EOA with 51 transactions) can pause/unpause, setFixedValue, setTermsForCollection, setfloorPriceLifetime, depositETH/depositWETH and withdrawWETH. The pool's WETH is the owner's liquidity, paid out to borrowers.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: ERC-1271 or a code-size branch for the oracle: _verifyMessage has none (lines 288-309).
- Ruled out: the oracle already has real code: none at the block, so the path works today.
- Ruled out: locked funds: withdrawWETH (line 146) lets the owner take the WETH out with no signature.
- Ruled out: a gas fault: the recovery is a Solidity ecrecover that forwards enough gas; nothing breaks under the change by itself.
- Ruled out: re-running initialize: slot 0 holds 1 (initialized), and the clone code has no other entry to write oracle.
- Ruled out: a team name for project: the source names no team (only revert strings), so project is left empty.

### Questions

- Which collections, if any, have non-zero borrowing terms at the block (PoolBorrowingTermsAdded logs of this pool, or its initialize calldata), and does either manager still route borrows to this pool? Until then the card cannot say whether oracle-priced borrowing is open or dormant (the owner can reopen it with setTermsForCollection).
- Who holds the oracle key 0xaeb1d03929bf87f69888f381e73fbf75753d75af, and does it still sign prices? The message format matches an outside oracle service, which the code does not name.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
