---
id: contract-e080079a-signer-key
format: 2
title: Loom-style gateway pays tokens out on one validator's forgeable signature
status: confirmed
severity: MEDIUM
justification: One forged validator key withdraws the tokens, ETH and NFTs held; the validator can sign their whole balance out.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe080079ac12521d57573f39543e1725ea3e16dcc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
value:
  usd: 17386
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a gateway that checks a post-quantum validator signature and sign the tokens over to it.
evidence_level: bytecode
checks:
- id: sel-add
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: addValidator(address,uint8[],bytes32[],bytes32[])
  says: the code has addValidator taking a list of signatures
  for:
  - evidence-2
- id: sel-rm
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: removeValidator(address,uint8[],bytes32[],bytes32[])
  says: the code has removeValidator taking a list of signatures
  for:
  - evidence-2
- id: sel-deposit
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: depositERC20(uint256,address)
  says: users deposit tokens into the gateway
  for:
  - what
  - whose
- id: str-sig
  bytecode: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  has: 4e6f74207369676e656420627920656e6f7567682076616c696461746f7273
  says: the code holds the revert text 'Not signed by enough validators'
  for:
  - evidence-1
- id: numv
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: numValidators()(uint256)
  is: 1
  says: one validator is listed
  for:
  - what
  - evidence-2
  - justification
- id: isval
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: checkValidator(address)(bool)
  args:
  - '0x8efd82f00b86702186d7ce5849de1d565ad2ec75'
  is: 'true'
  says: 0x8efd82f0 is a validator
  for:
  - what
  - evidence-2
- id: vnonce
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: nonce()(uint256)
  is: 0
  says: no signed validator change has ever run
  for:
  - notes
- id: no-1271
  bytecode: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  has: 1626ba7e
  absent: 'true'
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: add-open
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: addValidator(address,uint8[],bytes32[],bytes32[])
  args:
  - '0x0000000000000000000000000000000000000001'
  - - 27
  - - '0x4cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be'
  - - '0x45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a'
  reverts_with: Not signed by enough validators
  says: addValidator from an unrelated account gets to the validator-signature count
  for:
  - evidence-2
  - justification
- id: wd-eth
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawETH(uint256,bytes)
  args:
  - 1
  - '0x004cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a1b'
  from: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  reverts_with: Message not signed by a validator
  says: an ETH withdrawal, even by the owner, needs a signature that recovers to a validator
  for:
  - what
  - evidence-1
  - justification
  - action
- id: wd-erc20
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawERC20(uint256,bytes,address)
  args:
  - 1
  - '0x004cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a1b'
  - '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  reverts_with: Message not signed by a validator
  says: a token withdrawal needs a signature that recovers to a validator
  for:
  - what
  - evidence-1
  - justification
  - action
- id: sel-wd721x
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawERC721X(uint256,uint256,bytes,address)
  says: NFT withdrawals take a signature too
  for:
  - what
- id: owner
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: owner()(address)
  is: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  says: the owner, whose call above still needs a validator signature
  for:
  - evidence-1
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  is: 1000000000000000000000
  says: the gateway holds 1,000 DAI
  for:
  - what
  - evidence-3
- id: owner-code
  code: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-validator
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: checkValidator(address)(bool)
  args:
  - '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  is: 'true'
  says: checkValidator returns true for the owner
  for:
  - notes
- id: validators
  storage: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  slot: '0xbe53b25f8adc1be288f3aa8d92594aa4ebd57f760e4b0a4a102f2ac784b7c210'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x8efd82f0 is in the validators mapping
  for:
  - what
  - justification
- id: validators-owner
  storage: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  slot: '0x83cff61a16d470d32988df28757eff808b52e9752862c08dce679348ce05b7d7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the owner is not in the validators mapping
  for:
  - notes
  - justification
- id: impl-slot
  storage: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - notes
- id: no-upgrade
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: upgradeTo(address)
  absent: 'true'
  says: the code has no upgradeTo function
  for:
  - justification
  - action
- id: no-upgrade2
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: upgradeToAndCall(address,bytes)
  absent: 'true'
  says: the code has no upgradeToAndCall function
  for:
  - justification
  - action
- id: sel-wd-eth
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawETH(uint256,bytes)
  says: the code has withdrawETH
  for:
  - what
  - notes
- id: sel-wd-erc20
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawERC20(uint256,bytes,address)
  says: the code has withdrawERC20
  for:
  - what
  - notes
- id: sel-wd-721
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawERC721(uint256,bytes,address)
  says: the code has withdrawERC721
  for:
  - notes
- id: add-owner
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: addValidator(address,uint8[],bytes32[],bytes32[])()
  args:
  - '0x0000000000000000000000000000000000000001'
  - - 27
  - - '0x4cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be'
  - - '0x45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a'
  from: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  reverts_with: Not signed by enough validators
  says: the owner cannot add a validator without a validator signature
  for:
  - notes
  - justification
- id: rm-owner
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: removeValidator(address,uint8[],bytes32[],bytes32[])()
  args:
  - '0x8efd82f00b86702186d7ce5849de1d565ad2ec75'
  - - 27
  - - '0x4cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be'
  - - '0x45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a'
  from: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  reverts_with: Not signed by enough validators
  says: the owner cannot remove a validator without a validator signature
  for:
  - notes
  - justification
- id: release-ok
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawETH(uint256,bytes)()
  args:
  - 1
  - '0x000ea9e930ff4e804c34354575fb05291e93052ce9510d1742249581f2ade4517f768cf2f5565f51d9cfddcf2c61c60fe6fb18db6e260952be586c92a84dc403101c'
  from: '0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57'
  override:
    '0xe080079ac12521d57573f39543e1725ea3e16dcc':
      stateDiff:
        '0x15b21f057f0d8f859e6ca41efec00759c33dd48eeda217a9aaeebb6f820ea729': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: ''
  says: with a test key's signature and that key set as validator by stateDiff, withdrawETH pays the caller 1 wei
  for:
  - what
  - justification
  - action
- id: release-no-val
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawETH(uint256,bytes)()
  args:
  - 1
  - '0x000ea9e930ff4e804c34354575fb05291e93052ce9510d1742249581f2ade4517f768cf2f5565f51d9cfddcf2c61c60fe6fb18db6e260952be586c92a84dc403101c'
  from: '0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57'
  reverts_with: Message not signed by a validator
  says: the same call reverts without the validator slot set
  for:
  - what
  - justification
- id: release-dai
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawERC20(uint256,bytes,address)()
  args:
  - 1
  - '0x005c3e24eb94b8d2c1d62927c7a4cb7c3cebd04c9ca4213f37119bd30ac16b04d227fd0d89987f5960f84b8833acf5ed443ad26ec169c01eb6afe003096a45d1681c'
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  from: '0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57'
  override:
    '0xe080079ac12521d57573f39543e1725ea3e16dcc':
      stateDiff:
        '0x15b21f057f0d8f859e6ca41efec00759c33dd48eeda217a9aaeebb6f820ea729': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: ''
  says: with the same test key as validator, withdrawERC20 transfers 1 unit of DAI to the caller
  for:
  - what
  - evidence-3
  - justification
- id: release-bnb
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawERC20(uint256,bytes,address)()
  args:
  - 1
  - '0x00c0f0e99fe3b27f83fdaa139b0e1b15f3e83ffbcef3d979cd7e97c6f84ac6a9556756b50d4e02947a1eb6f66897efcbaff3017ae5f0ace87fe22016c34c9075e61c'
  - '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  from: '0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57'
  override:
    '0xe080079ac12521d57573f39543e1725ea3e16dcc':
      stateDiff:
        '0x15b21f057f0d8f859e6ca41efec00759c33dd48eeda217a9aaeebb6f820ea729': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: ''
  says: with the same test key as validator, withdrawERC20 transfers 1 unit of BNB to the caller
  for:
  - notes
- id: release-nft
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: withdrawERC721(uint256,bytes,address)()
  args:
  - 73614377419086244914053917213380913562920732612108539735374077246848984032964
  - '0x007ca4237dadcda69a2723f86e335912a31859bc9aa83a02562ac5eb2ce2949870594f47d0e4e53c5dea93769b11b8eb7f51a9a3bc038b7a315ee35ae58ff523171b'
  - '0x9ecf3414a7aeb5753ce017880c7d2969ab28d763'
  from: '0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57'
  override:
    '0xe080079ac12521d57573f39543e1725ea3e16dcc':
      stateDiff:
        '0x15b21f057f0d8f859e6ca41efec00759c33dd48eeda217a9aaeebb6f820ea729': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: ''
  says: with the same test key as validator, withdrawERC721 transfers an NFT the gateway owns to the caller
  for:
  - what
  - justification
- id: toggle-owner
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: toggleToken(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  is: ''
  says: the owner can call toggleToken
  for:
  - notes
- id: toggle-test
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: toggleToken(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57'
  reverts: 'true'
  says: a non-validator cannot call toggleToken
  for:
  - notes
- id: sel-toggle
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: toggleToken(address)
  says: the code has toggleToken
  for:
  - notes
- id: sel-allow-any
  selector: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  fn: toggleAllowAnyToken(bool)
  says: the code has toggleAllowAnyToken
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  is: 244322842503819038
  says: the gateway holds about 0.24 ETH
  for:
  - what
  - notes
- id: bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  is: 34576917430000000000
  says: the gateway holds about 34.58 BNB
  for:
  - notes
- id: nft
  call: '0x9ecf3414a7aeb5753ce017880c7d2969ab28d763'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  is: 3123
  says: the gateway holds 3,123 NFTs of this collection
  for:
  - what
  - notes
- id: last-tx
  tx: '0xa59dd5f0fe350ac23b91b9ea99d63bcc7a3af22fe45875563b31305f8eb64b68'
  to: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  ok: 'true'
  says: a withdrawal succeeded in block 21,321,962 (2023)
  for:
  - justification
  - notes
- id: logs-none
  logs: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  topic: '0x591f2d33d85291e32c4067b5a497caf3ddb5b1830eba9909e66006ec3a0051b4'
  from: 26699001
  to: 26700000
  count: 0
  says: no TokenWithdrawn in blocks 26,699,001 to 26,700,000
  for:
  - justification
  - notes
- id: pay-all
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  data: '0x3ef3298600000000000000000000000000000000000000000000000003640254adf42f1e0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004200a8be7a9e8c6ebb027cc22e98f3468c10c11c0d136b5e9b5079ef680610b89d7c47890a8efd95ea65b1b6c89ec18cab9d64b29fb16a58381a20a46cad0a0743161b000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0xe080079ac12521d57573f39543e1725ea3e16dcc':
      stateDiff:
        '0x2448bee2c31fccd4e40469904d6c0f6fa0b541bd7e4f62c9554b7580a874792e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a withdrawal of the whole 0.244322842503819038 ETH to a fresh caller passes with a test key's validator slot set
  for:
  - what
  - justification
  - action
  - notes
- id: pay-dai
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  data: '0x2cd2e93000000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000000000000000000000000000000000000000004200074dba7954113072fc07ea8d192ad949877db0b2247162b6d2cd1f04073f2c2d43a1de835e240e4c9991d5b48b777c55944adb63c72d9bc7b3032e25b3cdaca41c000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0xe080079ac12521d57573f39543e1725ea3e16dcc':
      stateDiff:
        '0x2448bee2c31fccd4e40469904d6c0f6fa0b541bd7e4f62c9554b7580a874792e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a withdrawal of the whole 1,000 DAI to a fresh caller passes with a test key's validator slot set
  for:
  - what
  - justification
  - action
  - notes
- id: pay-bnb
  call: '0xe080079ac12521d57573f39543e1725ea3e16dcc'
  data: '0x2cd2e930000000000000000000000000000000000000000000000001dfd9e334cb299c000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000b8c77482e45f1f44de1745f52c74426c631bdd52000000000000000000000000000000000000000000000000000000000000004200ea5680b4bc8e03b2008c1102927beb9d947ab47946ab4e81a405799a8a7f73c11b3a8b82043d106bb7f57d4d938b775945c0ec5530b5a72264c13a058d571b9f1b000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0xe080079ac12521d57573f39543e1725ea3e16dcc':
      stateDiff:
        '0x2448bee2c31fccd4e40469904d6c0f6fa0b541bd7e4f62c9554b7580a874792e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a withdrawal of the whole 34.57691743 BNB to a fresh caller passes with a test key's validator slot set
  for:
  - what
  - justification
  - action
  - notes
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a2a9d6-cbd3-7648-84eb-25b39702001e, DeepSeek
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Checks hold: one stored validator; a test-key withdrawal pays ETH, DAI and an NFT with its slot set, and reverts without it; validator changes and code are fixed (no proxy or upgrade; owner cannot withdraw).'
  claims: 0e0b3006391ef301719bbab01efdd3bdf2fb0a05b600cde195196c4dec890815
- who: "skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator; withdrawals of the whole 0.24 ETH, 1,000 DAI and 34.58 BNB to a fresh caller pass with its slot set; rated MEDIUM."
  claims: "bd1a06661b369f7cd20a705bca112ee0228f866a23f534894b4af46f4235a46b"
related:
- contract-e080079a-rotate-signer-before-migrating
---

## What happens

This gateway holds ETH, tokens and NFTs users deposited for another chain. It pays a withdrawal that its one validator signed with ECDSA. The validator can sign the whole ETH, DAI and BNB balances to the caller, and the other tokens and NFTs one by one.

## Evidence

- [The code](https://etherscan.io/address/0xe080079ac12521d57573f39543e1725ea3e16dcc#code) refuses withdrawals that carry no signature of a listed validator, even from its owner.
- The gateway lists [one validator](https://etherscan.io/address/0x8efd82f00b86702186d7ce5849de1d565ad2ec75), and a new one needs the validator's own signature.
- It holds [1,000 DAI](https://etherscan.io/address/0xe080079ac12521d57573f39543e1725ea3e16dcc) and other deposited tokens and NFTs.

## Reviewer notes

### Mechanism

Unverified Loom-style transfer gateway. withdrawETH (0x3ef32986), withdrawERC20 (0x2cd2e930), withdrawERC721 (0xc899a86b) and withdrawERC721X (0xe246e933) recover a 66-byte signature (mode, r, s, v) with ecrecover over keccak256(msg.sender, nonces[msg.sender], address(this), keccak256(amount[, contractAddress])) and require the signer to be in the validators mapping (slot 3); they pay msg.sender and increment its nonce. addValidator and removeValidator need a validator's signature; with one validator, only that validator can add another, and removeValidator requires more than one. The owner 0x620118ad can call toggleToken and toggleAllowAnyToken for deposit allowlisting, but it is not in the validators mapping: it cannot add or remove validators or withdraw. No proxy or upgrade. The release path is live: no pause or end guard. The last TokenWithdrawn is at block 21,321,962 (2023); nothing shows the validator still signs. A withdrawal of the whole 0.244322842503819038 ETH, one of the whole 1,000 DAI and one of the whole 34.57691743 BNB to a fresh caller pass at the block with a test key's validator slot set. Rated MEDIUM (exposure rubric, step 3): the one validator can sign the whole balance to a new gateway; the code itself cannot change.

### Checks

- eth_getCode at block 26,700,000: 9,620 bytes.
- EIP-1967 implementation slot empty; no upgradeTo or upgradeToAndCall; not a proxy.
- numValidators() = 1; checkValidator(0x8efd82f0) = true; validators[0x8efd82f0] = 1; validators[owner] = 0; nonce() = 0.
- owner() = 0x620118ad (no code); checkValidator(owner) = true.
- addValidator and removeValidator from the owner revert "Not signed by enough validators"; withdrawETH from the owner reverts "Message not signed by a validator".
- With a test key's signature and that key set as validator by stateDiff, withdrawETH pays 1 wei, withdrawERC20 transfers 1 unit of DAI or BNB, and withdrawERC721 transfers an NFT; without the validator slot the same call reverts "Message not signed by a validator".
- The gateway holds 0.24 ETH, 1,000 DAI, 34.58 BNB and 3,123 NFTs of 0x9ecf3414.
- Value at block 26,700,000: 0.24 ETH + 2 priced tokens = $17,386; deposits users made.
- Sourcify and Etherscan for 0xe080079ac12521d57573f39543e1725ea3e16dcc: not verified.
- Ruled out: an owner path to the funds or to replacing the validator; an ERC-1271 path; a proxy or upgrade.
- Withdrawals of the whole 0.24 ETH, 1,000 DAI and 34.58 BNB to a fresh caller pass with a test key's validator slot set.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by second reading at block 26,700,000; CRITICAL kept (steps 2 and 4); checks added for the release path, owner powers and validators.
- 2026-12-25: re-rated CRITICAL to MEDIUM (step 3, the lead's ruling on live signers on #5187): the validator can sign the whole balance to the caller; the code itself cannot change.
