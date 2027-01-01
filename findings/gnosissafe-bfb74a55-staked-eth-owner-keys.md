---
id: gnosissafe-bfb74a55-staked-eth-owner-keys
format: 2
title: "Two forged keys can send away the ETH this Safe has staked"
status: confirmed
severity: MEDIUM
justification: "Two forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 595597
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 145
  has: "checkSignatures(txHash, txHashData, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 176
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 299
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 301
  has: "require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, \"GS026\");"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 285
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/base/OwnerManager.sol"
  line: 94
  has: "function swapOwner("
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/common/SelfAuthorized.sol"
  line: 8
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  fn: "getOwners()(address[])"
  is: ["0x1ee76119c1fa73a7f5ec82f916b113d93e0c2214", "0xa7f516ad522de9abe7459d2dc157effc3a43f304", "0x6f2cbc7374d94a16812c03e5231f2087700383a4", "0xe1f6b72f755b19d86a44494b27cd495b3e430a06"]
  says: "its four owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x1ee76119c1fa73a7f5ec82f916b113d93e0c2214"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xa7f516ad522de9abe7459d2dc157effc3a43f304"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x6f2cbc7374d94a16812c03e5231f2087700383a4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xe1f6b72f755b19d86a44494b27cd495b3e430a06"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  fn: "nonce()(uint256)"
  is: 31
  says: "it has run 31 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001ee76119c1fa73a7f5ec82f916b113d93e0c2214000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001ee76119c1fa73a7f5ec82f916b113d93e0c2214000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  has: "20c13b0b"
  says: "the Safe's code asks a contract owner through isValidSignature(bytes,bytes)"
  for: [action]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/bfb74a55.tsv"
  says: "its 1 validator with 388 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000bfb74a55f241d54058234de6f4d33c0f41f0ab3f00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a3b303a87d6cfb38acb2011fc0885a52f5fcc8a018b0a5fdc39628bb9791ee0bcfea67d2888c28c8c25b14c3dd53e64e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008240bfc3fde1f6300a8b01aa91d23d195a60179f1e041ae02c8a1fd844e2e4407130cd634f916197415cb43ae2c6e739aff413ad565087dd2300e256d1e2e2ff4a1c91104b483645df6ffc88317a54160274113e782555eddbd28a95540acb6581ea6f73a56ec4654fd4264abaa4131e3da8f75374a475eef412425bb415697278e01c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3fa3b303a87d6cfb38acb2011fc0885a52f5fcc8a018b0a5fdc39628bb9791ee0bcfea67d2888c28c8c25b14c3dd53e64e0000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000bfb74a55f241d54058234de6f4d33c0f41f0ab3f00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a3b303a87d6cfb38acb2011fc0885a52f5fcc8a018b0a5fdc39628bb9791ee0bcfea67d2888c28c8c25b14c3dd53e64e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008240bfc3fde1f6300a8b01aa91d23d195a60179f1e041ae02c8a1fd844e2e4407130cd634f916197415cb43ae2c6e739aff413ad565087dd2300e256d1e2e2ff4a1c91104b483645df6ffc88317a54160274113e782555eddbd28a95540acb6581ea6f73a56ec4654fd4264abaa4131e3da8f75374a475eef412425bb415697278e01c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000bfb74a55f241d54058234de6f4d33c0f41f0ab3f00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a3b303a87d6cfb38acb2011fc0885a52f5fcc8a018b0a5fdc39628bb9791ee0bcfea67d2888c28c8c25b14c3dd53e64e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004140bfc3fde1f6300a8b01aa91d23d195a60179f1e041ae02c8a1fd844e2e4407130cd634f916197415cb43ae2c6e739aff413ad565087dd2300e256d1e2e2ff4a1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000bfb74a55f241d54058234de6f4d33c0f41f0ab3f0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a3b303a87d6cfb38acb2011fc0885a52f5fcc8a018b0a5fdc39628bb9791ee0bcfea67d2888c28c8c25b14c3dd53e64e958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000821b0d4d4b02e8ca08febf210151b55f64a57c00cc90001bf4ddc91795abd70e93487912f4511d9fc28b1ad4425ef8409eb026200092b6bbe75e3e181e0e8f3f901b336c4a0030946b19e7ff051f01dc062ff4f227fdda5a4ab449ba941f7ede74e00a54f3f7b4f4ae09a6a209984b4eac716233965304ccaa05bc77d6fc0d62b8801c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3fa3b303a87d6cfb38acb2011fc0885a52f5fcc8a018b0a5fdc39628bb9791ee0bcfea67d2888c28c8c25b14c3dd53e64e958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000bfb74a55f241d54058234de6f4d33c0f41f0ab3f0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a3b303a87d6cfb38acb2011fc0885a52f5fcc8a018b0a5fdc39628bb9791ee0bcfea67d2888c28c8c25b14c3dd53e64e958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000411b0d4d4b02e8ca08febf210151b55f64a57c00cc90001bf4ddc91795abd70e93487912f4511d9fc28b1ad4425ef8409eb026200092b6bbe75e3e181e0e8f3f901b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets.tsv"
  says: "the list of these wallets with how each was tested"
  for: [evidence-3, notes]
- id: holds-1
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"]
  is: 84225074511789883824
  says: "the Safe holds 84.2 stETH"
  for: [what, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"]
  is: 4679798701725495563
  says: "the Safe holds 4.7 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 1,504 ETH from one account"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3380f8c2772a7be25c0b8e2a4e06421632b40454/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: owner-pays-1
  tx: "0xbdc74196eb821fbf7b2a8475b32c8a6944ec05d2b6b9380267340178b7796bfc"
  to: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  ok: true
  says: "owner 0xe1f6b72f pays in 223 ETH, block 19,979,463"
  for: [whose, notes]
- id: owner-1-then
  call: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  fn: "isOwner(address)(bool)"
  args: ["0xe1f6b72f755b19d86a44494b27cd495b3e430a06"]
  at: 19979463
  is: true
  says: "it was an owner then"
  for: [whose, notes]
- id: owner-pays-2
  tx: "0x2f8dc1bc2d77d8d98d97a58ff231a4c94a8997808d9a550ace872ef3b5e5ae4d"
  to: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  ok: true
  says: "owner 0x6f2cbc73 pays in 542 ETH, block 19,979,771"
  for: [whose, notes]
- id: owner-2-then
  call: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  fn: "isOwner(address)(bool)"
  args: ["0x6f2cbc7374d94a16812c03e5231f2087700383a4"]
  at: 19979771
  is: true
  says: "it was an owner then"
  for: [whose, notes]
- id: stake-then
  tx: "0x30145b770dfcb77543d81241bd7c73bbdd53a96ee7d3b6c208c93fbecfa3e1fe"
  ok: true
  says: "the Safe stakes 736 ETH, block 20,189,120"
  for: [whose, notes]
- id: outsider-pays
  tx: "0xae031c8a6e903608edd2dbb4733bca6a8d6f61ea6d39606a324c31600cf1b708"
  to: "0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f"
  ok: true
  says: "0xf671284d pays in 320 ETH only after that, block 20,209,933"
  for: [whose, notes]
- id: stake-now
  tx: "0x06df1190f37ffadb7c407696f9bcab2ec00dc595bf238303a3cc366243736f0a"
  ok: true
  says: "the Safe stakes 384 ETH again, block 25,092,217"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: the Safe's 2-of-4 ECDSA owners can order its 388 ETH stake out, and whose is operator, as 99.3% of today's 384 ETH stake traces to the owners' 765 ETH."
  claims: "e7e93504b3dff7cc86c90a19df6a5326196483e147bc9c29ef0b11348d44ef00"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 388 ETH staked. It obeys two of its four ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $135,973 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xbfb74a55f241d54058234de6f4d33c0f41f0ab3f) needs two of its four owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/bfb74a55.tsv) lists its 1 validator with 388 ETH; it is active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 388.49 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $135,973 at the block (84.2 stETH, 4.7 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: the Safe itself 1,504 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: the owners' own. Two owners paid in 765 ETH in May 2024, which they had held since 2021 or longer. Twelve of the 23 validators staked with it came back in November 2025, and that ETH is the stake of today: at least 99.3% is the owners'. `0xf671284d`, not an owner, paid in 320 ETH later; that was staked apart, came back and left. Read for the stake, not for what the Safe holds.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: `whose` was operator, by who sent the deposits; part of the ETH came from an outsider (#7049).
- 2027-01-01: `whose` from mixed to operator: read for the stake of today, not for all that was ever staked (#6921).
