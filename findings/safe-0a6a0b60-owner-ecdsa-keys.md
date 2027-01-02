---
id: safe-0a6a0b60-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  name: "Safe"
  project: develp
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a6a0b60ffef196113b3530781df6e747ddc565e#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1418295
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
- id: swap-sel
  selector: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  fn: swapOwner(address,address,address)
  says: "the singleton's code holds swapOwner's selector 0xe318b52b"
  for: [action, notes]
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
  call: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  fn: "getOwners()(address[])"
  is: ["0xfdc643dac95d2276e16be4cc96bea10f2f772b74", "0x511e382ff9cbb48922896ce497292ad169923b58", "0xb427dc5ac48dbe8ddd2ae90796c33087a2f057c4", "0x9ea7ea10549a6db3ff7bc797617d51c19230a847", "0x4dd9dacb4b9bf9469aafaae07511795872da8e9b"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xfdc643dac95d2276e16be4cc96bea10f2f772b74"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x511e382ff9cbb48922896ce497292ad169923b58"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb427dc5ac48dbe8ddd2ae90796c33087a2f057c4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x9ea7ea10549a6db3ff7bc797617d51c19230a847"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x4dd9dacb4b9bf9469aafaae07511795872da8e9b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  fn: "nonce()(uint256)"
  is: 253
  says: "the Safe has run 253 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0a6a0b60ffef196113b3530781df6e747ddc565e"]
  is: 925673433201682678643
  says: "the Safe holds 926 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000322e4cab11a2940373000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c6d1b51d4c5ab0460ba864bd57d20162805a8192851a14fb1a6588e00660ac646ebdf8eff843a39e11a822a41060cb569e7bed1df1e348dba27d160a42a4409d1c11fedcbc689d11067c99fc4eeec0ca7bc6bd4ac5b93dfda66e774d594c1da3de6998d185b5c747bc118e00037497bb15f2b0a10b9c61279a9f89a410a939d9671c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0a6a0b60ffef196113b3530781df6e747ddc565e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000322e4cab11a2940373000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c6d1b51d4c5ab0460ba864bd57d20162805a8192851a14fb1a6588e00660ac646ebdf8eff843a39e11a822a41060cb569e7bed1df1e348dba27d160a42a4409d1c11fedcbc689d11067c99fc4eeec0ca7bc6bd4ac5b93dfda66e774d594c1da3de6998d185b5c747bc118e00037497bb15f2b0a10b9c61279a9f89a410a939d9671c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000322e4cab11a2940373000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c6d1b51d4c5ab0460ba864bd57d20162805a8192851a14fb1a6588e00660ac646ebdf8eff843a39e11a822a41060cb569e7bed1df1e348dba27d160a42a4409d1c11fedcbc689d11067c99fc4eeec0ca7bc6bd4ac5b93dfda66e774d594c1da3de6998d185b5c747bc118e00037497bb15f2b0a10b9c61279a9f89a410a939d9671c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0a6a0b60ffef196113b3530781df6e747ddc565e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fdc643dac95d2276e16be4cc96bea10f2f772b74000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x0a6a0b60ffef196113b3530781df6e747ddc565e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fdc643dac95d2276e16be4cc96bea10f2f772b74000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: named
  ref: "https://github.com/lidofinance/scripts/blob/538a6d4d3ea27704e583782d6765d8a827232d27/archive/scripts/vote_2023_10_03.py#L5"
  says: "Lido's vote of 3 October 2023 names this Safe the reward address of node operator Develp GmbH"
  for: [project, whose, notes]
- id: team-registry
  call: "0x55032650b14df07b85bf18a3a3ec8e0af2e028d5"
  fn: "getNodeOperator(uint256,bool)(bool,string,address,uint64,uint64,uint64,uint64)"
  args: [33, true]
  is: [true, "Develp GmbH", "0x0a6a0b60ffef196113b3530781df6e747ddc565e", 11000, 4628, 11400, 10593]
  says: "Lido's registry names operator 33 Develp GmbH with this Safe as its reward address"
  for: [project, notes]
- id: counts
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a79855d33ba874417cf20326ac2d348f148bd163/money-owners/project-pages/README.md#L89-L91"
  says: "parithosh's counts: Lido's registry paid it 842 stETH in 1,068 payments and its treasury 52 stETH in 11"
  for: [whose, notes]
- id: payer-1
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000055032650b14df07b85bf18a3a3ec8e0af2e028d5", "0x0000000000000000000000000a6a0b60ffef196113b3530781df6e747ddc565e"]
  from: 21765969
  to: 21765969
  min: 1
  has: "0000000000000000000000000000000000000000000000003faa61955b85bea4"
  says: "Lido's registry of node operators paid 4.59 stETH to this Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d34d-c7a2-76d2-ba8e-815a02a7d9c9, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 2-of-5 Safe with five plain ECDSA owners, no module or guard, ecrecover checks membership only, two test keys move the stETH while the real owners refuse; Lido's vote and registry name Develp GmbH."
  claims: "d9475812e7866d1a90392d9a40c058b0ca91d403260a2fa9e2c575e10c6febd1"
related: []
---

## What happens

This Safe runs any transaction that two of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 926 stETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x0a6a0b60ffef196113b3530781df6e747ddc565e#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x0a6a0b60ffef196113b3530781df6e747ddc565e) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x0a6a0b60ffef196113b3530781df6e747ddc565e: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.02 ETH + 1 priced token = $1,418,295
- No module and no guard at the block, so no other key set moves the money. The card names no canceller, guardian or pause, so there is nothing of the kind for forged keys to remove.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: stETH $1.4M; $1.4M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Whose money: Lido's vote of October 2023 names this Safe the reward address of node operator Develp GmbH (check named), and Lido's registry at the block names operator 33 "Develp GmbH" with this Safe as its reward address (check team-registry); Develp's own post of 28 September 2023 confirms the address (https://x.com/develpgmbh/status/1707383787959861334). Parithosh's counts to block 26,740,000 (check counts): Lido's registry paid it 842 stETH in 1,068 payments and Lido's treasury 52 stETH in 11, a node operator's reward for its work. So the money is read as the operator's own.
- The simulation writes test keys into the owner list and changes nothing else.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
- 2027-01-01: `whose` is the operator: a node operator's own rewards (#6610).
- 2027-01-01: confirmed; owners, threshold and the run re-read at block 26,740,000, whose read from Lido's vote, the registry's operator entry and parithosh's counts.
