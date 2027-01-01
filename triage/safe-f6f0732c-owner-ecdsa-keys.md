---
id: safe-f6f0732c-owner-ecdsa-keys
format: 2
title: "Five forged owner keys can empty this 5-of-9 Safe"
status: candidate
severity: MEDIUM
justification: "Five forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  name: "Safe"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf6f0732c1e9971497342c295141566e6f1a31e96#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 691412
  whose: operator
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  fn: "getOwners()(address[])"
  is: ["0x397ee87383787812fe0828ead2bcada6ae8fac6f", "0x1aa35ee905b481b0497c597392fc41e2da92d74b", "0x3528a7b761a1eac8bb95c371cc05260e465f2347", "0x59d07dc34b135b17b87840a86bff7302039e7edf", "0x8ecd93982ffbb2f937ada6c6e50d1950974081c0", "0x27a3fc3d99eace1fdca71900a72079f6c3a4b4f8", "0xb2578731f304cf96f1153315b84cf4cd74333d4e", "0x28939ef21690fe8358e93d661d1ce6d7fa9154f3", "0x8d0855047b59a5f11262f095ee724b5a59a89710"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x397ee87383787812fe0828ead2bcada6ae8fac6f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x1aa35ee905b481b0497c597392fc41e2da92d74b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x3528a7b761a1eac8bb95c371cc05260e465f2347"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x59d07dc34b135b17b87840a86bff7302039e7edf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x8ecd93982ffbb2f937ada6c6e50d1950974081c0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x27a3fc3d99eace1fdca71900a72079f6c3a4b4f8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xb2578731f304cf96f1153315b84cf4cd74333d4e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x28939ef21690fe8358e93d661d1ce6d7fa9154f3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x8d0855047b59a5f11262f095ee724b5a59a89710"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  fn: "nonce()(uint256)"
  is: 24
  says: "the Safe has run 24 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbbfc8683c8fe8cf73777fede7ab9574935fea0a4"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf6f0732c1e9971497342c295141566e6f1a31e96"]
  is: 1362835894090579470546
  says: "the Safe holds 1,363 earnETH"
  for: [what, evidence-3]
- id: taken
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  data: "0x6a761202000000000000000000000000bbfc8683c8fe8cf73777fede7ab9574935fea0a40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000049e125b90fb4de68d20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001458070d873ca88c0949fa11f3b14927045b962ba3c6d5006669d0b470d03aa51b349a0c81977740949af2e46c30a01f56fbc19fcffd2aaad0a65958e221e3b1b6b1cbe1898e4de394144793c2c015206879f97c10af931ad9cbe60b4c35dde7a3cee6393d11b031d4265f8ab1643998dbae703587e99c245753a8fa86d7cc21d52a71b508cb0c65c8d50acbd9ef26e0f5aefccab9fa20d899c2dd80d66fb061481c74c7d5b650bd7779ae4010a55c177c03cce6d3c181113dffa76c0435999983e8dc21cb5e70a2673b4550dae06b1e621b78fa552b163a983cc6188b762c2bd80cb0ed036ff2236147d04d9bbdc28fe321c4dcbb307a3fd015a93bb35a486d2627843bb1c5987b14c98e83097c6bb605a3b0551281f18c399f2af80e1d14ddf75e0bfcf7c3acf40f3c6f17f5dd8ad2d94ef7b284fab400a13db4279a86e861cf03056b0261c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf6f0732c1e9971497342c295141566e6f1a31e96":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys set as owners, their signatures send all of the earnETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  data: "0x6a761202000000000000000000000000bbfc8683c8fe8cf73777fede7ab9574935fea0a40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000049e125b90fb4de68d20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001458070d873ca88c0949fa11f3b14927045b962ba3c6d5006669d0b470d03aa51b349a0c81977740949af2e46c30a01f56fbc19fcffd2aaad0a65958e221e3b1b6b1cbe1898e4de394144793c2c015206879f97c10af931ad9cbe60b4c35dde7a3cee6393d11b031d4265f8ab1643998dbae703587e99c245753a8fa86d7cc21d52a71b508cb0c65c8d50acbd9ef26e0f5aefccab9fa20d899c2dd80d66fb061481c74c7d5b650bd7779ae4010a55c177c03cce6d3c181113dffa76c0435999983e8dc21cb5e70a2673b4550dae06b1e621b78fa552b163a983cc6188b762c2bd80cb0ed036ff2236147d04d9bbdc28fe321c4dcbb307a3fd015a93bb35a486d2627843bb1c5987b14c98e83097c6bb605a3b0551281f18c399f2af80e1d14ddf75e0bfcf7c3acf40f3c6f17f5dd8ad2d94ef7b284fab400a13db4279a86e861cf03056b0261c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  data: "0x6a761202000000000000000000000000bbfc8683c8fe8cf73777fede7ab9574935fea0a40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000049e125b90fb4de68d20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001458070d873ca88c0949fa11f3b14927045b962ba3c6d5006669d0b470d03aa51b349a0c81977740949af2e46c30a01f56fbc19fcffd2aaad0a65958e221e3b1b6b1cbe1898e4de394144793c2c015206879f97c10af931ad9cbe60b4c35dde7a3cee6393d11b031d4265f8ab1643998dbae703587e99c245753a8fa86d7cc21d52a71b508cb0c65c8d50acbd9ef26e0f5aefccab9fa20d899c2dd80d66fb061481c74c7d5b650bd7779ae4010a55c177c03cce6d3c181113dffa76c0435999983e8dc21cb5e70a2673b4550dae06b1e621b78fa552b163a983cc6188b762c2bd80cb0ed036ff2236147d04d9bbdc28fe321c4dcbb307a3fd015a93bb35a486d2627843bb1c5987b14c98e83097c6bb605a3b0551281f18c399f2af80e1d14ddf75e0bfcf7c3acf40f3c6f17f5dd8ad2d94ef7b284fab400a13db4279a86e861cf03056b0261c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf6f0732c1e9971497342c295141566e6f1a31e96":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000397ee87383787812fe0828ead2bcada6ae8fac6f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf6f0732c1e9971497342c295141566e6f1a31e96"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000397ee87383787812fe0828ead2bcada6ae8fac6f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3fc0226291193118c1c37c43da4e5b25d6fa5b66/safe-cards/whose/group-n2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: shared-1
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  fn: "getOwners()(address[])"
  is: ["0x397ee87383787812fe0828ead2bcada6ae8fac6f", "0x27a3fc3d99eace1fdca71900a72079f6c3a4b4f8", "0xb2578731f304cf96f1153315b84cf4cd74333d4e", "0x59d07dc34b135b17b87840a86bff7302039e7edf", "0x8ecd93982ffbb2f937ada6c6e50d1950974081c0", "0x28939ef21690fe8358e93d661d1ce6d7fa9154f3", "0x3528a7b761a1eac8bb95c371cc05260e465f2347", "0x1aa35ee905b481b0497c597392fc41e2da92d74b", "0x8d0855047b59a5f11262f095ee724b5a59a89710"]
  says: "Safe 0x87d93d9b has nine of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x87d93d9b2c672bf9c9642d853a8682546a5012b5"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "and needs five signatures"
  for: [what, notes]
- id: named-by
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3fc0226291193118c1c37c43da4e5b25d6fa5b66/money-owners/named-safes.md"
  says: "Lido's documentation names this Safe as a treasury of the DAO's assets"
  for: [project, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that five of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives five of them can take all it holds, above all 1,363 earnETH. Five of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf6f0732c1e9971497342c295141566e6f1a31e96#readProxyContract) needs five of its nine owners, none with code.
- In a simulation, five test keys in the owners' places make the Safe send all its [earnETH](https://etherscan.io/address/0xbbfc8683c8fe8cf73777fede7ab9574935fea0a4?a=0xf6f0732c1e9971497342c295141566e6f1a31e96) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 5 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xf6f0732c1e9971497342c295141566e6f1a31e96: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $691,412
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: stETH $691k. `value.usd` doesn't count earnETH $2.26M, earnUSD $2.10M.
- Shared keys: one forgery of five keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x87d93d9b, $1.5M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x87d93d9b, a wallet contract tied to the owners, paid in $5.9M; where that came from isn't read, so it doesn't count as theirs. Five former owners count as owners. Lido's own documentation names this Safe as the treasury of the DAO's assets for its Liquidity Observation Lab committee (check named-by). So the money is read as Lido's own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
