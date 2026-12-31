---
id: safe-0bb80bf8-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x0bb80bf881bea859188a1b271dd9763252352258"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0bb80bf881bea859188a1b271dd9763252352258#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 153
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
  call: "0x0bb80bf881bea859188a1b271dd9763252352258"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x0bb80bf881bea859188a1b271dd9763252352258"
  fn: "getOwners()(address[])"
  is: ["0xa82d1e0c6546f8cc3f8e6c1a94c78b1d5a5132a5", "0xe8d98a384169b44344a3f67b997d726d43762331", "0x9fd66193161ddde019acc7cd4deead9972eab831"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa82d1e0c6546f8cc3f8e6c1a94c78b1d5a5132a5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xe8d98a384169b44344a3f67b997d726d43762331"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9fd66193161ddde019acc7cd4deead9972eab831"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x0bb80bf881bea859188a1b271dd9763252352258"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x0bb80bf881bea859188a1b271dd9763252352258"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x0bb80bf881bea859188a1b271dd9763252352258"
  fn: "nonce()(uint256)"
  is: 13
  says: "the Safe has run 13 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x0bb80bf881bea859188a1b271dd9763252352258"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x0bb80bf881bea859188a1b271dd9763252352258"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0bb80bf881bea859188a1b271dd9763252352258"]
  is: 5051452270787621412349
  says: "the Safe holds 5,051 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x0bb80bf881bea859188a1b271dd9763252352258"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004475bee5229220777f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082737c180ecde560c3ca2ab9caf4236de8466c5fcb8f8a82a80bdd9d8344afe3cb11df962cfe702990b997da8dfa43cb49408956b698a090321bc0f0aa42e719a51b38019df0ab38bc4c14ff2ffad1ff90dd36fa956a060aa99830b8af6c649ab99d25ee2a1093da54a0ce4850be64779bde46d881694b005e1d658c04e90e6adb861c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0bb80bf881bea859188a1b271dd9763252352258":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 1,263 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x0bb80bf881bea859188a1b271dd9763252352258"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004475bee5229220777f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082737c180ecde560c3ca2ab9caf4236de8466c5fcb8f8a82a80bdd9d8344afe3cb11df962cfe702990b997da8dfa43cb49408956b698a090321bc0f0aa42e719a51b38019df0ab38bc4c14ff2ffad1ff90dd36fa956a060aa99830b8af6c649ab99d25ee2a1093da54a0ce4850be64779bde46d881694b005e1d658c04e90e6adb861c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x0bb80bf881bea859188a1b271dd9763252352258"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004475bee5229220777f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082737c180ecde560c3ca2ab9caf4236de8466c5fcb8f8a82a80bdd9d8344afe3cb11df962cfe702990b997da8dfa43cb49408956b698a090321bc0f0aa42e719a51b38019df0ab38bc4c14ff2ffad1ff90dd36fa956a060aa99830b8af6c649ab99d25ee2a1093da54a0ce4850be64779bde46d881694b005e1d658c04e90e6adb861c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0bb80bf881bea859188a1b271dd9763252352258":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x0bb80bf881bea859188a1b271dd9763252352258"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a82d1e0c6546f8cc3f8e6c1a94c78b1d5a5132a5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0bb80bf881bea859188a1b271dd9763252352258"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x0bb80bf881bea859188a1b271dd9763252352258"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a82d1e0c6546f8cc3f8e6c1a94c78b1d5a5132a5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x0bb80bf881bea859188a1b271dd9763252352258"]
  is: [876942622259106, 410772590858490, 287273736459758, 8306, 7960, 1773381239989662648]
  says: "Aave counts $8.8M of this Safe's deposits and $4.1M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e"
  fn: "ownerOf(uint256)(address)"
  args: [281452]
  is: "0x0bb80bf881bea859188a1b271dd9763252352258"
  says: "the Safe owns Uniswap position 281452, its largest"
  for: [what, notes]
- id: taken-2
  call: "0x0bb80bf881bea859188a1b271dd9763252352258"
  data: "0x6a761202000000000000000000000000bd216513d74c8cf14cf4747e6aaa6420ff64ee9e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000006423b872dd0000000000000000000000000bb80bf881bea859188a1b271dd9763252352258000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000000000000000044b6c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e9cbbfd7c9f63f05e988a2a0c5e93172c101a1778c57369a0d4883119b24f2e1045255a47259559027a604ecaedb213302fde29dc83688c0deb98794a6f77aed1bc96b53ab21ebb5d5bdc66739d45d1a9b1d15a7d9a93adb081c08d3ce209c206e3ea12b506faec681b142740f69c07c26354e8b1a316cd3721143079a5689520d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0bb80bf881bea859188a1b271dd9763252352258":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send its Uniswap position 281452 to a stranger"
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

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 5,051 aEthWETH and Uniswap positions worth $3.0M, less the $4.1M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x0bb80bf881bea859188a1b271dd9763252352258#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 1,263 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x0bb80bf881bea859188a1b271dd9763252352258) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x0bb80bf881bea859188a1b271dd9763252352258: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.10 ETH + 2 priced tokens = $153
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 5,051 aEthWETH ($7.7M), Uniswap positions worth $3.0M ($3.0M), 11,206 aEthAAVE ($1.0M). It owes $4.1M to Aave. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $8.8M of deposits against $4.1M of debt, so $4.7M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
