---
id: safe-547529ee-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x547529eeb2572a806d3f962381a80c5b15490eeb#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1363491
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  fn: "getOwners()(address[])"
  is: ["0x030d0bfebcd382754a0c5452ca0e4870aae81f0d", "0x9bd0d4ced903fe59951b6bf7b9e7927737b3aafe", "0xf148f190d6f060a7e6e36ca644e2a6f5cf45f82f", "0x4f54925d49acd19153fab68f8e0756640e2ec79e"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x030d0bfebcd382754a0c5452ca0e4870aae81f0d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x9bd0d4ced903fe59951b6bf7b9e7927737b3aafe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf148f190d6f060a7e6e36ca644e2a6f5cf45f82f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x4f54925d49acd19153fab68f8e0756640e2ec79e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  fn: "nonce()(uint256)"
  is: 12
  says: "the Safe has run 12 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x547529eeb2572a806d3f962381a80c5b15490eeb"]
  is: 1103814898909683565201889
  says: "the Safe holds 1,103,815 sUSDS"
  for: [what, evidence-3]
- id: taken
  call: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000e9bdecf23860a96809e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829ed484b899218456441aff21ecc2b8e26f69118a6db69633641dcaa4b181374e747636bd6a16b4fee643afeee1eb3fb17faf899129bf43cdb09cff5b9cd9bf0e1c18bfa1cc7d61f2a096f47ae370c2b9390009625b6a168d870888ab897cf8a1541009934b4d9287c1c11d1a4742d6d558950f3715eec872cf7ba6bee962fadba81b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x547529eeb2572a806d3f962381a80c5b15490eeb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the sUSDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000e9bdecf23860a96809e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829ed484b899218456441aff21ecc2b8e26f69118a6db69633641dcaa4b181374e747636bd6a16b4fee643afeee1eb3fb17faf899129bf43cdb09cff5b9cd9bf0e1c18bfa1cc7d61f2a096f47ae370c2b9390009625b6a168d870888ab897cf8a1541009934b4d9287c1c11d1a4742d6d558950f3715eec872cf7ba6bee962fadba81b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000e9bdecf23860a96809e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829ed484b899218456441aff21ecc2b8e26f69118a6db69633641dcaa4b181374e747636bd6a16b4fee643afeee1eb3fb17faf899129bf43cdb09cff5b9cd9bf0e1c18bfa1cc7d61f2a096f47ae370c2b9390009625b6a168d870888ab897cf8a1541009934b4d9287c1c11d1a4742d6d558950f3715eec872cf7ba6bee962fadba81b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x547529eeb2572a806d3f962381a80c5b15490eeb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000030d0bfebcd382754a0c5452ca0e4870aae81f0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x547529eeb2572a806d3f962381a80c5b15490eeb"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000030d0bfebcd382754a0c5452ca0e4870aae81f0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,103,815 sUSDS.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x547529eeb2572a806d3f962381a80c5b15490eeb#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [sUSDS](https://etherscan.io/address/0xa3931d71877c0e7a3148cb7eb4463524fec27fbd?a=0x547529eeb2572a806d3f962381a80c5b15490eeb) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x547529eeb2572a806d3f962381a80c5b15490eeb: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 2.58 ETH + 3 priced tokens = $1,363,491
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: sUSDS $1.2M, stETH $83k, cbBTC $39k, ETH $4k; $1.4M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
