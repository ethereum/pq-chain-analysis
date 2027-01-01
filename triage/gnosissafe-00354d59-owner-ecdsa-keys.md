---
id: gnosissafe-00354d59-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00354d59e829fb79e2ff7d8a022553728520cb6a#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1374983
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
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  fn: "getOwners()(address[])"
  is: ["0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4", "0x849738999ba1f3d995d28bdb35efa2e47b4c8203", "0xcc401649651a98ad9aede0146b89fa567c98bbb3", "0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8", "0x721ab4894c6c869b35276c2be101e660d052c1f4", "0x915dc866e2e5e64f912a5ac1d40e3be4597f172a", "0x3000be80ad204d327990eb403654acd1eaa8eceb"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x849738999ba1f3d995d28bdb35efa2e47b4c8203"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xcc401649651a98ad9aede0146b89fa567c98bbb3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x721ab4894c6c869b35276c2be101e660d052c1f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x915dc866e2e5e64f912a5ac1d40e3be4597f172a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x3000be80ad204d327990eb403654acd1eaa8eceb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2-need
  call: "0x849738999ba1f3d995d28bdb35efa2e47b4c8203"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  fn: "nonce()(uint256)"
  is: 27
  says: "the Safe has run 27 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x9f0c013016e8656bc256f948cd4b79ab25c7b94d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x00354d59e829fb79e2ff7d8a022553728520cb6a"]
  is: 905736948000000000000000000
  says: "the Safe holds 905,736,948 COOK"
  for: [what, evidence-3]
- id: taken
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  data: "0x6a7612020000000000000000000000009f0c013016e8656bc256f948cd4b79ab25c7b94d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000002ed3542560a9e36135000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30166334772df22400bd9382e530f29293430fda038d4916d4485f245016e3aac6b36baffeeab7c086c16cf6fb955f7a87f159c2e95501c13a97ebe304e1d98121cebdc194dd420490c4d354298d3c784f3b142bf50a83a19478b46009f31789d694780ad4e2a410c3c51a3c34139b435138631adbf653287851520c1b6dc4e60261ba75c907e1730cf1b640e7317541986ae46a1be7fd114c791354e8264048e6b5f156a7e94068e64df88bf60b577bc208c53fdc8bc8893327ee6624e1858ab6ff01c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x00354d59e829fb79e2ff7d8a022553728520cb6a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the COOK to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  data: "0x6a7612020000000000000000000000009f0c013016e8656bc256f948cd4b79ab25c7b94d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000002ed3542560a9e36135000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30166334772df22400bd9382e530f29293430fda038d4916d4485f245016e3aac6b36baffeeab7c086c16cf6fb955f7a87f159c2e95501c13a97ebe304e1d98121cebdc194dd420490c4d354298d3c784f3b142bf50a83a19478b46009f31789d694780ad4e2a410c3c51a3c34139b435138631adbf653287851520c1b6dc4e60261ba75c907e1730cf1b640e7317541986ae46a1be7fd114c791354e8264048e6b5f156a7e94068e64df88bf60b577bc208c53fdc8bc8893327ee6624e1858ab6ff01c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  data: "0x6a7612020000000000000000000000009f0c013016e8656bc256f948cd4b79ab25c7b94d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000002ed3542560a9e36135000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30166334772df22400bd9382e530f29293430fda038d4916d4485f245016e3aac6b36baffeeab7c086c16cf6fb955f7a87f159c2e95501c13a97ebe304e1d98121cebdc194dd420490c4d354298d3c784f3b142bf50a83a19478b46009f31789d694780ad4e2a410c3c51a3c34139b435138631adbf653287851520c1b6dc4e60261ba75c907e1730cf1b640e7317541986ae46a1be7fd114c791354e8264048e6b5f156a7e94068e64df88bf60b577bc208c53fdc8bc8893327ee6624e1858ab6ff01c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x00354d59e829fb79e2ff7d8a022553728520cb6a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b7e13876e18ea164f0cb3bcc25741d1ae18d1ef4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b7e13876e18ea164f0cb3bcc25741d1ae18d1ef4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x00354d59e829fb79e2ff7d8a022553728520cb6a"]
  is: 893143989638258540701
  says: "and 893 ETH"
  for: [what, notes]
- id: shared-1
  call: "0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9"
  fn: "getOwners()(address[])"
  is: ["0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4", "0x721ab4894c6c869b35276c2be101e660d052c1f4", "0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8", "0xf5b16239f88b54894e03e0293d3d7fddeb9f9070", "0xe75d7324d6bc4e70a200c5e268160332f43b2d2b", "0x3000be80ad204d327990eb403654acd1eaa8eceb", "0xc4143711aa5bd6d37f1b0a690120aa5859e32a93", "0x915dc866e2e5e64f912a5ac1d40e3be4597f172a", "0x61af7a48b0eea8481e5a055a35f829d0e8505fe3"]
  says: "Safe 0x1b9cef6b has 5 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-2
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  fn: "getOwners()(address[])"
  is: ["0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4", "0xcc401649651a98ad9aede0146b89fa567c98bbb3", "0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8", "0x721ab4894c6c869b35276c2be101e660d052c1f4", "0x849738999ba1f3d995d28bdb35efa2e47b4c8203", "0x915dc866e2e5e64f912a5ac1d40e3be4597f172a", "0x3000be80ad204d327990eb403654acd1eaa8eceb"]
  says: "Safe 0x18d336d3 has 7 of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9"]
  is: 9291829271750
  says: "what 0x1b9cef6b holds in USDC, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-1b9cef6b-owner-ecdsa-keys, gnosissafe-18d336d3-owner-ecdsa-keys]
---

## What happens

This Safe obeys three of its seven owners. Six owners are ECDSA keys, and one is itself a Safe. Whoever derives three of them can take all it holds, above all 905,736,948 COOK and 893 ETH. Three of the same keys also open two more Safes; the three hold about $16 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x00354d59e829fb79e2ff7d8a022553728520cb6a#readProxyContract) needs three of its seven owners; six are keys and one is itself a Safe.
- In a simulation, three test keys in the owners' places make the Safe send all its [COOK](https://etherscan.io/address/0x9f0c013016e8656bc256f948cd4b79ab25c7b94d?a=0x00354d59e829fb79e2ff7d8a022553728520cb6a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x00354d59e829fb79e2ff7d8a022553728520cb6a: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 893.14 ETH + 1 priced token = $1,374,983
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: COOK $1.5M, ETH $1.4M; $2.9M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out COOK ($1.5M).
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x1b9cef6b $12.0M, 0x18d336d3 $1.5M. With this one's $2.9M, $16.4M in all.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
