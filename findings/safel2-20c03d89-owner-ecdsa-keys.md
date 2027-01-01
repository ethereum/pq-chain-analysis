---
id: safel2-20c03d89-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  name: "SafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x20c03d89626eee8ac5144e146e89e16a6dcdfe52#code
  proxy_of: "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2048551
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  fn: "getOwners()(address[])"
  is: ["0x4b1f8d3b7ff5c840d62c792ca74f097e1501b898", "0x89d4c521ae46277c40fd745990dd7c5a72ad7d8e", "0xf7e7cbdae9e32654fbe9de04720db16583849716"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x4b1f8d3b7ff5c840d62c792ca74f097e1501b898"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x89d4c521ae46277c40fd745990dd7c5a72ad7d8e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf7e7cbdae9e32654fbe9de04720db16583849716"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  slot: "0x0"
  is: "0x00000000000000000000000029fcb43b46531bca003ddc8fcb67ffe91900c762"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  fn: "nonce()(uint256)"
  is: 3
  says: "the Safe has run 3 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: guard
  storage: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x000000000000000000000000a8dfb37ba1f98171ede39ac5c48ecb5bf23f78a4"
  says: "a transaction guard is set, MixinSafeGuard"
  for: [what, notes]
- id: guard-observer
  call: "0xa8dfb37ba1f98171ede39ac5c48ecb5bf23f78a4"
  fn: "safeObserver(address)(address)"
  args: ["0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"]
  is: "0xf7e7cbdae9e32654fbe9de04720db16583849716"
  says: "the guard holds back the signature of one owner, 0xf7e7cbda"
  for: [what, notes]
- id: guard-lock
  call: "0xa8dfb37ba1f98171ede39ac5c48ecb5bf23f78a4"
  fn: "safeTimelock(address)(uint256)"
  args: ["0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"]
  is: 8760
  says: "until 8,760 hours after the Safe's last transaction"
  for: [what, notes]
- id: guard-rule
  source: "0xa8dfb37ba1f98171ede39ac5c48ecb5bf23f78a4"
  file: contracts/MixinSafeGuard.sol
  line: 93
  has: "if (currentSigner == observer) {"
  says: "the guard checks the wait only when that owner is one of the first two signers"
  for: [what, notes]
- id: holds
  call: "0xa974c709cfb4566686553a20790685a47aceaa33"
  fn: "balanceOf(address)(uint256)"
  args: ["0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"]
  is: 430000000000000000000000
  says: "the Safe holds 430,000 XIN"
  for: [what, evidence-3]
- id: taken
  call: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  data: "0x6a761202000000000000000000000000a974c709cfb4566686553a20790685a47aceaa330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000005b0e58c1e25bf0c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f176d6841a16411677b8d9d11c0dee982f941c827698abd99cb297b1d2d241910cec944609056935aee66d93a8f00eafc4fe697a5a9265f30a23e1e5e08a1bb81c23060814486d59750cce615947c904a14246e45ed541e52c3bc4863f4fb8d56334aea9ec4bdf89c949d0a55e31fce69421d3b3c52fc5b5656a25f152135ac0e71c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the XIN to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  data: "0x6a761202000000000000000000000000a974c709cfb4566686553a20790685a47aceaa330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000005b0e58c1e25bf0c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f176d6841a16411677b8d9d11c0dee982f941c827698abd99cb297b1d2d241910cec944609056935aee66d93a8f00eafc4fe697a5a9265f30a23e1e5e08a1bb81c23060814486d59750cce615947c904a14246e45ed541e52c3bc4863f4fb8d56334aea9ec4bdf89c949d0a55e31fce69421d3b3c52fc5b5656a25f152135ac0e71c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  data: "0x6a761202000000000000000000000000a974c709cfb4566686553a20790685a47aceaa330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000005b0e58c1e25bf0c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f176d6841a16411677b8d9d11c0dee982f941c827698abd99cb297b1d2d241910cec944609056935aee66d93a8f00eafc4fe697a5a9265f30a23e1e5e08a1bb81c23060814486d59750cce615947c904a14246e45ed541e52c3bc4863f4fb8d56334aea9ec4bdf89c949d0a55e31fce69421d3b3c52fc5b5656a25f152135ac0e71c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004b1f8d3b7ff5c840d62c792ca74f097e1501b898000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004b1f8d3b7ff5c840d62c792ca74f097e1501b898000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: "balanceOf(address)(uint256)"
  args: ["0x20c03d89626eee8ac5144e146e89e16a6dcdfe52"]
  is: 450000000100000000000000
  says: "and 450,000 UNI"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c7e7d199fee57707267209896f2a9cf67ee63f48/safe-cards/whose/group-46d3-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d23f-23d7-7421-8551-26a0f1546c98, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold on the node: 2-of-3 Safe of ECDSA owners, its guard adds no key, 430,000 XIN taken by test keys; whose mixed backed by the payer table."
  claims: "3aa59844cbeb4a88c5ef8b5e39a24394b68765b90bcbd9582aca61321424fe35"
related: []
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. Its guard holds back one of them, and only while that one signs. A quantum attacker who derives the other two can take all it holds, above all 430,000 XIN and 450,000 UNI.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x29fcb43b46531bca003ddc8fcb67ffe91900c762#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x20c03d89626eee8ac5144e146e89e16a6dcdfe52#readProxyContract) needs two of its three owners; its [guard](https://etherscan.io/address/0xa8dfb37ba1f98171ede39ac5c48ecb5bf23f78a4#code) checks each transaction. All owners are plain keys.
- In a simulation, two test keys in the owners' places make the Safe send all its [XIN](https://etherscan.io/address/0xa974c709cfb4566686553a20790685a47aceaa33?a=0x20c03d89626eee8ac5144e146e89e16a6dcdfe52) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x29fcb43b46531bca003ddc8fcb67ffe91900c762
- Sourcify for 0x20c03d89626eee8ac5144e146e89e16a6dcdfe52: verified, name SafeProxy
- Sourcify for 0x29fcb43b46531bca003ddc8fcb67ffe91900c762: verified, name SafeL2
- value at block 26,740,000: 0.00 ETH + 1 priced token = $2,048,551
- No module is enabled. The guard, MixinSafeGuard, refuses a transaction that owner 0xf7e7cbda helped sign until 8,760 hours after the last one. It asks nothing else beyond two signatures, so the two other owners' keys are enough at once, as the run shows. It adds no key that moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: XIN $15.1M, UNI $2.0M; $17.1M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out XIN ($15.1M).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x4b1f8d3b paid in $2.0M; the owners took out nothing. No owner was ever removed. $899k of the $2.0M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0x03ba854b, so it doesn't count as the owners'. Of what it holds today, 7% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x03ba854b ($24.5M); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
