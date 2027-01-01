---
id: gnosissafe-163407fd-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x163407fda1a93941358c1bfda39a868599553b6d"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x163407fda1a93941358c1bfda39a868599553b6d#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1906532
  whose:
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
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  fn: "getOwners()(address[])"
  is: ["0x9d7694627fff8bc7dacc43f57a62c5a2485511ef", "0x5be3e96cdc3a97628bd7308d3588b9a474f4a54d", "0xa75e53ffb0534ec853bbc83109a5a397893f0324", "0x691c2ef68e25e620fa6cade2728f6ae34f37aad2", "0x6709e50b984026699bae5e2f936e1990c4969ff5"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9d7694627fff8bc7dacc43f57a62c5a2485511ef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5be3e96cdc3a97628bd7308d3588b9a474f4a54d"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa75e53ffb0534ec853bbc83109a5a397893f0324"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x691c2ef68e25e620fa6cade2728f6ae34f37aad2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x6709e50b984026699bae5e2f936e1990c4969ff5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x163407fda1a93941358c1bfda39a868599553b6d"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  fn: "nonce()(uint256)"
  is: 448
  says: "the Safe has run 448 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x163407fda1a93941358c1bfda39a868599553b6d", 0, 50]
  is: [["0x4173b0e71ea1f23be5d40207032e19e474582378", "0x28bb9385a588ef4747264d19b9a9f1603591680c", "0x24a23af4c7a1449a1669d7f1bfdb116480b8e691", "0x6709e50b984026699bae5e2f936e1990c4969ff5"], 0]
  says: "four accounts may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0x4173b0e71ea1f23be5d40207032e19e474582378"
  is: empty
  says: "0x4173b0e7 has no code: a plain key"
  for: [what, action, notes]
- id: allow-1-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x163407fda1a93941358c1bfda39a868599553b6d", "0x4173b0e71ea1f23be5d40207032e19e474582378", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [10000000, 0, 0, 28972367, 1]
  says: "0x4173b0e7 may send 10 USDC in all, without a reset; 0 of it is spent"
  for: [what, action, notes]
- id: allow-1-gel
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x163407fda1a93941358c1bfda39a868599553b6d", "0x4173b0e71ea1f23be5d40207032e19e474582378", "0x15b7c0c907e4c6b9adaaaabc300c08991d6cea05"]
  is: [100000000000000000000, 0, 0, 28972367, 1]
  says: "0x4173b0e7 may send 100 GEL in all, without a reset; 0 of it is spent"
  for: [what, action, notes]
- id: allow-delegate-2
  code: "0x28bb9385a588ef4747264d19b9a9f1603591680c"
  is: delegation
  says: "0x28bb9385 has only a delegation; an EIP-7702 delegation, its key still acts"
  for: [what, action, notes]
- id: allow-2-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x163407fda1a93941358c1bfda39a868599553b6d", "0x28bb9385a588ef4747264d19b9a9f1603591680c", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [10000000, 0, 10080, 29970108, 11]
  says: "0x28bb9385 may send 10 USDC a week"
  for: [what, action, notes]
- id: allow-2-gel
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x163407fda1a93941358c1bfda39a868599553b6d", "0x28bb9385a588ef4747264d19b9a9f1603591680c", "0x15b7c0c907e4c6b9adaaaabc300c08991d6cea05"]
  is: [100000000000000000000, 0, 10080, 29970109, 1]
  says: "0x28bb9385 may send 100 GEL a week"
  for: [what, action, notes]
- id: allow-delegate-3
  code: "0x24a23af4c7a1449a1669d7f1bfdb116480b8e691"
  is: delegation
  says: "0x24a23af4 has only a delegation; an EIP-7702 delegation, its key still acts"
  for: [what, action, notes]
- id: allow-delegate-4
  code: "0x6709e50b984026699bae5e2f936e1990c4969ff5"
  is: empty
  says: "0x6709e50b has no code: a plain key"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x163407fda1a93941358c1bfda39a868599553b6d"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x163407fda1a93941358c1bfda39a868599553b6d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x163407fda1a93941358c1bfda39a868599553b6d"]
  is: 1906998579789
  says: "the Safe holds 1,906,999 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001bc01f9124d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c48518775ae06761989e7d4ccc3c890f0f2f1c4f74a96bc75f3140ce13c6ddde240e931a2af734a75ab893b1a68f0eafa0ff5e8760535b6c5ba5db3eeb6ffec31c65187861791502d45194f5406728af5253e321f4d77d7d1f756a9f2f7a49fed14af798951d37c693b8a55ef76ec87cbd01e29386ad59cd69347a9ee6d981be421bb0ca24e5266f8a894101a540eb1cd1a894ed446b4cde3431dc82f9c82d678d7f4e4b0690ebabbd31f0209d57fe241e09c5452827540eeb5c40f0c8b1b0bc8f621b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x163407fda1a93941358c1bfda39a868599553b6d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001bc01f9124d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c48518775ae06761989e7d4ccc3c890f0f2f1c4f74a96bc75f3140ce13c6ddde240e931a2af734a75ab893b1a68f0eafa0ff5e8760535b6c5ba5db3eeb6ffec31c65187861791502d45194f5406728af5253e321f4d77d7d1f756a9f2f7a49fed14af798951d37c693b8a55ef76ec87cbd01e29386ad59cd69347a9ee6d981be421bb0ca24e5266f8a894101a540eb1cd1a894ed446b4cde3431dc82f9c82d678d7f4e4b0690ebabbd31f0209d57fe241e09c5452827540eeb5c40f0c8b1b0bc8f621b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001bc01f9124d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c48518775ae06761989e7d4ccc3c890f0f2f1c4f74a96bc75f3140ce13c6ddde240e931a2af734a75ab893b1a68f0eafa0ff5e8760535b6c5ba5db3eeb6ffec31c65187861791502d45194f5406728af5253e321f4d77d7d1f756a9f2f7a49fed14af798951d37c693b8a55ef76ec87cbd01e29386ad59cd69347a9ee6d981be421bb0ca24e5266f8a894101a540eb1cd1a894ed446b4cde3431dc82f9c82d678d7f4e4b0690ebabbd31f0209d57fe241e09c5452827540eeb5c40f0c8b1b0bc8f621b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x163407fda1a93941358c1bfda39a868599553b6d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009d7694627fff8bc7dacc43f57a62c5a2485511ef000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x163407fda1a93941358c1bfda39a868599553b6d"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009d7694627fff8bc7dacc43f57a62c5a2485511ef000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys three of its five owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,906,999 USDC. Two more keys can also each send set sums alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x163407fda1a93941358c1bfda39a868599553b6d#readProxyContract) needs three of its five owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x163407fda1a93941358c1bfda39a868599553b6d) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x163407fda1a93941358c1bfda39a868599553b6d: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.02 ETH + 3 priced tokens = $1,906,532
- Allowance Module: 0x4173b0e7 (a key) may send 10 USDC in all, without a reset; 0x4173b0e7 (a key) may send 100 GEL in all, without a reset; 0x28bb9385 (a key) may send 10 USDC a week; 0x28bb9385 (a key) may send 100 GEL a week.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.9M; $1.9M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
