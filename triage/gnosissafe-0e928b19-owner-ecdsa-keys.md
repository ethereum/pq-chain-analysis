---
id: gnosissafe-0e928b19-owner-ecdsa-keys
format: 2
title: "Four forged keys can empty this 3-of-6 Safe, its guard included"
status: candidate
severity: MEDIUM
justification: "Three owner keys and the guard operator's move all it holds; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0e928b196f0ba723de312a7798027b014a7f1055#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 18678842
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner for a post-quantum signer contract, and make a post-quantum account the guard's operator."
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
  call: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  fn: "getOwners()(address[])"
  is: ["0xe742d4406b3b15c25833a11b618b544a9eecc120", "0xa94b0f286f114b7c0c5069a43943ca04166aa2ae", "0x2661e03bdc8a1451665e1484e4570f1ca5ae4286", "0x28f5feb85fae2cc19ba94993eb22fb34ea95b5b1", "0x5e857cb18796393babf35edd1ebe110b0b6973b7", "0x4238cbff35f5c83a2b27c58e92580b2c2814f416"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe742d4406b3b15c25833a11b618b544a9eecc120"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa94b0f286f114b7c0c5069a43943ca04166aa2ae"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x2661e03bdc8a1451665e1484e4570f1ca5ae4286"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x28f5feb85fae2cc19ba94993eb22fb34ea95b5b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x5e857cb18796393babf35edd1ebe110b0b6973b7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x4238cbff35f5c83a2b27c58e92580b2c2814f416"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  fn: "nonce()(uint256)"
  is: 18
  says: "the Safe has run 18 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: guard
  storage: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000003f34df04a401e42a7d6b2063d8b11d783f2af3db"
  says: "a transaction guard is set; its source is not published"
  for: [what, action, notes]
- id: operator
  call: "0x3f34df04a401e42a7d6b2063d8b11d783f2af3db"
  fn: "operators(address)(bool)"
  args: ["0x1b5acbc5a03f82612e5212777cc8ddbfd99f39a0"]
  is: true
  says: "the guard names 0x1b5acbc5 an operator"
  for: [what, action, justification, notes]
- id: operator-key
  code: "0x1b5acbc5a03f82612e5212777cc8ddbfd99f39a0"
  is: empty
  says: "that operator has no code: a plain key"
  for: [what, action, justification, notes]
- id: operator-hash
  call: "0x3f34df04a401e42a7d6b2063d8b11d783f2af3db"
  data: "0x1fe36a2f6f9548b59406727e62354e1478c7f024faef285db2e8dfbc9025e49cbf86ba78"
  from: "0x1b5acbc5a03f82612e5212777cc8ddbfd99f39a0"
  is: "0x"
  says: "the operator can post the hash of the owners' next transaction"
  for: [what, justification, notes]
- id: operator-hash-other
  call: "0x3f34df04a401e42a7d6b2063d8b11d783f2af3db"
  data: "0x1fe36a2f6f9548b59406727e62354e1478c7f024faef285db2e8dfbc9025e49cbf86ba78"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: operator-receiver
  call: "0x3f34df04a401e42a7d6b2063d8b11d783f2af3db"
  data: "0xedb88ae9000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1b5acbc5a03f82612e5212777cc8ddbfd99f39a0"
  is: "0x"
  says: "and can list a new receiver"
  for: [what, justification, notes]
- id: operator-receiver-other
  call: "0x3f34df04a401e42a7d6b2063d8b11d783f2af3db"
  data: "0xedb88ae9000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: no-operator
  call: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000f8da50ed8110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36769f21fbde11408e11275c096ca4174d90242b667a80e5633335c48f8c45b977f609025f029ba10f1c946c2452af10fcc9d4045335b6969cd9847c7d276a2571c18e62af39f01e3ff851e704613ba1842b5e013acdf3570bd3e815214d19ba84f0bf93c4d7c0692c294fa53d194bfaf20bc02f768ece705aa2666c2ee27f053251be524d113b330a54412814234137029ab97172b06b06542ee6dc911af4ebe22d91265f3767ca18dd3ac73c764ad2a856eb9e8399b6062f6093067b73f95fc5bae1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x1110d905d49c9e4337c65c417fe5b35d82ce0aaa"
  override:
    "0x0e928b196f0ba723de312a7798027b014a7f1055":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "SafeGuard: receiver not allowed"
  says: "three owner signatures alone are refused by the guard"
  for: [what, evidence-2, evidence-3, justification, notes]
- id: guard-admin
  call: "0x3f34df04a401e42a7d6b2063d8b11d783f2af3db"
  fn: "admin()(address)"
  is: "0x7e38d7ca404300fac9ca067ee8d9362286517e39"
  says: "another Safe is the guard's admin"
  for: [notes]
- id: guard-admin-need
  call: "0x7e38d7ca404300fac9ca067ee8d9362286517e39"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that Safe needs two signatures"
  for: [notes]
- id: guard-admin-names
  call: "0x3f34df04a401e42a7d6b2063d8b11d783f2af3db"
  data: "0x46d852110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7e38d7ca404300fac9ca067ee8d9362286517e39"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "it can propose a new operator"
  for: [notes]
- id: guard-wait
  call: "0x3f34df04a401e42a7d6b2063d8b11d783f2af3db"
  fn: "TIMELOCK_DELAY()(uint256)"
  is: 86400
  says: "a proposal waits 86,400 seconds, one day"
  for: [notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0e928b196f0ba723de312a7798027b014a7f1055"]
  is: 17101034018833
  says: "the Safe holds 17,101,034 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000f8da50ed8110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36769f21fbde11408e11275c096ca4174d90242b667a80e5633335c48f8c45b977f609025f029ba10f1c946c2452af10fcc9d4045335b6969cd9847c7d276a2571c18e62af39f01e3ff851e704613ba1842b5e013acdf3570bd3e815214d19ba84f0bf93c4d7c0692c294fa53d194bfaf20bc02f768ece705aa2666c2ee27f053251be524d113b330a54412814234137029ab97172b06b06542ee6dc911af4ebe22d91265f3767ca18dd3ac73c764ad2a856eb9e8399b6062f6093067b73f95fc5bae1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x1110d905d49c9e4337c65c417fe5b35d82ce0aaa"
  override:
    "0x0e928b196f0ba723de312a7798027b014a7f1055":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x3f34df04a401e42a7d6b2063d8b11d783f2af3db":
      stateDiff:
        "0x6a9609baa168169acaea398c4407efea4be641bb08e21e88806d9836fd9333cc": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x7f6fa3f34639ea1891363ca773619dbd5f652d7ab50411111dde2f57e3ae13ad": "0x6f9548b59406727e62354e1478c7f024faef285db2e8dfbc9025e49cbf86ba78"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send (after the operator's two calls) all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000f8da50ed8110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36769f21fbde11408e11275c096ca4174d90242b667a80e5633335c48f8c45b977f609025f029ba10f1c946c2452af10fcc9d4045335b6969cd9847c7d276a2571c18e62af39f01e3ff851e704613ba1842b5e013acdf3570bd3e815214d19ba84f0bf93c4d7c0692c294fa53d194bfaf20bc02f768ece705aa2666c2ee27f053251be524d113b330a54412814234137029ab97172b06b06542ee6dc911af4ebe22d91265f3767ca18dd3ac73c764ad2a856eb9e8399b6062f6093067b73f95fc5bae1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x1110d905d49c9e4337c65c417fe5b35d82ce0aaa"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000f8da50ed8110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36769f21fbde11408e11275c096ca4174d90242b667a80e5633335c48f8c45b977f609025f029ba10f1c946c2452af10fcc9d4045335b6969cd9847c7d276a2571c18e62af39f01e3ff851e704613ba1842b5e013acdf3570bd3e815214d19ba84f0bf93c4d7c0692c294fa53d194bfaf20bc02f768ece705aa2666c2ee27f053251be524d113b330a54412814234137029ab97172b06b06542ee6dc911af4ebe22d91265f3767ca18dd3ac73c764ad2a856eb9e8399b6062f6093067b73f95fc5bae1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x1110d905d49c9e4337c65c417fe5b35d82ce0aaa"
  override:
    "0x0e928b196f0ba723de312a7798027b014a7f1055":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x3f34df04a401e42a7d6b2063d8b11d783f2af3db":
      stateDiff:
        "0x6a9609baa168169acaea398c4407efea4be641bb08e21e88806d9836fd9333cc": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x7f6fa3f34639ea1891363ca773619dbd5f652d7ab50411111dde2f57e3ae13ad": "0x6f9548b59406727e62354e1478c7f024faef285db2e8dfbc9025e49cbf86ba78"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e742d4406b3b15c25833a11b618b544a9eecc120000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x0e928b196f0ba723de312a7798027b014a7f1055"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e742d4406b3b15c25833a11b618b544a9eecc120000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs what three of its six owners sign, once an operator of its guard has posted that transaction and listed the receiver. A quantum attacker who derives three owner keys and the operator's can take all it holds, above all 17,101,034 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x0e928b196f0ba723de312a7798027b014a7f1055#readProxyContract) needs three of its six owners; its [guard](https://etherscan.io/address/0x3f34df04a401e42a7d6b2063d8b11d783f2af3db#code) also refuses what no operator has posted. All seven are plain keys.
- In a simulation, after the operator's two calls, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x0e928b196f0ba723de312a7798027b014a7f1055) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x0e928b196f0ba723de312a7798027b014a7f1055: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 1,032.04 ETH + 4 priced tokens = $18,678,842
- No module is enabled. The guard 0x3f34df04 has no published source. It was read from its code and tried with calls: it refuses a sender that is no owner, delegatecalls, a receiver that is not listed, and any transaction whose hash no operator posted. Its operators post the hash and list receivers at once, with no wait. Its admin, the 2-of-3 Safe 0x7e38d7ca, can name an operator after one day; that way needs one forged key more.
- What it holds, by our price list: USDC worth $17,096,604, ETH worth $1,582,238.
- The simulation writes test keys into the owner list, and into the guard what the operator's two calls write. One of the test keys sends the transaction. Nothing else changes.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $116.6M, the largest 0x93228d32 with $70.6M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
