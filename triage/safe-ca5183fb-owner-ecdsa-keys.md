---
id: safe-ca5183fb-owner-ecdsa-keys
format: 2
title: "Three forged keys can empty this 3-of-6 Safe, partly owned by Safes"
status: candidate
severity: MEDIUM
justification: "Three forged keys move all it holds; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xca5183fb9997046fbd9ba8113139bf5a5af122a0"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xca5183fb9997046fbd9ba8113139bf5a5af122a0#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 52923997
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap this Safe's plain keys and each owner Safe's keys for post-quantum signer contracts answering isValidSignature(bytes,bytes)."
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
  call: "0xca5183fb9997046fbd9ba8113139bf5a5af122a0"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xca5183fb9997046fbd9ba8113139bf5a5af122a0"
  fn: "getOwners()(address[])"
  is: ["0x1c234b61132f51b1d0034c588ac3808f1798fd54", "0x097004a54f9ec3e533800018efcfdff4fdeaf9a0", "0xf65475e74c1ed6d004d5240b06e3088724dfda5d", "0xa2a5e7e4217693e5f578e3ef24d3953cc306a856", "0xd3a7a59a1137eadf6391382309a074ae2b27b30a", "0xf1e7f0861916e033d89648106ad1e0e3634532b8"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x1c234b61132f51b1d0034c588ac3808f1798fd54"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x097004a54f9ec3e533800018efcfdff4fdeaf9a0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf65475e74c1ed6d004d5240b06e3088724dfda5d"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-3-need
  call: "0xf65475e74c1ed6d004d5240b06e3088724dfda5d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that owner Safe acts on three approvals"
  for: [what, evidence-2, justification, action, notes]
- id: owner-3-owners
  call: "0xf65475e74c1ed6d004d5240b06e3088724dfda5d"
  fn: "getOwners()(address[])"
  is: ["0x35a02b411ef929578fee6bf4ba329e4e822f4159", "0x1e86ae226b6764e856b4474ec4cdbfe2925795ab", "0x1b820b1d06c56c707b8aec76c0ac4ddc282cc1ec", "0x8da250b89c07b22e516350b0430cf4db22c5ae55", "0xa9b441515bf707a85e28f15e6ffe47797acb2df3"]
  says: "the five owners of that Safe"
  for: [what, evidence-2, action, notes]
- id: owner-3-1
  code: "0x35a02b411ef929578fee6bf4ba329e4e822f4159"
  is: empty
  says: "an owner of that Safe without code: a plain ECDSA key"
  for: [what, evidence-2, action, notes]
- id: owner-3-2
  code: "0x1e86ae226b6764e856b4474ec4cdbfe2925795ab"
  is: empty
  says: "an owner of that Safe without code: a plain ECDSA key"
  for: [what, evidence-2, action, notes]
- id: owner-3-3
  code: "0x1b820b1d06c56c707b8aec76c0ac4ddc282cc1ec"
  is: empty
  says: "an owner of that Safe without code: a plain ECDSA key"
  for: [what, evidence-2, action, notes]
- id: owner-3-4
  code: "0x8da250b89c07b22e516350b0430cf4db22c5ae55"
  is: empty
  says: "an owner of that Safe without code: a plain ECDSA key"
  for: [what, evidence-2, action, notes]
- id: owner-3-5
  code: "0xa9b441515bf707a85e28f15e6ffe47797acb2df3"
  is: empty
  says: "an owner of that Safe without code: a plain ECDSA key"
  for: [what, evidence-2, action, notes]
- id: owner-4
  code: "0xa2a5e7e4217693e5f578e3ef24d3953cc306a856"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xd3a7a59a1137eadf6391382309a074ae2b27b30a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xf1e7f0861916e033d89648106ad1e0e3634532b8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xca5183fb9997046fbd9ba8113139bf5a5af122a0"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xca5183fb9997046fbd9ba8113139bf5a5af122a0"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xca5183fb9997046fbd9ba8113139bf5a5af122a0"
  fn: "nonce()(uint256)"
  is: 108
  says: "the Safe has run 108 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xca5183fb9997046fbd9ba8113139bf5a5af122a0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xca5183fb9997046fbd9ba8113139bf5a5af122a0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xca5183fb9997046fbd9ba8113139bf5a5af122a0"]
  is: 33682881393406
  says: "the Safe holds 33,682,881 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ca5183fb9997046fbd9ba8113139bf5a5af122a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002c46a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000001ea2682e32fe0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3201e22d7ba0552d37c74c83ae6608bcb340acd145c487d429bde657abf5bd90d6b212089026b0b9be9531ccd568068b0f2b1a2a914ba94aed3dcb748626bba941c429c8fe9275ef40c7a8cc73a01ac3f66a23077281894523a8d746427bcf75fa3097659e531f4fae0ad9bfdf8a844476def4a5d80eee8c1b14f5be6bcd02862b61ca309514d4fb83f98d7c7a7970adf5b9d811df2b224aa48583457d758033d8f37139320c77822a16c7521c74001e73e48d83592577feb923dbe7ea283868e2c9f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xca5183fb9997046fbd9ba8113139bf5a5af122a0":
      stateDiff:
        "0xb304a229460c22eeff29d7affcab6823b512e4f8eed8111fbd8722d56014aa7d": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc11d02123206275a4b1fe6294aa6a2bdf9ffe64287ccbcb63ba16e37f19cedc7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x540c2c48cb777e542730323b397c455d1a656303caeda3cafd403e8791f6f9de": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, the owner Safes approve and the USDC goes to a stranger, in one call"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ca5183fb9997046fbd9ba8113139bf5a5af122a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002c46a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000001ea2682e32fe0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3201e22d7ba0552d37c74c83ae6608bcb340acd145c487d429bde657abf5bd90d6b212089026b0b9be9531ccd568068b0f2b1a2a914ba94aed3dcb748626bba941c429c8fe9275ef40c7a8cc73a01ac3f66a23077281894523a8d746427bcf75fa3097659e531f4fae0ad9bfdf8a844476def4a5d80eee8c1b14f5be6bcd02862b61ca309514d4fb83f98d7c7a7970adf5b9d811df2b224aa48583457d758033d8f37139320c77822a16c7521c74001e73e48d83592577feb923dbe7ea283868e2c9f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ca5183fb9997046fbd9ba8113139bf5a5af122a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002c46a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000001ea2682e32fe0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3201e22d7ba0552d37c74c83ae6608bcb340acd145c487d429bde657abf5bd90d6b212089026b0b9be9531ccd568068b0f2b1a2a914ba94aed3dcb748626bba941c429c8fe9275ef40c7a8cc73a01ac3f66a23077281894523a8d746427bcf75fa3097659e531f4fae0ad9bfdf8a844476def4a5d80eee8c1b14f5be6bcd02862b61ca309514d4fb83f98d7c7a7970adf5b9d811df2b224aa48583457d758033d8f37139320c77822a16c7521c74001e73e48d83592577feb923dbe7ea283868e2c9f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xca5183fb9997046fbd9ba8113139bf5a5af122a0":
      stateDiff:
        "0xb304a229460c22eeff29d7affcab6823b512e4f8eed8111fbd8722d56014aa7d": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc11d02123206275a4b1fe6294aa6a2bdf9ffe64287ccbcb63ba16e37f19cedc7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [evidence-3, notes]
- id: swap-run-1
  call: "0xca5183fb9997046fbd9ba8113139bf5a5af122a0"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001c234b61132f51b1d0034c588ac3808f1798fd54000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xca5183fb9997046fbd9ba8113139bf5a5af122a0"
  is: "0x"
  says: "this Safe, on its owners' approval, can put a contract in a key's place"
  for: [justification, action, notes]
- id: swap-stranger-1
  call: "0xca5183fb9997046fbd9ba8113139bf5a5af122a0"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001c234b61132f51b1d0034c588ac3808f1798fd54000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: swap-run-2
  call: "0xf65475e74c1ed6d004d5240b06e3088724dfda5d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000035a02b411ef929578fee6bf4ba329e4e822f4159000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf65475e74c1ed6d004d5240b06e3088724dfda5d"
  is: "0x"
  says: "owner Safe 0xf65475e7, on its owners' approval, can put a contract in a key's place"
  for: [justification, action, notes]
- id: swap-stranger-2
  call: "0xf65475e74c1ed6d004d5240b06e3088724dfda5d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000035a02b411ef929578fee6bf4ba329e4e822f4159000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe obeys three of its six owners. Five are plain keys and one is a Safe run by keys. All sign with ECDSA. A quantum attacker who derives three of them, chosen well, can take all it holds, above all 33,682,881 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each key's signature with ECDSA. An owner Safe approves a transaction on the same kind of signatures.
- [This Safe](https://etherscan.io/address/0xca5183fb9997046fbd9ba8113139bf5a5af122a0#readProxyContract) needs three of its six owners. Of the owner Safes, the cheapest to forge act on  keys.
- In a simulation, three test keys in the owners' places make the owner Safe approve, and all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xca5183fb9997046fbd9ba8113139bf5a5af122a0) goes to a stranger; with one key fewer it fails.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce and has checkNSignatures count 3 valid owner approvals. A key's signature is recovered with ecrecover. An owner that is a Safe can approve the hash with approveHash, in a transaction of its own that its keys sign the same way.

The owner Safes: 0xf65475e7 acts on three of five. The cheapest way in is 3 keys: 0x1c234b61, 0x097004a5, 0xa2a5e7e4.

Rating: the owners can fix it in place, by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xca5183fb9997046fbd9ba8113139bf5a5af122a0: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.53 ETH + 6 priced tokens = $52,923,997
- No module and no guard at the block on this Safe, so no other key set moves the money.
- What it holds, by our price list: USDC worth $33,674,156, sUSDS worth $18,941,812, SKY worth $300,771, USDS worth $6,358, ETH worth $820.
- The simulation writes test keys into the owner lists and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. The owners' accounts paid in $900k and took out nothing. Other accounts left $168.9M, the largest newly minted tokens with $50.1M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
