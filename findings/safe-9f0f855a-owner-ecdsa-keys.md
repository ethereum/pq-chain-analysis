---
id: safe-9f0f855a-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9f0f855a7370cc30e24924258214681a782a34ac#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 318
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable MakinaX's module, or give it a post-quantum operator; then swap each owner for a post-quantum signer contract."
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
  says: owner changes need a Safe transaction, so one owner approves them
  for: [action, justification]
- id: threshold
  call: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  fn: "getOwners()(address[])"
  is: ["0x7fe4b2632f5ae6d930677d662af26bc0a06672b3", "0x8e87caf1fc5a0d4aebe0e0c976b24a3a9e3672c4"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7fe4b2632f5ae6d930677d662af26bc0a06672b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x8e87caf1fc5a0d4aebe0e0c976b24a3a9e3672c4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  fn: "nonce()(uint256)"
  is: 47
  says: "the Safe has run 47 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x785db5f3f3ad18d6291689907d319954af79a03e"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, MakinaX's"
  for: [what, action, notes]
- id: operator
  call: "0x785db5f3f3ad18d6291689907d319954af79a03e"
  fn: "isOperator(address)(bool)"
  args: ["0xead0773bde3daa468f649751e43f1bd34f4be51b"]
  is: true
  says: "0xead0773b is an operator of the module"
  for: [what, action, notes]
- id: operator-key
  code: "0xead0773bde3daa468f649751e43f1bd34f4be51b"
  is: empty
  says: "the operator has no code: a plain key"
  for: [what, action, notes]
- id: operator-swap
  source: "0x785db5f3f3ad18d6291689907d319954af79a03e"
  file: MakinaXModule.sol
  line: 211
  has: "whenOperational onlyOperator {"
  says: "an operator can swap the Safe's tokens through it"
  for: [what, action, notes]
- id: swap-loss
  call: "0x785db5f3f3ad18d6291689907d319954af79a03e"
  fn: "maxSwapLossBps()(uint256)"
  is: 50
  says: "a swap may lose at most 50 hundredths of a percent"
  for: [what, notes]
- id: mode
  call: "0x785db5f3f3ad18d6291689907d319954af79a03e"
  fn: "operatingMode()(uint8)"
  is: 1
  says: "its mode is 1, in which that limit is enforced"
  for: [what, notes]
- id: mode-rule
  source: "0x785db5f3f3ad18d6291689907d319954af79a03e"
  file: MakinaXModule.sol
  line: 296
  has: "operatingMode != OperatingMode.OPEN"
  says: "every mode but the open one, 0, enforces the limits"
  for: [what, notes]
- id: bridge
  logs: "0x785db5f3f3ad18d6291689907d319954af79a03e"
  topic: "0x2d5285c9139ee3f11d60bb63c5049ea2d1c71105bdb78e8da70cd7ee413086e7"
  from: 25596063
  to: 25596063
  min: 4
  says: "four other chains are listed for bridging, each with this same address as receiver"
  for: [notes]
- id: instructions
  call: "0x785db5f3f3ad18d6291689907d319954af79a03e"
  fn: "allowedInstrRoot()(bytes32)"
  is: "0x8d872a050efbe437d9d9be2231f5d5fafea495e6ccaa33afeef192575e1e0f0e"
  says: "a list of instructions for managing positions is set, by its root"
  for: [what, notes]
- id: manage
  source: "0x785db5f3f3ad18d6291689907d319954af79a03e"
  file: MakinaXModule.sol
  line: 131
  has: "return _managePosition(mgmtInstruction, acctInstruction, operatingMode == OperatingMode.WALLED, safe);"
  says: "an operator can also manage the Safe's positions through it"
  for: [what, notes]
- id: module-off
  call: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000785db5f3f3ad18d6291689907d319954af79a03e"
  from: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9f0f855a7370cc30e24924258214681a782a34ac"]
  is: 3772999605576971522286
  says: "the Safe holds 3,773 aEthweETH"
  for: [what, evidence-3]
- id: taken
  call: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000006d15ce909137a3c4c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041127387aac53e27d56f27df348897b728520b6a3743f901ebfcccdc3345cf996e7a6249c0859962a328232ebd1495ca22b46e49c4b81e95d332f17cc6f437a4541b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9f0f855a7370cc30e24924258214681a782a34ac":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 126 of the aEthweETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000006d15ce909137a3c4c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041127387aac53e27d56f27df348897b728520b6a3743f901ebfcccdc3345cf996e7a6249c0859962a328232ebd1495ca22b46e49c4b81e95d332f17cc6f437a4541b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007fe4b2632f5ae6d930677d662af26bc0a06672b3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007fe4b2632f5ae6d930677d662af26bc0a06672b3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x9f0f855a7370cc30e24924258214681a782a34ac"]
  is: [643311692477993, 578837190214029, 19442683790504, 9500, 9300, 1055816934686103889]
  says: "Aave counts $6.4M of this Safe's deposits and $5.8M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x115af1c2db26cd8eca3f29055e4e424af4edf616"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [0, "0x9f0f855a7370cc30e24924258214681a782a34ac"]
  is: 298591561668628155733
  says: "the Safe has 299 PAXGy in Aave v4"
  for: [what, notes]
- id: taken-2
  call: "0x9f0f855a7370cc30e24924258214681a782a34ac"
  data: "0x6a761202000000000000000000000000115af1c2db26cd8eca3f29055e4e424af4edf6160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000640ad58d2f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000052e034dddbc126aa0000000000000000000000009f0f855a7370cc30e24924258214681a782a34ac000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041556b682ddcc6b456130fc648cf220b3be0829e550b39d80e76ac776d36c23a061016a63f1073b6479c435caf7faa1e0df6a0b6b6f44772df6562096b1f91e6281c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9f0f855a7370cc30e24924258214681a782a34ac":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also take 5.97 PAXGy out of Aave v4"
  for: [what, notes]
- id: debt-morpho-1e9d
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0x1e9d614631a7df0ec07fb05b2c8cb2491575fd1a63a33bf187a6afb295a4fc64", "0x9f0f855a7370cc30e24924258214681a782a34ac"]
  is: [0, 1388350770253, 1666762]
  says: "the Safe owes Morpho in this market: the middle number is its share of the loans"
  for: [what, justification, notes]
- id: debt-morpho-c498
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xc498f4bfdda99e60ea8eb04c1e145654a70bc59da76ef9c6ed54a1314d78e5b5", "0x9f0f855a7370cc30e24924258214681a782a34ac"]
  is: [0, 149116077646962144, 158167633781414025044261]
  says: "the Safe owes Morpho in this market: the middle number is its share of the loans"
  for: [what, justification, notes]
- id: debt-morpho-f135
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xf135feb27b5f2bd2d54f344fd38dbb5161ff7f0ef4494901fb23f2fe8e58145a", "0x9f0f855a7370cc30e24924258214681a782a34ac"]
  is: [0, 160521782532899818421544200205, 210443647389177064140408]
  says: "the Safe owes Morpho in this market: the middle number is its share of the loans"
  for: [what, justification, notes]
- id: debt-aave4
  call: "0x115af1c2db26cd8eca3f29055e4e424af4edf616"
  fn: "getUserTotalDebt(uint256,address)(uint256)"
  args: [1, "0x9f0f855a7370cc30e24924258214681a782a34ac"]
  is: 240512845005334974267
  says: "the Safe owes 240.51 PAXG on Aave v4"
  for: [what, justification, notes]
- id: debt-aave4-asset
  call: "0x115af1c2db26cd8eca3f29055e4e424af4edf616"
  data: "0x77778db30000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000045804880de22913dafe09f4980848ece6ecbaf7800000000000000000000000062d63197660c080236193ca60b70e49a08e90368000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000"
  says: "that debt is in PAXG: the reserve's first word names it"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1-of-2 Safe, two plain keys, MakinaX module (module-off ok), no guard; take, refused, swap-run ok; Aave $6.43M/$5.79M matches. Module key can't take it all alone (source read). MEDIUM."
  claims: "a22eb29015ab9537c6399c2c94ff99c71c5d4ab0fb14f8d28b71104b5bc09022"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Debts add up: Aave v3 $5.79M + v4 240.51 PAXG ($0.85M at $3,527) = $6.64M, Morpho $0.33M, read on the node. Singleton 0x41675c09 (1.4.1) asks the legacy selector, as the action says. mixed holds."
  claims: "6513d341365fc5ba76ed53291b3041183b62ae7d16c94ed3f0fcb55897c482d8"
related: []
---

## What happens

This Safe obeys one of its two owners, both ECDSA keys. A quantum attacker who derives one of them can take what it holds, above all 3,773 aEthweETH, less the $6.6M it owes Aave and $0.3M it owes Morpho. MakinaX's module also lets one more key swap its tokens and manage its positions, within limits.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9f0f855a7370cc30e24924258214681a782a34ac#readProxyContract) needs one of its two owners, none with code.
- In a simulation, one test key in the owner's place makes the Safe send 126 [aEthweETH](https://etherscan.io/address/0xbdfa7b7893081b35fb54027489e2bc7a38275129?a=0x9f0f855a7370cc30e24924258214681a782a34ac) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- value at block 26,738,500: 0.00 ETH + 1 priced token = $318
- MakinaX's module is a separate key set of one operator, found from the module's OperatorAdded events (one, block 25,575,439). It can swap at a loss of up to 0.5% each time, bridge tokens to this same address on four other chains, and run the instructions of a list for managing positions. That list was not read, so nothing here says how much this key alone can take. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 3,773 aEthweETH ($6.4M), 299 PAXGy in Aave v4 ($1.1M), 210,444 steakUSDC in Morpho ($0.2M), 158,168 steakEURCV in Morpho ($0.2M). It owes $6.6M to Aave, $5.8M on version 3 and 240.51 PAXG ($0.8M) on version 4, and $0.3M to Morpho. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $6.4M of deposits against $5.8M of debt, so $0.6M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $21.1M and took out $14.2M. Of that, $441k had reached an owner within the week before from 0xff341626 and 0xae0207c7, which had sent no owner ETH before the owner ran the Safe. Other accounts left $288k, the largest tokens supplied for it by 0xead0773b with $250k, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` changed from operator to mixed: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: its Aave v4 debt checked (#6966).
