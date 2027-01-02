---
id: safe-6ee72a8a-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6158488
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  fn: "getOwners()(address[])"
  is: ["0xb3de88b808b21c6b5b8c45cbe40d71427a71e1b4", "0xb1db9f1961af475db6f94a548c1216d3cde3c79e", "0xbbd07c3ade95874e44f7a79f07f3f7ad3ec14a6f", "0x0c85e5cf0b0f075830b604cddb27d627f0fc1f59"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb3de88b808b21c6b5b8c45cbe40d71427a71e1b4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb1db9f1961af475db6f94a548c1216d3cde3c79e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xbbd07c3ade95874e44f7a79f07f3f7ad3ec14a6f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x0c85e5cf0b0f075830b604cddb27d627f0fc1f59"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  fn: "nonce()(uint256)"
  is: 32
  says: "the Safe has run 32 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"]
  is: 2420646104488
  says: "the Safe holds 2,420,646 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000023399c04da80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3fae6d2af0513d1e875289102fbf76c4470195c4212bef02d5bfa3f3d183077814720fd361dcf8598a701699a250567897614ea7e6e30b46c23d16919d794c5581c26d37347a92b1c85eb69cd46a2aea94680eed0757cd70fd44242e7731e28edaa2a3e94bf3a06abef36c7baea3026f564ffb1e09bb1860842706682e5bff521e21ccb45f53ba325deb76715e00c3518077a43a73b4e495d2901325f2502d65befa42f7af0f737cbb1edb101dc39451697fc7c7ff1a81e7fe012d22e578db064c6c41b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000023399c04da80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3fae6d2af0513d1e875289102fbf76c4470195c4212bef02d5bfa3f3d183077814720fd361dcf8598a701699a250567897614ea7e6e30b46c23d16919d794c5581c26d37347a92b1c85eb69cd46a2aea94680eed0757cd70fd44242e7731e28edaa2a3e94bf3a06abef36c7baea3026f564ffb1e09bb1860842706682e5bff521e21ccb45f53ba325deb76715e00c3518077a43a73b4e495d2901325f2502d65befa42f7af0f737cbb1edb101dc39451697fc7c7ff1a81e7fe012d22e578db064c6c41b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000023399c04da80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3fae6d2af0513d1e875289102fbf76c4470195c4212bef02d5bfa3f3d183077814720fd361dcf8598a701699a250567897614ea7e6e30b46c23d16919d794c5581c26d37347a92b1c85eb69cd46a2aea94680eed0757cd70fd44242e7731e28edaa2a3e94bf3a06abef36c7baea3026f564ffb1e09bb1860842706682e5bff521e21ccb45f53ba325deb76715e00c3518077a43a73b4e495d2901325f2502d65befa42f7af0f737cbb1edb101dc39451697fc7c7ff1a81e7fe012d22e578db064c6c41b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b3de88b808b21c6b5b8c45cbe40d71427a71e1b4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b3de88b808b21c6b5b8c45cbe40d71427a71e1b4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"]
  is: 748005316660324153515110
  says: "the Safe holds 748,005 senPYUSDmain"
  for: [what, notes]
- id: taken-2
  call: "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000009e657310508bd8155c660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3aea8463583f5acaca05331ad8d714c99a79af07f812e92fdeb0da3d7ef06bc0013c4c4f901a3ee379a7ab997d25b751e3e64505b552674f411e87d3a2cd675231c97417a3cc0ed703c79e338f62289a52020dede787c2a1397b2f4650590eed9aa7a16164ba33c0fa61456b267cdd7cc941aa02d00a22a885f72d6a4078d1a8d891bb1e10a17bf673a9d6222dde328c37e16b8f3c07ab0c0464e1407b1f94f6d58d97573191926fb21016c5e1a24691e1765509a262de3f2fa227c51876c68ac35781c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 748,005 senPYUSDmain to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"]
  is: 1512185843885
  says: "the Safe holds 1,512,186 cUSDCv3"
  for: [what, notes]
- id: holds-note-2
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"]
  is: 1371059901792634447624719
  says: "the Safe holds 1,371,060 DAI"
  for: [notes]
- id: holds-note-3
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c"]
  is: 498003660356627684276288
  says: "the Safe holds 498,004 senRLUSDv2"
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

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,420,646 aEthUSDC, 748,005 senPYUSDmain and 1,512,186 cUSDCv3.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x6ee72a8a7923bd134c9655aed0b08d1a17b35a8c: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 4 priced tokens = $6,158,488, of it $4,448,786 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 2,420,646 aEthUSDC ($2.4M), 748,005 senPYUSDmain ($1.5M), 1,512,186 cUSDCv3 ($1.5M), 1,489,695 RLUSD/USDC-gauge ($1.5M), 1,371,060 DAI ($1.4M), 498,004 senRLUSDv2 ($0.5M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
