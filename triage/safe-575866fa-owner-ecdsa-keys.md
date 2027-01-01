---
id: safe-575866fa-owner-ecdsa-keys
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
  address: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x575866fa074f44f81ea77a782f4cbe5d1b1d087b#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3537805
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
  call: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  fn: "getOwners()(address[])"
  is: ["0x18c04b30c3bc7f49b9cb7483da349d757b50b54a", "0x3dd4b4dbe6aee6f49a65f0c1ac508deff761c195", "0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5", "0x96a670afc529bad89a48919e7ce383c9dad11620", "0x828424517f9f04015db02169f4026d57b2b07229", "0x2cdd560058d5ac32dc416aaa09eaf93230c0b7b3", "0xe3df2cceac61b1afa311372ecc5b40a3a6585a9e"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x18c04b30c3bc7f49b9cb7483da349d757b50b54a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x3dd4b4dbe6aee6f49a65f0c1ac508deff761c195"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x96a670afc529bad89a48919e7ce383c9dad11620"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x828424517f9f04015db02169f4026d57b2b07229"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x2cdd560058d5ac32dc416aaa09eaf93230c0b7b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xe3df2cceac61b1afa311372ecc5b40a3a6585a9e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  fn: "nonce()(uint256)"
  is: 12
  says: "the Safe has run 12 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"]
  is: 3541310835745
  says: "the Safe holds 3,541,311 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000033886930c210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c381d83b3cc14c2978d16525f30446932faba86892ba035872fbdfe920c7a40db60f6bb9a9d41c5ccc6c40d0ca286f89937c2cca7e7d35e61dfa5bcc780ae162d61c9644155f01939cb388291c88476c893be875a34d504846f1771b839e5aca31ad289ae4d4d51cc5b583223bbc6da380e3e9e45b4d855d982b7ec6851d9cc6d8a61b1fd1474b8b518837ffeefc499bc86eae835d1c940969b392144367b2c3f1bf8916520dcf2fa0fb0602ae14f03afa9c32e406d95f5c842671bc8abe296e807f8d1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000033886930c210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c381d83b3cc14c2978d16525f30446932faba86892ba035872fbdfe920c7a40db60f6bb9a9d41c5ccc6c40d0ca286f89937c2cca7e7d35e61dfa5bcc780ae162d61c9644155f01939cb388291c88476c893be875a34d504846f1771b839e5aca31ad289ae4d4d51cc5b583223bbc6da380e3e9e45b4d855d982b7ec6851d9cc6d8a61b1fd1474b8b518837ffeefc499bc86eae835d1c940969b392144367b2c3f1bf8916520dcf2fa0fb0602ae14f03afa9c32e406d95f5c842671bc8abe296e807f8d1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000033886930c210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c381d83b3cc14c2978d16525f30446932faba86892ba035872fbdfe920c7a40db60f6bb9a9d41c5ccc6c40d0ca286f89937c2cca7e7d35e61dfa5bcc780ae162d61c9644155f01939cb388291c88476c893be875a34d504846f1771b839e5aca31ad289ae4d4d51cc5b583223bbc6da380e3e9e45b4d855d982b7ec6851d9cc6d8a61b1fd1474b8b518837ffeefc499bc86eae835d1c940969b392144367b2c3f1bf8916520dcf2fa0fb0602ae14f03afa9c32e406d95f5c842671bc8abe296e807f8d1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018c04b30c3bc7f49b9cb7483da349d757b50b54a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x575866fa074f44f81ea77a782f4cbe5d1b1d087b"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000018c04b30c3bc7f49b9cb7483da349d757b50b54a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  fn: "getOwners()(address[])"
  is: ["0x2149ea7bd59c0e3fc1c7f162efd8721e2d399e3d", "0x96a670afc529bad89a48919e7ce383c9dad11620", "0x3dd4b4dbe6aee6f49a65f0c1ac508deff761c195", "0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5", "0x18c04b30c3bc7f49b9cb7483da349d757b50b54a", "0x828424517f9f04015db02169f4026d57b2b07229", "0x2cdd560058d5ac32dc416aaa09eaf93230c0b7b3", "0x3cc3a225769900e003e264dd4cb43e90896bc21a", "0xd367f8322b64f29faf71ddb5c1877dc9ed6ec644", "0xe3df2cceac61b1afa311372ecc5b40a3a6585a9e"]
  says: "Safe 0x705199fe has 7 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa"
  fn: "balanceOf(address)(uint256)"
  args: ["0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"]
  is: 8999994000000000000000
  says: "what 0x705199fe holds in mETH, the group's largest holding"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c7e7d199fee57707267209896f2a9cf67ee63f48/safe-cards/whose/group-46d3-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-705199fe-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,541,311 USDT. Three of the same keys also open one more Safe; the two hold about $29 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x575866fa074f44f81ea77a782f4cbe5d1b1d087b#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x575866fa074f44f81ea77a782f4cbe5d1b1d087b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x575866fa074f44f81ea77a782f4cbe5d1b1d087b: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $3,537,805
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDT $3.5M; $3.5M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x705199fe $25.0M. With this one's $3.5M, $28.6M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x18e29605 ($32.0M), 0x96445fa6 ($32.0M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
