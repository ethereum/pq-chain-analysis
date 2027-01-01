---
id: safe-37e50ad8-owner-ecdsa-keys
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
  address: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37e50ad834942a62e924b439494d4d5492d70cdf#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4894868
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
  call: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  fn: "getOwners()(address[])"
  is: ["0x148d1fc4af0ad36afb71c3b3de4e9566591a3164", "0x18856179b08b4c92bf5ad5c7a16e11ac8bd022aa", "0x5937e671965c0c43dc9842b79d74aa70a36bd308", "0xfe4407ffa59bf490b913d186e0bcf8dff380e075", "0xef73c5e0cba2d03a7dd66012ca4375502ef6f7aa"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x148d1fc4af0ad36afb71c3b3de4e9566591a3164"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x18856179b08b4c92bf5ad5c7a16e11ac8bd022aa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x5937e671965c0c43dc9842b79d74aa70a36bd308"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xfe4407ffa59bf490b913d186e0bcf8dff380e075"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xef73c5e0cba2d03a7dd66012ca4375502ef6f7aa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  fn: "nonce()(uint256)"
  is: 422
  says: "the Safe has run 422 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x37e50ad834942a62e924b439494d4d5492d70cdf"]
  is: 4335612949344
  says: "the Safe holds 4,335,613 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003f176ab73600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c336abe69cfa83fb2a93de4fbf77dfcab43fc80a7cf17339e060bcddc4104b94f63f68373a8031daf5bb431570f249e8f62d6334668ac8cec0aa8d82231fa4023d1b34c084c0ef675b5839316152bc04fe98f42181dd3aa0074e840dd7c97216b9c744af1148f4d0ad4b8b3469b8ca689c1575c89b4395727941b471e6555d3b822f1c23dcb07357b0ef6f71366f6ce8d71fd9befaa87532191c28127fdbca71beedd912cd8c5ced90ef2c8e9b4f21887d02c8945c3c3db91fca5e1b4c1a3bf5db78301b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x37e50ad834942a62e924b439494d4d5492d70cdf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003f176ab73600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c336abe69cfa83fb2a93de4fbf77dfcab43fc80a7cf17339e060bcddc4104b94f63f68373a8031daf5bb431570f249e8f62d6334668ac8cec0aa8d82231fa4023d1b34c084c0ef675b5839316152bc04fe98f42181dd3aa0074e840dd7c97216b9c744af1148f4d0ad4b8b3469b8ca689c1575c89b4395727941b471e6555d3b822f1c23dcb07357b0ef6f71366f6ce8d71fd9befaa87532191c28127fdbca71beedd912cd8c5ced90ef2c8e9b4f21887d02c8945c3c3db91fca5e1b4c1a3bf5db78301b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003f176ab73600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c336abe69cfa83fb2a93de4fbf77dfcab43fc80a7cf17339e060bcddc4104b94f63f68373a8031daf5bb431570f249e8f62d6334668ac8cec0aa8d82231fa4023d1b34c084c0ef675b5839316152bc04fe98f42181dd3aa0074e840dd7c97216b9c744af1148f4d0ad4b8b3469b8ca689c1575c89b4395727941b471e6555d3b822f1c23dcb07357b0ef6f71366f6ce8d71fd9befaa87532191c28127fdbca71beedd912cd8c5ced90ef2c8e9b4f21887d02c8945c3c3db91fca5e1b4c1a3bf5db78301b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x37e50ad834942a62e924b439494d4d5492d70cdf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000148d1fc4af0ad36afb71c3b3de4e9566591a3164000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x37e50ad834942a62e924b439494d4d5492d70cdf"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000148d1fc4af0ad36afb71c3b3de4e9566591a3164000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x2380f2673c640fb67e2d6b55b44c62f0e0e69da9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x37e50ad834942a62e924b439494d4d5492d70cdf"]
  is: 2309495795794723341929
  says: "and 2,309 GLDx"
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 4,335,613 USDC and 2,309 GLDx.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x37e50ad834942a62e924b439494d4d5492d70cdf#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x37e50ad834942a62e924b439494d4d5492d70cdf) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x37e50ad834942a62e924b439494d4d5492d70cdf: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 5 priced tokens = $4,894,868, of it $156,471 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $4.3M, GLDx $751k, stETH $404k, aEthWETH $156k; $5.6M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out GLDx ($751k).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x148d1fc4 paid in $5k; the owners took out $154k. Ten former owners count as owners. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xf31ab0ef ($4.2M), 0x71660c40 ($1.1M), 0xcd531ae9 ($1.1M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
