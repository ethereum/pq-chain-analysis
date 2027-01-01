---
id: gnosissafe-f326e4de-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf326e4de8f66a0bdc0970b79e0924e33c79f1915#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1231311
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
  call: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  fn: "getOwners()(address[])"
  is: ["0xa75739d08dae3c5ce18951776ac3642035bbe0a3", "0xc7aa1b2cf8c7ab9ff354411320c4c4f3f9bf3550", "0xcad56fae244546d0a53e8afe285acd37a49e2760", "0x61dbceef9a7242c801b9d3583bec18f43ed88054", "0x24fcb9ed2bfa9264526bd675aaf392526abe19c1", "0xf8c1c8b85ecb964650f127755a7394f1520183b1"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa75739d08dae3c5ce18951776ac3642035bbe0a3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc7aa1b2cf8c7ab9ff354411320c4c4f3f9bf3550"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xcad56fae244546d0a53e8afe285acd37a49e2760"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x61dbceef9a7242c801b9d3583bec18f43ed88054"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x24fcb9ed2bfa9264526bd675aaf392526abe19c1"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xf8c1c8b85ecb964650f127755a7394f1520183b1"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  fn: "nonce()(uint256)"
  is: 169
  says: "the Safe has run 169 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0xf326e4de8f66a0bdc0970b79e0924e33c79f1915", 0, 50]
  is: [["0x24fcb9ed2bfa9264526bd675aaf392526abe19c1"], 0]
  says: "one account may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0x24fcb9ed2bfa9264526bd675aaf392526abe19c1"
  is: delegation
  says: "0x24fcb9ed has only a delegation; an EIP-7702 delegation, its key still acts"
  for: [what, action, notes]
- id: allow-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xf326e4de8f66a0bdc0970b79e0924e33c79f1915", "0x24fcb9ed2bfa9264526bd675aaf392526abe19c1", "0x0000000000000000000000000000000000000000"]
  is: [5000000000000000000, 0, 10080, 29970286, 13]
  says: "0x24fcb9ed may send 5 ETH a week"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"]
  is: 488457895216429292172
  says: "the Safe holds 488 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001a7ab70bbd0e3e5a8c00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3360af139dd919b3e90cd21a9d945f42960a50baa5365ee347e1a5000393371c153ca2787a1db3ab140d7e1179d72fb6cedf25c95551b97ee8a5d371922bcc2551c3d7f68e1a95f23aa8cd60dd7705a50f153eb82e81de2f9d9e4f7b179de8fc51f0782db4207a49efb87af6e217fc26d270efd66a8e6fde7166da0c5e40b650a931bfc595a6629a72c7996c042aa39b1607ff2d74cf094cef8c88e78db2e5053b46f1a7afeee1611c5624da6c9a954430e0867f622f312e22e2fae5bf2c251b5c46b1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001a7ab70bbd0e3e5a8c00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3360af139dd919b3e90cd21a9d945f42960a50baa5365ee347e1a5000393371c153ca2787a1db3ab140d7e1179d72fb6cedf25c95551b97ee8a5d371922bcc2551c3d7f68e1a95f23aa8cd60dd7705a50f153eb82e81de2f9d9e4f7b179de8fc51f0782db4207a49efb87af6e217fc26d270efd66a8e6fde7166da0c5e40b650a931bfc595a6629a72c7996c042aa39b1607ff2d74cf094cef8c88e78db2e5053b46f1a7afeee1611c5624da6c9a954430e0867f622f312e22e2fae5bf2c251b5c46b1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001a7ab70bbd0e3e5a8c00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3360af139dd919b3e90cd21a9d945f42960a50baa5365ee347e1a5000393371c153ca2787a1db3ab140d7e1179d72fb6cedf25c95551b97ee8a5d371922bcc2551c3d7f68e1a95f23aa8cd60dd7705a50f153eb82e81de2f9d9e4f7b179de8fc51f0782db4207a49efb87af6e217fc26d270efd66a8e6fde7166da0c5e40b650a931bfc595a6629a72c7996c042aa39b1607ff2d74cf094cef8c88e78db2e5053b46f1a7afeee1611c5624da6c9a954430e0867f622f312e22e2fae5bf2c251b5c46b1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a75739d08dae3c5ce18951776ac3642035bbe0a3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a75739d08dae3c5ce18951776ac3642035bbe0a3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf326e4de8f66a0bdc0970b79e0924e33c79f1915"]
  is: 151676222363
  says: "and 151,676 USDC"
  for: [what, notes]
- id: shared-1
  call: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  fn: "getOwners()(address[])"
  is: ["0xa75739d08dae3c5ce18951776ac3642035bbe0a3", "0x24fcb9ed2bfa9264526bd675aaf392526abe19c1", "0xf8c1c8b85ecb964650f127755a7394f1520183b1", "0xcad56fae244546d0a53e8afe285acd37a49e2760", "0x61dbceef9a7242c801b9d3583bec18f43ed88054"]
  says: "Safe 0xa3a5ef80 has 5 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"]
  is: 6254964729925196707
  says: "what 0xa3a5ef80 holds in ETH, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-a3a5ef80-staked-eth-owner-keys]
---

## What happens

This Safe obeys three of its six owners, all ECDSA keys. Whoever derives three of them takes all it holds, above all 488 ETH and 151,676 USDC. An owner can also send 5 ETH a week alone, through its Allowance Module. Three of the same keys also open one more Safe; the two hold about $1 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf326e4de8f66a0bdc0970b79e0924e33c79f1915#readProxyContract) needs three of its six owners; three of them carry an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xf326e4de8f66a0bdc0970b79e0924e33c79f1915) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xf326e4de8f66a0bdc0970b79e0924e33c79f1915: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 488.46 ETH + 46 priced tokens = $1,231,311
- Allowance Module: 0x24fcb9ed (a key) may send 5 ETH a week.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $752k, USDC $152k, WBTC $95k, UNI $58k, USDT $41k, LINK $32k, AAVE $29k; $1.3M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xa3a5ef80 $10k. With this one's $1.3M, $1.3M in all.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
