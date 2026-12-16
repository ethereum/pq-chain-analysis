---
id: itoken-1a5de76e-signed-shortcut-lost
format: 2
title: dForce iToken permit stops working for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the EIP-2612 permit, and only by moving its account to real code; approve sets
  the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  name: iToken
  code: verified
  code_url: https://etherscan.io/address/0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25#code
  copies: 5
  family: e2066186cebd1b4ef11c5ebeb0006eb7
  upgradeable: 'no'
  admin: '0x6f43161e3a56501ea14b2901132a4d9f0945e179'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their account takes real code; call approve directly instead.
evidence_level: source
checks:
- id: impl-code
  code: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  is: contract
  bytes: 18240
  says: the address holds the iToken implementation code
  for:
  - what
- id: impl-not-proxy
  storage: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: this address is not itself a proxy
  for:
  - notes
- id: src-permit
  source: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  file: contracts/TokenBase/Base.sol
  lines:
  - 512
  - 549
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-permit-match
  source: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  file: contracts/TokenBase/Base.sol
  lines:
  - 543
  - 546
  has: _recoveredAddress == _owner
  says: the recovered address must equal the named owner
  for:
  - evidence-1
  - justification
  - what
- id: src-approve
  source: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  file: contracts/library/ERC20.sol
  lines:
  - 102
  - 109
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - justification
  - what
- id: sel-approve
  selector: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply-zero
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: totalSupply()(uint256)
  is: 0
  says: the total supply at this address is zero
  for:
  - what
- id: cash-zero
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: getCash()(uint256)
  is: 0
  says: the cash of this market is zero
  for:
  - what
- id: borrows-zero
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: totalBorrows()(uint256)
  is: 0
  says: total borrows at this address are zero
  for:
  - what
- id: reserves-zero
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: totalReserves()(uint256)
  is: 0
  says: total reserves at this address are zero
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: usdc-zero
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  is: 0
  says: the address holds no USDC
  for:
  - notes
- id: underlying
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: underlying()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the underlying is USDC
  for:
  - notes
- id: init-flag
  storage: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  slot: 0
  is: 1
  says: the contract was initialized at its own address
  for:
  - what
- id: name
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: name()(string)
  is: dForce Token
  says: the name is dForce Token
  for:
  - what
- id: symbol
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: symbol()(string)
  is: iToken
  says: the symbol is iToken
  for:
  - what
- id: controller
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: controller()(address)
  is: '0x8b53ab2c0df3230ea327017c91eb909f815ad113'
  says: the controller is 0x8B53...Ad113
  for:
  - notes
- id: unlisted
  call: '0x8b53ab2c0df3230ea327017c91eb909f815ad113'
  fn: hasiToken(address)(bool)
  args:
  - '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  is: false
  says: the controller does not list this iToken
  for:
  - evidence-3
  - what
- id: mint-reverts
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: mint(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000003'
  - '1000000'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: Token has not been listed
  says: mint reverts because the token is not listed
  for:
  - notes
- id: borrow-reverts
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: borrow(uint256)
  args:
  - '0'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: Token has not been listed
  says: borrow reverts because the token is not listed
  for:
  - notes
- id: transfer-reverts
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000004'
  - '1'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: Token has not been listed
  says: transfer reverts because the token is not listed
  for:
  - notes
- id: redeem-reverts
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: redeem(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000003'
  - '1'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: Token has not been listed
  says: redeem reverts because the token is not listed
  for:
  - notes
- id: proxy-eux-impl
  storage: '0xab9c8c81228abd4687078ebda5ae236789b08673'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  says: proxy 0xab9c8c81... points to this implementation
  for:
  - notes
- id: proxy-vcrv-impl
  storage: '0xd8d07a8ab4f6a1cc4cf86b3cb11b78a7c1e701ad'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  says: proxy 0xd8d07a8a... points to this implementation
  for:
  - notes
- id: proxy-iux-impl
  storage: '0xf54954ba7e3cdfda23941753b48039ab5192aea0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  says: proxy 0xf54954ba... points to this implementation
  for:
  - notes
- id: live-name
  call: '0xd8d07a8ab4f6a1cc4cf86b3cb11b78a7c1e701ad'
  fn: name()(string)
  is: dForce Curve USX/3CRV
  says: the live proxy is dForce Curve USX/3CRV
  for:
  - notes
- id: live-symbol
  call: '0xd8d07a8ab4f6a1cc4cf86b3cb11b78a7c1e701ad'
  fn: symbol()(string)
  is: vCRV USX/3CRV
  says: its symbol is vCRV USX/3CRV
  for:
  - notes
- id: live-supply
  call: '0xd8d07a8ab4f6a1cc4cf86b3cb11b78a7c1e701ad'
  fn: totalSupply()(uint256)
  is: '1821356577580032807768'
  says: the live proxy has a non-zero supply
  for:
  - notes
- id: live-cash
  call: '0xd8d07a8ab4f6a1cc4cf86b3cb11b78a7c1e701ad'
  fn: getCash()(uint256)
  is: '1821356577580032807768'
  says: the live proxy holds the same amount of its underlying
  for:
  - notes
- id: live-underlying
  call: '0xd8d07a8ab4f6a1cc4cf86b3cb11b78a7c1e701ad'
  fn: underlying()(address)
  is: '0x76264772707c8bc24261516b560cbf3cbe6f7819'
  says: the live proxy's underlying is 0x76264772...
  for:
  - notes
- id: live-underlying-balance
  call: '0x76264772707c8bc24261516b560cbf3cbe6f7819'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8d07a8ab4f6a1cc4cf86b3cb11b78a7c1e701ad'
  is: '1821356577580032807768'
  says: the proxy's underlying balance equals its supply
  for:
  - notes
- id: live-controller
  call: '0xd8d07a8ab4f6a1cc4cf86b3cb11b78a7c1e701ad'
  fn: controller()(address)
  is: '0x1e96e916a64199069ccea2e6cf4d63d30a61b93d'
  says: the live proxy's controller is 0x1E96...
  for:
  - notes
- id: live-listed
  call: '0x1e96e916a64199069ccea2e6cf4d63d30a61b93d'
  fn: hasiToken(address)(bool)
  args:
  - '0xd8d07a8ab4f6a1cc4cf86b3cb11b78a7c1e701ad'
  is: true
  says: the live proxy is listed in its controller
  for:
  - notes
- id: eux-name
  call: '0xab9c8c81228abd4687078ebda5ae236789b08673'
  fn: name()(string)
  is: dForce EUR
  says: proxy 0xab9c8c81... is dForce EUR
  for:
  - notes
- id: eux-symbol
  call: '0xab9c8c81228abd4687078ebda5ae236789b08673'
  fn: symbol()(string)
  is: iEUX
  says: its symbol is iEUX
  for:
  - notes
- id: eux-supply
  call: '0xab9c8c81228abd4687078ebda5ae236789b08673'
  fn: totalSupply()(uint256)
  is: 0
  says: proxy 0xab9c8c81... has zero supply
  for:
  - notes
- id: eux-cash
  call: '0xab9c8c81228abd4687078ebda5ae236789b08673'
  fn: getCash()(uint256)
  is: 0
  says: proxy 0xab9c8c81... has zero cash
  for:
  - notes
- id: iux-name
  call: '0xf54954ba7e3cdfda23941753b48039ab5192aea0'
  fn: name()(string)
  is: dForce USD
  says: proxy 0xf54954ba... is dForce USD
  for:
  - notes
- id: iux-symbol
  call: '0xf54954ba7e3cdfda23941753b48039ab5192aea0'
  fn: symbol()(string)
  is: iUSX
  says: its symbol is iUSX
  for:
  - notes
- id: iux-supply
  call: '0xf54954ba7e3cdfda23941753b48039ab5192aea0'
  fn: totalSupply()(uint256)
  is: 0
  says: proxy 0xf54954ba... has zero supply
  for:
  - notes
- id: iux-cash
  call: '0xf54954ba7e3cdfda23941753b48039ab5192aea0'
  fn: getCash()(uint256)
  is: 0
  says: proxy 0xf54954ba... has zero cash
  for:
  - notes
- id: impl-supply
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply at this address is zero
  for:
  - notes
- id: impl-cash
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: getCash()(uint256)
  is: 0
  says: getCash at this address is zero
  for:
  - notes
- id: impl-borrows
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: totalBorrows()(uint256)
  is: 0
  says: totalBorrows at this address is zero
  for:
  - notes
- id: impl-reserves
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: totalReserves()(uint256)
  is: 0
  says: totalReserves at this address is zero
  for:
  - notes
- id: impl-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: impl-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  is: 0
  says: the address holds no USDC
  for:
  - notes
- id: impl-listed
  call: '0x8b53ab2c0df3230ea327017c91eb909f815ad113'
  fn: hasiToken(address)(bool)
  args:
  - '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  is: false
  says: the controller does not list this iToken
  for:
  - notes
- id: impl-init
  storage: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  slot: 0
  is: 1
  says: the implementation is initialized at its own address
  for:
  - notes
- id: impl-owner
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: owner()(address)
  is: '0x6f43161e3a56501ea14b2901132a4d9f0945e179'
  says: the implementation owner is 0x6f43...
  for:
  - evidence-3
  - what
- id: impl-setcontroller
  call: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  fn: _setController(address)()
  args:
  - '0x8b53ab2c0df3230ea327017c91eb909f815ad113'
  from: '0x6f43161e3a56501ea14b2901132a4d9f0945e179'
  is: 0x
  says: the implementation owner can call _setController
  for:
  - evidence-3
  - what
- id: ctrl-owner
  call: '0x8b53ab2c0df3230ea327017c91eb909f815ad113'
  fn: owner()(address)
  is: '0x17e66b1e0260c930bfa567ff3ab5c71794279b94'
  says: the controller owner is 0x17e66...
  for:
  - evidence-3
  - what
- id: exec-owner
  call: '0x17e66b1e0260c930bfa567ff3ab5c71794279b94'
  fn: owner()(address)
  is: '0x145c79a1f0e1ad5ad7fc8d99548a02a07b24f8fd'
  says: the controller owner is owned by the Safe 0x145c...
  for:
  - what
- id: safe-threshold
  call: '0x145c79a1f0e1ad5ad7fc8d99548a02a07b24f8fd'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 of 5 owners
  for:
  - what
- id: safe-nonce
  call: '0x145c79a1f0e1ad5ad7fc8d99548a02a07b24f8fd'
  fn: nonce()(uint256)
  is: 141
  says: the Safe is live with 141 executed transactions
  for:
  - what
- id: oracle-owner
  call: '0xb4de37b03f7ace98fb795572b18ae3cfae85a628'
  fn: owner()(address)
  is: '0x17e66b1e0260c930bfa567ff3ab5c71794279b94'
  says: the price oracle is owned by the same 0x17e66...
  for:
  - evidence-3
  - what
- id: oracle-model
  call: '0xb4de37b03f7ace98fb795572b18ae3cfae85a628'
  fn: _setAssetPriceModel(address,address)()
  args:
  - '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  - '0xbffebf86cba6b4695a414059ca5d10b6727e19f0'
  from: '0x17e66b1e0260c930bfa567ff3ab5c71794279b94'
  is: 0x
  says: the oracle owner can set a price model for this iToken
  for:
  - evidence-3
  - what
- id: addmarket-owner
  call: '0x8b53ab2c0df3230ea327017c91eb909f815ad113'
  fn: _addMarketV2((address,uint256,uint256,uint256,uint256,uint256,uint8,uint256,uint256,uint256,uint256,bool))()
  args:
  - - '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
    - 800000000000000000
    - 1000000000000000000
    - 0
    - 0
    - 0
    - 0
    - 1000000000000000000
    - 1000000000000000000
    - 1000000000000000000
    - 1000000000000000000
    - false
  from: '0x17e66b1e0260c930bfa567ff3ab5c71794279b94'
  override:
    '0xb4de37b03f7ace98fb795572b18ae3cfae85a628':
      code: '0x7f0000000000000000000000000000000000000000000000000de0b6b3a764000060005260206000f3'
  is: 0x
  says: with a price available the controller owner can list this iToken
  for:
  - evidence-3
  - what
- id: proxy-eux
  storage: '0xab9c8c81228abd4687078ebda5ae236789b08673'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  says: proxy 0xab9c... points to this implementation
  for:
  - notes
- id: proxy-vcrv
  storage: '0xd8d07a8ab4f6a1cc4cf86b3cb11b78a7c1e701ad'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  says: proxy 0xd8d0... points to this implementation
  for:
  - notes
- id: proxy-iux
  storage: '0xf54954ba7e3cdfda23941753b48039ab5192aea0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  says: proxy 0xf549... points to this implementation
  for:
  - notes
- id: permit-recover
  source: '0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25'
  file: contracts/TokenBase/Base.sol
  line: 542
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: permit recovers the signer with a direct ecrecover
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1a5de76e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the address is initialized at its own address (slot 0 = 1) with a live owner 0x6f43...
    (nonce 256) and live controller owner 0x17e66... (3/5 Safe, nonce 141) that can list it via _addMarketV2 after
    setting the oracle price model, and the owner can call _setController; supply 0 and unlisted is dormancy, not
    absence of use, so the row stays a PQ-19 INFORMATIONAL notice stating the dormancy; disproof: ''holds nothing''
    rests only on ETH and USDC balances; no other token balances were read,  (the card was edited after this answer)'
- who: reader-134, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: dForce iToken at its own address: permit recovers the owner with ecrecover (Base.sol 512-549)
    and approve sets the allowance directly (ERC20.sol 102-109). LOW -> INFORMATIONAL PQ-19, liveness: a holder
    whose account takes real code loses only permit. The contract is initialized at this address but unlisted by
    its controller, so supply and balances are zero; its owner can call _setController and the controller owner
    (a live 3/5 Safe) can set a price model and list it with _addMarketV2. Resolved the refuter''s objections: the
    card is now a finding stating the dormancy instead of a removal; the ''holds nothing'' claim was dropped (only
    ETH and USDC were read); the other direct copy by the same deployer is named in the notes.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Base.sol 512-549 recovers permit with ecrecover and requires equality with _owner; approve sets the caller's allowance directly; the market is initialized at its own address, unlisted with zero supply, and its live owner and controller owner can reopen it; the dormant PQ-19 migration notice holds."
  claims: "99ab74a760aa1913aadeefcc80cf8576424fac65d691e362635e43e8a7baf39c"
related: []
---

## What happens

iToken lets a holder set an allowance with an ECDSA permit. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve sets the same allowance directly. At the block the market is unlisted with zero supply; its owner and controller owner can reopen it.

## Evidence

- [The verified source](https://etherscan.io/address/0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25#code) recovers the permit signer with ecrecover and requires it to equal the named owner.
- [approve](https://etherscan.io/address/0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25#code) sets the caller's own allowance directly, with no signature.
- [The controller](https://etherscan.io/address/0x8b53ab2c0df3230ea327017c91eb909f815ad113#readContract) does not list this market; the controller owner can set its price and list it.

## Reviewer notes

### Mechanism

permit (contracts/TokenBase/Base.sol lines 512-549) builds the EIP-712 digest, recovers the signer with ecrecover (line 542), requires the recovered address to equal _owner (lines 543-546), and sets that owner's allowance. approve (contracts/library/ERC20.sol lines 102-109) sets the caller's allowance directly; neither ERC-1271 selector is present and ecrecover receives all the gas. The contract was initialized at its own address (storage slot 0 is 1; name dForce Token, symbol iToken, underlying USDC), but its controller 0x8B53Ab2c0Df3230EA327017C91Eb909f815Ad113 does not list it (hasiToken false), so totalSupply, getCash, totalBorrows and totalReserves are 0 and mint, borrow, transfer and redeem revert 'Token has not been listed'. The owner 0x6f43... can call _setController; the controller owner 0x17e66... (a 3/5 Safe 0x145c... with nonce 141) also owns the price oracle and can set a price model for this iToken and list it with _addMarketV2. Three EIP-1967 proxies run this code: 0xd8d07a8a... (dForce Curve USX/3CRV, live with supply 1821356577580032807768 and listed), 0xab9c8c81... (iEUX, zero supply) and 0xf54954ba... (iUSX, zero supply).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the code and permit never calls the holder.
- Ruled out: a fixed gas amount on the recovery: ecrecover is called with all remaining gas, so nothing fails for everyone at activation.
- Ruled out: the path closed for good: the market is dormant, not closed; its live owner can call _setController and the controller owner can set a price model and list it with _addMarketV2.
- Ruled out: the live copies: the three EIP-1967 proxies named in the notes run this code with their own state, and the study's runs table also counts one other direct copy by the same deployer; this address is the initialized implementation itself, so it is in use here.
- Ruled out: 'holds nothing': dropped; only the ETH and USDC balances were read, so the card makes no holding claim.
- Ruled out: a lost exit: approve (ERC20.sol lines 102-109) sets the same allowance by a direct call, so nothing is locked and this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
