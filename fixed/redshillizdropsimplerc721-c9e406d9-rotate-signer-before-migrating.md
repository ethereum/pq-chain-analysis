---
id: redshillizdropsimplerc721-c9e406d9-rotate-signer-before-migrating
format: 2
title: Arctic Sunset drop mints stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop only if the signer's account takes real code; the owner, a live plain key, can replace
  the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  name: RedShillizDropsImplERC721
  code: verified
  code_url: https://etherscan.io/address/0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de#code
  proxy_of: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  copies: 1
  upgradeable: 'no'
  admin: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setDesignatedSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 429
  - 434
  has: return ECDSA.recover(digest, _signer.signature);
  says: getSigner recovers the address that signed the EIP-712 mint message with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 91
  - 93
  has: if (getSigner(signedData) != designatedSigner) {
  says: a mint reverts unless the recovered address equals the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: mint-path
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 245
  - 254
  has: _validateCall(mintInfo, false);
  says: mintTokens checks each signed entry with _validateCall before minting one token to the named address
  for:
  - evidence-1
  - what
- id: mint-one
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: utils/RedShillizDropsImplERC721.sol
  line: 254
  has: _mint(mintInfo.userAddress, 1);
  says: 'this is the contract''s only _mint call: there is no owner mint'
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 298
  - 300
  has: function setDesignatedSigner(address _designatedSigner) external onlyOwner {
  says: the owner can replace the designated signer at any time
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 50
  - 52
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits the owner alone
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  fn: owner()(address)
  is: '0x8c1e7077f5e0C4Fc70A70D3170B8002499255Cf5'
  says: the drop's owner is 0x8c1e...5cf5
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-eoa
  code: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
  is: empty
  says: 'the owner account has no code: a plain key'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
  min: 1
  says: 'the owner key has sent transactions (368 at the block): it is in use'
  for:
  - action
  - justification
  - what
- id: set-sim
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  data: '0xa83e52b40000000000000000000000000000000000000000000000000000000000001234'
  from: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
  is: 0x
  says: at the block, setDesignatedSigner sent by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
- id: set-sim-other
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  data: '0xa83e52b40000000000000000000000000000000000000000000000000000000000001234'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'Ownable: caller is not the owner'
  says: sent by anyone else it reverts
  for:
  - action
- id: signer
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  fn: designatedSigner()(address)
  is: '0x3F290fb559A27E67B20A6ab12a64d87A913bAc59'
  says: the designated signer is 0x3f29...ac59
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x3f290fb559a27e67b20a6ab12a64d87a913bac59'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x3f290fb559a27e67b20a6ab12a64d87a913bac59'
  is: 0
  says: the signer key has sent no transaction; it only signs
  for:
  - notes
- id: name
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  fn: name()(string)
  is: Arctic Sunset
  says: the drop's on-chain name is Arctic Sunset
  for:
  - what
- id: symbol
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  fn: symbol()(string)
  is: AS
  says: its symbol is AS
  for:
  - notes
- id: clone
  bytecode: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  has: 363d3d373d3d3d363d73f64f27a9ee91844bc85d19b3eb6257bc0fce41de5af4
  says: this address is an EIP-1167 clone whose implementation 0xf64f27a9... is fixed in its code
  for:
  - notes
- id: clone-size
  code: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  is: contract
  bytes: 45
  says: its runtime code is the 45-byte clone and nothing else
  for:
  - notes
- id: created-before
  code: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  is: empty
  at: 23840264
  says: no code at this address at block 23,840,264
  for:
  - notes
- id: created
  code: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  is: contract
  at: 23840265
  says: the clone exists at block 23,840,265
  for:
  - notes
- id: create-tx
  tx: '0x88a6490bd4ae3ded44e608eb63fed9f37a09f0975185d9c429f8da569c6d3cbb'
  to: '0x235e8a05b91c0a34325aef86662ec5323f90ed76'
  ok: true
  says: the creating transaction, a call to the RedShilliz factory 0x235e8a05... at block 23,840,265, succeeded
  for:
  - notes
- id: fac-drop
  call: '0x235e8a05b91c0a34325aef86662ec5323f90ed76'
  fn: dropsAddress(uint256)(address)
  args:
  - '5'
  is: '0xc9e406d960930D9b23E3cB727386c146ae2f6d1c'
  says: the RedShilliz factory 0x235e8a05... records this address as its drop 5
  for:
  - what
- id: groupid
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  fn: groupId()(uint8)
  is: '1'
  says: one sale condition was created
  for:
  - what
- id: group1
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  data: '0x02b66e220000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000691f0a0d00000000000000000000000000000000000000000000000000000000692c390d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  says: 'group 1: public, 10 per wallet, 1 minted, window ending at time 1764505869 (0x692c390d), free, paid in
    ETH'
  for:
  - evidence-3
  - what
- id: groups
  call: '0x000000000000000000000000000000000000c0de'
  data: '0xfc68521a000000000000000000000000c9e406d960930d9b23e3cb727386c146ae2f6d1c'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c8063fc68521a1461002d575b5f80fd5b61004760048036038101906100429190610260565b61005e565b6040516100559291906102a3565b60405180910390f35b5f805f5b6101008110156101f3575f8473ffffffffffffffffffffffffffffffffffffffff166302b66e22836040518263ffffffff1660e01b81526004016100a691906102e5565b60e060405180830381865afa1580156100c1573d5f803e3d5ffd5b505050506040513d601f19601f820116820180604052508101906100e5919061051e565b9050805f0151806100fe57505f816020015161ffff1614155b8061011157505f816040015161ffff1614155b8061012657505f816060015163ffffffff1614155b8061013b57505f816080015163ffffffff1614155b8061014a57505f8160a0015114155b8061018557505f73ffffffffffffffffffffffffffffffffffffffff168160c0015173ffffffffffffffffffffffffffffffffffffffff1614155b1561019957838061019590610576565b9450505b5f816020015161ffff16141580156101bb5750806060015163ffffffff164210155b80156101d15750806080015163ffffffff164211155b156101e55782806101e190610576565b9350505b508080600101915050610062565b50915091565b5f604051905090565b5f80fd5b5f73ffffffffffffffffffffffffffffffffffffffff82169050919050565b5f61022f82610206565b9050919050565b61023f81610225565b8114610249575f80fd5b50565b5f8135905061025a81610236565b92915050565b5f6020828403121561027557610274610202565b5b5f6102828482850161024c565b91505092915050565b5f819050919050565b61029d8161028b565b82525050565b5f6040820190506102b65f830185610294565b6102c36020830184610294565b9392505050565b5f60ff82169050919050565b6102df816102ca565b82525050565b5f6020820190506102f85f8301846102d6565b92915050565b5f80fd5b5f601f19601f8301169050919050565b7f4e487b71000000000000000000000000000000000000000000000000000000005f52604160045260245ffd5b61034882610302565b810181811067ffffffffffffffff8211171561036757610366610312565b5b80604052505050565b5f6103796101f9565b9050610385828261033f565b919050565b5f8115159050919050565b61039e8161038a565b81146103a8575f80fd5b50565b5f815190506103b981610395565b92915050565b5f61ffff82169050919050565b6103d5816103bf565b81146103df575f80fd5b50565b5f815190506103f0816103cc565b92915050565b5f63ffffffff82169050919050565b61040e816103f6565b8114610418575f80fd5b50565b5f8151905061042981610405565b92915050565b6104388161028b565b8114610442575f80fd5b50565b5f815190506104538161042f565b92915050565b5f8151905061046781610236565b92915050565b5f60e08284031215610482576104816102fe565b5b61048c60e0610370565b90505f61049b848285016103ab565b5f8301525060206104ae848285016103e2565b60208301525060406104c2848285016103e2565b60408301525060606104d68482850161041b565b60608301525060806104ea8482850161041b565b60808301525060a06104fe84828501610445565b60a08301525060c061051284828501610459565b60c08301525092915050565b5f60e0828403121561053357610532610202565b5b5f6105408482850161046d565b91505092915050565b7f4e487b71000000000000000000000000000000000000000000000000000000005f52601160045260245ffd5b5f6105808261028b565b91507fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff82036105b2576105b1610549565b5b60018201905091905056fea2646970667358221220650301506eb11768160fb8618e1f61fc1bf1d256e2fedbc22c55f369da4b9f5064736f6c63430008180033'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: a read-only helper that calls getSaleConditionDetails for all 256 group ids finds one group set and none
    open at the block
  for:
  - justification
  - what
- id: end-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1764505859'
  at: 23911491
  says: block 23,911,491 is still inside the window
  for:
  - evidence-3
  - what
- id: end-after
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1764505871'
  at: 23911492
  says: block 23,911,492 is past the window's end
  for:
  - evidence-3
  - what
- id: supply
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  fn: supplySettings()(uint32,uint32,uint32)
  is:
  - '10'
  - '10'
  - '0'
  says: the maximum supply is 10
  for:
  - notes
- id: next-id
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  fn: getCurrentTokenId()(uint256)
  is: '1'
  says: the next token id is 1
  for:
  - what
- id: idx-before
  storage: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 23840285
  says: the clone's token index was 0 at block 23,840,285 (a clone runs no constructor)
  for:
  - evidence-3
  - what
- id: idx-after
  storage: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  at: 23840286
  says: it was 1 at block 23,840,286
  for:
  - evidence-3
  - what
- id: next-id-src
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: erc721a/contracts/ERC721A.sol
  lines:
  - 185
  - 187
  has: return _currentIndex;
  says: the next token id is the current index
  for:
  - what
- id: mint-end
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: erc721a/contracts/ERC721A.sol
  lines:
  - 805
  - 858
  has: _currentIndex = end;
  says: a mint of at least one token (zero reverts) raises the index by its quantity, so an index of 1 from 0 means
    one token in all
  for:
  - evidence-3
  - what
- id: mint-log
  logs: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 23840286
  to: 23840286
  count: 1
  has: 8c1e7077f5e0c4fc70a70d3170b8002499255cf5
  says: the drop logs one Transfer, a mint to the owner 0x8c1e...5cf5, in that block
  for:
  - evidence-3
  - what
- id: mint-tx
  tx: '0xc93521cd2dc19cbb153a9ff192c1168fec6d0824a46914345bf331f162e60030'
  to: '0x9b87babf3ab9c3a2b5eed3839fa59f26c0e43f94'
  ok: true
  says: the mint transaction, a call to contract 0x9b87... at block 23,840,286, succeeded
  for:
  - evidence-3
- id: owner-bal
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
  is: '1'
  says: the owner holds that one token
  for:
  - whose
- id: paused
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  fn: paused()(bool)
  is: 'false'
  says: the drop is not paused
  for:
  - notes
- id: closed-now
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  data: '0x3d55f3f7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f78000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004190877ea4cd2864eba1cac3f3a6e78515cc4318b443acd032da65216c5c2fa3745dabe2be9299659137e37285737930019ad8316ea1e431e5863ab2028998fddc1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0xe845b4650000000000000000000000000000000000000000000000000000000000000001'
  says: with only the signer replaced by a test key, a correctly signed group-1 mint reverts with SaleOver(1)
  for:
  - evidence-3
  - justification
  - what
- id: closed-g2
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  data: '0x3d55f3f7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fbba2ce77bedce8ec41278269e754c0aaeea547d2cfc8835623550b41ffa3f9b244bc9a84fb27f12d378295a231371e0b156e31da3db70bb9a686107802042f51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0xedcf28dc0000000000000000000000000000000000000000000000000000000000000002'
  says: a correctly signed mint for group 2, not set, reverts with MaxTokenPerUserExceeded(2)
  for:
  - what
- id: create-sale
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 171
  - 190
  has: msg.sender == owner(),
  says: 'the owner creates sale conditions: per-wallet limit, start and end times, price and currency, under the
    next group id'
  for:
  - evidence-2
  - what
- id: create-sim
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  data: '0xb79bec6300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  from: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
  is: 0x
  says: at the block, the owner can create a new sale condition
  for:
  - evidence-2
  - what
- id: open-sim
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  data: '0x3d55f3f7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fbba2ce77bedce8ec41278269e754c0aaeea547d2cfc8835623550b41ffa3f9b244bc9a84fb27f12d378295a231371e0b156e31da3db70bb9a686107802042f51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x08037d7b151cc412d25674a4e66b334d9ae9d2e5517a7feaae5cdb828bf1c628': '0x00000000000000000000000000000000000000ffffffff000000010000000501'
        '0x08037d7b151cc412d25674a4e66b334d9ae9d2e5517a7feaae5cdb828bf1c62a': '0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  is: 0x
  says: with a test signer and an open group 2 written in, a signed mint succeeds
  for:
  - evidence-2
  - what
- id: bad-sig
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  data: '0x3d55f3f7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041090239e8c570e0b61d1faf99ff2ce351b813d14eec0db47591eb29b2b8b066a83a4f152b93d61b363d0b0ac47474a171f6e940d207fa751d98ccd0bba63d72841c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x08037d7b151cc412d25674a4e66b334d9ae9d2e5517a7feaae5cdb828bf1c628': '0x00000000000000000000000000000000000000ffffffff000000010000000501'
        '0x08037d7b151cc412d25674a4e66b334d9ae9d2e5517a7feaae5cdb828bf1c62a': '0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  reverts_with: '0x815e1d64'
  says: in that opened sale, a mint signed by another key reverts with InvalidSigner()
  for:
  - evidence-1
  - what
- id: sim-zero
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  data: '0x3d55f3f7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x08037d7b151cc412d25674a4e66b334d9ae9d2e5517a7feaae5cdb828bf1c628': '0x00000000000000000000000000000000000000ffffffff000000010000000501'
        '0x08037d7b151cc412d25674a4e66b334d9ae9d2e5517a7feaae5cdb828bf1c62a': '0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  reverts_with: 'ECDSA: invalid signature'
  says: in that sale, a signature that recovers to nothing (EIP-8151 for a signer with real code) reverts the mint
  for:
  - what
- id: zero
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature
  for:
  - what
- id: zero-revert
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 24
  - 28
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the mint
  for:
  - what
- id: no-1271
  bytecode: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  has: 1626ba7e
  absent: true
  says: the drop's code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  is: '0'
  says: the drop holds no ETH
  for:
  - whose
- id: pay-forward
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 268
  - 275
  has: payable(owner()).transfer(ownerAmount);
  says: an ETH mint's payment goes straight to the treasury (10%) and the owner in the same call
  for:
  - whose
- id: withdraw
  source: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 302
  - 326
  has: function withdrawFundsETH() external onlyOwner {
  says: the owner can withdraw any ETH or ERC-20 the drop holds, a tenth to the treasury and the rest to itself
  for:
  - whose
- id: treasury
  call: '0xc9e406d960930d9b23e3cb727386c146ae2f6d1c'
  fn: redshillizTreasury()(address)
  is: '0xd57FFd8e60912b0370F192058c00dEDFeD106612'
  says: the treasury is 0xd57f...6612
  for:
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
- who: r-c9e406d9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedShilliz drop 5 Arctic Sunset 0xc9e4 (added in review; an EIP-1167 clone of 0xf64f, not a transparent
    proxy): mints need an ECDSA recovery of the stored signer 0x3f29 (no code); no ERC-1271, no owner mint (PQ-17).
    Dormant: one token minted to the owner at block 23,840,286; its only sale group ended at block 23,911,492 (timestamps
    at N-1 and N); the owner (no code, 368 txs) can create sale conditions and setDesignatedSigner. Holds no ETH.
    INFORMATIONAL, liveness. The refuter agreed; after the verify, the author removed a claim about editing minted
    groups that was not exact.'
- who: "reader-60"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks confirm ECDSA-only minting, an ended but reopenable sale, and owner-controlled signer rotation; no duplicate is listed."
  claims: "15529a18a29d714bb3fac2f8929f6de3304ab836a4e54f4e8801560737e58f27"
related: []
---

## What happens

Arctic Sunset, a RedShilliz NFT drop, mints only with an ECDSA signature from a stored signer its owner can replace. One token was minted; its one sale has ended, and the owner can open another. If the signer's account takes real code, mints revert; an EIP-7702 delegation still works.

## Evidence

- [mintTokens](https://etherscan.io/address/0xc9e406d960930d9b23e3cb727386c146ae2f6d1c#code) mints a token only if the ECDSA signature recovers to designatedSigner, 0x3f29...ac59.
- Its owner 0x8c1e...5cf5, a plain key, can replace the signer with [setDesignatedSigner](https://etherscan.io/address/0xc9e406d960930d9b23e3cb727386c146ae2f6d1c#code) and open a new sale.
- [Its one mint](https://etherscan.io/tx/0xc93521cd2dc19cbb153a9ff192c1168fec6d0824a46914345bf331f162e60030) went to the owner at block 23,840,286; the sale window ended at block 23,911,492.

## Reviewer notes

### Mechanism

The drop is an EIP-1167 clone of 0xf64f27a9..., created at block 23,840,265 through the RedShilliz factory 0x235e8a05... (its drop 5). mintTokens runs _validateCall on each entry: getSigner recovers the EIP-712 message with OpenZeppelin ECDSA and must equal designatedSigner, then the supply cap, a per-wallet limit and the group's sale window apply; each entry mints one token to the address it names. No owner mint exists. setDesignatedSigner (onlyOwner) replaces the signer. At the block one sale group exists (group 1, free, 10 per wallet); its window ended at block 23,911,492. One token was minted, to the owner, at block 23,840,286, relayed by contract 0x9b87.... The owner can add sale conditions with createSaleConditions. A simulation with a test signer and an open group mints; another key's signature reverts InvalidSigner; a recovery of nothing reverts 'ECDSA: invalid signature', which is what EIP-8151 returns for a signer whose account has real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: the only _mint call is in mintTokens behind the signature check; the owner cannot mint without a signature.
- Ruled out: a closed path: the one sale has ended, but the owner key is live and can create sale conditions; a simulation with a written-in open group and test signer mints.
- Ruled out: an ERC-1271 path for a signer with code: none in the code.
- Ruled out: a proxy admin: the drop is an EIP-1167 clone with a fixed implementation.
- Ruled out: holdings: it holds no ETH; whatever ETH or ERC-20 it receives the owner can withdraw. ERC-20 or NFTs sent to it directly were not listed (that needs logs).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
