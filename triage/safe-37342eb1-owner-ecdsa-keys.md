---
id: safe-37342eb1-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37342eb1719ec3d97f7c41c99f9af778093f1277#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 19994819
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  fn: "getOwners()(address[])"
  is: ["0x698b0b2debbe9393d0549b4f0548ae6d34920fc7", "0x5ec1ddcbc613b14e615b1143545faffc73c2ee9c", "0xf3fe88ed47aa7c024c2785dc1b24ed3df8a6011c"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x698b0b2debbe9393d0549b4f0548ae6d34920fc7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5ec1ddcbc613b14e615b1143545faffc73c2ee9c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf3fe88ed47aa7c024c2785dc1b24ed3df8a6011c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  fn: "nonce()(uint256)"
  is: 0
  says: "the Safe has run 0 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x37342eb1719ec3d97f7c41c99f9af778093f1277"]
  is: 20000000000000
  says: "the Safe holds 20,000,000 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000012309ce540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821aec1ddd58626d3d60283feb4d0824928d4f6fc71577fea17fb6e9304e1066fa406f84dba3083d4de91c8e0955ae29f10af5df3b4cb8f7a444dccc4e7c9028aa1cc753fc089925b11e94dbe2d2591c8d9df65ae8e1f35bd89e641aa6606e35713d4a95cd823339efd43e8f4aa3651c1fc8059405115c8d36e0fd2e029fdd37570e1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x37342eb1719ec3d97f7c41c99f9af778093f1277":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000012309ce540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821aec1ddd58626d3d60283feb4d0824928d4f6fc71577fea17fb6e9304e1066fa406f84dba3083d4de91c8e0955ae29f10af5df3b4cb8f7a444dccc4e7c9028aa1cc753fc089925b11e94dbe2d2591c8d9df65ae8e1f35bd89e641aa6606e35713d4a95cd823339efd43e8f4aa3651c1fc8059405115c8d36e0fd2e029fdd37570e1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000012309ce540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821aec1ddd58626d3d60283feb4d0824928d4f6fc71577fea17fb6e9304e1066fa406f84dba3083d4de91c8e0955ae29f10af5df3b4cb8f7a444dccc4e7c9028aa1cc753fc089925b11e94dbe2d2591c8d9df65ae8e1f35bd89e641aa6606e35713d4a95cd823339efd43e8f4aa3651c1fc8059405115c8d36e0fd2e029fdd37570e1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x37342eb1719ec3d97f7c41c99f9af778093f1277":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000698b0b2debbe9393d0549b4f0548ae6d34920fc7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x37342eb1719ec3d97f7c41c99f9af778093f1277"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000698b0b2debbe9393d0549b4f0548ae6d34920fc7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x413b46c74f5b1d7a7f6bb6b2d19401fc1093dae1"
  fn: "getOwners()(address[])"
  is: ["0x698b0b2debbe9393d0549b4f0548ae6d34920fc7", "0x5ec1ddcbc613b14e615b1143545faffc73c2ee9c", "0x51aa7f4efd9a4d4e1086f01eb3bfe74d7f741e68"]
  says: "Safe 0x413b46c7 has 2 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x413b46c74f5b1d7a7f6bb6b2d19401fc1093dae1"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-2
  call: "0xb75102a245c5f7674b3f21f98d59cbc4b83a5b45"
  fn: "getOwners()(address[])"
  is: ["0x698b0b2debbe9393d0549b4f0548ae6d34920fc7", "0x5ec1ddcbc613b14e615b1143545faffc73c2ee9c", "0xf3fe88ed47aa7c024c2785dc1b24ed3df8a6011c"]
  says: "Safe 0xb75102a2 has 3 of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xb75102a245c5f7674b3f21f98d59cbc4b83a5b45"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x413b46c74f5b1d7a7f6bb6b2d19401fc1093dae1"]
  is: 20000000000000
  says: "what 0x413b46c7 holds in USDC, the group's largest holding"
  for: [what, notes]
- id: shared-2-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb75102a245c5f7674b3f21f98d59cbc4b83a5b45"]
  is: 20000000000000
  says: "what 0xb75102a2 holds in USDC, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-413b46c7-owner-ecdsa-keys, safe-b75102a2-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 20,000,000 USDC. Two of the same keys also open two more Safes; the three hold about $60 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x37342eb1719ec3d97f7c41c99f9af778093f1277#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x37342eb1719ec3d97f7c41c99f9af778093f1277) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x37342eb1719ec3d97f7c41c99f9af778093f1277: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $19,994,819
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDC worth $19,994,819.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x413b46c7 $20.0M, 0xb75102a2 $20.0M. With this one's $20.0M, $60.0M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $20.0M, the largest 0xc8fea1e2 with $20.0M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
