---
id: gnosissafe-6961c4d5-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6961c4d583209857318fb424d65124fa0ebb6bf5#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 9848578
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
  call: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  fn: "getOwners()(address[])"
  is: ["0x96a670afc529bad89a48919e7ce383c9dad11620", "0xdf6bb6cfe86f0c320940eca1cc239e477bc9c777", "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1", "0x261fca35b06afa59ea446c1f679f32f58b9536f6", "0x3d7a4667db561aeb767dfab018f6afe791a0e04d", "0xaf641d061dc4987c4dae530b6a3458b68b4b5526", "0xa9759e90a05561eee54bbde65cf93d76d75500fa"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x96a670afc529bad89a48919e7ce383c9dad11620"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xdf6bb6cfe86f0c320940eca1cc239e477bc9c777"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x261fca35b06afa59ea446c1f679f32f58b9536f6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x3d7a4667db561aeb767dfab018f6afe791a0e04d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xaf641d061dc4987c4dae530b6a3458b68b4b5526"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xa9759e90a05561eee54bbde65cf93d76d75500fa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3-need
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  fn: "nonce()(uint256)"
  is: 30
  says: "the Safe has run 30 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x68749665ff8d2d112fa859aa293f07a622782f38"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6961c4d583209857318fb424d65124fa0ebb6bf5"]
  is: 2500004569
  says: "the Safe holds 2,500 XAUt"
  for: [what, evidence-3]
- id: taken
  call: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  data: "0x6a76120200000000000000000000000068749665ff8d2d112fa859aa293f07a622782f380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000095030ad90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c389ae7cb181d11df7784281acaa1c466c38350f6d7a17550ff217728cfefbd2fe5b85bd682d1e426f5ce96141f012de829950260b70b1c8fead14a11dc9d602fa1c33cdbe6ddcb2eaad1b85a0c67c33e07c232d471c918fcab3c4041d2ed5b215eb02685ab384ca3960a6fd3a0f12105105485612415946951aaa6423682bac08471be09705d961559d554224926cabf15229d2fee2bb3d91499ac9374148cd451fbc7f53b82cffb3e9bb60455e761d15325b8b127c147998e695c30230ecc13b00ff1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6961c4d583209857318fb424d65124fa0ebb6bf5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the XAUt to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  data: "0x6a76120200000000000000000000000068749665ff8d2d112fa859aa293f07a622782f380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000095030ad90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c389ae7cb181d11df7784281acaa1c466c38350f6d7a17550ff217728cfefbd2fe5b85bd682d1e426f5ce96141f012de829950260b70b1c8fead14a11dc9d602fa1c33cdbe6ddcb2eaad1b85a0c67c33e07c232d471c918fcab3c4041d2ed5b215eb02685ab384ca3960a6fd3a0f12105105485612415946951aaa6423682bac08471be09705d961559d554224926cabf15229d2fee2bb3d91499ac9374148cd451fbc7f53b82cffb3e9bb60455e761d15325b8b127c147998e695c30230ecc13b00ff1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  data: "0x6a76120200000000000000000000000068749665ff8d2d112fa859aa293f07a622782f380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000095030ad90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c389ae7cb181d11df7784281acaa1c466c38350f6d7a17550ff217728cfefbd2fe5b85bd682d1e426f5ce96141f012de829950260b70b1c8fead14a11dc9d602fa1c33cdbe6ddcb2eaad1b85a0c67c33e07c232d471c918fcab3c4041d2ed5b215eb02685ab384ca3960a6fd3a0f12105105485612415946951aaa6423682bac08471be09705d961559d554224926cabf15229d2fee2bb3d91499ac9374148cd451fbc7f53b82cffb3e9bb60455e761d15325b8b127c147998e695c30230ecc13b00ff1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6961c4d583209857318fb424d65124fa0ebb6bf5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000096a670afc529bad89a48919e7ce383c9dad11620000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6961c4d583209857318fb424d65124fa0ebb6bf5"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000096a670afc529bad89a48919e7ce383c9dad11620000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0xcde525bd723090284ee2f958c729d83cf117aff9"
  fn: "getOwners()(address[])"
  is: ["0x96a670afc529bad89a48919e7ce383c9dad11620", "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1", "0xaf641d061dc4987c4dae530b6a3458b68b4b5526", "0xa9759e90a05561eee54bbde65cf93d76d75500fa", "0xdf6bb6cfe86f0c320940eca1cc239e477bc9c777", "0x261fca35b06afa59ea446c1f679f32f58b9536f6", "0x3d7a4667db561aeb767dfab018f6afe791a0e04d"]
  says: "Safe 0xcde525bd has 7 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xcde525bd723090284ee2f958c729d83cf117aff9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0x68749665ff8d2d112fa859aa293f07a622782f38"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcde525bd723090284ee2f958c729d83cf117aff9"]
  is: 6000005812
  says: "what 0xcde525bd holds in XAUt, the group's largest holding"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-cde525bd-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its seven owners sign. Six owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives three of them can take all it holds, above all 2,500 XAUt. Three of the same keys also open one more Safe; the two hold about $44 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6961c4d583209857318fb424d65124fa0ebb6bf5#readProxyContract) needs three of its seven owners; six are keys and one is itself a Safe.
- In a simulation, three test keys in the owners' places make the Safe send all its [XAUt](https://etherscan.io/address/0x68749665ff8d2d112fa859aa293f07a622782f38?a=0x6961c4d583209857318fb424d65124fa0ebb6bf5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x6961c4d583209857318fb424d65124fa0ebb6bf5: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $9,848,578
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: XAUt $8.9M, WBTC $964k; $9.8M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xcde525bd $34.0M. With this one's $9.8M, $43.9M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x3d7a4667 paid in $7.0M; the owners took out nothing. 0x9646f0cd paid in $4.4M, and gave an owner most of its ETH before that owner ran the Safe. Two former owners count as owners. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x187c9fbf ($8.9M), 0xa4b9569b ($964k), 0x651fac18 ($912k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.
