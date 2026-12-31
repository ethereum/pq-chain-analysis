---
id: safe-6df12efc-owner-ecdsa-keys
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
  address: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1092508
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
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  fn: "getOwners()(address[])"
  is: ["0xad8073a3dcdc2b14493983586499aba7f7a26380", "0xab4c2e687dd66d3b9d81efa4db900bcdd7b77b66", "0xddbdc4a3af9daa4005c039be8329c1f03f01edb9"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xad8073a3dcdc2b14493983586499aba7f7a26380"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xab4c2e687dd66d3b9d81efa4db900bcdd7b77b66"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xddbdc4a3af9daa4005c039be8329c1f03f01edb9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  fn: "nonce()(uint256)"
  is: 485
  says: "the Safe has run 485 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"]
  is: 1599939770083422602781
  says: "the Safe holds 1,600 spwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001720f7711440ae45e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082dbb06d8fb64c43dac199111004bf2a8b8bf3250c73a88eabcc45ffe894e7024d7736ae36c4d72de54036bde90380031bb09cdc2f878a0df0ee0faefc6d453e8b1c74933ea4c2403d4b200db31ed8c1e1ebb04b0941a1d67454a5699d478cb91f15490d7a4689865c0594a08ee00f970475fa5dce50fd147a34ce7f24ee9fc4ce3c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 26.67 of the spwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001720f7711440ae45e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082dbb06d8fb64c43dac199111004bf2a8b8bf3250c73a88eabcc45ffe894e7024d7736ae36c4d72de54036bde90380031bb09cdc2f878a0df0ee0faefc6d453e8b1c74933ea4c2403d4b200db31ed8c1e1ebb04b0941a1d67454a5699d478cb91f15490d7a4689865c0594a08ee00f970475fa5dce50fd147a34ce7f24ee9fc4ce3c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001720f7711440ae45e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082dbb06d8fb64c43dac199111004bf2a8b8bf3250c73a88eabcc45ffe894e7024d7736ae36c4d72de54036bde90380031bb09cdc2f878a0df0ee0faefc6d453e8b1c74933ea4c2403d4b200db31ed8c1e1ebb04b0941a1d67454a5699d478cb91f15490d7a4689865c0594a08ee00f970475fa5dce50fd147a34ce7f24ee9fc4ce3c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad8073a3dcdc2b14493983586499aba7f7a26380000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad8073a3dcdc2b14493983586499aba7f7a26380000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"]
  is: [307419485305334, 276475423631644, 6350502849263, 9300, 9200, 1034088735911926083]
  says: "Spark counts $3.1M of this Safe's deposits and $2.8M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e"
  fn: "ownerOf(uint256)(address)"
  args: [475628]
  is: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  says: "the Safe owns Uniswap position 475628, its largest"
  for: [what, notes]
- id: taken-2
  call: "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72"
  data: "0x6a761202000000000000000000000000bd216513d74c8cf14cf4747e6aaa6420ff64ee9e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000006423b872dd0000000000000000000000006df12efc08304fd9b0b727d0ab7b07c8a5ddac72000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000000000000000741ec000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b597539f7aad93fb8e12be169e0520dc9148b3832fdb7a78dba580e327209ad85b1e3fc873104b47056ba1caf88390d10e8f1aa6c7a595c1c9b1a87363bc05da1c948e568ba01d54b884b43bc8352a3b6f088be1c8744a13526c52b9f7b0a496a1205879e2910d3e959b62d40fe9af4f6e539c01717cd97495d29f5a3dc88a3afc1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send its Uniswap position 475628 to a stranger"
  for: [what, notes]
- id: holds-3-owner4
  call: "0xce01c90de7fd1bcfa39e237fe6d8d9f569e8a6a3"
  fn: "ownerUrns(address,uint256)(address)"
  args: ["0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72", 4]
  is: "0x4ff64f3c4cf0fdb6ea1df0a5789c7f29932d98de"
  says: "this is the Safe's account in Sky's staking contract"
  for: [what, notes]
- id: holds-3-4
  call: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  fn: "urns(bytes32,address)(uint256,uint256)"
  args: ["0x4c534556322d534b592d41000000000000000000000000000000000000000000", "0x4ff64f3c4cf0fdb6ea1df0a5789c7f29932d98de"]
  is: [5817448423919892353854029, 0]
  says: "it holds 5,817,448 SKY"
  for: [what, notes]
- id: holds-3-owner5
  call: "0xce01c90de7fd1bcfa39e237fe6d8d9f569e8a6a3"
  fn: "ownerUrns(address,uint256)(address)"
  args: ["0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72", 5]
  is: "0x2977fa20c54c969aaded111cf6836a2eeb66a886"
  says: "this is the Safe's account in Sky's staking contract"
  for: [what, notes]
- id: holds-3-5
  call: "0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b"
  fn: "urns(bytes32,address)(uint256,uint256)"
  args: ["0x4c534556322d534b592d41000000000000000000000000000000000000000000", "0x2977fa20c54c969aaded111cf6836a2eeb66a886"]
  is: [10233588000000000000000000, 0]
  says: "it holds 10,233,588 SKY"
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

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 1,600 spwstETH, Uniswap positions worth $2.4M and 16,051,036 SKY staked with Sky, less the $2.8M it owes Spark.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 26.67 [spwstETH](https://etherscan.io/address/0x12b54025c112aa61face2cdb7118740875a566e9?a=0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x6df12efc08304fd9b0b727d0ab7b07c8a5ddac72: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.03 ETH + 10 priced tokens = $1,092,508
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,600 spwstETH ($3.1M), Uniswap positions worth $2.4M ($2.4M), 16,051,036 SKY staked with Sky ($0.7M), 6,887 AAVE ($0.6M), 62,213 UNI ($0.3M), 15,963,180 SPK ($0.2M). It owes $2.8M to Spark. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Spark counts $3.1M of deposits against $2.8M of debt, so $0.3M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. Other accounts left $22.0M, the largest 0xd09f1683 with $13.0M, and nothing shows whose that is. No owner, and no account shown to have funded one, is among the payers.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` changed from mixed to open: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
