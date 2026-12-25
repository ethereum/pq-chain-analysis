---
id: shortorder-2268003d-signature-rechecked
format: 2
title: A maker's move to real code blocks longs from exiting this order book
status: confirmed
severity: CRITICAL
justification: A long cannot exit and the admin cannot claim once the maker's account takes real code; the contract
  has no update path.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  name: ShortOrder
  code: verified
  code_url: https://etherscan.io/address/0x2268003d92ff03be6ca6da029f8d8127fd2f617e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8d79d64953424c53606277949205f621775360b5'
value:
  usd: 24
  whose: mixed
  basis: held
activity: {}
impact: funds-locked
action: Claim the 0.01326 ETH with the makers' signatures before any maker moves to real code; a new order book
  should accept ERC-1271.
evidence_level: source
checks:
- id: place-sig
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 167
  - 172
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
  says: placeLong requires the order signature to recover to tokenUser[1], the maker
  for:
  - evidence-1
  - what
- id: place-credit
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 173
  - 174
  has: orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender] = safeAdd(orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender],msg.value);
  says: placeLong credits the caller's ETH to the long's balance and the order's balance
  for:
  - what
  - whose
- id: exercise-sig
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 210
  - 215
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
  says: exerciseLong requires the same maker signature again before paying the long
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: exercise-pay
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 229
  - 235
  has: msg.sender.transfer(safeAdd(couponAmount,orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender]));
  says: the ETH exercise branch pays the long its coupon share plus its long balance
  for:
  - notes
- id: withdraw-sig
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 300
  - 305
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
  says: nonActivationWithdrawal requires the same maker signature again and the block window
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: withdraw-pay
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 306
  - 308
  has: msg.sender.transfer(orderRecord[tokenUser[1]][orderHash].longBalance[msg.sender]);
  says: nonActivationWithdrawal pays the long its long balance
  for:
  - notes
- id: window-src
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 300
  - 305
  has: block.number <= minMaxDMWCPNonce[4]
  says: the long's withdrawal requires the block to be inside the order's window
  for:
  - what
- id: claim-sig
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 239
  - 257
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == tokenUser[1]
  says: claimDonations is admin only, requires the maker's signature and pays the admin the coupon and balance
  for:
  - evidence-1
  - evidence-3
  - what
  - whose
- id: short-withdraw
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 277
  - 283
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32",orderHash),v,rs[0],rs[1]) == msg.sender
  says: nonActivationShortWithdrawal returns the maker's coupon on the maker's own signature
  for:
  - whose
- id: deposit
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 145
  - 151
  has: orderRecord[msg.sender][orderHash].coupon = safeAdd(orderRecord[msg.sender][orderHash].coupon,msg.value);
  says: depositCoupon records the maker's ETH coupon under the signer
  for:
  - whose
- id: change-admin
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 101
  - 103
  has: function changeAdmin(address _admin) external onlyAdmin
  says: the admin can only replace the admin address, not the code
  for:
  - evidence-3
  - justification
  - what
- id: open-order
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 132
  - 152
  has: function depositCoupon(address[2] tokenUser,uint[8] minMaxDMWCPNonce,uint8 v,bytes32[2] rs) external payable
  says: depositCoupon is external and payable with only the signature, value and block window checks
  for:
  - what
- id: place-open
  source: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  file: ShortOrder.sol
  lines:
  - 154
  - 176
  has: function placeLong(address[2] tokenUser,uint[8] minMaxDMWCPNonce,uint8 v,bytes32[2] rs) external payable
  says: placeLong is external and payable with only the signature, window and balance checks
  for:
  - what
- id: admin-slot
  storage: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  slot: '0x0'
  says: the admin stored in slot 0 is 0x8d79d64953424c53606277949205f621775360b5
  is: '0x0000000000000000000000008d79d64953424c53606277949205f621775360b5'
  for:
  - admin
  - what
- id: no-proxy
  storage: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
- id: no-upgrade
  selector: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - evidence-3
  - justification
  - what
- id: no-upgrade2
  selector: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector literal
  for:
  - action
  - evidence-1
- id: no-1271-shift
  bytecode: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  has: 630b135d3f60e11b
  absent: true
  says: the code has no shifted ERC-1271 selector pattern
  for:
  - evidence-1
- id: gas-forward
  bytecode: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  has: 61646e5a03f1
  says: the recovery calls forward gas minus 0x646e, not a fixed 3,000
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  says: the contract holds 0.01326 ETH at the block
  is: '13260000000000000'
  for:
  - action
  - evidence-3
  - what
  - whose
- id: tx-place
  tx: '0x9843c356d716b61d976ffa458432d39d5e59bcde49b8261c26a3e1d9105ee60a'
  to: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  ok: true
  says: the transaction that placed the order succeeded at block 4,809,028
  for:
  - evidence-2
- id: order-a-balance
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: returnBalance(address[2],uint256[8],uint8,bytes32[2])(uint256)
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4809050
    - 4809100
    - 4809150
    - 390000000000000
    - 3900000000000000
    - 3387645304117681
  - 28
  - - '0x363e8c1fd459e15d103e83c2a4a4591f3262566c62dafb28ad6a3718ab51ec48'
    - '0x438e211ee756b6edf151297f398aa537e6c6f801ad4d82e29e72b4d86bfc4450'
  says: the order's stored balance is 0.0039 ETH and its signature recovers the maker
  is: '3900000000000000'
  for:
  - evidence-2
  - what
  - whose
- id: order-a-coupon
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: returnCoupon(address[2],uint256[8],uint8,bytes32[2])(uint256)
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4809050
    - 4809100
    - 4809150
    - 390000000000000
    - 3900000000000000
    - 3387645304117681
  - 28
  - - '0x363e8c1fd459e15d103e83c2a4a4591f3262566c62dafb28ad6a3718ab51ec48'
    - '0x438e211ee756b6edf151297f398aa537e6c6f801ad4d82e29e72b4d86bfc4450'
  says: the order's stored coupon is 0.00039 ETH
  is: '390000000000000'
  for:
  - evidence-2
  - what
  - whose
- id: order-a-withdraw-reverts
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: nonActivationWithdrawal(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4809050
    - 4809100
    - 4809150
    - 390000000000000
    - 3900000000000000
    - 3387645304117681
  - 28
  - - '0x363e8c1fd459e15d103e83c2a4a4591f3262566c62dafb28ad6a3718ab51ec48'
    - '0x438e211ee756b6edf151297f398aa537e6c6f801ad4d82e29e72b4d86bfc4450'
  from: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  reverts: true
  says: the long's withdrawal with the order's parameters reverts at the block
  for:
  - evidence-3
  - what
- id: order-a-short
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: nonActivationShortWithdrawal(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4809050
    - 4809100
    - 4809150
    - 390000000000000
    - 3900000000000000
    - 3387645304117681
  - 28
  - - '0x363e8c1fd459e15d103e83c2a4a4591f3262566c62dafb28ad6a3718ab51ec48'
    - '0x438e211ee756b6edf151297f398aa537e6c6f801ad4d82e29e72b4d86bfc4450'
  from: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  says: the maker can withdraw the order's coupon at the block
  is: 0x
  for:
  - whose
- id: order-a-claim
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: claimDonations(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4809050
    - 4809100
    - 4809150
    - 390000000000000
    - 3900000000000000
    - 3387645304117681
  - 28
  - - '0x363e8c1fd459e15d103e83c2a4a4591f3262566c62dafb28ad6a3718ab51ec48'
    - '0x438e211ee756b6edf151297f398aa537e6c6f801ad4d82e29e72b4d86bfc4450'
  from: '0x8d79d64953424c53606277949205f621775360b5'
  says: the admin can claim the order's coupon and balance with the maker's signature
  is: 0x
  for:
  - action
  - evidence-3
  - what
  - whose
- id: order-b-balance
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: returnBalance(address[2],uint256[8],uint8,bytes32[2])(uint256)
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4803430
    - 4803480
    - 4813500
    - 390000000000000
    - 3900000000000000
    - 36255431705536136
  - 28
  - - '0x46bb60ab7c7b73cca77ebd6a6096c21db940afc7005f75491111dc5373e0e47e'
    - '0x26cc36a243fd7dc6ea7cf44d17e590149ed6cc797d4450efc7f57220e9a5bd31'
  says: the order's stored balance is 0.0039 ETH and its signature recovers the maker
  is: '3900000000000000'
  for:
  - what
  - whose
- id: order-b-coupon
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: returnCoupon(address[2],uint256[8],uint8,bytes32[2])(uint256)
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4803430
    - 4803480
    - 4813500
    - 390000000000000
    - 3900000000000000
    - 36255431705536136
  - 28
  - - '0x46bb60ab7c7b73cca77ebd6a6096c21db940afc7005f75491111dc5373e0e47e'
    - '0x26cc36a243fd7dc6ea7cf44d17e590149ed6cc797d4450efc7f57220e9a5bd31'
  says: the order's stored coupon is 0.00039 ETH
  is: '390000000000000'
  for:
  - what
  - whose
- id: order-b-withdraw-reverts
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: nonActivationWithdrawal(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4803430
    - 4803480
    - 4813500
    - 390000000000000
    - 3900000000000000
    - 36255431705536136
  - 28
  - - '0x46bb60ab7c7b73cca77ebd6a6096c21db940afc7005f75491111dc5373e0e47e'
    - '0x26cc36a243fd7dc6ea7cf44d17e590149ed6cc797d4450efc7f57220e9a5bd31'
  from: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  reverts: true
  says: the long's withdrawal with the order's parameters reverts at the block
  for:
  - evidence-3
  - what
- id: order-b-short
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: nonActivationShortWithdrawal(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4803430
    - 4803480
    - 4813500
    - 390000000000000
    - 3900000000000000
    - 36255431705536136
  - 28
  - - '0x46bb60ab7c7b73cca77ebd6a6096c21db940afc7005f75491111dc5373e0e47e'
    - '0x26cc36a243fd7dc6ea7cf44d17e590149ed6cc797d4450efc7f57220e9a5bd31'
  from: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  says: the maker can withdraw the order's coupon at the block
  is: 0x
  for:
  - whose
- id: order-b-claim
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: claimDonations(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4803430
    - 4803480
    - 4813500
    - 390000000000000
    - 3900000000000000
    - 36255431705536136
  - 28
  - - '0x46bb60ab7c7b73cca77ebd6a6096c21db940afc7005f75491111dc5373e0e47e'
    - '0x26cc36a243fd7dc6ea7cf44d17e590149ed6cc797d4450efc7f57220e9a5bd31'
  from: '0x8d79d64953424c53606277949205f621775360b5'
  says: the admin can claim the order's coupon and balance with the maker's signature
  is: 0x
  for:
  - action
  - evidence-3
  - what
  - whose
- id: order-e-balance
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: returnBalance(address[2],uint256[8],uint8,bytes32[2])(uint256)
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4802850
    - 4802750
    - 4802950
    - 390000000000000
    - 3900000000000000
    - 167987673737309
  - 28
  - - '0x199ce52e85275041a1e9e4405b94628889b793bb0ce22059fd9e293a3b1fc6ec'
    - '0x311b860ce32ec948fa846a3c730f657362677a79ec558403c3812e11af7f2ed1'
  says: the order's stored balance is 0.0039 ETH and its signature recovers the maker
  is: '3900000000000000'
  for:
  - what
  - whose
- id: order-e-coupon
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: returnCoupon(address[2],uint256[8],uint8,bytes32[2])(uint256)
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4802850
    - 4802750
    - 4802950
    - 390000000000000
    - 3900000000000000
    - 167987673737309
  - 28
  - - '0x199ce52e85275041a1e9e4405b94628889b793bb0ce22059fd9e293a3b1fc6ec'
    - '0x311b860ce32ec948fa846a3c730f657362677a79ec558403c3812e11af7f2ed1'
  says: the order's stored coupon is 0.00039 ETH
  is: '390000000000000'
  for:
  - what
  - whose
- id: order-e-withdraw-reverts
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: nonActivationWithdrawal(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4802850
    - 4802750
    - 4802950
    - 390000000000000
    - 3900000000000000
    - 167987673737309
  - 28
  - - '0x199ce52e85275041a1e9e4405b94628889b793bb0ce22059fd9e293a3b1fc6ec'
    - '0x311b860ce32ec948fa846a3c730f657362677a79ec558403c3812e11af7f2ed1'
  from: '0x545c2af1ef41074fcdfe314a82ec87179c4c2e2a'
  reverts: true
  says: the long's withdrawal with the order's parameters reverts at the block
  for:
  - evidence-3
  - what
- id: order-e-short
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: nonActivationShortWithdrawal(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4802850
    - 4802750
    - 4802950
    - 390000000000000
    - 3900000000000000
    - 167987673737309
  - 28
  - - '0x199ce52e85275041a1e9e4405b94628889b793bb0ce22059fd9e293a3b1fc6ec'
    - '0x311b860ce32ec948fa846a3c730f657362677a79ec558403c3812e11af7f2ed1'
  from: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  says: the maker can withdraw the order's coupon at the block
  is: 0x
  for:
  - whose
- id: order-e-claim
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: claimDonations(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4802850
    - 4802750
    - 4802950
    - 390000000000000
    - 3900000000000000
    - 167987673737309
  - 28
  - - '0x199ce52e85275041a1e9e4405b94628889b793bb0ce22059fd9e293a3b1fc6ec'
    - '0x311b860ce32ec948fa846a3c730f657362677a79ec558403c3812e11af7f2ed1'
  from: '0x8d79d64953424c53606277949205f621775360b5'
  says: the admin can claim the order's coupon and balance with the maker's signature
  is: 0x
  for:
  - action
  - evidence-3
  - what
  - whose
- id: order-c-balance
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: returnBalance(address[2],uint256[8],uint8,bytes32[2])(uint256)
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x8d79d64953424c53606277949205f621775360b5'
  - - 1000000000000000000
    - 2000000000000000000
    - 4803072
    - 4803172
    - 4803272
    - 390000000000000
    - 3900000000000000
    - 326000581726283
  - 27
  - - '0x8d66a7ffffb4d72501567940dcc8781a8ddeb790643a51f3aefe3f184746d627'
    - '0x781ad6bde229f1d19117ee363a9acba7f3cab5525367f1595618d563277d040c'
  says: the order has no balance
  is: '0'
  for:
  - notes
- id: order-c-coupon
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: returnCoupon(address[2],uint256[8],uint8,bytes32[2])(uint256)
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x8d79d64953424c53606277949205f621775360b5'
  - - 1000000000000000000
    - 2000000000000000000
    - 4803072
    - 4803172
    - 4803272
    - 390000000000000
    - 3900000000000000
    - 326000581726283
  - 27
  - - '0x8d66a7ffffb4d72501567940dcc8781a8ddeb790643a51f3aefe3f184746d627'
    - '0x781ad6bde229f1d19117ee363a9acba7f3cab5525367f1595618d563277d040c'
  says: the order's stored coupon is 0.00039 ETH
  is: '390000000000000'
  for:
  - what
  - whose
- id: order-c-withdraw-reverts
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: nonActivationWithdrawal(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x8d79d64953424c53606277949205f621775360b5'
  - - 1000000000000000000
    - 2000000000000000000
    - 4803072
    - 4803172
    - 4803272
    - 390000000000000
    - 3900000000000000
    - 326000581726283
  - 27
  - - '0x8d66a7ffffb4d72501567940dcc8781a8ddeb790643a51f3aefe3f184746d627'
    - '0x781ad6bde229f1d19117ee363a9acba7f3cab5525367f1595618d563277d040c'
  from: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  reverts: true
  says: the long's withdrawal with the order's parameters reverts at the block
  for:
  - evidence-3
  - what
- id: order-c-short
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: nonActivationShortWithdrawal(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x8d79d64953424c53606277949205f621775360b5'
  - - 1000000000000000000
    - 2000000000000000000
    - 4803072
    - 4803172
    - 4803272
    - 390000000000000
    - 3900000000000000
    - 326000581726283
  - 27
  - - '0x8d66a7ffffb4d72501567940dcc8781a8ddeb790643a51f3aefe3f184746d627'
    - '0x781ad6bde229f1d19117ee363a9acba7f3cab5525367f1595618d563277d040c'
  from: '0x8d79d64953424c53606277949205f621775360b5'
  says: the maker can withdraw the order's coupon at the block
  is: 0x
  for:
  - whose
- id: order-c-claim
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: claimDonations(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x8d79d64953424c53606277949205f621775360b5'
  - - 1000000000000000000
    - 2000000000000000000
    - 4803072
    - 4803172
    - 4803272
    - 390000000000000
    - 3900000000000000
    - 326000581726283
  - 27
  - - '0x8d66a7ffffb4d72501567940dcc8781a8ddeb790643a51f3aefe3f184746d627'
    - '0x781ad6bde229f1d19117ee363a9acba7f3cab5525367f1595618d563277d040c'
  from: '0x8d79d64953424c53606277949205f621775360b5'
  says: the admin can claim the order's coupon and balance with the maker's signature
  is: 0x
  for:
  - action
  - evidence-3
  - what
  - whose
- id: order-a-long
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: returnUserBalance(address,address[2],uint256[8],uint8,bytes32[2])(uint256)
  args:
  - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4809050
    - 4809100
    - 4809150
    - 390000000000000
    - 3900000000000000
    - 3387645304117681
  - 28
  - - '0x363e8c1fd459e15d103e83c2a4a4591f3262566c62dafb28ad6a3718ab51ec48'
    - '0x438e211ee756b6edf151297f398aa537e6c6f801ad4d82e29e72b4d86bfc4450'
  says: the long's stored balance on the order is 0.0039 ETH
  is: '3900000000000000'
  for:
  - notes
- id: order-e-long
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: returnUserBalance(address,address[2],uint256[8],uint8,bytes32[2])(uint256)
  args:
  - '0x545c2af1ef41074fcdfe314a82ec87179c4c2e2a'
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4802850
    - 4802750
    - 4802950
    - 390000000000000
    - 3900000000000000
    - 167987673737309
  - 28
  - - '0x199ce52e85275041a1e9e4405b94628889b793bb0ce22059fd9e293a3b1fc6ec'
    - '0x311b860ce32ec948fa846a3c730f657362677a79ec558403c3812e11af7f2ed1'
  says: the long's stored balance on the order is 0.0039 ETH
  is: '3900000000000000'
  for:
  - notes
- id: order-a-exercise-reverts
  call: '0x2268003d92ff03be6ca6da029f8d8127fd2f617e'
  fn: exerciseLong(address[2],uint256[8],uint8,bytes32[2])()
  args:
  - - '0x2e071d2966aa7d8decb1005885ba1977d6038a65'
    - '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  - - 1000000000000000000
    - 2000000000000000000
    - 4809050
    - 4809100
    - 4809150
    - 390000000000000
    - 3900000000000000
    - 3387645304117681
  - 28
  - - '0x363e8c1fd459e15d103e83c2a4a4591f3262566c62dafb28ad6a3718ab51ec48'
    - '0x438e211ee756b6edf151297f398aa537e6c6f801ad4d82e29e72b4d86bfc4450'
  from: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  reverts: true
  says: the long's exercise with the order's parameters reverts at the block
  for:
  - notes
- id: admin-code
  code: '0x8d79d64953424c53606277949205f621775360b5'
  is: empty
  says: the admin account has no code at the block
  for:
  - notes
- id: maker-code
  code: '0x26a5ee1f601c47c820cf102ce0d16092d062379e'
  is: empty
  says: the maker account has no code at the block
  for:
  - notes
- id: long-code
  code: '0x545c2af1ef41074fcdfe314a82ec87179c4c2e2a'
  is: empty
  says: the long account has no code at the block
  for:
  - notes
- id: admin-nonce
  nonce: '0x8d79d64953424c53606277949205f621775360b5'
  min: 1
  says: the admin key has sent transactions
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: amended EIP-8151 returns no address for real code unless its own code vouches; warming only lowers the price
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2268003d, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-170, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
  note: 're-rated: ShortOrder 0x2268003d: a maker''s signature is recovered at placement and again on exit or claim;
    real code makes exerciseLong, nonActivationWithdrawal and claimDonations fail alike, so the long''s exits and
    the admin''s claim revert and the 0.01326 ETH locks. No update path; HIGH funds-locked, corrected from CRITICAL
    funds-loss on the second reading (#4098). Refuter agreed.'
- who: "reader-170"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ShortOrder's exits and admin claim recheck the maker's signature, so real code locks the 0.01326 ETH; no update path, HIGH funds-locked fits."
  claims: "585e67d67b0df7923ded1ad0806be011cc763f114f987820d21a629f0bf8c121"
- who: "T-01a29008-ad5c-743a-96d4-5ab48eff00af, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ShortOrder's exits and admin claim recheck the maker's signature, so real code locks the 0.01326 ETH; no update path, HIGH funds-locked fits."
  claims: "585e67d67b0df7923ded1ad0806be011cc763f114f987820d21a629f0bf8c121"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "8286fed9f22da08f2f764dce73952555a1268dad64a5644a40bcbb8998a7a3d2"
related: []
---

## What happens

A maker signs an order; a long places ETH; the contract recovers the maker's signature on exit or claim. If the maker's account takes real code, the long's exits and the admin's claim revert, so the ETH locks. Its 0.01326 ETH is in orders past their exit windows; the admin can claim it today.

## Evidence

- The [verified source](https://etherscan.io/address/0x2268003d92ff03be6ca6da029f8d8127fd2f617e#code) recovers the maker's ECDSA signature in placeLong, exerciseLong, nonActivationWithdrawal and claimDonations, with no ERC-1271 path; an EIP-7702 delegation still recovers.
- A [placeLong transaction](https://etherscan.io/tx/0x9843c356d716b61d976ffa458432d39d5e59bcde49b8261c26a3e1d9105ee60a) succeeded at block 4,809,028, and its order still holds 0.0039 ETH with a 0.00039 ETH coupon.
- The [contract](https://etherscan.io/address/0x2268003d92ff03be6ca6da029f8d8127fd2f617e#code) holds 0.01326 ETH; the long's withdrawal and the admin's claim both need the maker's signature, so real code leaves it locked. Only the maker's code could vouch.

## Reviewer notes

### Mechanism

ShortOrder stores admin in slot 0 and orders in orderRecord[tokenUser[1]][keccak256(tokenUser[0],tokenUser[1],minMaxDMWCPNonce[0..7])]. depositCoupon (132-152) requires ecrecover(ethSigned(orderHash)) == msg.sender and records msg.value as the maker's coupon. placeLong (154-176) requires the same signature == tokenUser[1] and adds msg.value to longBalance[msg.sender] and the order's balance. exerciseLong (197-237) requires that signature again, the block window and balance >= min, then pays the long its coupon share and longBalance (or tokens). nonActivationWithdrawal (287-310) requires the signature again and pays longBalance when balance < min. claimDonations (239-262, onlyAdmin) requires the maker's signature and block.number > the window, then sends coupon + balance to admin. nonActivationShortWithdrawal (264-285) pays the maker's coupon on the maker's own signature. Every recovery is ecrecover with no ERC-1271; the bytecode forwards gas minus 0x646e. At the block: 0.01326 ETH = three orders with 0.0039 longBalance + 0.00039 coupon (A, B, E) and one order with a 0.00039 coupon (C); all exit windows ended by block 4,813,500; the makers' 0.00156 ETH coupons are still withdrawable and the admin can claim all four orders with the makers' signatures. A maker's migration also reverts exerciseLong, nonActivationWithdrawal and claimDonations, so the 0.01326 ETH stays.

Rated CRITICAL (R3, the owner, 2026-12-25): nothing gets the funds out and no update path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or another path for real code: no ERC-1271 selector (1626ba7e, 630b135d3f60e11b absent).
- Ruled out: A fixed-gas recovery: the ecrecover calls forward gas minus 0x646e (bytecode 61646e5a03f1), so the amended price is not the fault; the return value is.
- Ruled out: The signer taking the long's funds back without migrating: no function lets the maker withdraw a long's balance; claimDonations pays the admin and needs the maker's signature.
- Ruled out: Not a proxy: it runs its own 10,515-byte code, the EIP-1967 slot is empty, no upgradeTo or upgradeToAndCall selector; it holds 0.01326 ETH and stored order records are non-zero.
- Ruled out: A path closed for good: depositCoupon and placeLong are external and unguarded (132-152, 154-176); a holder of a maker's signature can open a new order.
- Ruled out: Amended EIP-8151: only the signer's own code can vouch; the maker decides, the long cannot, and warming only lowers the price.
- Ruled out: The admin's claim at the block: claimDonations from admin succeeds for all four orders; their balances and coupons sum to 0.01326 ETH; admin (slot 0) has no code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-rated HIGH to CRITICAL (R3, the owner, 2026-12-25): nothing gets the funds out and no update path exists.

