---
id: contract-e080079a-signer-key
format: 2
title: "Loom-style gateway pays tokens out on one validator's forgeable signature"
status: confirmed
severity: CRITICAL
justification: "One forged key withdraws the ETH, tokens and NFTs held; nobody can change the check, and its payout isn't a fix."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe080079ac12521d57573f39543e1725ea3e16dcc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
value:
  usd: 17386
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks a post-quantum validator signature and sign its funds over to it."
evidence_level: bytecode
checks:
- id: "sel-add"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "addValidator(address,uint8[],bytes32[],bytes32[])"
  says: "the code has addValidator taking a list of signatures"
  for:
  - evidence-2
- id: "sel-rm"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "removeValidator(address,uint8[],bytes32[],bytes32[])"
  says: "the code has removeValidator taking a list of signatures"
  for:
  - evidence-2
- id: "sel-deposit"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "depositERC20(uint256,address)"
  says: "users deposit tokens into the gateway"
  for:
  - what
  - whose
- id: "str-sig"
  bytecode: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  has: "4e6f74207369676e656420627920656e6f7567682076616c696461746f7273"
  says: "the code holds the revert text 'Not signed by enough validators'"
  for:
  - evidence-1
- id: "numv"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "numValidators()(uint256)"
  is: 1
  says: "one validator is listed"
  for:
  - what
  - evidence-2
  - justification
- id: "isval"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "checkValidator(address)(bool)"
  args: ["0x8efd82f00b86702186d7ce5849de1d565ad2ec75"]
  is: true
  says: "0x8efd82f0 is a validator"
  for:
  - what
  - evidence-2
- id: "vnonce"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "nonce()(uint256)"
  is: 0
  says: "no signed validator change has ever run"
  for:
  - notes
- id: "no-1271"
  bytecode: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  has: "1626ba7e"
  absent: true
  says: "the ERC-1271 selector is not in the code"
  for:
  - notes
- id: "add-open"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "addValidator(address,uint8[],bytes32[],bytes32[])"
  args: ["0x0000000000000000000000000000000000000001", [27], ["0x4cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be"], ["0x45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a"]]
  reverts_with: "Not signed by enough validators"
  says: "addValidator from a test account gets to the validator-signature count"
  for:
  - evidence-2
  - justification
- id: "wd-eth"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawETH(uint256,bytes)"
  args: [1, "0x004cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a1b"]
  from: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  reverts_with: "Message not signed by a validator"
  says: "an ETH withdrawal, even by the owner, needs a signature that recovers to a validator"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "wd-erc20"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawERC20(uint256,bytes,address)"
  args: [1, "0x004cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a1b", "0xb8c77482e45f1f44de1745f52c74426c631bdd52"]
  reverts_with: "Message not signed by a validator"
  says: "a token withdrawal needs a signature that recovers to a validator"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "sel-wd721x"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawERC721X(uint256,uint256,bytes,address)"
  says: "NFT withdrawals take a signature too"
  for:
  - what
- id: "owner"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "owner()(address)"
  is: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  says: "the owner, whose call above still needs a validator signature"
  for:
  - evidence-1
- id: "dai"
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe080079ac12521d57573f39543e1725ea3e16dcc"]
  is: 1000000000000000000000
  says: "the gateway holds 1,000 DAI"
  for:
  - what
  - evidence-3
- id: "owner-code"
  code: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  is: empty
  says: "the owner has no code"
  for:
  - notes
- id: "owner-validator"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "checkValidator(address)(bool)"
  args: ["0x620118ad98f2f2c02c823edf96555f8c6494c163"]
  is: true
  says: "checkValidator returns true for the owner"
  for:
  - notes
- id: "validators"
  storage: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  slot: "0xbe53b25f8adc1be288f3aa8d92594aa4ebd57f760e4b0a4a102f2ac784b7c210"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x8efd82f0 is in the validators mapping"
  for:
  - what
  - justification
- id: "validators-owner"
  storage: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  slot: "0x83cff61a16d470d32988df28757eff808b52e9752862c08dce679348ce05b7d7"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the owner is not in the validators mapping"
  for:
  - notes
  - justification
- id: "impl-slot"
  storage: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for:
  - justification
  - notes
- id: "no-upgrade"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - justification
  - action
- id: "no-upgrade2"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - justification
  - action
- id: "sel-wd-eth"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawETH(uint256,bytes)"
  says: "the code has withdrawETH"
  for:
  - what
  - notes
- id: "sel-wd-erc20"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawERC20(uint256,bytes,address)"
  says: "the code has withdrawERC20"
  for:
  - what
  - notes
- id: "sel-wd-721"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawERC721(uint256,bytes,address)"
  says: "the code has withdrawERC721"
  for:
  - notes
- id: "add-owner"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "addValidator(address,uint8[],bytes32[],bytes32[])()"
  args:
  - "0x0000000000000000000000000000000000000001"
  - [27]
  - ["0x4cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be"]
  - ["0x45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a"]
  from: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  reverts_with: "Not signed by enough validators"
  says: "the owner cannot add a validator without a validator signature"
  for:
  - notes
  - justification
- id: "rm-owner"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "removeValidator(address,uint8[],bytes32[],bytes32[])()"
  args:
  - "0x8efd82f00b86702186d7ce5849de1d565ad2ec75"
  - [27]
  - ["0x4cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be"]
  - ["0x45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a"]
  from: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  reverts_with: "Not signed by enough validators"
  says: "the owner cannot remove a validator without a validator signature"
  for:
  - notes
  - justification
- id: "release-ok"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawETH(uint256,bytes)()"
  args:
  - 1
  - "0x000ea9e930ff4e804c34354575fb05291e93052ce9510d1742249581f2ade4517f768cf2f5565f51d9cfddcf2c61c60fe6fb18db6e260952be586c92a84dc403101c"
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0xe080079ac12521d57573f39543e1725ea3e16dcc":
      stateDiff:
        "0x15b21f057f0d8f859e6ca41efec00759c33dd48eeda217a9aaeebb6f820ea729": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: ""
  says: "with a test key's signature and that key set as validator by stateDiff, withdrawETH pays the caller 1 wei"
  for:
  - what
  - justification
  - action
- id: "release-no-val"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawETH(uint256,bytes)()"
  args:
  - 1
  - "0x000ea9e930ff4e804c34354575fb05291e93052ce9510d1742249581f2ade4517f768cf2f5565f51d9cfddcf2c61c60fe6fb18db6e260952be586c92a84dc403101c"
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  reverts_with: "Message not signed by a validator"
  says: "the same call reverts without the validator slot set"
  for:
  - what
  - justification
- id: "release-dai"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawERC20(uint256,bytes,address)()"
  args:
  - 1
  - "0x005c3e24eb94b8d2c1d62927c7a4cb7c3cebd04c9ca4213f37119bd30ac16b04d227fd0d89987f5960f84b8833acf5ed443ad26ec169c01eb6afe003096a45d1681c"
  - "0x6b175474e89094c44da98b954eedeac495271d0f"
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0xe080079ac12521d57573f39543e1725ea3e16dcc":
      stateDiff:
        "0x15b21f057f0d8f859e6ca41efec00759c33dd48eeda217a9aaeebb6f820ea729": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: ""
  says: "with the same test key as validator, withdrawERC20 transfers 1 unit of DAI to the caller"
  for:
  - what
  - evidence-3
  - justification
- id: "release-bnb"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawERC20(uint256,bytes,address)()"
  args:
  - 1
  - "0x00c0f0e99fe3b27f83fdaa139b0e1b15f3e83ffbcef3d979cd7e97c6f84ac6a9556756b50d4e02947a1eb6f66897efcbaff3017ae5f0ace87fe22016c34c9075e61c"
  - "0xb8c77482e45f1f44de1745f52c74426c631bdd52"
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0xe080079ac12521d57573f39543e1725ea3e16dcc":
      stateDiff:
        "0x15b21f057f0d8f859e6ca41efec00759c33dd48eeda217a9aaeebb6f820ea729": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: ""
  says: "with the same test key as validator, withdrawERC20 transfers 1 unit of BNB to the caller"
  for:
  - notes
- id: "release-nft"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "withdrawERC721(uint256,bytes,address)()"
  args:
  - 73614377419086244914053917213380913562920732612108539735374077246848984032964
  - "0x007ca4237dadcda69a2723f86e335912a31859bc9aa83a02562ac5eb2ce2949870594f47d0e4e53c5dea93769b11b8eb7f51a9a3bc038b7a315ee35ae58ff523171b"
  - "0x9ecf3414a7aeb5753ce017880c7d2969ab28d763"
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0xe080079ac12521d57573f39543e1725ea3e16dcc":
      stateDiff:
        "0x15b21f057f0d8f859e6ca41efec00759c33dd48eeda217a9aaeebb6f820ea729": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: ""
  says: "with the same test key as validator, withdrawERC721 transfers an NFT the gateway owns to the caller"
  for:
  - what
  - justification
- id: "toggle-owner"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "toggleToken(address)()"
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  is: ""
  says: "the owner can call toggleToken"
  for:
  - notes
- id: "toggle-test"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "toggleToken(address)()"
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  reverts: true
  says: "a non-validator cannot call toggleToken"
  for:
  - notes
- id: "sel-toggle"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "toggleToken(address)"
  says: "the code has toggleToken"
  for:
  - notes
- id: "sel-allow-any"
  selector: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  fn: "toggleAllowAnyToken(bool)"
  says: "the code has toggleAllowAnyToken"
  for:
  - notes
- id: "eth-bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xe080079ac12521d57573f39543e1725ea3e16dcc"]
  is: 244322842503819038
  says: "the gateway holds about 0.24 ETH"
  for:
  - what
  - notes
- id: "bnb"
  call: "0xb8c77482e45f1f44de1745f52c74426c631bdd52"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe080079ac12521d57573f39543e1725ea3e16dcc"]
  is: 34576917430000000000
  says: "the gateway holds about 34.58 BNB"
  for:
  - notes
- id: "nft"
  call: "0x9ecf3414a7aeb5753ce017880c7d2969ab28d763"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe080079ac12521d57573f39543e1725ea3e16dcc"]
  is: 3123
  says: "the gateway holds 3,123 NFTs of this collection"
  for:
  - what
  - notes
- id: "last-tx"
  tx: "0xa59dd5f0fe350ac23b91b9ea99d63bcc7a3af22fe45875563b31305f8eb64b68"
  to: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  ok: true
  says: "a withdrawal succeeded in block 21,321,962 (2023)"
  for:
  - justification
  - notes
- id: "payout-agg3"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003c0000000000000000000000000000000000000000000000000000000000000048000000000000000000000000000000000000000000000000000000000000006000000000000000000000000006b175474e89094c44da98b954eedeac495271d0f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000e080079ac12521d57573f39543e1725ea3e16dcc00000000000000000000000000000000000000000000000000000000000000000000000000000000e080079ac12521d57573f39543e1725ea3e16dcc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e42cd2e93000000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000000000000000000000000000000000000000004201a7929f5a9fb13398113a26746426684199af19859498e532a6705e76bac4047b2e20ee707b161f198e1b64576dabe9ef9e6ef2140a6cc493f1eb174e92572a3f1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b175474e89094c44da98b954eedeac495271d0f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000e080079ac12521d57573f39543e1725ea3e16dcc00000000000000000000000000000000000000000000000000000000000000000000000000000000b8c77482e45f1f44de1745f52c74426c631bdd5200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000e080079ac12521d57573f39543e1725ea3e16dcc00000000000000000000000000000000000000000000000000000000000000000000000000000000e080079ac12521d57573f39543e1725ea3e16dcc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e42cd2e930000000000000000000000000000000000000000000000001dfd9e334cb299c000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000b8c77482e45f1f44de1745f52c74426c631bdd5200000000000000000000000000000000000000000000000000000000000000420111f9ebc26e18ce5e54d307bb367618265062d95b10fc6739c41d9718e6da712970ae0a4ebd46c2939ca1e9abd43bb69395e91a3cdf61e8e921c7e94c27e1d1d41b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b8c77482e45f1f44de1745f52c74426c631bdd5200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000e080079ac12521d57573f39543e1725ea3e16dcc00000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000003635c9adc5dea000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000001dfd9e334cb299c000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  override: {"0xe080079ac12521d57573f39543e1725ea3e16dcc": {"stateDiff": {"0xc651ee22c6951bb8b5bd29e8210fb394645a94315fe10eff2cc73de1aa75c137": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  says: "a test key's signature pays the whole 1,000 DAI and 34.58 BNB balances to Multicall3"
  for:
  - what
  - justification
  - action
- id: "payout-eth"
  call: "0xe080079ac12521d57573f39543e1725ea3e16dcc"
  data: "0x3ef3298600000000000000000000000000000000000000000000000003640254adf42f1e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000042005f96e72d23f4da053a6feb35182a182072ec732a9394c23bfd93cfb8383f7f2e06e244a64cc2da272185f94a26ebe6a1f7319f467d5055cae50e684ac719ed831b000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  is: ""
  override: {"0xe080079ac12521d57573f39543e1725ea3e16dcc": {"stateDiff": {"0xc651ee22c6951bb8b5bd29e8210fb394645a94315fe10eff2cc73de1aa75c137": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  says: "a test key's signature pays the whole 0.24 ETH balance to a new address"
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-cbd3-7648-84eb-25b39702001e, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one stored validator; a test-key withdrawal pays ETH, DAI and an NFT with its slot set, and reverts without it; validator changes and code are fixed (no proxy or upgrade; owner cannot withdraw)."
  claims: "0e0b3006391ef301719bbab01efdd3bdf2fb0a05b600cde195196c4dec890815"
- who: "skylenet:T-01a2ab04-3961-7746-b3ba-b27c93d6f906, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,700,000; one fixed validator pays out ETH, tokens and an NFT, no upgrade or owner withdrawal exists, and the related card is a different issue."
  claims: "b44a3417458f2b26355cb626bad5010bf8b0ba3a96da4eeeec61fb5d95f6f69c"
- who: "skylenet:T-01a2aca1-578f-77c1-9bc8-b12b279626e9, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawals need the one validator's ecrecover signature; owner cannot withdraw or change validators; test payout moves DAI, BNB and ETH"
  claims: "7b76f491bae0f5f4bcad98b64eca54905dc87bc3814a256ab0fcf3c6abb80b0d"
- who: "skylenet:T-01a2acd2-5a17-7158-8b52-a99a52c26cc1, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at block 26,700,000: one fixed validator's ecrecover signature pays the DAI, BNB, ETH and an NFT; owner cannot withdraw or change validators, no upgrade; CRITICAL under R1/R2."
  claims: "7b76f491bae0f5f4bcad98b64eca54905dc87bc3814a256ab0fcf3c6abb80b0d"
related:
- contract-e080079a-rotate-signer-before-migrating
---

## What happens

This gateway holds ETH, tokens and NFTs users deposited for another chain. It pays a withdrawal that its one validator signed with ECDSA. A quantum attacker who derives that key can empty it; the validator can sign everything over to a new gateway first.

## Evidence

- [The code](https://etherscan.io/address/0xe080079ac12521d57573f39543e1725ea3e16dcc#code) refuses withdrawals that carry no signature of a listed validator, even from its owner.
- The gateway lists [one validator](https://etherscan.io/address/0x8efd82f00b86702186d7ce5849de1d565ad2ec75), and a new one needs the validator's own signature.
- It holds [1,000 DAI](https://etherscan.io/address/0xe080079ac12521d57573f39543e1725ea3e16dcc) and other deposited tokens and NFTs.

## Reviewer notes

### Mechanism

Unverified Loom-style transfer gateway. withdrawETH (0x3ef32986), withdrawERC20 (0x2cd2e930), withdrawERC721 (0xc899a86b) and withdrawERC721X (0xe246e933) recover a 66-byte signature (mode, r, s, v) with ecrecover over keccak256(msg.sender, nonces[msg.sender], address(this), keccak256(amount[, contractAddress])) and require the signer to be in the validators mapping (slot 3); they pay msg.sender and increment its nonce. addValidator (0x90b616c8) and removeValidator (0xc7e7f6f6) need a validator's signature; with one validator, only it can add another, and removeValidator needs more than one. The owner 0x620118ad passes checkValidator, so it can call toggleToken and toggleAllowAnyToken (deposit allowlisting), but is not in the validators mapping: it cannot add or remove validators or withdraw. No proxy or upgrade. The release path is live: no pause or end guard. Rated CRITICAL (R1/R2, the owner, 2026-12-25): nobody who administers it can change the check. The validator could sign the whole balance to a new gateway, but the forgeable signer paying out the pool isn't a fix. A test key's signature, its validator slot set by stateDiff, pays the whole 1,000 DAI and 34.58 BNB through a Multicall3 aggregate3 call and the whole 0.24 ETH in a direct call; an NFT also transfers. A withdrawal succeeded at block 21,321,962 (2023); the ruling presumes the key live.

### Checks

- eth_getCode at the block: 9,620 bytes; EIP-1967 implementation slot empty; no upgradeTo or upgradeToAndCall.
- numValidators() = 1; checkValidator(0x8efd82f0) = true; validators[0x8efd82f0] = 1; validators[owner] = 0; owner() = 0x620118ad (no code); checkValidator(owner) = true.
- addValidator and removeValidator from the owner revert "Not signed by enough validators"; withdrawETH from the owner reverts "Message not signed by a validator".
- With a test key's signature and that key set as validator by stateDiff, withdrawETH pays 1 wei, withdrawERC20 transfers 1 unit of DAI or BNB, and withdrawERC721 transfers an NFT; without the validator slot the same call reverts "Message not signed by a validator".
- The gateway holds 0.24 ETH, 1,000 DAI, 34.58 BNB and 3,123 NFTs of 0x9ecf3414. Value at the block: 0.24 ETH + 2 priced tokens = $17,386; deposits users made.
- Sourcify and Etherscan: not verified. Ruled out: an owner path to the funds or validator set; ERC-1271; a proxy or upgrade.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by second reading at block 26,700,000; CRITICAL kept (steps 2 and 4).
- 2026-12-25: re-rated CRITICAL to MEDIUM (exposure rubric, step 3, the lead's 00:04 ruling); moved to findings/ at block 26,700,000.
- 2026-12-25: re-rated MEDIUM to CRITICAL (R1/R2, the owner, 2026-12-25): the signers paying out the pool is not a fix.
