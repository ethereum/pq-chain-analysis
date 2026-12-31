---
id: safe-8d3b0d58-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8d3b0d586b0bc51d94dabc5ac47973444d727413#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 830889
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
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
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  fn: "getOwners()(address[])"
  is: ["0x586aaff712d17c05cdd811736495676dd0fc6beb", "0x7a7316a0d71b083dfec776186b4b1058df98e2ff", "0x09085809fb3e4b58a83a187adfd91a2eff3fa41d"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x586aaff712d17c05cdd811736495676dd0fc6beb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x7a7316a0d71b083dfec776186b4b1058df98e2ff"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x09085809fb3e4b58a83a187adfd91a2eff3fa41d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  fn: "nonce()(uint256)"
  is: 101
  says: "the Safe has run 101 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x615822a3f89959b7291974650a318987a6328032"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0x615822a3f89959b7291974650a318987a6328032"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x09085809fb3e4b58a83a187adfd91a2eff3fa41d"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  code: "0x09085809fb3e4b58a83a187adfd91a2eff3fa41d"
  is: empty
  says: "0x09085809 has no code: a plain key"
  for: [what, action, notes]
- id: delay-wait
  call: "0x615822a3f89959b7291974650a318987a6328032"
  fn: "txCooldown()(uint256)"
  is: 2419200
  says: "a queued transaction waits 2,419,200 seconds, 28 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0x615822a3f89959b7291974650a318987a6328032"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0x615822a3f89959b7291974650a318987a6328032"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0x615822a3f89959b7291974650a318987a6328032"
  fn: "owner()(address)"
  is: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0x615822a3f89959b7291974650a318987a6328032"
  fn: "target()(address)"
  is: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0x615822a3f89959b7291974650a318987a6328032"
  data: "0x468721a700000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x09085809fb3e4b58a83a187adfd91a2eff3fa41d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x09085809 can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0x615822a3f89959b7291974650a318987a6328032"
  data: "0x468721a700000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000615822a3f89959b7291974650a318987a6328032"
  from: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x96f6ef951840721adbf46ac996b59e0235cb985c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8d3b0d586b0bc51d94dabc5ac47973444d727413"]
  is: 982641837754634227883190
  says: "the Safe holds 982,642 USDY"
  for: [what, evidence-3]
- id: taken
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d0151eea5a40d13b1cb6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d60f4049e1f3e27b13dbbccff11cec5ad5468acfce7e51b075e39a2db54b50936f85c9bd8307160fa06112a8fca1dd3011d234c21f643410f112ab9ff9148c521c7ad549b2c4919a017acc5cbd6f3ea879f8e4c51e83bb4b3cb0937d0f50c4b0d360ca982881cf1d819304814e3964b6697ea96fb612d01a3d74e051c1b7baa2a11c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8d3b0d586b0bc51d94dabc5ac47973444d727413":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDY to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d0151eea5a40d13b1cb6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d60f4049e1f3e27b13dbbccff11cec5ad5468acfce7e51b075e39a2db54b50936f85c9bd8307160fa06112a8fca1dd3011d234c21f643410f112ab9ff9148c521c7ad549b2c4919a017acc5cbd6f3ea879f8e4c51e83bb4b3cb0937d0f50c4b0d360ca982881cf1d819304814e3964b6697ea96fb612d01a3d74e051c1b7baa2a11c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  data: "0x6a76120200000000000000000000000096f6ef951840721adbf46ac996b59e0235cb985c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d0151eea5a40d13b1cb6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d60f4049e1f3e27b13dbbccff11cec5ad5468acfce7e51b075e39a2db54b50936f85c9bd8307160fa06112a8fca1dd3011d234c21f643410f112ab9ff9148c521c7ad549b2c4919a017acc5cbd6f3ea879f8e4c51e83bb4b3cb0937d0f50c4b0d360ca982881cf1d819304814e3964b6697ea96fb612d01a3d74e051c1b7baa2a11c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8d3b0d586b0bc51d94dabc5ac47973444d727413":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000586aaff712d17c05cdd811736495676dd0fc6beb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000586aaff712d17c05cdd811736495676dd0fc6beb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0x992651bfeb9a0dcc4457610e284ba66d86489d4d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8d3b0d586b0bc51d94dabc5ac47973444d727413"]
  is: 20315333978046923417733
  says: "the Safe holds 20,315 TLTon"
  for: [what, notes]
- id: taken-2
  call: "0x8d3b0d586b0bc51d94dabc5ac47973444d727413"
  data: "0x6a761202000000000000000000000000992651bfeb9a0dcc4457610e284ba66d86489d4d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000044d4be4e9c7fe322885000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082560709bf5781f284300529682e001c18209209377c5023cf4a86aebfb932a771471df1371a76f4e231be2a3a40367810be23fcc5f0bb5c4ff4b498d9421b18d81b8e6df85b90fb43e71c1fe5bbcf5d3433d5d173c14ee109b4eee4d3af61d334e34b6f898f2248a1cd1f52e40d2277ba8c1da6994ddbfbb19a8863a556706083e11c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8d3b0d586b0bc51d94dabc5ac47973444d727413":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 20,315 TLTon to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x45804880de22913dafe09f4980848ece6ecbaf78"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8d3b0d586b0bc51d94dabc5ac47973444d727413"]
  is: 235585597899471576024
  says: "the Safe holds 236 PAXG"
  for: [what, notes]
- id: holds-note-1
  call: "0xfedc5f4a6c38211c1338aa411018dfaf26612c08"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8d3b0d586b0bc51d94dabc5ac47973444d727413"]
  is: 843412773129740756299
  says: "the Safe holds 843 SPYon"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 20,315 TLTon, 982,642 USDY and 236 PAXG. One owner alone can queue any transaction in its delay module; it runs after 28 days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8d3b0d586b0bc51d94dabc5ac47973444d727413#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDY](https://etherscan.io/address/0x96f6ef951840721adbf46ac996b59e0235cb985c?a=0x8d3b0d586b0bc51d94dabc5ac47973444d727413) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x8d3b0d586b0bc51d94dabc5ac47973444d727413: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 4 priced tokens = $830,889
- Delay module 0x615822a3: one of the owners can queue any transaction alone. It waits 28 days, in which the Safe can skip it.
- The module keeps obeying that key when the owners change, so it has to be disabled too. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 20,315 TLTon ($1.7M), 982,642 USDY ($1.1M), 236 PAXG ($0.8M), 843 SPYon ($0.6M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
