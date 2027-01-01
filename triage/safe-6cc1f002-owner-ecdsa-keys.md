---
id: safe-6cc1f002-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6cc1f002c56c0fe9506e13648792ff9e5783af90#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4564866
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
  call: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  fn: "getOwners()(address[])"
  is: ["0x881396e494eb1bde70e5e1c5109242c0b1623c6d", "0x6f96e116f190d0dc3d1eb62f7f47645458cc530f", "0xe83507ea5a076a3906ff0e4caa6e6e9f2826cf50", "0x645e14c588e9ed9898eb8ab9612cdf2bc929f166", "0x4e6c2994a93b496ebe7fb1c99dfa1cf2c8c3ee80"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x881396e494eb1bde70e5e1c5109242c0b1623c6d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x6f96e116f190d0dc3d1eb62f7f47645458cc530f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe83507ea5a076a3906ff0e4caa6e6e9f2826cf50"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x645e14c588e9ed9898eb8ab9612cdf2bc929f166"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x4e6c2994a93b496ebe7fb1c99dfa1cf2c8c3ee80"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  fn: "nonce()(uint256)"
  is: 63
  says: "the Safe has run 63 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6cc1f002c56c0fe9506e13648792ff9e5783af90"]
  is: 4963527495
  says: "the Safe holds 49.64 WBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000127d96b470000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3398ba4d1beebd3506fbed675594c45fea1104b6d54ca4e7d42c1033af0be95783879b8468229769428e4ee5da2141a12f7453c834d68da074e2381245dc393f01c970d08a7b30703751c65908d0309f6ed1df83752deb67ecdd954fe7cf1f70f8a524057855e9743e46d07f32f369d7972628d790adc1ede61fccd77119e12f2641c3dcf8f9dfb8d0a14bdc93ee82d49ad6a7c4dbaeb928e5c6fa28e7555d424df7013a6e5768034699504c50b4a18ee43fd850f131f2e1e5f75a422b4bc51f800601c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6cc1f002c56c0fe9506e13648792ff9e5783af90":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the WBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000127d96b470000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3398ba4d1beebd3506fbed675594c45fea1104b6d54ca4e7d42c1033af0be95783879b8468229769428e4ee5da2141a12f7453c834d68da074e2381245dc393f01c970d08a7b30703751c65908d0309f6ed1df83752deb67ecdd954fe7cf1f70f8a524057855e9743e46d07f32f369d7972628d790adc1ede61fccd77119e12f2641c3dcf8f9dfb8d0a14bdc93ee82d49ad6a7c4dbaeb928e5c6fa28e7555d424df7013a6e5768034699504c50b4a18ee43fd850f131f2e1e5f75a422b4bc51f800601c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000127d96b470000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3398ba4d1beebd3506fbed675594c45fea1104b6d54ca4e7d42c1033af0be95783879b8468229769428e4ee5da2141a12f7453c834d68da074e2381245dc393f01c970d08a7b30703751c65908d0309f6ed1df83752deb67ecdd954fe7cf1f70f8a524057855e9743e46d07f32f369d7972628d790adc1ede61fccd77119e12f2641c3dcf8f9dfb8d0a14bdc93ee82d49ad6a7c4dbaeb928e5c6fa28e7555d424df7013a6e5768034699504c50b4a18ee43fd850f131f2e1e5f75a422b4bc51f800601c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6cc1f002c56c0fe9506e13648792ff9e5783af90":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000881396e494eb1bde70e5e1c5109242c0b1623c6d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6cc1f002c56c0fe9506e13648792ff9e5783af90"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000881396e494eb1bde70e5e1c5109242c0b1623c6d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6cc1f002c56c0fe9506e13648792ff9e5783af90"]
  is: 946664787398477198892
  says: "and 947 stETH"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4084df16e294b7cd96ec68dd60a979610843375a/safe-cards/whose/group-46d3-3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 49.64 WBTC and 947 stETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6cc1f002c56c0fe9506e13648792ff9e5783af90#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [WBTC](https://etherscan.io/address/0x2260fac5e5542a773aa44fbcfedf7c193bc2c599?a=0x6cc1f002c56c0fe9506e13648792ff9e5783af90) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x6cc1f002c56c0fe9506e13648792ff9e5783af90: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.81 ETH + 4 priced tokens = $4,564,866
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: WBTC $2.4M, stETH $1.5M, USDS $417k, USDC $305k, ETH $1k; $4.6M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x881396e4 paid in $10k; the owners took out nothing. No owner was ever removed. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x3642cbea ($9.3M), 0x2cff890f ($9k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
