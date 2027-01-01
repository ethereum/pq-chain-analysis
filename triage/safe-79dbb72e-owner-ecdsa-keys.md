---
id: safe-79dbb72e-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2478333
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  fn: "getOwners()(address[])"
  is: ["0x9039f3e5b730984f9f8276f2ce3d5f2b7f9bb252", "0x0ac55c144cb94b645b3285d7de4be0186d379ee0", "0x114925844fd4a763c66851df170f82116129331c", "0x260ed7293b28f848ddba2e2d232dea963d043698"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9039f3e5b730984f9f8276f2ce3d5f2b7f9bb252"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0ac55c144cb94b645b3285d7de4be0186d379ee0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x114925844fd4a763c66851df170f82116129331c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x260ed7293b28f848ddba2e2d232dea963d043698"
  is: contract
  says: "this owner is itself a contract wallet"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  fn: "nonce()(uint256)"
  is: 102
  says: "the Safe has run 102 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x485509eb64afe4575278642520d0dcf078b7dac0"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0x485509eb64afe4575278642520d0dcf078b7dac0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x30423efca989f72154b1b22d48b8c378c18c8b00"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  call: "0x30423efca989f72154b1b22d48b8c378c18c8b00"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "0x30423efc is a Safe that acts on one owner approval"
  for: [what, action, notes]
- id: delay-member-is-owners
  call: "0x30423efca989f72154b1b22d48b8c378c18c8b00"
  fn: "getOwners()(address[])"
  is: ["0x958884842f2a003c8f21d1b7fd049f1d045ae4c1"]
  says: "the owner of that Safe"
  for: [what, notes]
- id: delay-wait
  call: "0x485509eb64afe4575278642520d0dcf078b7dac0"
  fn: "txCooldown()(uint256)"
  is: 2419200
  says: "a queued transaction waits 2,419,200 seconds, 28 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0x485509eb64afe4575278642520d0dcf078b7dac0"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0x485509eb64afe4575278642520d0dcf078b7dac0"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0x485509eb64afe4575278642520d0dcf078b7dac0"
  fn: "owner()(address)"
  is: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0x485509eb64afe4575278642520d0dcf078b7dac0"
  fn: "target()(address)"
  is: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0x485509eb64afe4575278642520d0dcf078b7dac0"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x30423efca989f72154b1b22d48b8c378c18c8b00"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x30423efc can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0x485509eb64afe4575278642520d0dcf078b7dac0"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000485509eb64afe4575278642520d0dcf078b7dac0"
  from: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"]
  is: 1209255753698353122022
  says: "the Safe holds 1,209 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000418dcb7513bb988ae600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39f72c2c280c348df0ad98d934e1045f0323dd62f04e371d1656a4560af2c4ef85931e11e57593ed5619a48c4e2f104ebdbda54f92d739efe5a865ec880f6ff8c1cf6f9413bd03cf4da8d0ab06c7ea63115314a9cf7a20e355e09ad0252a4a493a464805f1f39384d0f9f2da5a732db5e0e5feb8cf502bc156267628a39591323d11b42bb9c28a4648b2bddef1e3b7eec9b5d0e7f01ab74d138c7becd79c35a283c5556296ed4948130e351056d80cde6c9108abc40b29095a3afe4763c1609f022b41c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000418dcb7513bb988ae600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39f72c2c280c348df0ad98d934e1045f0323dd62f04e371d1656a4560af2c4ef85931e11e57593ed5619a48c4e2f104ebdbda54f92d739efe5a865ec880f6ff8c1cf6f9413bd03cf4da8d0ab06c7ea63115314a9cf7a20e355e09ad0252a4a493a464805f1f39384d0f9f2da5a732db5e0e5feb8cf502bc156267628a39591323d11b42bb9c28a4648b2bddef1e3b7eec9b5d0e7f01ab74d138c7becd79c35a283c5556296ed4948130e351056d80cde6c9108abc40b29095a3afe4763c1609f022b41c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000418dcb7513bb988ae600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39f72c2c280c348df0ad98d934e1045f0323dd62f04e371d1656a4560af2c4ef85931e11e57593ed5619a48c4e2f104ebdbda54f92d739efe5a865ec880f6ff8c1cf6f9413bd03cf4da8d0ab06c7ea63115314a9cf7a20e355e09ad0252a4a493a464805f1f39384d0f9f2da5a732db5e0e5feb8cf502bc156267628a39591323d11b42bb9c28a4648b2bddef1e3b7eec9b5d0e7f01ab74d138c7becd79c35a283c5556296ed4948130e351056d80cde6c9108abc40b29095a3afe4763c1609f022b41c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009039f3e5b730984f9f8276f2ce3d5f2b7f9bb252000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009039f3e5b730984f9f8276f2ce3d5f2b7f9bb252000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xae78736cd615f374d3085123a210448e74fc6393"
  fn: "balanceOf(address)(uint256)"
  args: ["0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047"]
  is: 346244198129900482592
  says: "and 346 rETH"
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

This Safe obeys three of its four owners; three are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,209 ETH and 346 rETH. Another Safe (1 of 1) can queue any transaction in its delay module; it runs after 28 days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047#readProxyContract) needs three of its four owners; three are keys and one is itself a contract wallet.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- Sourcify for 0x79dbb72e18be3aaed8ea7f7f0a0fe7a132c2a047: verified, name GnosisSafeProxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,740,000: 1,209.26 ETH + 3 priced tokens = $2,478,333
- The owners that are contract wallets are not needed for the attack: the plain keys are enough. Who controls them was not read; they have to change their own keys too, or the owners replace them.
- Delay module 0x485509eb: another Safe (1 of 1) can queue any transaction. It waits 28 days, in which the Safe can skip it.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $1.9M, rETH $617k; $2.5M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
