---
id: gnosissafe-6e0a1dda-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-12 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6e0a1ddad894e6466d405bb73377f0a257278d74#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2540755
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  fn: "getOwners()(address[])"
  is: ["0x18ce67597b779b571ecd8a8b19375c6c9aa584e7", "0xd64c4b9c7d9c60237e2d98be571e463cc6646db0", "0xfccfa21c85ec20adc29cec579532fe88d3ac9a97", "0x7300b36d2e7bf097b8dc1c394c306d6d0dead549", "0x2466a85341e3a7f24bde0d7e1e055b15617fef91", "0x81d2b644b64296725a7de123b965b699a165aa79", "0xae59073da2d209b0fc8ffc8c796fe8e989238b83", "0x4b3f1048c55faa0c0873e249e541139360501f2a", "0xd4841436147fbafdcb1ee87d67a57dd3da927cb1", "0xbbb9e4126a792a08f28b52f1b1a4cb642e04bb05", "0xc74d9eba520b3e2380bab08e49a12a618ddb44cf", "0x3772379abb06852d96c594a3ae74bd0e28141215"]
  says: "the twelve owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x18ce67597b779b571ecd8a8b19375c6c9aa584e7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd64c4b9c7d9c60237e2d98be571e463cc6646db0"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xfccfa21c85ec20adc29cec579532fe88d3ac9a97"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x7300b36d2e7bf097b8dc1c394c306d6d0dead549"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x2466a85341e3a7f24bde0d7e1e055b15617fef91"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x81d2b644b64296725a7de123b965b699a165aa79"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xae59073da2d209b0fc8ffc8c796fe8e989238b83"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x4b3f1048c55faa0c0873e249e541139360501f2a"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xd4841436147fbafdcb1ee87d67a57dd3da927cb1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0xbbb9e4126a792a08f28b52f1b1a4cb642e04bb05"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0xc74d9eba520b3e2380bab08e49a12a618ddb44cf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-12
  code: "0x3772379abb06852d96c594a3ae74bd0e28141215"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  fn: "nonce()(uint256)"
  is: 673
  says: "the Safe has run 673 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4da27a545c0c5b758a6ba100e3a049001de870f5"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6e0a1ddad894e6466d405bb73377f0a257278d74"]
  is: 36502904994972726581985
  says: "the Safe holds 36,503 stkAAVE"
  for: [what, evidence-3]
- id: taken
  call: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  data: "0x6a7612020000000000000000000000004da27a545c0c5b758a6ba100e3a049001de870f50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000007bad391e43f8d79dae1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b5d5dd073b6f11a82469b2af0541c8c2199f7b46d570f3ad86393d4774398cb23b4804677581c1556faa3c339c63a511060263b1cec35963c16b291f31cf3a581bd8c35d09744ea31015caf49c037ab8cb5b2a1639f729ceaaff587f2919d01cb65093efad2f747266c8b648e8db78f4acc12ecde1cd72b12f0b07391500a1e56a1bc9afae92ada9b03f1508f4db6b9f7a1df754aac7b5718734f461e024ca46292962c88b092b62cc30f093f36963128d5a8935ef5ec0b3f3c7b9fe5b2b99da76711cf597d2df9d0c6642d2d1c87b9fa2d06ac88de2269d05ace3d58486721aab6527666fcb8a44c62eec71106f1ceb7e31a1bbb2efbe9ed9c3ea355a402aa0b7fb261c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6e0a1ddad894e6466d405bb73377f0a257278d74":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the stkAAVE to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  data: "0x6a7612020000000000000000000000004da27a545c0c5b758a6ba100e3a049001de870f50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000007bad391e43f8d79dae1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b5d5dd073b6f11a82469b2af0541c8c2199f7b46d570f3ad86393d4774398cb23b4804677581c1556faa3c339c63a511060263b1cec35963c16b291f31cf3a581bd8c35d09744ea31015caf49c037ab8cb5b2a1639f729ceaaff587f2919d01cb65093efad2f747266c8b648e8db78f4acc12ecde1cd72b12f0b07391500a1e56a1bc9afae92ada9b03f1508f4db6b9f7a1df754aac7b5718734f461e024ca46292962c88b092b62cc30f093f36963128d5a8935ef5ec0b3f3c7b9fe5b2b99da76711cf597d2df9d0c6642d2d1c87b9fa2d06ac88de2269d05ace3d58486721aab6527666fcb8a44c62eec71106f1ceb7e31a1bbb2efbe9ed9c3ea355a402aa0b7fb261c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  data: "0x6a7612020000000000000000000000004da27a545c0c5b758a6ba100e3a049001de870f50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000007bad391e43f8d79dae1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b5d5dd073b6f11a82469b2af0541c8c2199f7b46d570f3ad86393d4774398cb23b4804677581c1556faa3c339c63a511060263b1cec35963c16b291f31cf3a581bd8c35d09744ea31015caf49c037ab8cb5b2a1639f729ceaaff587f2919d01cb65093efad2f747266c8b648e8db78f4acc12ecde1cd72b12f0b07391500a1e56a1bc9afae92ada9b03f1508f4db6b9f7a1df754aac7b5718734f461e024ca46292962c88b092b62cc30f093f36963128d5a8935ef5ec0b3f3c7b9fe5b2b99da76711cf597d2df9d0c6642d2d1c87b9fa2d06ac88de2269d05ace3d58486721aab6527666fcb8a44c62eec71106f1ceb7e31a1bbb2efbe9ed9c3ea355a402aa0b7fb261c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6e0a1ddad894e6466d405bb73377f0a257278d74":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018ce67597b779b571ecd8a8b19375c6c9aa584e7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6e0a1ddad894e6466d405bb73377f0a257278d74"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018ce67597b779b571ecd8a8b19375c6c9aa584e7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6e0a1ddad894e6466d405bb73377f0a257278d74"]
  is: 1657583763002258396827
  says: "and 1,658 stETH"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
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

This Safe runs any transaction that four of its twelve owners sign. All twelve owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 36,503 stkAAVE and 1,658 stETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6e0a1ddad894e6466d405bb73377f0a257278d74#readProxyContract) needs four of its twelve owners; two of them carry an EIP-7702 delegation.
- In a simulation, four test keys in the owners' places make the Safe send all its [stkAAVE](https://etherscan.io/address/0x4da27a545c0c5b758a6ba100e3a049001de870f5?a=0x6e0a1ddad894e6466d405bb73377f0a257278d74) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x6e0a1ddad894e6466d405bb73377f0a257278d74: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.59 ETH + 2 priced tokens = $2,540,755
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: stkAAVE $3.3M, stETH $2.5M; $5.9M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out stkAAVE ($3.3M).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Five former owners count as owners. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xdbf5e9c5 ($21.8M), 0x4f3a120e ($4.1M), 0xf8191d98 ($2.5M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
