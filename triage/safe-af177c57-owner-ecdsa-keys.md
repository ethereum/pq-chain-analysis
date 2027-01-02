---
id: safe-af177c57-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3347520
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
  call: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  fn: "getOwners()(address[])"
  is: ["0x8d3114d61d358d96b7b787a3fbe954943b08859d", "0xbbd0ff83b10da5afb164f69248d404f4f859511a", "0x69987bf5fd87df0ed3c5cfcdf909b8e251de46df", "0x468eaa383c625a4fe37be1f774cb39e86c71b544"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8d3114d61d358d96b7b787a3fbe954943b08859d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xbbd0ff83b10da5afb164f69248d404f4f859511a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x69987bf5fd87df0ed3c5cfcdf909b8e251de46df"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x468eaa383c625a4fe37be1f774cb39e86c71b544"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  fn: "nonce()(uint256)"
  is: 540
  says: "the Safe has run 540 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbeef088055857739c12cd3765f20b7679def0f51"
  fn: "balanceOf(address)(uint256)"
  args: ["0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"]
  is: 3127955240746335871337275
  says: "the Safe holds 3,127,955 steakUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  data: "0x6a761202000000000000000000000000beef088055857739c12cd3765f20b7679def0f510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002965ecb1a79a81d02833b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000825b8a1127ebc160108682de21dbd83b6cc994c4b8b2e8493685ef9aaee6e72e7609f6f7a675cf9a0da18e97347630cb1b663102fecef351b3df45df9cbcf22f171c5a555ac093041ad5452ff4220bd143133e1bc2680fc0744d95cda7ee8c90c10e645b5387174fb79a2a2ebeefa92f1928b66a77be07e4a94eab93b00677ebdf0b1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the steakUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  data: "0x6a761202000000000000000000000000beef088055857739c12cd3765f20b7679def0f510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002965ecb1a79a81d02833b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000825b8a1127ebc160108682de21dbd83b6cc994c4b8b2e8493685ef9aaee6e72e7609f6f7a675cf9a0da18e97347630cb1b663102fecef351b3df45df9cbcf22f171c5a555ac093041ad5452ff4220bd143133e1bc2680fc0744d95cda7ee8c90c10e645b5387174fb79a2a2ebeefa92f1928b66a77be07e4a94eab93b00677ebdf0b1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  data: "0x6a761202000000000000000000000000beef088055857739c12cd3765f20b7679def0f510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002965ecb1a79a81d02833b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000825b8a1127ebc160108682de21dbd83b6cc994c4b8b2e8493685ef9aaee6e72e7609f6f7a675cf9a0da18e97347630cb1b663102fecef351b3df45df9cbcf22f171c5a555ac093041ad5452ff4220bd143133e1bc2680fc0744d95cda7ee8c90c10e645b5387174fb79a2a2ebeefa92f1928b66a77be07e4a94eab93b00677ebdf0b1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008d3114d61d358d96b7b787a3fbe954943b08859d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008d3114d61d358d96b7b787a3fbe954943b08859d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 3,127,955 steakUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [steakUSDC](https://etherscan.io/address/0xbeef088055857739c12cd3765f20b7679def0f51?a=0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xaf177c57e369bbd30f47745dbaaf1d225f4b74d0: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $3,347,520, of it $3,265,470 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
