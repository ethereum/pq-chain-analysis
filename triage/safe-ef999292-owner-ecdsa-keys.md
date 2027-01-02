---
id: safe-ef999292-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xef9992928d07e887b8837a0a0b5764bad06008e4#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  fn: "getOwners()(address[])"
  is: ["0xb236adf0b411ad9d9e20bc85822018e44d8e5869", "0x2628b0bc5e83d7e3c8b9489ff16e4129f658f055", "0xf8d1093ee187011dd69ebb181935b99759093ec1", "0x5e206670f6b5ad3367f4d4455f3d977e963d8370", "0xc04c5c09ab5708624f310c6ba8d3b34fc7631c9a", "0x2ccd24866cd3e026fee3feca1609fb86ba01b437"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb236adf0b411ad9d9e20bc85822018e44d8e5869"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x2628b0bc5e83d7e3c8b9489ff16e4129f658f055"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf8d1093ee187011dd69ebb181935b99759093ec1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x5e206670f6b5ad3367f4d4455f3d977e963d8370"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xc04c5c09ab5708624f310c6ba8d3b34fc7631c9a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x2ccd24866cd3e026fee3feca1609fb86ba01b437"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  fn: "nonce()(uint256)"
  is: 96
  says: "the Safe has run 96 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x3a618e9d4159dff94e90bd6239161de4dd7c0082"
  fn: "balanceOf(address)(uint256)"
  args: ["0xef9992928d07e887b8837a0a0b5764bad06008e4"]
  is: 2552005420294385010966578
  says: "the Safe holds 2,552,005 ApyxapxUSD"
  for: [what, evidence-3]
- id: taken
  call: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  data: "0x6a7612020000000000000000000000003a618e9d4159dff94e90bd6239161de4dd7c00820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000021c687db50d89bf9f80320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39af74a3bd53d2dc32626d98f3862adcca47559d9ea346898770b30099ecf4ac62c8cde70e276c868cf702377d8eec1b6a6fa3248a80aeae6dd0de394d9e16d711cc5c3a3232bda2487f4c6d3a608d4413760275ae0695f4cdc8db2996fe261d5d1013fee70c74868dae59f063a4163a3c57d59b7383bd78faee2b3611cf24829c01b22dc89b2915b5b75932bd7ec5da739b06256105b5db5279580b35d8e235325982ceb23830a33801f01fa55b40a4764326217549c5cb9a19b9b7b4bb672e714ab1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xef9992928d07e887b8837a0a0b5764bad06008e4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ApyxapxUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  data: "0x6a7612020000000000000000000000003a618e9d4159dff94e90bd6239161de4dd7c00820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000021c687db50d89bf9f80320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39af74a3bd53d2dc32626d98f3862adcca47559d9ea346898770b30099ecf4ac62c8cde70e276c868cf702377d8eec1b6a6fa3248a80aeae6dd0de394d9e16d711cc5c3a3232bda2487f4c6d3a608d4413760275ae0695f4cdc8db2996fe261d5d1013fee70c74868dae59f063a4163a3c57d59b7383bd78faee2b3611cf24829c01b22dc89b2915b5b75932bd7ec5da739b06256105b5db5279580b35d8e235325982ceb23830a33801f01fa55b40a4764326217549c5cb9a19b9b7b4bb672e714ab1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  data: "0x6a7612020000000000000000000000003a618e9d4159dff94e90bd6239161de4dd7c00820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000021c687db50d89bf9f80320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39af74a3bd53d2dc32626d98f3862adcca47559d9ea346898770b30099ecf4ac62c8cde70e276c868cf702377d8eec1b6a6fa3248a80aeae6dd0de394d9e16d711cc5c3a3232bda2487f4c6d3a608d4413760275ae0695f4cdc8db2996fe261d5d1013fee70c74868dae59f063a4163a3c57d59b7383bd78faee2b3611cf24829c01b22dc89b2915b5b75932bd7ec5da739b06256105b5db5279580b35d8e235325982ceb23830a33801f01fa55b40a4764326217549c5cb9a19b9b7b4bb672e714ab1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xef9992928d07e887b8837a0a0b5764bad06008e4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b236adf0b411ad9d9e20bc85822018e44d8e5869000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b236adf0b411ad9d9e20bc85822018e44d8e5869000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e33bb63c8dfc13220aad2c2c45f211180ba7b9e6/safe-cards/whose/group-n3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: morpho-1
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0x9c28c8fa039a8df548a7f27adf062d751b0f2e9b9131931810535543adb23291", "0xef9992928d07e887b8837a0a0b5764bad06008e4"]
  is: [11336584678377230067, 0, 0]
  says: "it lent 11,780,040 USDC there, by its shares and the market's totals"
  for: [what, notes]
- id: morpho-1-market
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "market(bytes32)(uint128,uint128,uint128,uint128,uint128,uint128)"
  args: ["0x9c28c8fa039a8df548a7f27adf062d751b0f2e9b9131931810535543adb23291"]
  is: [15253897435653, 14679669680772271702, 12585528631430, 12048643746850309487, 1798576139, 0]
  says: "that market's totals, in USDC"
  for: [what, notes]
- id: morpho-1-run
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  data: "0x5c2bea49000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000038eeb52f0771140d10c4e9a9a72349a329fe8a6a000000000000000000000000ff1487bda8049a536f912e41e27b82a8a3845862000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000bef55718ad600000000000000000000000000000000000000000000000000000000026ca820a5da0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ef9992928d07e887b8837a0a0b5764bad06008e40000000000000000000000009999999999999999999999999999999999999999"
  from: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  is: "0x0000000000000000000000000000000000000000000000000000026ca820a5da00000000000000000000000000000000000000000000000023999a86977578a0"
  says: "a call from the Safe sends 2,665,700 USDC of it to a stranger"
  for: [notes]
- id: morpho-2
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xe23380494e365453f72f736f2d941959ae945773eb67a06cf4f538c7c4201264", "0xef9992928d07e887b8837a0a0b5764bad06008e4"]
  is: [9316627353528675252063071964780, 0, 0]
  says: "it lent 9,921,481 apxUSD there, by its shares and the market's totals"
  for: [notes]
- id: morpho-2-market
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "market(bytes32)(uint128,uint128,uint128,uint128,uint128,uint128)"
  args: ["0xe23380494e365453f72f736f2d941959ae945773eb67a06cf4f538c7c4201264"]
  is: [17523779755386317486311252, 16455458811783632212983467658234, 15324931314217969109052068, 14267474567329022992108047145115, 1798584143, 0]
  says: "that market's totals, in apxUSD"
  for: [notes]
- id: morpho-2-run
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  data: "0x5c2bea4900000000000000000000000098a878b1cd98131b271883b390f68d2c9067466500000000000000000000000038eeb52f0771140d10c4e9a9a72349a329fe8a6a000000000000000000000000770661ee520ff9f7d8facadc4eff885739bd8872000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000bef55718ad6000000000000000000000000000000000000000000000001d1289cef9d07e75b2c040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ef9992928d07e887b8837a0a0b5764bad06008e40000000000000000000000009999999999999999999999999999999999999999"
  from: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  is: "0x00000000000000000000000000000000000000000001d1289cef9d07e75b2c04000000000000000000000000000000000000001a08d0472d8518074ad2082de3"
  says: "a call from the Safe sends 2,196,650 apxUSD of it to a stranger"
  for: [notes]
- id: morpho-3
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0x41b12bac98fdc74ffeb513771b0bd341a14733f57072f7236cf3730af06d7fa2", "0xef9992928d07e887b8837a0a0b5764bad06008e4"]
  is: [309996503537540027, 0, 0]
  says: "it lent 318,256 USDC there, by its shares and the market's totals"
  for: [notes]
- id: morpho-3-market
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "market(bytes32)(uint128,uint128,uint128,uint128,uint128,uint128)"
  args: ["0x41b12bac98fdc74ffeb513771b0bd341a14733f57072f7236cf3730af06d7fa2"]
  is: [381356514994, 371459762595791823, 168094197350, 163323291277304187, 1798553651, 0]
  says: "that market's totals, in USDC"
  for: [notes]
- id: morpho-3-run
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  data: "0x5c2bea49000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bd373c9d3d8976a4fecc504a93c768bbe8c3227c000000000000000000000000fcc6676c57e70daa29478cc6633122d135cd5a6f000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000cb2bba6f17b8000000000000000000000000000000000000000000000000000000000319ab6985e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ef9992928d07e887b8837a0a0b5764bad06008e40000000000000000000000009999999999999999999999999999999999999999"
  from: "0xef9992928d07e887b8837a0a0b5764bad06008e4"
  is: "0x000000000000000000000000000000000000000000000000000000319ab6985e00000000000000000000000000000000000000000000000002e13b7fb05dd3f3"
  says: "a call from the Safe sends 213,049 USDC of it to a stranger"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,552,005 ApyxapxUSD. It has also lent 11,780,040 USDC on Morpho.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xef9992928d07e887b8837a0a0b5764bad06008e4#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ApyxapxUSD](https://etherscan.io/address/0x3a618e9d4159dff94e90bd6239161de4dd7c0082?a=0xef9992928d07e887b8837a0a0b5764bad06008e4) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xef9992928d07e887b8837a0a0b5764bad06008e4: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: 2,552,005 ApyxapxUSD ($2.63M). The price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC). `value.usd` counts none of it: our tool has no price for it.
- On Morpho, which that reading and `value.usd` leave out, the Safe also has 11,780,040 USDC lent, 2,665,700 of them free to withdraw at the block (morpho-1); 9,921,481 apxUSD lent, 2,196,650 of them free to withdraw at the block (morpho-2); 318,256 USDC lent, 213,049 of them free to withdraw at the block (morpho-3); and 3 smaller positions. The forged keys can take these too.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x56250e7d ($12.7M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: what it holds outside our price list now has the number of tokens, and DefiLlama's price at the block's time (#7395).
