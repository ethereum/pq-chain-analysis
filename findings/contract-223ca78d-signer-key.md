---
id: contract-223ca78d-signer-key
format: 2
title: "Loom-style gateway pays withdrawals on one validator's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged validator key withdraws the transferable token; its one validator can sign the whole balance to any address."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x223ca78df868367d214b444d561b9123c018963a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x223ca78df868367d214b444d561b9123c018963a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
value:
  usd: 33739
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks a post-quantum validator signature and sign the transferable tokens over to it."
evidence_level: bytecode
checks:
- id: "numval"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "numValidators()(uint256)"
  args: []
  is: "1"
  says: "the gateway has one validator"
  for:
  - what
  - evidence-2
  - justification
- id: "isval"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "checkValidator(address)(bool)"
  args: ["0x8efd82f00b86702186d7ce5849de1d565ad2ec75"]
  is: "true"
  says: "the key recovered in past withdrawals is the validator"
  for:
  - what
  - evidence-2
- id: "withdraw-msg"
  bytecode: "0x223ca78df868367d214b444d561b9123c018963a"
  has: "4d657373616765206e6f74207369676e656420627920612076616c696461746f"
  says: "withdrawals revert when the recovered signer is not a validator"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "quorum-msg"
  bytecode: "0x223ca78df868367d214b444d561b9123c018963a"
  has: "4e6f74207369676e656420627920656e6f7567682076616c696461746f7273"
  says: "validator changes need signatures of enough validators"
  for:
  - evidence-2
- id: "addval"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "addValidator(address,uint8[],bytes32[],bytes32[])"
  says: "a function adds a validator from signatures"
  for:
  - evidence-2
  - justification
- id: "deposit"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "depositERC20(uint256,address)"
  says: "users deposit tokens into the gateway"
  for:
  - what
  - whose
- id: "bnb"
  call: "0xb8c77482e45f1f44de1745f52c74426c631bdd52"
  fn: "balanceOf(address)(uint256)"
  args: ["0x223ca78df868367d214b444d561b9123c018963a"]
  is: "72888505030000000000"
  says: "the gateway holds 72.89 BNB at the block"
  for:
  - evidence-3
- id: "withdraw-needs-return"
  bytecode: "0x223ca78df868367d214b444d561b9123c018963a"
  has: "3d6020811015610aaf57600080fd5b50511515610b0757"
  says: "after withdrawERC20's token.transfer the code reverts unless RETURNDATASIZE >= 32 and the returned word is true"
  for:
  - evidence-3
- id: "bnb-transfer-no-return"
  call: "0xb8c77482e45f1f44de1745f52c74426c631bdd52"
  data: "0xa9059cbb0000000000000000000000008efd82f00b86702186d7ce5849de1d565ad2ec750000000000000000000000000000000000000000000000000000000000000001"
  from: "0x223ca78df868367d214b444d561b9123c018963a"
  is: "0x"
  says: "BNB's transfer, called by the gateway, succeeds and returns no data"
  for:
  - evidence-3
- id: "pay-caller"
  bytecode: "0x223ca78df868367d214b444d561b9123c018963a"
  has: "7fa9059cbb000000000000000000000000000000000000000000000000000000008152336004820152"
  says: "the token withdrawal calls transfer with the caller (CALLER) as recipient"
  for:
  - what
  - evidence-1
- id: "owner"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "owner()(address)"
  is: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  says: "the owner at the block"
  for:
  - notes
- id: "owner-code"
  code: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  is: empty
  says: "the owner has no code"
  for:
  - notes
- id: "owner-validator"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "checkValidator(address)(bool)"
  args: ["0x620118ad98f2f2c02c823edf96555f8c6494c163"]
  is: true
  says: "checkValidator returns true for the owner"
  for:
  - notes
- id: "validators"
  storage: "0x223ca78df868367d214b444d561b9123c018963a"
  slot: "0xbe53b25f8adc1be288f3aa8d92594aa4ebd57f760e4b0a4a102f2ac784b7c210"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x8efd82f0 is in the validators mapping"
  for:
  - what
  - justification
- id: "validators-owner"
  storage: "0x223ca78df868367d214b444d561b9123c018963a"
  slot: "0x83cff61a16d470d32988df28757eff808b52e9752862c08dce679348ce05b7d7"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the owner is not in the validators mapping"
  for:
  - notes
  - justification
- id: "nonce"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "nonce()(uint256)"
  is: 0
  says: "no signed validator change has ever run"
  for:
  - notes
- id: "impl-slot"
  storage: "0x223ca78df868367d214b444d561b9123c018963a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for:
  - justification
  - notes
- id: "no-upgrade"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - justification
  - action
- id: "no-upgrade2"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - justification
  - action
- id: "sel-wd-eth"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "withdrawETH(uint256,bytes)"
  says: "the code has withdrawETH"
  for:
  - what
  - notes
- id: "sel-wd-erc20"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "withdrawERC20(uint256,bytes,address)"
  says: "the code has withdrawERC20"
  for:
  - what
  - notes
- id: "sel-wd-721"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "withdrawERC721(uint256,bytes,address)"
  says: "the code has withdrawERC721"
  for:
  - notes
- id: "sel-wd-721x"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "withdrawERC721X(uint256,uint256,bytes,address)"
  says: "the code has withdrawERC721X"
  for:
  - notes
- id: "add-open"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "addValidator(address,uint8[],bytes32[],bytes32[])()"
  args:
  - "0x0000000000000000000000000000000000000001"
  - [27]
  - ["0x4cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be"]
  - ["0x45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a"]
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  reverts_with: "Not signed by enough validators"
  says: "addValidator from a test account gets to the validator-signature count"
  for:
  - what
  - evidence-2
  - justification
- id: "add-owner"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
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
  call: "0x223ca78df868367d214b444d561b9123c018963a"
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
- id: "wd-owner"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "withdrawERC20(uint256,bytes,address)()"
  args:
  - 1
  - "0x004cc4e606b108aecbc73212f1d5a4d4baa38c49958bc28ef6efcd5289292f77be45becd4c7af40fa0db346e682f44a66d3208c03bb85949ad5722e4cc9da6961a1b"
  - "0xb8c77482e45f1f44de1745f52c74426c631bdd52"
  from: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  reverts_with: "Message not signed by a validator"
  says: "a withdrawal from the owner still needs a validator signature"
  for:
  - what
  - evidence-1
  - justification
- id: "release-ok"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "withdrawERC20(uint256,bytes,address)()"
  args:
  - 1
  - "0x00324672ac80f235d5e4b61174d25165ef6cba1bd806cafa8e9e2b63384990a83c0a89755ceee4e24fb16b0be370dbf2293cabc0d366c90c639d4e7041c393f0411b"
  - "0x57b9d10157f66d8c00a815b5e289a152dedbe7ed"
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0x223ca78df868367d214b444d561b9123c018963a":
      stateDiff:
        "0x15b21f057f0d8f859e6ca41efec00759c33dd48eeda217a9aaeebb6f820ea729": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: ""
  says: "with a test key's signature and that key set as validator by stateDiff, withdrawERC20 transfers 1 unit of 0x57b9d101 to the caller"
  for:
  - what
  - justification
  - action
- id: "release-revert"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "withdrawERC20(uint256,bytes,address)()"
  args:
  - 1
  - "0x006b9dea469cbf28d9c52ad4ee00b4121123eb5d853bbe3740c6ad91a24be1c4996e62fb6c39ef370d9420adbc0bafcdb5765efb938897faf2049aeef799f043801c"
  - "0xbddab785b306bcd9fb056da189615cc8ece1d823"
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0x223ca78df868367d214b444d561b9123c018963a":
      stateDiff:
        "0x15b21f057f0d8f859e6ca41efec00759c33dd48eeda217a9aaeebb6f820ea729": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "Token transfers has been freezed"
  says: "with the same test key as validator, withdrawERC20 of the frozen token reaches its transfer and reverts"
  for:
  - what
  - justification
- id: "bnb-reverts"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "withdrawERC20(uint256,bytes,address)()"
  args:
  - 1
  - "0x001d1e9656e4c557a7e8f089cd87996819985649955f49df7cc565f9377a0c0a42776461ec9e53aa1fff500c9da21df242de66c825750555cdc04ede31f88369731c"
  - "0xb8c77482e45f1f44de1745f52c74426c631bdd52"
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0x223ca78df868367d214b444d561b9123c018963a":
      stateDiff:
        "0x15b21f057f0d8f859e6ca41efec00759c33dd48eeda217a9aaeebb6f820ea729": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with the test key as validator, withdrawERC20 of BNB reverts because BNB returns no value"
  for:
  - what
  - evidence-3
  - justification
- id: "toggle-owner"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "toggleToken(address)()"
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
  is: ""
  says: "the owner can call toggleToken"
  for:
  - notes
- id: "toggle-test"
  call: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "toggleToken(address)()"
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  reverts: true
  says: "a non-validator cannot call toggleToken"
  for:
  - notes
- id: "sel-toggle"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "toggleToken(address)"
  says: "the code has toggleToken"
  for:
  - notes
- id: "sel-allow-any"
  selector: "0x223ca78df868367d214b444d561b9123c018963a"
  fn: "toggleAllowAnyToken(bool)"
  says: "the code has toggleAllowAnyToken"
  for:
  - notes
- id: "no-1271"
  bytecode: "0x223ca78df868367d214b444d561b9123c018963a"
  has: "1626ba7e"
  absent: true
  says: "the ERC-1271 selector is not in the code"
  for:
  - notes
- id: "eth-bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x223ca78df868367d214b444d561b9123c018963a"]
  is: 0
  says: "the gateway holds no ETH at the block"
  for:
  - notes
- id: "last-tx"
  tx: "0x343f485b87a7d62afb374fee68376c110f6f9542a213d695524dcfa00d235c21"
  to: "0x223ca78df868367d214b444d561b9123c018963a"
  ok: true
  says: "a withdrawal succeeded in block 9,564,815 (2019)"
  for:
  - justification
  - notes
- id: "vkey-nonce"
  nonce: "0x8efd82f00b86702186d7ce5849de1d565ad2ec75"
  is: "1"
  says: "the validator key has sent one transaction"
  for:
  - notes
- id: "payout-agg3"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000004800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000b8c77482e45f1f44de1745f52c74426c631bdd5200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000223ca78df868367d214b444d561b9123c018963a00000000000000000000000000000000000000000000000000000000000000000000000000000000223ca78df868367d214b444d561b9123c018963a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e42cd2e930000000000000000000000000000000000000000000000003f387fd251a6c3c000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000b8c77482e45f1f44de1745f52c74426c631bdd52000000000000000000000000000000000000000000000000000000000000004201da5f0f73d3f26978f0b941be0f8bef478fae92daf42b56a8e99e8f8b080a0f6b2835d811ed8a02b70c424c0efe017f79340d6e1534fd6c071a5a1c70f4a7f4861c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b8c77482e45f1f44de1745f52c74426c631bdd5200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000223ca78df868367d214b444d561b9123c018963a0000000000000000000000000000000000000000000000000000000000000000000000000000000057b9d10157f66d8c00a815b5e289a152dedbe7ed00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000223ca78df868367d214b444d561b9123c018963a00000000000000000000000000000000000000000000000000000000000000000000000000000000223ca78df868367d214b444d561b9123c018963a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e42cd2e93000000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000057b9d10157f66d8c00a815b5e289a152dedbe7ed0000000000000000000000000000000000000000000000000000000000000042015c2c450ae3a206d25402cb0b92add6834345abf315132cc9366f0558f7be9764316be8fd23c26309ce9c13c8101f67b59b5f7b4cf8a0c8f9fb0bac4b197ce2b21b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000057b9d10157f66d8c00a815b5e289a152dedbe7ed00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000223ca78df868367d214b444d561b9123c018963a00000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000003f387fd251a6c3c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000003f387fd251a6c3c0000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  override: {"0x223ca78df868367d214b444d561b9123c018963a": {"stateDiff": {"0xc651ee22c6951bb8b5bd29e8210fb394645a94315fe10eff2cc73de1aa75c137": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  says: "the BNB release reverts and 72.89 BNB stays; the test key pays out the 100,000 HQG units"
  for:
  - what
  - justification
  - action
  - notes
- id: "hqg-bal"
  call: "0x57b9d10157f66d8c00a815b5e289a152dedbe7ed"
  fn: "balanceOf(address)(uint256)"
  args: ["0x223ca78df868367d214b444d561b9123c018963a"]
  is: "100000"
  says: "the gateway holds 0.1 HQG"
  for:
  - what
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one stored validator; a test-key withdrawal transfers tokens with its slot set; validator changes and code are fixed (no proxy or upgrade; owner cannot withdraw); 72.89 BNB stays because its transfer returns no data."
  claims: "80c63d4f809b99f6230ad42cbe38889ee02fed33f6d10fa33b46fff1c5f20c3e"
- who: "skylenet:T-01a2ab04-3961-7746-b3ba-b27c93d6f906, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,700,000; one fixed validator pays out the transferable token, the BNB release reverts, and no upgrade or owner withdrawal exists."
  claims: "16973e45e641b951a4bd36d1723f15a6d78c33880e3a68c369cf0b8218c4810b"
- who: "skylenet:T-01a2ab04-3961-7746-b3ba-b27c93d6f906, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,700,000; the one validator can sign the whole 100,000 transferable token balance to any address, while the 72.89 BNB cannot leave for anyone."
  claims: "0ee431a5bf50b3426587b06a5365516a836e3e44d1b1c90be23b37d4f3c4af19"
related:
- contract-223ca78d-rotate-signer-before-migrating
---

## What happens

This gateway holds tokens deposited for another chain. It pays the caller a withdrawal its one validator signed with ECDSA. A forged key can take the 100,000 units of the transferable token 0x57b9d101; the validator can sign the whole balance to any address, and the 72.89 BNB returns none and stays.

## Evidence

- [The code](https://etherscan.io/address/0x223ca78df868367d214b444d561b9123c018963a#code) refuses a withdrawal whose recovered signer isn't a validator.
- The gateway lists [one validator](https://etherscan.io/address/0x8efd82f00b86702186d7ce5849de1d565ad2ec75), and a new one needs the validator's own signature.
- It still holds deposited tokens; its [72.89 BNB](https://etherscan.io/address/0x223ca78df868367d214b444d561b9123c018963a) can't leave this way, since BNB's transfer returns no value.

## Reviewer notes

### Mechanism

Unverified Loom-style transfer gateway. withdrawETH (0x3ef32986), withdrawERC20 (0x2cd2e930), withdrawERC721 (0xc899a86b) and withdrawERC721X (0xe246e933) recover a 66-byte signature (mode, r, s, v) with ecrecover over keccak256(msg.sender, nonces[msg.sender], address(this), keccak256(amount[, contractAddress])) and require the signer in the validators mapping (slot 3); they pay msg.sender and increment its nonce. addValidator (0x90b616c8) and removeValidator (0xc7e7f6f6) need a validator's signature; with one validator, only it adds, and removeValidator needs two. Owner 0x620118ad passes checkValidator, so it can toggle deposit allowlisting, but is not in the validators mapping: it cannot change validators or withdraw. No proxy or upgrade. The release path is live: no pause or end guard. Rated MEDIUM (exposure rubric, step 3, the lead's 00:04 ruling): the code and the one validator are fixed, but the validator can sign the whole transferable balance (100,000 units of 0x57b9d101) to any address (msg.sender), so those tokens can move to a new gateway; one validator is one party. The 72.89 BNB cannot leave for anyone: withdrawERC20 reverts when BNB's transfer returns no data, so a forged key cannot take it. A test key's signature, its validator slot set by stateDiff, via Multicall3 aggregate3 pays all 100,000 HQG units (the only transferable token); the 72.89 BNB release reverts and the balance stays. A withdrawal succeeded at block 9,564,815 (2019); the key is presumed live.

### Checks

- eth_getCode at the block: 9,553 bytes; EIP-1967 implementation slot empty; no upgradeTo or upgradeToAndCall.
- numValidators() = 1; checkValidator(0x8efd82f0) = true; validators[0x8efd82f0] = 1; validators[owner] = 0; nonce() = 0; owner() = 0x620118ad (no code); checkValidator(owner) = true.
- addValidator and removeValidator from the owner revert "Not signed by enough validators"; withdrawERC20 from the owner reverts "Message not signed by a validator".
- With a test key's signature and that key set as validator by stateDiff, withdrawERC20 transfers 1 unit of 0x57b9d101 to the caller; the frozen token reverts at its transfer; BNB reverts because its transfer returns no data.
- Payout: a Multicall3 aggregate3 call pays the whole 100,000 HQG units; the 72.89 BNB release reverts and the balance stays.
- Value at the block: 0.00 ETH + 1 priced token = $33,739; deposits users made.
- Sourcify and Etherscan: not verified. Ruled out: an owner path to the funds or to replacing the validator; an ERC-1271 path; a proxy or upgrade.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by second reading at block 26,700,000; CRITICAL kept (steps 2 and 4).
- 2026-12-25: confirmed and moved to findings/ at block 26,700,000; re-rated CRITICAL to MEDIUM (exposure rubric, step 3, the lead's 00:04 ruling): the validator can sign the whole transferable balance to any address; the 72.89 BNB cannot leave.
