---
id: safe-e6f8ad24-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe6f8ad24367c1038ad1ce15af72a62408ba33c46#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 16866801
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
  call: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  fn: "getOwners()(address[])"
  is: ["0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e", "0x2d4f5a5fdc02c74adb76232fabe54a0c402eded6", "0xb98cd8c868cf00cea934977dbe4ac090e808fb87", "0x1cdbe78e0742ffef5dd12640e7cc6f85e1d2a14c"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x2d4f5a5fdc02c74adb76232fabe54a0c402eded6"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb98cd8c868cf00cea934977dbe4ac090e808fb87"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x1cdbe78e0742ffef5dd12640e7cc6f85e1d2a14c"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-2-need
  call: "0x2d4f5a5fdc02c74adb76232fabe54a0c402eded6"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: owner-4-need
  call: "0x1cdbe78e0742ffef5dd12640e7cc6f85e1d2a14c"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  fn: "nonce()(uint256)"
  is: 947
  says: "the Safe has run 947 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98a878b1cd98131b271883b390f68d2c90674665"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"]
  is: 12366444116326474912934680
  says: "the Safe holds 12,366,444 apxUSD"
  for: [what, evidence-3]
- id: taken
  call: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  data: "0x6a76120200000000000000000000000098a878b1cd98131b271883b390f68d2c906746650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000a3ab2476231ee2d58ab180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820863b41507a9093a27da334d897d7167bbb10a82e1dbbd8ca1e834117e95157b3cbf5cbada5b947a83ff8bbdce1a386990803252490e1a9339b6268b4206614b1c5760ea5f1a907279d1df525c5d881549c1a9f66dc3200677a3e37eab1fa325de0001d7dc1c55c804bcb8e694e8b7d0168a84feba7513e4116642d109c4fd393a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the apxUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  data: "0x6a76120200000000000000000000000098a878b1cd98131b271883b390f68d2c906746650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000a3ab2476231ee2d58ab180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820863b41507a9093a27da334d897d7167bbb10a82e1dbbd8ca1e834117e95157b3cbf5cbada5b947a83ff8bbdce1a386990803252490e1a9339b6268b4206614b1c5760ea5f1a907279d1df525c5d881549c1a9f66dc3200677a3e37eab1fa325de0001d7dc1c55c804bcb8e694e8b7d0168a84feba7513e4116642d109c4fd393a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  data: "0x6a76120200000000000000000000000098a878b1cd98131b271883b390f68d2c906746650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000a3ab2476231ee2d58ab180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820863b41507a9093a27da334d897d7167bbb10a82e1dbbd8ca1e834117e95157b3cbf5cbada5b947a83ff8bbdce1a386990803252490e1a9339b6268b4206614b1c5760ea5f1a907279d1df525c5d881549c1a9f66dc3200677a3e37eab1fa325de0001d7dc1c55c804bcb8e694e8b7d0168a84feba7513e4116642d109c4fd393a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfcf3c9ed3d97db54c99bdd197e59952a0973f6e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfcf3c9ed3d97db54c99bdd197e59952a0973f6e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/safe-cards/whose/group-n1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: morpho-1
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0x9c28c8fa039a8df548a7f27adf062d751b0f2e9b9131931810535543adb23291", "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"]
  is: [2236066518701408795, 0, 0]
  says: "it lent 2,323,535 USDC there, by its shares and the market's totals"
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
  data: "0x5c2bea49000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000038eeb52f0771140d10c4e9a9a72349a329fe8a6a000000000000000000000000ff1487bda8049a536f912e41e27b82a8a3845862000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000bef55718ad600000000000000000000000000000000000000000000000000000000021c72ff464f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e6f8ad24367c1038ad1ce15af72a62408ba33c460000000000000000000000009999999999999999999999999999999999999999"
  from: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  is: "0x0000000000000000000000000000000000000000000000000000021c72ff464f0000000000000000000000000000000000000000000000001effda030a3b3daa"
  says: "a call from the Safe sends 2,321,212 USDC of it to a stranger"
  for: [notes]
- id: morpho-2
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xe23380494e365453f72f736f2d941959ae945773eb67a06cf4f538c7c4201264", "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"]
  is: [1307789519076004964211596226152, 0, 0]
  says: "it lent 1,392,694 apxUSD there, by its shares and the market's totals"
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
  data: "0x5c2bea4900000000000000000000000098a878b1cd98131b271883b390f68d2c9067466500000000000000000000000038eeb52f0771140d10c4e9a9a72349a329fe8a6a000000000000000000000000770661ee520ff9f7d8facadc4eff885739bd8872000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000bef55718ad6000000000000000000000000000000000000000000000001269e958ef455c7e0b1e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e6f8ad24367c1038ad1ce15af72a62408ba33c460000000000000000000000009999999999999999999999999999999999999999"
  from: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  is: "0x00000000000000000000000000000000000000000001269e958ef455c7e0b1e000000000000000000000000000000000000000107d521d5ba0176b2a66148d30"
  says: "a call from the Safe sends 1,391,301 apxUSD of it to a stranger"
  for: [notes]
- id: morpho-3
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xcbc07d381ec87f070af7d94be1569458af6a95066933bb3f8f821a415ef88055", "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"]
  is: [523074598120546637, 0, 0]
  says: "it lent 532,645 USDC there, by its shares and the market's totals"
  for: [notes]
- id: morpho-3-market
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "market(bytes32)(uint128,uint128,uint128,uint128,uint128,uint128)"
  args: ["0xcbc07d381ec87f070af7d94be1569458af6a95066933bb3f8f821a415ef88055"]
  is: [1877435585325, 1843702988095714327, 1570412774460, 1539538577661722851, 1798594463, 0]
  says: "that market's totals, in USDC"
  for: [notes]
- id: morpho-3-run
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  data: "0x5c2bea49000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000060b1e75ede859e496c281d308bc94b6965ac4847000000000000000000000000ed0ad6670cc33fbf476f7db1fe6ab427aae2e9cd000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000bef55718ad600000000000000000000000000000000000000000000000000000000004769af83160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e6f8ad24367c1038ad1ce15af72a62408ba33c460000000000000000000000009999999999999999999999999999999999999999"
  from: "0xe6f8ad24367c1038ad1ce15af72a62408ba33c46"
  is: "0x0000000000000000000000000000000000000000000000000000004769af8316000000000000000000000000000000000000000000000000042e17307f131b1f"
  says: "a call from the Safe sends 306,716 USDC of it to a stranger"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. Two owners are ECDSA keys, and two are themselves Safes. A quantum attacker who derives two of them can take all it holds, above all 12,366,444 apxUSD. It has also lent 2,323,535 USDC on Morpho.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe6f8ad24367c1038ad1ce15af72a62408ba33c46#readProxyContract) needs two of its four owners; two are keys and two are themselves Safes.
- In a simulation, two test keys in the owners' places make the Safe send all its [apxUSD](https://etherscan.io/address/0x98a878b1cd98131b271883b390f68d2c90674665?a=0xe6f8ad24367c1038ad1ce15af72a62408ba33c46) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xe6f8ad24367c1038ad1ce15af72a62408ba33c46: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.22 ETH + 2 priced tokens = $16,866,801
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: apxUSD $12.32M, apyUSD $4.55M. `value.usd` doesn't count apxUSDC-v3 $4.11M. DefiLlama prices the tokens that our list lacks, for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- On Morpho, which that reading and `value.usd` leave out, the Safe also has 2,323,535 USDC lent (morpho-1); 1,392,694 apxUSD lent (morpho-2); 532,645 USDC lent, 306,716 of them free to withdraw at the block (morpho-3); and 1 smaller position. The forged keys can take these too.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xb98cd8c8 paid in $23.8M; the owners took out $58.1M. 0xf9862efc, a wallet contract tied to the owners, paid in $74.7M; where that came from isn't read, so it doesn't count as theirs. One former owner counts as owner. By how withdrawals are counted, 22 to 42% of today's money traces to that owner. But the owners took out more than they paid in, and $2.4M had reached him within the week before, $0.3M of it over a bridge. The most came from 0x2744dfd9 ($140.2M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: amounts outside our price list now use the block's time and name their source (#7395).
