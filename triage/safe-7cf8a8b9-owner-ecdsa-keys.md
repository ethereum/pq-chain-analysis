---
id: safe-7cf8a8b9-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3109636
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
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
  call: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  fn: "getOwners()(address[])"
  is: ["0x0099e71a25a3e16c1dd50a860dbae3abd5679e53", "0x0300db59cbdbb7c39940b55df1af42f4203ac7d9", "0x6f4e5e2bfd8c13fc49a7fd8badb530ac1bacde99"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0099e71a25a3e16c1dd50a860dbae3abd5679e53"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0300db59cbdbb7c39940b55df1af42f4203ac7d9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x6f4e5e2bfd8c13fc49a7fd8badb530ac1bacde99"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  fn: "nonce()(uint256)"
  is: 39
  says: "the Safe has run 39 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x5a4434488d6f924852a73cdaf27285b39e83d48f"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0x5a4434488d6f924852a73cdaf27285b39e83d48f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x8ceff3ce4441ead7ff35bd10216d574988298167"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  code: "0x8ceff3ce4441ead7ff35bd10216d574988298167"
  is: empty
  says: "0x8ceff3ce has no code: a plain key"
  for: [what, action, notes]
- id: delay-wait
  call: "0x5a4434488d6f924852a73cdaf27285b39e83d48f"
  fn: "txCooldown()(uint256)"
  is: 0
  says: "a queued transaction waits 0 seconds"
  for: [what, action, notes]
- id: delay-rule
  source: "0x5a4434488d6f924852a73cdaf27285b39e83d48f"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "with no wait, anyone can have it run by the Safe at once"
  for: [what, action, notes]
- id: delay-stop
  source: "0x5a4434488d6f924852a73cdaf27285b39e83d48f"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction, but there is no wait to do it in"
  for: [action, notes]
- id: delay-owner
  call: "0x5a4434488d6f924852a73cdaf27285b39e83d48f"
  fn: "owner()(address)"
  is: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0x5a4434488d6f924852a73cdaf27285b39e83d48f"
  fn: "target()(address)"
  is: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0x5a4434488d6f924852a73cdaf27285b39e83d48f"
  data: "0x468721a7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x8ceff3ce4441ead7ff35bd10216d574988298167"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x8ceff3ce can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0x5a4434488d6f924852a73cdaf27285b39e83d48f"
  data: "0x468721a7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005a4434488d6f924852a73cdaf27285b39e83d48f"
  from: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"]
  is: 3110442084809
  says: "the Safe holds 3,110,442 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002d434cba9c9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082949e64401a1f8645e48ae7492feed5202b1548145ed4fbb3c38c41b63cd282136bdac86d3b70841df90216c7f9274b44bd9a68884f404fb9c8ac43cbd02262761b2bf138ac59f557623ee8c0b1f96350dbba106e932928483daad42b8e4fcc0648269a13465a3116ea924c2524f72f44a261e92b95da8452a75640488240358f221c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002d434cba9c9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082949e64401a1f8645e48ae7492feed5202b1548145ed4fbb3c38c41b63cd282136bdac86d3b70841df90216c7f9274b44bd9a68884f404fb9c8ac43cbd02262761b2bf138ac59f557623ee8c0b1f96350dbba106e932928483daad42b8e4fcc0648269a13465a3116ea924c2524f72f44a261e92b95da8452a75640488240358f221c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002d434cba9c9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082949e64401a1f8645e48ae7492feed5202b1548145ed4fbb3c38c41b63cd282136bdac86d3b70841df90216c7f9274b44bd9a68884f404fb9c8ac43cbd02262761b2bf138ac59f557623ee8c0b1f96350dbba106e932928483daad42b8e4fcc0648269a13465a3116ea924c2524f72f44a261e92b95da8452a75640488240358f221c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000099e71a25a3e16c1dd50a860dbae3abd5679e53000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000099e71a25a3e16c1dd50a860dbae3abd5679e53000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 3,110,442 USDC. One more key can also have it run any transaction at once, through a delay module that is set to no wait.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x7cf8a8b9d8aa5e723400daaca2033670d2bfdcc8: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $3,109,636
- Delay module 0x5a443448: one more key can queue any transaction. Its wait is set to 0, so anyone can run it at once.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $3.1M; $3.1M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xcd531ae9 ($9.0M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
