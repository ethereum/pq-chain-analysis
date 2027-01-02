---
id: safe-32890370-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x328903705461d8da0a9018d6945af155a58e5737"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x328903705461d8da0a9018d6945af155a58e5737#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 13300322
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
  says: owner changes need a Safe transaction, so four owners approve them
  for: [action, justification]
- id: threshold
  call: "0x328903705461d8da0a9018d6945af155a58e5737"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x328903705461d8da0a9018d6945af155a58e5737"
  fn: "getOwners()(address[])"
  is: ["0xa36893d4efb2139299842b1abd32d7f20e175757", "0x87a75ae4315db9fd04c45975250e9cf72c08a562", "0x9e9c84b0a8c2d8ea1be3f7b4464e57901c02849c", "0xd58ae926bec657bd0ff0368aa6b8589e6114b07e", "0xcd0a7b0e54cedc5586dbb5d426a65a1d23940296", "0x35cccd8c7c4734b39f3e234b3eb8296cfeee9138", "0xfec298d664d5cce7cf686e9f650e3d374605c3b8"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa36893d4efb2139299842b1abd32d7f20e175757"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x87a75ae4315db9fd04c45975250e9cf72c08a562"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9e9c84b0a8c2d8ea1be3f7b4464e57901c02849c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xd58ae926bec657bd0ff0368aa6b8589e6114b07e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xcd0a7b0e54cedc5586dbb5d426a65a1d23940296"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x35cccd8c7c4734b39f3e234b3eb8296cfeee9138"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xfec298d664d5cce7cf686e9f650e3d374605c3b8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x328903705461d8da0a9018d6945af155a58e5737"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x328903705461d8da0a9018d6945af155a58e5737"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x328903705461d8da0a9018d6945af155a58e5737"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x328903705461d8da0a9018d6945af155a58e5737"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x328903705461d8da0a9018d6945af155a58e5737"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x328903705461d8da0a9018d6945af155a58e5737"]
  is: 10346299309359
  says: "the Safe holds 10,346,299 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x328903705461d8da0a9018d6945af155a58e5737"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000968ef7ebd2f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010418fbbd63c0041043041d6ba13f7532262fda894effd510d4c0b7478df0f9856a63abdb395ac367d78e9f9c14b23e8e6ce27b2840f5c4bb3f6635614f29bc38401bf1bc107e0e76e6cece859e889aa725eecbb7777be8f57ebbeee87af40f8ed10e254b312e33782491344fab7cadec6012f88cd40fc30092cb871849a17e346e371bc4739776e01cffea9fe3cec85b415c33650ee62b524f7ea751546184061a574d2cad49f4f39a027a0cce85629aeabb446a4063df7b9b065cfc24ce4e4d34d6541c465cb15024eaf990168b62481c6925f05e07359aeb270f898fc4cd711c8fdda703441d4fe05591ec318e3cecc04a418c610a64b3b56054530c74c05cfd4e98dd1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x328903705461d8da0a9018d6945af155a58e5737":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x328903705461d8da0a9018d6945af155a58e5737"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000968ef7ebd2f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010418fbbd63c0041043041d6ba13f7532262fda894effd510d4c0b7478df0f9856a63abdb395ac367d78e9f9c14b23e8e6ce27b2840f5c4bb3f6635614f29bc38401bf1bc107e0e76e6cece859e889aa725eecbb7777be8f57ebbeee87af40f8ed10e254b312e33782491344fab7cadec6012f88cd40fc30092cb871849a17e346e371bc4739776e01cffea9fe3cec85b415c33650ee62b524f7ea751546184061a574d2cad49f4f39a027a0cce85629aeabb446a4063df7b9b065cfc24ce4e4d34d6541c465cb15024eaf990168b62481c6925f05e07359aeb270f898fc4cd711c8fdda703441d4fe05591ec318e3cecc04a418c610a64b3b56054530c74c05cfd4e98dd1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x328903705461d8da0a9018d6945af155a58e5737"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000968ef7ebd2f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010418fbbd63c0041043041d6ba13f7532262fda894effd510d4c0b7478df0f9856a63abdb395ac367d78e9f9c14b23e8e6ce27b2840f5c4bb3f6635614f29bc38401bf1bc107e0e76e6cece859e889aa725eecbb7777be8f57ebbeee87af40f8ed10e254b312e33782491344fab7cadec6012f88cd40fc30092cb871849a17e346e371bc4739776e01cffea9fe3cec85b415c33650ee62b524f7ea751546184061a574d2cad49f4f39a027a0cce85629aeabb446a4063df7b9b065cfc24ce4e4d34d6541c465cb15024eaf990168b62481c6925f05e07359aeb270f898fc4cd711c8fdda703441d4fe05591ec318e3cecc04a418c610a64b3b56054530c74c05cfd4e98dd1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x328903705461d8da0a9018d6945af155a58e5737":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x328903705461d8da0a9018d6945af155a58e5737"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a36893d4efb2139299842b1abd32d7f20e175757000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x328903705461d8da0a9018d6945af155a58e5737"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x328903705461d8da0a9018d6945af155a58e5737"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a36893d4efb2139299842b1abd32d7f20e175757000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x28b3a8fb53b741a8fd78c0fb9a6b2393d896a43d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x328903705461d8da0a9018d6945af155a58e5737"]
  is: 2827711906403
  says: "the Safe holds 2,827,712 spUSDC"
  for: [what, notes]
- id: taken-2
  call: "0x328903705461d8da0a9018d6945af155a58e5737"
  data: "0x6a76120200000000000000000000000028b3a8fb53b741a8fd78c0fb9a6b2393d896a43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000000000029260c38263000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104a71e816aec06293bbac8d739ee6bd4ed647dcb745b92ae23c48841d30e4d701237cade83440756fa03f9af5560a487dbe5a968367836601d1e9c04d9a57df8091b7a99e8f37f2564899ee6f1e21f26f37b329d6aba74813b243949392eefbdb40f65283afd4e8cbb063985dd47d961ba8ef84c3686419406ea3d952d2e2740fbc11b03babf810844ccb0f73b6f98b4496ff663d555f6b52d858ebe9f9e4bb531dde01db0c01152f1ddd1ba5b055c693398bbf320c1015974be876ef379d0f3e1708f1c970860168edf9d602c5f96eac494b6663b36b0c34b2e6c6946433c021e1967813171af4ab5ef6fa5c6829285c57385400c50f61514f0b438dc1392c58678426c1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x328903705461d8da0a9018d6945af155a58e5737":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 2,827,712 spUSDC to a stranger"
  for: [what, notes]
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

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 10,346,299 aEthUSDC and 2,827,712 spUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x328903705461d8da0a9018d6945af155a58e5737#readProxyContract) needs four of its seven owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x328903705461d8da0a9018d6945af155a58e5737) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x328903705461d8da0a9018d6945af155a58e5737: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $13,300,322, of it $13,300,320 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 10,346,299 aEthUSDC ($10.3M), 2,827,712 spUSDC ($3.0M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. No owner paid in. Others left $13.0M: 0x2d16df2b $10.1M and 0x4c2c0f0b $2.9M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: who paid in read; `whose` stays open (#6881).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
