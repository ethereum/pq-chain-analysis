---
id: gnosissafe-4971dd01-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-11 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4971dd016127f390a3ef6b956ff944d0e2e1e462#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1702333
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  fn: "getOwners()(address[])"
  is: ["0xd9e248fa95aab3a582986fba17210d87f514f4f1", "0x5b1647ec737dac60bd6efadc049383654e2fcea3", "0x40e8b0b022c389d6057bf6899ae169767b623c79", "0xea822774cce5977392335b1a15b17988e8b3d974", "0xceadcb884c8edbf5e1d02e696e2e5e019ff21912", "0x1d5bb7aa3092dba9810da1d86d25a406baa757d8", "0x9c5a9ea65810c4edcfc9da730889d4db1ac5d600", "0x2408f8a0475d3823a1f4a4bfd86b2a4b80e6edb6", "0x5210c4dcd7eb899a1274fd6471adec9896ae05aa", "0x658d9b51639db19b410e61d2d26207509b994993", "0x9f7dfab2222a473284205cddf08a677726d786a0"]
  says: "the eleven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd9e248fa95aab3a582986fba17210d87f514f4f1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5b1647ec737dac60bd6efadc049383654e2fcea3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x40e8b0b022c389d6057bf6899ae169767b623c79"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xea822774cce5977392335b1a15b17988e8b3d974"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xceadcb884c8edbf5e1d02e696e2e5e019ff21912"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1d5bb7aa3092dba9810da1d86d25a406baa757d8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x9c5a9ea65810c4edcfc9da730889d4db1ac5d600"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x2408f8a0475d3823a1f4a4bfd86b2a4b80e6edb6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x5210c4dcd7eb899a1274fd6471adec9896ae05aa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x658d9b51639db19b410e61d2d26207509b994993"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x9f7dfab2222a473284205cddf08a677726d786a0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  fn: "nonce()(uint256)"
  is: 1041
  says: "the Safe has run 1,041 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdef1ca1fb7fbcdc777520aa7f396b4e015f497ab"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4971dd016127f390a3ef6b956ff944d0e2e1e462"]
  is: 16299590394547166515106071
  says: "the Safe holds 16,299,590 COW"
  for: [what, evidence-3]
- id: taken
  call: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  data: "0x6a761202000000000000000000000000def1ca1fb7fbcdc777520aa7f396b4e015f497ab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000d7b9290d98d8f989d1117000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b95a4e7f66d8c04e5f863e5a998216dfa687503286d93787634fdc650718c0ff614ab6268c935584aa86e50980f1ebbeafd1a85c15915cdae856300a15afa35e1c927a7b90fdd8c53d48eef51ddb0a6d325a90771e6ecd346de2cff5b021a1cb47226878c178c444ec6cc9daa7edd651ec80d84c1afcc7dced52a16bc72d30c5811c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4971dd016127f390a3ef6b956ff944d0e2e1e462":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the COW to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  data: "0x6a761202000000000000000000000000def1ca1fb7fbcdc777520aa7f396b4e015f497ab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000d7b9290d98d8f989d1117000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b95a4e7f66d8c04e5f863e5a998216dfa687503286d93787634fdc650718c0ff614ab6268c935584aa86e50980f1ebbeafd1a85c15915cdae856300a15afa35e1c927a7b90fdd8c53d48eef51ddb0a6d325a90771e6ecd346de2cff5b021a1cb47226878c178c444ec6cc9daa7edd651ec80d84c1afcc7dced52a16bc72d30c5811c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  data: "0x6a761202000000000000000000000000def1ca1fb7fbcdc777520aa7f396b4e015f497ab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000d7b9290d98d8f989d1117000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b95a4e7f66d8c04e5f863e5a998216dfa687503286d93787634fdc650718c0ff614ab6268c935584aa86e50980f1ebbeafd1a85c15915cdae856300a15afa35e1c927a7b90fdd8c53d48eef51ddb0a6d325a90771e6ecd346de2cff5b021a1cb47226878c178c444ec6cc9daa7edd651ec80d84c1afcc7dced52a16bc72d30c5811c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4971dd016127f390a3ef6b956ff944d0e2e1e462":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d9e248fa95aab3a582986fba17210d87f514f4f1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x4971dd016127f390a3ef6b956ff944d0e2e1e462"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d9e248fa95aab3a582986fba17210d87f514f4f1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4971dd016127f390a3ef6b956ff944d0e2e1e462"]
  is: 631862475538579067996
  says: "and 632 wstETH"
  for: [what, notes]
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

This Safe runs any transaction that two of its eleven owners sign. All eleven owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 16,299,590 COW and 632 wstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x4971dd016127f390a3ef6b956ff944d0e2e1e462#readProxyContract) needs two of its eleven owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [COW](https://etherscan.io/address/0xdef1ca1fb7fbcdc777520aa7f396b4e015f497ab?a=0x4971dd016127f390a3ef6b956ff944d0e2e1e462) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x4971dd016127f390a3ef6b956ff944d0e2e1e462: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 70.09 ETH + 10 priced tokens = $1,702,333
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: COW $1.8M, wstETH $1.2M, WETH $239k, GNO $153k, USDC $128k, ETH $108k, SAFE $34k; $3.7M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out COW ($1.8M), GNO ($153k), SAFE ($34k).
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
