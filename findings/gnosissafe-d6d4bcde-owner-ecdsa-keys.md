---
id: gnosissafe-d6d4bcde-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-7 Safe"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  name: "GnosisSafe"
  project: maple
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd6d4bcde6c816f17889f1dd3000af0261b03a196#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2183053
  whose: operator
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
  call: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  fn: "getOwners()(address[])"
  is: ["0xa16abf89ab821f5abfa0b6f83cf3544693e3e72c", "0x0f4430f1cec6b976a9358effa95399ee8fc8bd40", "0xf4b33586ee31dc6db89da7fb64b853e99f984b7f", "0xf3869ff0c3c3c6b246c75da983b192a4a6218eac", "0x96481cb0fcd7673254ebccc42dce9b92da10ea04", "0xc5439d8de111ddce4d2f01f32bdd4beda016647a", "0x588c6eb6e68f3cb03243835c1c67864c84df85bd"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa16abf89ab821f5abfa0b6f83cf3544693e3e72c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0f4430f1cec6b976a9358effa95399ee8fc8bd40"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf4b33586ee31dc6db89da7fb64b853e99f984b7f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf3869ff0c3c3c6b246c75da983b192a4a6218eac"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x96481cb0fcd7673254ebccc42dce9b92da10ea04"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xc5439d8de111ddce4d2f01f32bdd4beda016647a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x588c6eb6e68f3cb03243835c1c67864c84df85bd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  fn: "nonce()(uint256)"
  is: 444
  says: "the Safe has run 444 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x643c4e15d7d62ad0abec4a9bd4b001aa3ef52d66"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd6d4bcde6c816f17889f1dd3000af0261b03a196"]
  is: 37290111325728620000000000
  says: "the Safe holds 37,290,111 SYRUP"
  for: [what, evidence-3]
- id: taken
  call: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  data: "0x6a761202000000000000000000000000643c4e15d7d62ad0abec4a9bd4b001aa3ef52d660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000001ed87cfc4ee8d84ae33800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104dd11c380bb277424530354d43d49e7e7a94ffc45908658e4304b4c6553a06fde179279784d395f23bab88da7b6b2066f12d1a47f28ea1fe113630640dec3976a1b2cdf2b576d9d88ec7228c0d40c1de37e799c51cabaa180183d9a9bb2b4c815626f40b4f69ca2aa840cdbbb489c9f7819f9fd624d831ad0eb3a0ea02a125fa3ed1c7cd612f917b6285f2fff881c406554b6657b237e47491a7de247fd399b06387657c90ce033913f69350f8da11496e0510817afbfbd443b0a1ff61d591352cbf21cd09927a6ea010f5896c885f37a1e24ad8a6cf0b8db19c5aebcf4b76e4649d2fd73db145dce08f6cfa944a60b9807698b64f541d72ae65f09eb1d4eb6de3fd9bb1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd6d4bcde6c816f17889f1dd3000af0261b03a196":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the SYRUP to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  data: "0x6a761202000000000000000000000000643c4e15d7d62ad0abec4a9bd4b001aa3ef52d660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000001ed87cfc4ee8d84ae33800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104dd11c380bb277424530354d43d49e7e7a94ffc45908658e4304b4c6553a06fde179279784d395f23bab88da7b6b2066f12d1a47f28ea1fe113630640dec3976a1b2cdf2b576d9d88ec7228c0d40c1de37e799c51cabaa180183d9a9bb2b4c815626f40b4f69ca2aa840cdbbb489c9f7819f9fd624d831ad0eb3a0ea02a125fa3ed1c7cd612f917b6285f2fff881c406554b6657b237e47491a7de247fd399b06387657c90ce033913f69350f8da11496e0510817afbfbd443b0a1ff61d591352cbf21cd09927a6ea010f5896c885f37a1e24ad8a6cf0b8db19c5aebcf4b76e4649d2fd73db145dce08f6cfa944a60b9807698b64f541d72ae65f09eb1d4eb6de3fd9bb1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  data: "0x6a761202000000000000000000000000643c4e15d7d62ad0abec4a9bd4b001aa3ef52d660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000001ed87cfc4ee8d84ae33800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104dd11c380bb277424530354d43d49e7e7a94ffc45908658e4304b4c6553a06fde179279784d395f23bab88da7b6b2066f12d1a47f28ea1fe113630640dec3976a1b2cdf2b576d9d88ec7228c0d40c1de37e799c51cabaa180183d9a9bb2b4c815626f40b4f69ca2aa840cdbbb489c9f7819f9fd624d831ad0eb3a0ea02a125fa3ed1c7cd612f917b6285f2fff881c406554b6657b237e47491a7de247fd399b06387657c90ce033913f69350f8da11496e0510817afbfbd443b0a1ff61d591352cbf21cd09927a6ea010f5896c885f37a1e24ad8a6cf0b8db19c5aebcf4b76e4649d2fd73db145dce08f6cfa944a60b9807698b64f541d72ae65f09eb1d4eb6de3fd9bb1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd6d4bcde6c816f17889f1dd3000af0261b03a196":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a16abf89ab821f5abfa0b6f83cf3544693e3e72c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xd6d4bcde6c816f17889f1dd3000af0261b03a196"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a16abf89ab821f5abfa0b6f83cf3544693e3e72c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd6d4bcde6c816f17889f1dd3000af0261b03a196"]
  is: 1804843249279
  says: "and 1,804,843 USDC"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: named
  ref: "https://github.com/maple-labs/maple-core/blob/4577df4ac7e9ffd6a23fe6550c1d6ef98c5185ea/README.md#L57"
  says: "Maple's own repository names this exact address its Governor (line 57)"
  for: [project, whose, notes]
- id: treasury-1
  logs: "0x643c4e15d7d62ad0abec4a9bd4b001aa3ef52d66"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a9466eabd096449d650d5aeb0dd3da6f52fd0b19", "0x000000000000000000000000d6d4bcde6c816f17889f1dd3000af0261b03a196"]
  from: 21080439
  to: 21080439
  min: 1
  has: "0000000000000000000000000000000000000000008027b97116808baf880000"
  says: "Maple's treasury contract paid in 154,930,098 SYRUP"
  for: [whose, notes]
- id: treasury-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a9466eabd096449d650d5aeb0dd3da6f52fd0b19", "0x000000000000000000000000d6d4bcde6c816f17889f1dd3000af0261b03a196"]
  from: 24219679
  to: 24219679
  min: 1
  has: "0000000000000000000000000000000000000000000000000000023baf936b00"
  says: "and 2,455,372 USDC"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d257-bc8e-7488-9f6a-606c4a491085, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the Safe needs four of seven plain ECDSA owners, ecrecover only checks membership, no module or guard is set, swapOwner lets the owners put a contract signer in place, and the simulation sends the SYRUP and USDC with test keys and is refused with the real owners; the named check confirms Maple's own repository names this address its Governor and Maple's treasury 0xa9466eab is the largest payer."
  claims: "599f747036bc10c25356dc4bc2e62cfab4fe6c2c9029c58cd3a16ba3bf092fb6"
related: []
---

## What happens

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 37,290,111 SYRUP and 1,804,843 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xd6d4bcde6c816f17889f1dd3000af0261b03a196#readProxyContract) needs four of its seven owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [SYRUP](https://etherscan.io/address/0x643c4e15d7d62ad0abec4a9bd4b001aa3ef52d66?a=0xd6d4bcde6c816f17889f1dd3000af0261b03a196) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xd6d4bcde6c816f17889f1dd3000af0261b03a196: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 6 priced tokens = $2,183,053
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: SYRUP $2.4M, USDC $1.8M, USDT $282k, USDG $79k, WETH $17k; $4.6M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out SYRUP ($2.4M).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: Maple's own. Maple's repository names this Safe its governor (named). Maple's treasury contract, 0xa9466eab, is the largest payer: 344 million SYRUP and 18.9 million USDC (treasury-1 and treasury-2 are two of the payments). It sends the same four tokens the Safe holds today. Accounts that no page names paid in USDC before 2023 (who-paid). A project's own treasury or budget counts as the operator's (the census on #6753).

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
