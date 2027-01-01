---
id: gnosissafe-b671e841-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb671e841a8e6db528358ed385983892552ef422f"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb671e841a8e6db528358ed385983892552ef422f#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4261701
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the allowance module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xb671e841a8e6db528358ed385983892552ef422f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb671e841a8e6db528358ed385983892552ef422f"
  fn: "getOwners()(address[])"
  is: ["0x55a8bf9fb20bb8f2b3b04d01e9a3a9de126f53ae", "0xfa1f1f16c1409572c0e25676e38a2e64586ce53f", "0x8a3e96eb73bf6939ac6090ba43ffdf76170bb877"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x55a8bf9fb20bb8f2b3b04d01e9a3a9de126f53ae"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xfa1f1f16c1409572c0e25676e38a2e64586ce53f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8a3e96eb73bf6939ac6090ba43ffdf76170bb877"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: sel-disable
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: disableModule(address,address)
  says: the Safe's code holds the selector the action calls to disable the Allowance Module
  for: [action, notes]
- id: version
  call: "0xb671e841a8e6db528358ed385983892552ef422f"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xb671e841a8e6db528358ed385983892552ef422f"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb671e841a8e6db528358ed385983892552ef422f"
  fn: "nonce()(uint256)"
  is: 91
  says: "the Safe has run 91 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xb671e841a8e6db528358ed385983892552ef422f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0xb671e841a8e6db528358ed385983892552ef422f", 0, 50]
  is: [["0x8a3e96eb73bf6939ac6090ba43ffdf76170bb877", "0xfa1f1f16c1409572c0e25676e38a2e64586ce53f", "0x55a8bf9fb20bb8f2b3b04d01e9a3a9de126f53ae"], 0]
  says: "three accounts may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0x8a3e96eb73bf6939ac6090ba43ffdf76170bb877"
  is: empty
  says: "0x8a3e96eb has no code: a plain key"
  for: [what, action, notes]
- id: allow-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xb671e841a8e6db528358ed385983892552ef422f", "0x8a3e96eb73bf6939ac6090ba43ffdf76170bb877", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976450, 6]
  says: "0x8a3e96eb may send 10 ETH a day"
  for: [what, action, notes]
- id: allow-1-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xb671e841a8e6db528358ed385983892552ef422f", "0x8a3e96eb73bf6939ac6090ba43ffdf76170bb877", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 1440, 29976396, 1]
  says: "0x8a3e96eb may send 10 stETH a day"
  for: [what, action, notes]
- id: allow-delegate-2
  code: "0xfa1f1f16c1409572c0e25676e38a2e64586ce53f"
  is: empty
  says: "0xfa1f1f16 has no code: a plain key"
  for: [what, action, notes]
- id: allow-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xb671e841a8e6db528358ed385983892552ef422f", "0xfa1f1f16c1409572c0e25676e38a2e64586ce53f", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976433, 2]
  says: "0xfa1f1f16 may send 10 ETH a day"
  for: [what, action, notes]
- id: allow-2-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xb671e841a8e6db528358ed385983892552ef422f", "0xfa1f1f16c1409572c0e25676e38a2e64586ce53f", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 1440, 29976397, 2]
  says: "0xfa1f1f16 may send 10 stETH a day"
  for: [what, action, notes]
- id: allow-delegate-3
  code: "0x55a8bf9fb20bb8f2b3b04d01e9a3a9de126f53ae"
  is: empty
  says: "0x55a8bf9f has no code: a plain key"
  for: [what, action, notes]
- id: allow-3-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xb671e841a8e6db528358ed385983892552ef422f", "0x55a8bf9fb20bb8f2b3b04d01e9a3a9de126f53ae", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976371, 1]
  says: "0x55a8bf9f may send 10 ETH a day"
  for: [what, action, notes]
- id: allow-3-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xb671e841a8e6db528358ed385983892552ef422f", "0x55a8bf9fb20bb8f2b3b04d01e9a3a9de126f53ae", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 1440, 29976397, 1]
  says: "0x55a8bf9f may send 10 stETH a day"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0xb671e841a8e6db528358ed385983892552ef422f"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xb671e841a8e6db528358ed385983892552ef422f"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xb671e841a8e6db528358ed385983892552ef422f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x6f40d4a6237c257fff2db00fa0510deeecd303eb"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb671e841a8e6db528358ed385983892552ef422f"]
  is: 5000000000000000000000000
  says: "the Safe holds 5,000,000 FLUID"
  for: [what, evidence-3]
- id: taken
  call: "0xb671e841a8e6db528358ed385983892552ef422f"
  data: "0x6a7612020000000000000000000000006f40d4a6237c257fff2db00fa0510deeecd303eb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000422ca8b0a00a4250000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823ccbcf05d37ed00d8348faa60e81fcb5735630c13c4467ee4690862d79be88fb3390eba1ca5d26cfbb96df8c707ce6203c3fd5a81a1b6f0064e7f2f45c2606371bedb302cb43c4630bff73eb34a36b942404f6aedee86a1f68576b637d880436691187b4eb8464882f576067cb4788f69ac51086ae104e534153a2ef17c672308e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb671e841a8e6db528358ed385983892552ef422f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the FLUID to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb671e841a8e6db528358ed385983892552ef422f"
  data: "0x6a7612020000000000000000000000006f40d4a6237c257fff2db00fa0510deeecd303eb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000422ca8b0a00a4250000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823ccbcf05d37ed00d8348faa60e81fcb5735630c13c4467ee4690862d79be88fb3390eba1ca5d26cfbb96df8c707ce6203c3fd5a81a1b6f0064e7f2f45c2606371bedb302cb43c4630bff73eb34a36b942404f6aedee86a1f68576b637d880436691187b4eb8464882f576067cb4788f69ac51086ae104e534153a2ef17c672308e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xb671e841a8e6db528358ed385983892552ef422f"
  data: "0x6a7612020000000000000000000000006f40d4a6237c257fff2db00fa0510deeecd303eb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000422ca8b0a00a4250000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823ccbcf05d37ed00d8348faa60e81fcb5735630c13c4467ee4690862d79be88fb3390eba1ca5d26cfbb96df8c707ce6203c3fd5a81a1b6f0064e7f2f45c2606371bedb302cb43c4630bff73eb34a36b942404f6aedee86a1f68576b637d880436691187b4eb8464882f576067cb4788f69ac51086ae104e534153a2ef17c672308e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb671e841a8e6db528358ed385983892552ef422f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb671e841a8e6db528358ed385983892552ef422f"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000055a8bf9fb20bb8f2b3b04d01e9a3a9de126f53ae000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb671e841a8e6db528358ed385983892552ef422f"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb671e841a8e6db528358ed385983892552ef422f"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000055a8bf9fb20bb8f2b3b04d01e9a3a9de126f53ae000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xb671e841a8e6db528358ed385983892552ef422f"]
  is: 2531976113647006557881
  says: "and 2,532 ETH"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4eee9b7cb2d80da668f874b1b9c76323cf2d82eb/safe-cards/whose/group-46d3-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d272-8df2-7066-b94c-c6175342f627, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at block 26,740,000: 2-of-3 Safe, three plain-key owners, no guard, disable selector in code, forged-key transfer and refusal match; whose mixed follows the 1.0/3.6/1.0% reading."
  claims: "c9afffd5334f901d55eaaa5bb1133297c3e8e0cd785ba7cf2ddaeda6e0aa6798"
related: []
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 5,000,000 FLUID and 2,532 ETH. Each owner can also send 10 ETH and 10 stETH a day alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb671e841a8e6db528358ed385983892552ef422f#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [FLUID](https://etherscan.io/address/0x6f40d4a6237c257fff2db00fa0510deeecd303eb?a=0xb671e841a8e6db528358ed385983892552ef422f) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xb671e841a8e6db528358ed385983892552ef422f: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 2,531.98 ETH + 6 priced tokens = $4,261,701
- Allowance Module: 0x8a3e96eb (a key) may send 10 ETH a day; 0x8a3e96eb (a key) may send 10 stETH a day; 0xfa1f1f16 (a key) may send 10 ETH a day; 0xfa1f1f16 (a key) may send 10 stETH a day; 0x55a8bf9f (a key) may send 10 ETH a day; 0x55a8bf9f (a key) may send 10 stETH a day.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: FLUID $5.3M, ETH $3.9M, LDO $173k, WETH $138k, BZZ $131k, stETH $53k, SOCKS $9k; $9.7M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out FLUID ($5.3M), BZZ ($131k).
- The simulation writes test keys into the owner list and changes nothing else.
- Action selectors: disableModule is 0xe009cfde in the singleton (sel-disable); swapOwner is 0xe318b52b in it (swap, swap-run).
- No canceller or pause is claimed: the Allowance Module is an exposure, not a protection; forged owners can disable it at once (module-off, taken) (#7165).
- Pinned reading: group-46d3-6.md at 4eee9b7, with 46d3/strict.py, whotab3.py and held-today/held.py at that commit.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $48.8M and took out $96.5M, 0x8a3e96eb the most. 0x3dba737c paid in $60.4M, and gave an owner most of its ETH before that owner ran the Safe. No owner was ever removed. $6.7M of the $109.2M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0x06601571, so it doesn't count as the owners'. Of what it holds today, 1 to 4% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x06601571 ($122.8M), 0x65c4b6fe ($65.4M), 0x011d1941 ($17.4M); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
