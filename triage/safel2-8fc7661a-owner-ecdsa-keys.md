---
id: safel2-8fc7661a-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  name: "SafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8fc7661afd8fd526da27f4066dfd416a73540cd4#code
  proxy_of: "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6444320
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
  call: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  fn: "getOwners()(address[])"
  is: ["0x98245d0cd5c2d9ed7a9716e1819e58209d946c98", "0x25116d52a97775fe91db5ad5835d506a36013619", "0x2bc0e494a6ce4ddcbb872ba00ae5ef5cd8f8cd16", "0x90743e8154d735e473adfd6b53c0165e08be4c8a", "0xf605cd3adabbc3110bc3efb85ebe7be57590a527"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x98245d0cd5c2d9ed7a9716e1819e58209d946c98"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x25116d52a97775fe91db5ad5835d506a36013619"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x2bc0e494a6ce4ddcbb872ba00ae5ef5cd8f8cd16"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x90743e8154d735e473adfd6b53c0165e08be4c8a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf605cd3adabbc3110bc3efb85ebe7be57590a527"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  slot: "0x0"
  is: "0x00000000000000000000000029fcb43b46531bca003ddc8fcb67ffe91900c762"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  fn: "nonce()(uint256)"
  is: 44
  says: "the Safe has run 44 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8fc7661afd8fd526da27f4066dfd416a73540cd4"]
  is: 6316498444776
  says: "the Safe holds 6,316,498 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000005beaca561e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008222301a1b979f3ae7f50dfe13466e6f5a25fb4a1016ea658c11fe5468f6affe2b6b01a7889640dbe7a7483cc9705fb87bf2273f32afc5f83cf63fe240e09ab9f71b1832695fe4b19fccbcfd7120a221d3a3237fac45d8cc4527a0c157d0a4f65b601c33a550b64a6c96580299136f5d0b3646320403f82322fc8a65972cdb4262211b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8fc7661afd8fd526da27f4066dfd416a73540cd4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000005beaca561e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008222301a1b979f3ae7f50dfe13466e6f5a25fb4a1016ea658c11fe5468f6affe2b6b01a7889640dbe7a7483cc9705fb87bf2273f32afc5f83cf63fe240e09ab9f71b1832695fe4b19fccbcfd7120a221d3a3237fac45d8cc4527a0c157d0a4f65b601c33a550b64a6c96580299136f5d0b3646320403f82322fc8a65972cdb4262211b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000005beaca561e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008222301a1b979f3ae7f50dfe13466e6f5a25fb4a1016ea658c11fe5468f6affe2b6b01a7889640dbe7a7483cc9705fb87bf2273f32afc5f83cf63fe240e09ab9f71b1832695fe4b19fccbcfd7120a221d3a3237fac45d8cc4527a0c157d0a4f65b601c33a550b64a6c96580299136f5d0b3646320403f82322fc8a65972cdb4262211b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8fc7661afd8fd526da27f4066dfd416a73540cd4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000098245d0cd5c2d9ed7a9716e1819e58209d946c98000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8fc7661afd8fd526da27f4066dfd416a73540cd4"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000098245d0cd5c2d9ed7a9716e1819e58209d946c98000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b23a76a41860fed2f4b68c839094b66b62626d36/safe-cards/whose/group-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0xfb8d9dcb34cd232004b5a565992223ed8c2b4943"
  fn: "getOwners()(address[])"
  is: ["0x832ef288e5c7b5b167cb21d6d828091935bf88b7", "0xf605cd3adabbc3110bc3efb85ebe7be57590a527", "0x2bc0e494a6ce4ddcbb872ba00ae5ef5cd8f8cd16", "0x7a77e954e39b686bf322711de6b0715324f546e6", "0xbcfbc9b10a20855784781a695e0e23318106d478"]
  says: "Safe 0xfb8d9dcb has two of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xfb8d9dcb34cd232004b5a565992223ed8c2b4943"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safel2-fb8d9dcb-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 6,316,498 USDC. Two of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x29fcb43b46531bca003ddc8fcb67ffe91900c762#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8fc7661afd8fd526da27f4066dfd416a73540cd4#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x8fc7661afd8fd526da27f4066dfd416a73540cd4) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x29fcb43b46531bca003ddc8fcb67ffe91900c762
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x8fc7661afd8fd526da27f4066dfd416a73540cd4: verified, name SafeProxy
- Sourcify for 0x29fcb43b46531bca003ddc8fcb67ffe91900c762: verified, name SafeL2
- value at block 26,740,000: 0.02 ETH + 2 priced tokens = $6,444,320
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDC $6.31M, USDT $129k.
- Shared keys: one forgery of two keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0xfb8d9dcb (safel2-fb8d9dcb-owner-ecdsa-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x9b4130d0 ($3.3M), 0xe0e3c737 ($3.0M), 0x4f8a58bd ($3.0M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
