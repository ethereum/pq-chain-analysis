---
id: redshillizdropsimplerc721-0c19ce42-rotate-signer-before-migrating
format: 2
title: Aesthlove drop mints stop if its signer's account takes real code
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
  address: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  name: RedShillizDropsImplERC721
  code: verified
  code_url: https://etherscan.io/address/0xbb8487901a11821a8ebc68c2b4baac117e715965#code
  proxy_of: '0xbb8487901a11821a8ebc68c2b4baac117e715965'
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
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 425
  - 430
  has: return ECDSA.recover(digest, _signer.signature);
  says: getSigner recovers the address that signed the buyer's EIP-712 mint message with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 87
  - 89
  has: if (getSigner(signedData) != designatedSigner) {
  says: a mint reverts unless the recovered address equals the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 81
  - 83
  has: if (msg.sender != signedData.userAddress) {
  says: the buyer named in the signed message must send the mint itself
  for:
  - what
- id: mint-path
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 241
  - 250
  has: _validateCall(mintInfo, false);
  says: mintTokens checks each signed entry with _validateCall before minting one token to the buyer
  for:
  - evidence-1
  - what
- id: mint-one
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: utils/RedShillizDropsImplERC721.sol
  line: 250
  has: _mint(mintInfo.userAddress, 1);
  says: 'this is the contract''s only _mint call: there is no owner mint'
  for:
  - evidence-3
  - what
- id: window
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 138
  - 145
  has: revert SaleOver(signedData.groupId);
  says: a mint reverts outside its group's start and end times
  for:
  - what
- id: setter
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 294
  - 296
  has: function setDesignatedSigner(address _designatedSigner) external onlyOwner {
  says: the owner can replace the designated signer at any time
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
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
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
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
- id: signer
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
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
  says: the signer key has never sent a transaction; it only signs
  for:
  - notes
- id: name
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  fn: name()(string)
  is: Aesthlove
  says: the drop's on-chain name is Aesthlove
  for:
  - what
- id: symbol
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  fn: symbol()(string)
  is: A
  says: its symbol is A
  for:
  - notes
- id: clone
  bytecode: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  has: 363d3d373d3d3d363d73bb8487901a11821a8ebc68c2b4baac117e7159655af4
  says: 'this address is an EIP-1167 clone whose implementation 0xbb8487... is fixed in its code: no proxy admin
    can change it'
  for:
  - notes
- id: clone-size
  code: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  is: contract
  bytes: 45
  says: its runtime code is the 45-byte clone and nothing else
  for:
  - notes
- id: created-before
  code: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  is: empty
  at: 23820682
  says: no code at this address at block 23,820,682
  for:
  - notes
- id: created
  code: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  is: contract
  at: 23820683
  says: the clone exists at block 23,820,683
  for:
  - notes
- id: signer-at
  storage: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  slot: 14
  is: '0x0000000000000000000000003f290fb559a27e67b20a6ab12a64d87a913bac59'
  at: 23820683
  says: the designated signer slot held 0x3f29...ac59 from block 23,820,683
  for:
  - notes
- id: fac-drop
  call: '0x235e8a05b91c0a34325aef86662ec5323f90ed76'
  fn: dropsAddress(uint256)(address)
  args:
  - '3'
  is: '0x0c19Ce42BfC37e170482F1d9971D866e25043b87'
  says: the RedShilliz factory 0x235e8a05... records this address as its drop 3
  for:
  - what
- id: fac-isdrop
  call: '0x235e8a05b91c0a34325aef86662ec5323f90ed76'
  fn: isDrop(address)(bool)
  args:
  - '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  is: 'true'
  says: the factory marks it as one of its drops
  for:
  - notes
- id: groupid
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  fn: groupId()(uint8)
  is: '1'
  says: createSaleConditions has created one sale group
  for:
  - what
- id: group1
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  fn: getSaleConditionDetails(uint8)(bool,uint16,uint16,uint32,uint32,uint256,address)
  args:
  - '1'
  is:
  - 'true'
  - '10'
  - '2'
  - '1763404287'
  - '1764268287'
  - '0'
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  says: group 1 was a free public ETH sale, 10 per wallet, from timestamp 1763404287 to 1764268287; 2 tokens were
    minted in it
  for:
  - what
- id: groups
  call: '0x000000000000000000000000000000000000c0de'
  data: '0xfc68521a0000000000000000000000000c19ce42bfc37e170482f1d9971d866e25043b87'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c8063fc68521a1461002d575b5f80fd5b61004760048036038101906100429190610260565b61005e565b6040516100559291906102a3565b60405180910390f35b5f805f5b6101008110156101f3575f8473ffffffffffffffffffffffffffffffffffffffff166302b66e22836040518263ffffffff1660e01b81526004016100a691906102e5565b60e060405180830381865afa1580156100c1573d5f803e3d5ffd5b505050506040513d601f19601f820116820180604052508101906100e5919061051e565b9050805f0151806100fe57505f816020015161ffff1614155b8061011157505f816040015161ffff1614155b8061012657505f816060015163ffffffff1614155b8061013b57505f816080015163ffffffff1614155b8061014a57505f8160a0015114155b8061018557505f73ffffffffffffffffffffffffffffffffffffffff168160c0015173ffffffffffffffffffffffffffffffffffffffff1614155b1561019957838061019590610576565b9450505b5f816020015161ffff16141580156101bb5750806060015163ffffffff164210155b80156101d15750806080015163ffffffff164211155b156101e55782806101e190610576565b9350505b508080600101915050610062565b50915091565b5f604051905090565b5f80fd5b5f73ffffffffffffffffffffffffffffffffffffffff82169050919050565b5f61022f82610206565b9050919050565b61023f81610225565b8114610249575f80fd5b50565b5f8135905061025a81610236565b92915050565b5f6020828403121561027557610274610202565b5b5f6102828482850161024c565b91505092915050565b5f819050919050565b61029d8161028b565b82525050565b5f6040820190506102b65f830185610294565b6102c36020830184610294565b9392505050565b5f60ff82169050919050565b6102df816102ca565b82525050565b5f6020820190506102f85f8301846102d6565b92915050565b5f80fd5b5f601f19601f8301169050919050565b7f4e487b71000000000000000000000000000000000000000000000000000000005f52604160045260245ffd5b61034882610302565b810181811067ffffffffffffffff8211171561036757610366610312565b5b80604052505050565b5f6103796101f9565b9050610385828261033f565b919050565b5f8115159050919050565b61039e8161038a565b81146103a8575f80fd5b50565b5f815190506103b981610395565b92915050565b5f61ffff82169050919050565b6103d5816103bf565b81146103df575f80fd5b50565b5f815190506103f0816103cc565b92915050565b5f63ffffffff82169050919050565b61040e816103f6565b8114610418575f80fd5b50565b5f8151905061042981610405565b92915050565b6104388161028b565b8114610442575f80fd5b50565b5f815190506104538161042f565b92915050565b5f8151905061046781610236565b92915050565b5f60e08284031215610482576104816102fe565b5b61048c60e0610370565b90505f61049b848285016103ab565b5f8301525060206104ae848285016103e2565b60208301525060406104c2848285016103e2565b60408301525060606104d68482850161041b565b60608301525060806104ea8482850161041b565b60808301525060a06104fe84828501610445565b60a08301525060c061051284828501610459565b60c08301525092915050565b5f60e0828403121561053357610532610202565b5b5f6105408482850161046d565b91505092915050565b7f4e487b71000000000000000000000000000000000000000000000000000000005f52601160045260245ffd5b5f6105808261028b565b91507fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff82036105b2576105b1610549565b5b60018201905091905056fea2646970667358221220650301506eb11768160fb8618e1f61fc1bf1d256e2fedbc22c55f369da4b9f5064736f6c63430008180033'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: a read-only helper that calls getSaleConditionDetails for all 256 group ids finds one group with fields
    set and none open at the block
  for:
  - justification
  - what
- id: supply
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  fn: supplySettings()(uint32,uint32,uint32)
  is:
  - '10'
  - '10'
  - '0'
  says: the maximum supply is 10
  for:
  - notes
- id: next-id
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  fn: getCurrentTokenId()(uint256)
  is: '2'
  says: the next token id is 2
  for:
  - notes
- id: idx-start
  storage: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 23820683
  says: 'the clone''s token index was 0 at creation: the implementation''s constructor never ran in the clone''s
    storage'
  for:
  - notes
- id: ctor
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: erc721a/contracts/ERC721A.sol
  lines:
  - 147
  - 151
  has: _currentIndex = _startTokenId();
  says: only a constructor sets the start index to 1; a clone never runs it
  for:
  - notes
- id: mint-end
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: erc721a/contracts/ERC721A.sol
  lines:
  - 805
  - 858
  has: _currentIndex = end;
  says: each mint advances the current index by the quantity minted, from the old index
  for:
  - notes
- id: mint-logs
  logs: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 23820683
  to: 23820819
  count: 2
  says: 'two Transfer events in that range: the mints of token ids 0 and 1 to the owner, at blocks 23,820,702 and
    23,820,819'
  for:
  - evidence-3
  - what
- id: mint-tx1
  tx: '0x6e73b8e9af54bd8b067f826968a2c1b35b1652a45621fec2644fa361c557799b'
  to: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  ok: true
  says: a successful mint transaction to the drop at block 23,820,702
  for:
  - what
- id: mint-tx2
  tx: '0x91de33cf48ade755bb410cae002d15169f4141d8eb115224e5c6a80a8d78e0b9'
  to: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  ok: true
  says: a second successful mint transaction to the drop at block 23,820,819
  for:
  - evidence-3
  - what
- id: owner-bought
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  fn: totalTokensPurchased(uint8,address)(uint256)
  args:
  - '1'
  - '0x8c1e7077f5e0C4Fc70A70D3170B8002499255Cf5'
  is: '2'
  says: the owner itself bought 2 tokens in group 1
  for:
  - evidence-3
  - what
  - whose
- id: owner-bal
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c1e7077f5e0C4Fc70A70D3170B8002499255Cf5'
  is: '2'
  says: the owner holds 2 tokens of the drop
  for:
  - notes
- id: tsupply
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  fn: totalSupply()(uint256)
  is: '1'
  says: totalSupply reads 1, one less than minted, because the clone's index started at 0
  for:
  - notes
- id: paused
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  fn: paused()(bool)
  is: 'false'
  says: the drop is not paused
  for:
  - notes
- id: create-sale
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 167
  - 186
  has: msg.sender == owner(),
  says: 'the owner creates sale conditions: per-wallet limit, start and end times, price and currency'
  for:
  - evidence-2
  - what
- id: set-supply
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 152
  - 165
  has: function setMaxSupply(
  says: the owner sets the maximum supply
  for:
  - evidence-2
- id: closed-now
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  data: '0x3d55f3f700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0da8000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041594399ab3a29b40b4d6c84b3f22766b5985bcb0c88f9173da355098170ffb915069a960d90e0f094d6ac04337082e4885664c36ecb7a4679da9bac6347d7ffb31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x0c19ce42bfc37e170482f1d9971d866e25043b87':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0xe845b4650000000000000000000000000000000000000000000000000000000000000001'
  says: 'with only the signer replaced by a test key, a correctly signed mint in group 1 reverts with SaleOver(1):
    its sale has ended'
  for:
  - justification
  - what
- id: open-sim
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  data: '0x3d55f3f700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0da8000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f7800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414cb1293d63471656c49425e8777ffde604ee973d534a4157fcf6ceb03ce95b6e0b66171de149f5e8bb87b3ba11cbb46bfcbaf79632c57ac7d6fad0ab4ff7a6ad1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x0c19ce42bfc37e170482f1d9971d866e25043b87':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x853b2fefe141400fef543280f93d98bd49996069f632d0d20236afeeed8e46a2': '0x00000000000000000000000000000000000000ffffffff000000000000000a01'
        '0x853b2fefe141400fef543280f93d98bd49996069f632d0d20236afeeed8e46a4': '0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  is: 0x
  says: with a test signer and an open group 2 written in (what createSaleConditions would add next), the signed
    mint succeeds
  for:
  - evidence-2
  - what
- id: bad-sig
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  data: '0x3d55f3f700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0da8000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f7800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412468d7a3d498455d0d02fc0d0245f3a7f73cf2bb43a94da6611c46bd06c1552802d1ad97432a9ac72be63e9a61298e02246455d363cc504b549c991f99d188fc1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x0c19ce42bfc37e170482f1d9971d866e25043b87':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x853b2fefe141400fef543280f93d98bd49996069f632d0d20236afeeed8e46a2': '0x00000000000000000000000000000000000000ffffffff000000000000000a01'
        '0x853b2fefe141400fef543280f93d98bd49996069f632d0d20236afeeed8e46a4': '0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  reverts_with: '0x815e1d64'
  says: in that opened sale, a mint signed by another key reverts with InvalidSigner()
  for:
  - evidence-1
  - what
- id: sim-zero
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  data: '0x3d55f3f700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0da8000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x0c19ce42bfc37e170482f1d9971d866e25043b87':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x853b2fefe141400fef543280f93d98bd49996069f632d0d20236afeeed8e46a2': '0x00000000000000000000000000000000000000ffffffff000000000000000a01'
        '0x853b2fefe141400fef543280f93d98bd49996069f632d0d20236afeeed8e46a4': '0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  reverts_with: 'ECDSA: invalid signature'
  says: in that sale, a signature that recovers to nothing (EIP-8151 for a signer with real code) reverts the mint
  for:
  - what
- id: zero
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 24
  - 28
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the mint
  for:
  - what
- id: no-1271
  bytecode: '0xbb8487901a11821a8ebc68c2b4baac117e715965'
  has: 1626ba7e
  absent: true
  says: the drop's code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xbb8487901a11821a8ebc68c2b4baac117e715965'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  is: '0'
  says: the drop holds no ETH
  for:
  - whose
- id: pay-forward
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 264
  - 291
  has: payable(owner()).transfer(ownerAmount);
  says: a mint's payment goes straight to the treasury (10%) and the owner in the same call
  for:
  - whose
- id: withdraw
  source: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 298
  - 322
  has: function withdrawFundsETH() external onlyOwner {
  says: the owner can withdraw any ETH or ERC-20 the drop holds, 10% to the treasury and the rest to itself
  for:
  - whose
- id: treasury
  call: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  fn: redshillizTreasury()(address)
  is: '0xd57FFd8e60912b0370F192058c00dEDFeD106612'
  says: the treasury is 0xd57f...6612, the factory's owner
  for:
  - notes
- id: fac-owner
  call: '0x235e8a05b91c0a34325aef86662ec5323f90ed76'
  fn: owner()(address)
  is: '0xd57FFd8e60912b0370F192058c00dEDFeD106612'
  says: the factory's owner is 0xd57f...6612
  for:
  - notes
- id: fac-create
  source: '0x235e8a05b91c0a34325aef86662ec5323f90ed76'
  file: contracts/RedShillizFactory.sol
  lines:
  - 56
  - 62
  has: address designatedSigner,
  says: createMints takes the drop's owner and designated signer from its caller
  for:
  - notes
- id: mint-to-owner
  logs: '0x0c19ce42bfc37e170482f1d9971d866e25043b87'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 23820819
  to: 23820819
  has: 8c1e7077f5e0c4fc70a70d3170b8002499255cf5
  says: 'the Transfer event at block 23,820,819 names the owner 0x8c1e...5cf5: it minted token id 1 to the owner'
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0c19ce42, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedShilliz drop 3 Aesthlove 0x0c19 (added in review; an EIP-1167 clone of 0xbb84, not a transparent
    proxy): mints need an ECDSA recovery of the stored signer 0x3f29 (no code); no ERC-1271, no owner mint (PQ-17).
    Dormant: its one sale group ended, with 2 tokens the owner bought through the signed path at blocks 23,820,702
    and 23,820,819; the owner (no code, 368 txs) can create a new group (simulated) and setDesignatedSigner. Holds
    no ETH. INFORMATIONAL, liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish signer-gated minting, zero-recovery rejection, owner signer rotation and dormant but reopenable sales; no duplicate is filed."
  claims: "59f592f7a0d2ef53d983eb47aa837f401578dd5cf9d8fda8b65bd67eb527342f"
related: []
---

## What happens

Aesthlove, a RedShilliz NFT drop, mints with an ECDSA signature from a stored signer its owner can replace. Its one sale ended after the owner minted 2 tokens; minting is dormant until the owner opens another. If the signer's account takes real code, mints revert; an EIP-7702 delegation still works.

## Evidence

- [mintTokens](https://etherscan.io/address/0x0c19ce42bfc37e170482f1d9971d866e25043b87#code) mints a token only if the ECDSA signature recovers to designatedSigner, 0x3f29...ac59.
- Its owner 0x8c1e...5cf5, a plain key, can replace the signer with [setDesignatedSigner](https://etherscan.io/address/0x0c19ce42bfc37e170482f1d9971d866e25043b87#code) and open sales.
- The owner's [own mint](https://etherscan.io/tx/0x91de33cf48ade755bb410cae002d15169f4141d8eb115224e5c6a80a8d78e0b9) at block 23,820,819 went through this signed path.

## Reviewer notes

### Mechanism

The drop is an EIP-1167 clone of 0xbb8487..., created at block 23,820,683; the RedShilliz factory 0x235e8a05... records it as its drop 3, and the factory's createMints takes the owner and signer from its caller. It has no proxy admin: the implementation is fixed in the clone's code. mintTokens runs _validateCall on each entry: the buyer must send the call, getSigner recovers the EIP-712 message with OpenZeppelin ECDSA and must equal designatedSigner, then the supply cap, the group's per-wallet limit and the sale window apply; each entry mints one token, and the payment goes to the treasury and owner in the same call. No owner mint exists. setDesignatedSigner (onlyOwner) replaces the signer; createSaleConditions and setMaxSupply (owner) open a new sale. At the block one group exists, a free sale whose window has passed (a signed mint reverts SaleOver(1)). The owner bought both tokens minted, ids 0 and 1: the clone's index started at 0, so totalSupply reads 1 and getCurrentTokenId 2. The cap is 10. A recovery that returns zero, which EIP-8151 gives for a signer with real code, reverts with 'ECDSA: invalid signature'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: the only _mint call is in mintTokens behind the signature check; the owner cannot mint without a signature.
- Ruled out: a closed path: the one sale has ended, but the owner key is live and can create a new group; a simulation with a written-in group 2 and test signer mints.
- Ruled out: an ERC-1271 path for a signer with code: none in the code.
- Ruled out: a proxy admin: the drop is an EIP-1167 clone with a fixed implementation.
- Ruled out: holdings: it holds no ETH; whatever ETH or ERC-20 it receives the owner can withdraw. ERC-20 or NFTs sent to it directly were not listed (that needs logs).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
