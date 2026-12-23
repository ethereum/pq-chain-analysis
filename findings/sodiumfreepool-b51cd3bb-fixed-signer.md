---
id: sodiumfreepool-b51cd3bb-fixed-signer
format: 2
title: Sodium loan pool stops oracle-priced loans if its oracle takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed oracle''s account takes real code, oracle-priced loans stop; borrower and lender cannot make it vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  name: SodiumFreePool
  code: verified
  code_url: https://etherscan.io/address/0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Set fixed floor prices with setFixedValue or withdraw the WETH before the oracle account takes real code;
  an EIP-7702 delegation is safe.
evidence_level: source
checks:
- id: oracle-decl
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 27
  has: address public oracle;
  says: the oracle address is a public state variable
  for:
  - what
- id: only-owner
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 33
  has: 'require(owner == msg.sender, "Ownable: caller is not the owner");'
  says: only the owner stored in slot 6 can call owner-only functions
  for:
  - action
  - evidence-2
  - evidence-3
  - whose
- id: oracle-ctor
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 46
  has: oracle = initializeStruct_.oracle;
  says: the constructor sets the oracle, the only write to it in the source
  for:
  - evidence-2
  - justification
  - what
- id: no-set-oracle
  selector: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  fn: setOracle(address)
  absent: true
  says: the runtime code has no setOracle function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-init
  selector: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  fn: initialize()
  absent: true
  says: the runtime code has no initializer that could write the oracle
  for:
  - evidence-2
  - justification
  - what
- id: no-upgrade
  selector: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - evidence-2
  - justification
  - what
- id: verify-ecrecover
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  lines:
  - 288
  - 306
  has: address signerAddress = ecrecover(
  says: the price message is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: verify-match
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 309
  has: return signerAddress == oracle;
  says: the recovered address must equal the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: verify-req
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 243
  has: 'require(_verifyMessage(id, message_), "Sodium: payload is not signed by oracle");'
  says: borrow reverts when the price message fails the oracle check
  for:
  - evidence-1
  - justification
  - what
- id: price-call
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 81
  has: uint256 price = _getPriceAndVerify(collectionCollateral_, message_);
  says: borrow sizes the loan by the price this check returns
  for:
  - evidence-1
  - what
- id: borrow-manager
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 75
  has: 'require(sodiumManagerERC1155 == msg.sender || sodiumManagerERC721 == msg.sender, "Sodium: manager only");'
  says: only the two Sodium managers can call borrow
  for:
  - evidence-1
  - what
  - whose
- id: borrow-pay
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 85
  has: _transferWETH(address(this), borrower_, amount_);
  says: borrow pays the loan in WETH from the pool to the borrower
  for:
  - evidence-1
  - what
  - whose
- id: borrow-paused
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 74
  has: ) external whenNotPaused returns (uint256) {
  says: borrow runs only while the pool is not paused
  for:
  - what
- id: fixed-first
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  lines:
  - 230
  - 232
  has: if (fixedFloorPrice[collectionCollateral_] != 0) {
  says: a fixed floor price set by the owner is used before any signature check
  for:
  - action
  - evidence-1
  - what
- id: set-fixed
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 151
  has: function setFixedValue(address[] calldata collections_, uint256[] calldata fixedValues_) external onlyOwner
    {
  says: the owner sets fixed floor prices per collection
  for:
  - action
- id: set-terms
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 171
  has: function setTermsForCollection(
  says: the owner adds or removes collections and their loan terms
  for:
  - notes
- id: unpause
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 344
  has: function unpause() external onlyOwner {
  says: the owner can unpause the pool
  for:
  - evidence-2
  - what
- id: deposit
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 141
  has: function depositWETH(uint256 amount_) external onlyOwner {
  says: the owner can add WETH liquidity to the pool
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
  - whose
- id: withdraw
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 146
  has: function withdrawWETH(uint256 amount_) external onlyOwner {
  says: the owner can withdraw the pool's WETH without a signature
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - whose
- id: owner-slot
  storage: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000006'
  is: '0x0000000000000000000000006d1477b60f25697971cb9cc195488f5a0ed7aee2'
  says: slot 6 holds the pool's owner
  for:
  - action
  - evidence-2
  - whose
- id: owner-code
  code: '0x6d1477b60f25697971cb9cc195488f5a0ed7aee2'
  is: empty
  says: the owner account holds no code at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x6d1477b60f25697971cb9cc195488f5a0ed7aee2'
  is: 42
  says: the owner account has sent 42 transactions
  for:
  - action
  - evidence-2
  - evidence-3
  - whose
- id: oracle-call
  call: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  fn: oracle()(address)
  is: '0xaeb1d03929bf87f69888f381e73fbf75753d75af'
  says: oracle() returns 0xaeb1d039 at the block
  for:
  - evidence-3
  - what
- id: oracle-code
  code: '0xaeb1d03929bf87f69888f381e73fbf75753d75af'
  is: empty
  says: the oracle account has no code at the block, so its signatures recover today
  for:
  - evidence-3
- id: oracle-nonce
  nonce: '0xaeb1d03929bf87f69888f381e73fbf75753d75af'
  is: 0
  says: the oracle account has sent no transaction; it signs off chain
  for:
  - evidence-3
- id: paused
  call: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  fn: paused()(bool)
  is: true
  says: the pool is paused at the block
  for:
  - evidence-2
  - what
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  is: 0
  says: the pool holds no WETH at the block
  for:
  - evidence-2
  - what
  - whose
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  is: 0
  says: the pool holds no ETH at the block
  for:
  - evidence-2
  - whose
- id: no-1271
  selector: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - what
- id: no-1271-legacy
  selector: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 check
  for:
  - notes
- id: mgr-impl
  storage: '0x616b179c6fbc931f2d3b9b6d5b4e107ec8c713df'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000065e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  says: the ERC721 manager proxy runs the SodiumManager implementation
  for:
  - notes
- id: mgr-borrower
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  line: 515
  has: 'require(msg.sender == loan.borrower, "Sodium: msg.sender is not borrower");'
  says: only the loan's borrower can send the borrow call through the manager
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: mgr-pass
  source: '0x65e9d6c759ddefa65fbcb16ed3c9b5df08a56176'
  file: contracts/SodiumManager.sol
  lines:
  - 398
  - 405
  has: poolRequest_.oracleMessage
  says: the manager passes the borrower's oracle message to the pool's borrow
  for:
  - what
- id: mgr-1155-impl
  storage: '0x270bf28dfb9088f0656311ada8e230d929a50766'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000099c90e3f17bf64080806e0481d15191262ee4739'
  says: the ERC1155 manager proxy runs the SodiumERC1155Manager implementation
  for:
  - notes
- id: mgr-1155-borrower
  source: '0x99c90e3f17bf64080806e0481d15191262ee4739'
  file: contracts/SodiumManager.sol
  line: 515
  has: 'require(msg.sender == loan.borrower, "Sodium: msg.sender is not borrower");'
  says: the ERC1155 manager also takes the borrow call only from the loan's borrower
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless it vouches in that transaction
  for:
  - justification
  - what
- id: deposit-eth
  source: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  file: contracts/SodiumFreePool.sol
  line: 135
  has: function depositETH() external payable onlyOwner {
  says: only the owner adds ETH liquidity to the pool
  for:
  - evidence-3
  - what
  - whose
- id: oracle-slot
  storage: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000008'
  is: '0x000000000000000000000000aeb1d03929bf87f69888f381e73fbf75753d75af'
  says: slot 8 holds the oracle
  for:
  - evidence-3
- id: no-init-full
  selector: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  fn: initialize(address,address,address,address,address,uint128,address[],(uint256,uint256)[],uint256)
  absent: true
  says: the code has no initializer with the interface's full signature
  for:
  - evidence-2
  - what
- id: pool-code
  code: '0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06'
  is: contract
  bytes: 12052
  says: the address is a 12,052-byte contract
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b51cd3bb, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the pool''s WETH is the owner''s own liquidity — depositETH/depositWETH are onlyOwner
    (SodiumFreePool.sol lines 135, 141), withdrawWETH is onlyOwner (line 146) and the card''s own withdraw check
    shows the owner can take it without a signature; whose should be operator (as the sibling SodiumPrivatePool
    and ERC721LendingPool02 cards say), not users.; unfixed: the card says unfixed: third-party, but the money at
    stake is the owner''s own WETH, which the owner''s PQ-17 ruling of 2026-12-19 counts  (the card was edited after
    this answer)'
- who: reader-198, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SodiumFreePool (verified, not a proxy): borrow, callable only by the Sodium managers for the loan''s
    borrower, prices the loan from the owner''s fixedFloorPrice or an oracle-signed price, and pays the owner''s
    own WETH; the oracle is set only in the constructor (no setter, initializer or upgrade). PQ-17 fixed-signer,
    INFORMATIONAL, impact liveness, covered (no unfixed), whose operator: the pool''s WETH is the owner''s own liquidity
    (depositETH/depositWETH/withdrawWETH onlyOwner), so the owner loses the lending and borrowers keep their collateral;
    the signer''s account can vouch. Refuter objected to whose (users), unfixed (third-party) and what-1/what-2/justification;
    reader agreed, set whose operator, removed unfixed, rewrote what and justification to show the fixed-price path
    and the owner''s loss, added the fixed-first, deposit, withdraw, only-owner and manager checks. Corrected draft
    accepted.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Oracle-priced borrow needs the fixed oracle's ECDSA signature; the pool lends the owner's own WETH and the signer can vouch, so covered; the pool is paused with no WETH; checks pass."
  claims: "9e9ff2f1e3f485430c6882c92896025ddfb9abc141f7be7dbbbb354ac76fea51"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the borrower sends the loan with the oracle's message; the oracle is set only in the constructor and is not the owner; a fixed price does not replace it"
  claims: "d86b34cbf34a6f898712ed75afdc9548fcf7e807d7d5dfd1382e8eda4713400b"
related: []
---

## What happens

The pool lends its owner's WETH at the owner's fixed price or an oracle-signed price. The oracle is set once. If its account takes real code, oracle-priced loans revert: borrowers lose the loan and the owner the lending; neither can make it vouch. The pool is paused and holds no WETH.

## Evidence

- [SodiumFreePool.sol](https://etherscan.io/address/0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06#code) checks an oracle-signed price (or the owner's fixed price) and pays WETH from the pool to the borrower.
- [The deployed code](https://etherscan.io/address/0xb51cd3bb6be3a61527fa145ab55783fe1c9aba06#code) has no function to replace the oracle; the pool is paused and holds no WETH at the block, and its owner can reopen it.
- [The owner](https://etherscan.io/address/0x6d1477b60f25697971cb9cc195488f5a0ed7aee2) provides and withdraws the WETH; [the oracle](https://etherscan.io/address/0xaeb1d03929bf87f69888f381e73fbf75753d75af) has no code.

## Reviewer notes

### Mechanism

SodiumFreePool.borrow (SodiumFreePool.sol 67-95) is callable only by the two managers (75) and only while not paused (74). It reads the collection's terms, then _getPriceAndVerify (225-249): a non-zero fixedFloorPrice set by the owner is returned as is (230-232); otherwise it requires _verifyMessage (243). _verifyMessage (251-310) checks the id and timestamp, parses a 64- or 65-byte signature, calls ecrecover over the EIP-191-wrapped EIP-712 hash (288-306), and returns signerAddress == oracle (309). oracle is written only in the constructor (46); not a proxy; no setter, initializer or upgrade selector. SodiumManager.sol requires msg.sender == loan.borrower (514-525) and passes poolRequest_.oracleMessage to pool.borrow (393-415). The oracle 0xaeb1d039 has no code and nonce 0. Under EIP-8151, once the oracle has real code, ecrecover returns nothing, _verifyMessage returns false, and borrow reverts with 'Sodium: payload is not signed by oracle'. The pool lends its owner's own WETH (depositETH/depositWETH/withdrawWETH are onlyOwner, 135-150), so the owner loses the lending, not the borrower (who keeps the collateral); the oracle is another account, and neither the borrower who sends the loan nor the owner is shown able to make it vouch: unfixed third-party. A fixed price switches the check off; it does not replace the key. The owner (slot 6, EOA with nonce 42) can unpause, deposit and set fixed prices with setFixedValue (151-165), which skip the oracle check. At the block the pool is paused and holds 0 WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: _verifyMessage only calls ecrecover (288-309); no isValidSignature selector.
- Ruled out: A setter or upgrade: oracle is written only in the constructor (46); setOracle, initialize and upgradeTo absent.
- Ruled out: The oracle already has real code or is zero: oracle() returns 0xaeb1d039, an empty account with nonce 0.
- Ruled out: A direct borrow: borrow always calls _getPriceAndVerify (81); only an owner-set fixed price bypasses it (230-232).
- Ruled out: A path closed for good: the pool is paused and holds no WETH, but the owner is live (nonce 42) and can unpause.
- Ruled out: Funds locked: borrow pays the borrower (85) and withdrawWETH (146) lets the owner withdraw unsigned.
- Ruled out: Other tokens or NFTs: only ETH and WETH were read, so the card does not say it holds nothing.
- Ruled out: Users' funds: the pool's WETH is the owner's own (depositETH/depositWETH/withdrawWETH onlyOwner); the owner loses the lending, borrowers keep their collateral: whose operator.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
