---
id: dmmtoken-84d4afe1-signed-shortcut-lost
format: 2
title: DMM mUSDT gasless requests stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless requests stop for a holder that moves to real code; direct calls still do the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  name: DmmToken
  code: verified
  code_url: https://etherscan.io/address/0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da#code
  copies: 3
  family: 5706396b9f7f745ef3add453fd0d31e9
  upgradeable: 'no'
  admin: '0xb07eb3426d742cda9120931e7028d54f9df34a3e'
value:
  usd: 87
  whose: users
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Tell holders to use direct transfer, approve, mint and redeem calls before their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  line: 1420
  has: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: every gasless request requires the named owner to be the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  lines:
  - 2048
  - 2071
  has: _storage.validateOffChainPermit(
  says: permit sets an allowance on the owner's signature
  for:
  - what
- id: gasless-transfer
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  lines:
  - 2073
  - 2095
  has: _storage.validateOffChainTransfer(
  says: transferFromGaslessRequest moves the owner's tokens on the owner's signature
  for:
  - what
- id: gasless-mint
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  lines:
  - 2155
  - 2175
  has: _storage.validateOffChainMint(
  says: a gasless mint is validated by the owner's signature
  for:
  - what
- id: gasless-redeem
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  lines:
  - 2188
  - 2208
  has: _storage.validateOffChainRedeem(
  says: a gasless redeem is validated by the owner's signature
  for:
  - what
- id: transfer
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  lines:
  - 1597
  - 1605
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  lines:
  - 1621
  - 1628
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  lines:
  - 1960
  - 1968
  has: return _mint(_msgSender(), _msgSender(), underlyingAmount);
  says: mint acts for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: redeem
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  lines:
  - 2010
  - 2017
  has: return _redeem(_msgSender(), _msgSender(), amount, /* shouldUseAllowance */ false);
  says: redeem acts for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause-guard
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  line: 1553
  has: require(!IPausable(pausable()).paused(), "ECOSYSTEM_PAUSED");
  says: the signed functions stop while the controller is paused
  for:
  - what
- id: market-guard
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  line: 1898
  has: require(controller.isMarketEnabledByDmmTokenAddress(address(this)), "MARKET_DISABLED");
  says: minting needs the market enabled at the controller
  for:
  - what
- id: paused
  call: '0xb07eb3426d742cda9120931e7028d54f9df34a3e'
  fn: paused()(bool)
  is: 'false'
  says: the controller is not paused at the block
  for:
  - what
- id: enabled
  call: '0xb07eb3426d742cda9120931e7028d54f9df34a3e'
  fn: isMarketEnabledByDmmTokenAddress(address)(bool)
  args:
  - '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  is: 'true'
  says: this token's market is enabled at the block
  for:
  - what
- id: no1271
  selector: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 entry point
  for:
  - what
- id: active
  call: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  fn: activeSupply()(uint256)
  is: '104331981224'
  says: 104,331.981224 mUSDT are in holders' hands
  for:
  - what
  - whose
- id: redeem-pay
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  is: '86629848'
  says: the contract holds 86.629848 USDT that redemptions pay out
  for:
  - what
  - whose
- id: pauser
  call: '0xb07eb3426d742cda9120931e7028d54f9df34a3e'
  fn: isPauser(address)(bool)
  args:
  - '0x2bfff7c2b59310d659b11b7f1405db03cf0f00b2'
  is: 'true'
  says: the controller's owner can pause it
  for:
  - what
- id: ctl-owner
  call: '0xb07eb3426d742cda9120931e7028d54f9df34a3e'
  fn: owner()(address)
  is: '0x2BfFF7c2b59310D659b11b7f1405Db03Cf0f00B2'
  says: the controller's owner, who can disable the market
  for:
  - what
- id: musd
  call: '0xe2f2a5c287993345a840db3b0845fbc70f5935a5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  is: '170416260000000000'
  says: the contract holds 0.17041626 mUSD
  for:
  - notes
- id: disable
  source: '0xb07eb3426d742cda9120931e7028d54f9df34a3e'
  file: DmmController.sol
  line: 1710
  has: function disableMarket(uint dmmTokenId) public checkTokenExists(dmmTokenId) whenNotPaused onlyOwner {
  says: the controller's owner can disable this market, which stops minting
  for:
  - what
- id: pause-fn
  source: '0xb07eb3426d742cda9120931e7028d54f9df34a3e'
  file: DmmController.sol
  line: 178
  has: function pause() public onlyPauser whenNotPaused {
  says: a pauser can pause the controller, which stops the signed functions
  for:
  - what
- id: redeem-cash
  source: '0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da'
  file: DmmToken.sol
  line: 2137
  has: require(underlyingToken.balanceOf(address(this)) >= underlyingAmount, "INSUFFICI
  says: every redeem, signed or direct, needs enough USDT in the contract to pay it
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-84d4afe1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card calls the path live but omits the redemption liquidity guard: redeem (signed
    or direct) needs USDT at the contract, which holds 86.629848 USDT against 104,331.981224 mUSDT outstanding at
    rate 1.0298, so only about 84 mUSDT can be redeemed until mints or the owner''s depositUnderlying add USDT;
    the card should say so (the card was edited after this answer)'
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DMM mUSDT 0x84d4afe1: permit, gasless transfer, gasless mint and gasless redeem accept only an ECDSA
    signature (no ERC-1271), and approve, transfer, mint and redeem do the same acts by direct call. INFORMATIONAL
    PQ-19. Live: the controller is not paused and the market is enabled (the controller''s owner 0x2bff, a live
    account, can pause or disable). 104,331.98 mUSDT are held by users. Correction on the refuter''s objection:
    the card called the path live without the redeem''s liquidity guard; every redeem, signed or direct, needs the
    contract''s USDT (line 2137), 86.63 USDT at the block, refilled by mints or the owner''s depositUnderlying.
    The card now says so (check redeem-cash). The refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateOffChainRequest (DmmToken.sol:1420) is ECDSA-only with no 1271; transfer/approve/mint/redeem act for msg.sender; controller unpaused, market enabled at the block"
  claims: "7d0e26bb1933a533d4986bd97aca95c9457e8923de3a2ec27b6b3316772afac9"
related: []
---

## What happens

Holders can permit, transfer, mint or redeem this DMM USDT token by ECDSA signature or direct call. Live: not paused, market enabled; redeems also need the contract's USDT, about 86 today. A holder whose account takes real code loses only the signed path.

## Evidence

- [validateOffChainRequest](https://etherscan.io/address/0x84d4afe150da7ea1165b9e45ff8ee4798d7c38da#code) requires the owner to equal the ECDSA-recovered address; approve, transfer, mint and redeem need no signature.

## Reviewer notes

### Mechanism

permit (line 2048), transferFromGaslessRequest (2073), mintFromGaslessRequest (1980) and redeemFromGaslessRequest (2019) each build an EIP-712 digest and call validateOffChainRequest, which requires owner == ecrecover(digest, v, r, s) (line 1420), then checks expiry and nonce. There is no ERC-1271 branch. The direct functions approve (1621), transfer (1597), mint (1960) and redeem (2010) act for msg.sender with no signature. Guards at the block: whenNotPaused reads the controller 0xb07e...4a3e, which is not paused; pause() there is onlyPauser, and the controller owner 0x2bff...00b2 (an account without code, 73 transactions) is a pauser. mint and mintFromGaslessRequest also need isNotDisabled: the controller reports the market (token id 1) enabled; disableMarket is onlyOwner on the controller. Underlying is USDT; the contract holds 86.629848 USDT backing 104,331.981224 mUSDT in holders' hands.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: validateOffChainRequest has none, and isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: a closed path: the controller is not paused and the market is enabled at the block.
- Ruled out: a rated issue: nothing locks with nobody migrating; every gasless act has a direct counterpart for msg.sender. The dossier lists no replays.
- Ruled out: other holdings: besides USDT and its own unissued mUSDT, the contract holds 0.17041626 mUSD (mStable) from one transfer; it does not bear on the signed path and the card makes no holdings claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
