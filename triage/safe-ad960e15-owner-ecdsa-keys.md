---
id: safe-ad960e15-owner-ecdsa-keys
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
  address: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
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
  call: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  fn: "getOwners()(address[])"
  is: ["0xfaa5aa6f9b824cce5cc690fda188bb60e80f1e0e", "0x71f0e0c17f5f9409673ae849cd7427faf1faa4da", "0x0b241d2f1a060feae6968f7ced3221d4ab29d865", "0x9bd53dda93630ba2856cbbd376e3ed04d3d23d21", "0xa09a1319ace58b466d71377b958248265420cf6c"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xfaa5aa6f9b824cce5cc690fda188bb60e80f1e0e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x71f0e0c17f5f9409673ae849cd7427faf1faa4da"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0b241d2f1a060feae6968f7ced3221d4ab29d865"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x9bd53dda93630ba2856cbbd376e3ed04d3d23d21"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xa09a1319ace58b466d71377b958248265420cf6c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  fn: "nonce()(uint256)"
  is: 7
  says: "the Safe has run 7 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4274cd7277c7bb0806bd5fe84b9adae466a8da0a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"]
  is: 3096107194910388298401812
  says: "the Safe holds 3,096,107 YUSD"
  for: [what, evidence-3]
- id: taken
  call: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  data: "0x6a7612020000000000000000000000004274cd7277c7bb0806bd5fe84b9adae466a8da0a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000028fa04eae640a7f5b48140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c304188dba88e3ddce7451a88a4f05516c26aade22631ff6123a6e716cdab81dbe5b957f4b6acb475e434e88c86ce7ee2e19cbd78cee3a99bf65e99d1c901020451c52a82195f388042efa4d2aa0fcdc893a83cab164916683a9cb55dfca8f7ccdbd7cc44265ba6dd7a9f0f7c61f0c067a61d101f529c244d91790bd0fa7cbd982c71c27ad6b776ba3710567aea6abc325f9ba4359800b70203154802994266e596cb83c8e90ee53a1dce8ff9b8222b9fe84b0dabcf37fc279c92119ec8c19b044cb761b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the YUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  data: "0x6a7612020000000000000000000000004274cd7277c7bb0806bd5fe84b9adae466a8da0a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000028fa04eae640a7f5b48140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c304188dba88e3ddce7451a88a4f05516c26aade22631ff6123a6e716cdab81dbe5b957f4b6acb475e434e88c86ce7ee2e19cbd78cee3a99bf65e99d1c901020451c52a82195f388042efa4d2aa0fcdc893a83cab164916683a9cb55dfca8f7ccdbd7cc44265ba6dd7a9f0f7c61f0c067a61d101f529c244d91790bd0fa7cbd982c71c27ad6b776ba3710567aea6abc325f9ba4359800b70203154802994266e596cb83c8e90ee53a1dce8ff9b8222b9fe84b0dabcf37fc279c92119ec8c19b044cb761b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  data: "0x6a7612020000000000000000000000004274cd7277c7bb0806bd5fe84b9adae466a8da0a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000028fa04eae640a7f5b48140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c304188dba88e3ddce7451a88a4f05516c26aade22631ff6123a6e716cdab81dbe5b957f4b6acb475e434e88c86ce7ee2e19cbd78cee3a99bf65e99d1c901020451c52a82195f388042efa4d2aa0fcdc893a83cab164916683a9cb55dfca8f7ccdbd7cc44265ba6dd7a9f0f7c61f0c067a61d101f529c244d91790bd0fa7cbd982c71c27ad6b776ba3710567aea6abc325f9ba4359800b70203154802994266e596cb83c8e90ee53a1dce8ff9b8222b9fe84b0dabcf37fc279c92119ec8c19b044cb761b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000faa5aa6f9b824cce5cc690fda188bb60e80f1e0e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000faa5aa6f9b824cce5cc690fda188bb60e80f1e0e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3fc0226291193118c1c37c43da4e5b25d6fa5b66/safe-cards/whose/group-n2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,096,107 YUSD.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [YUSD](https://etherscan.io/address/0x4274cd7277c7bb0806bd5fe84b9adae466a8da0a?a=0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xad960e1561ff9b8e6c9a1a15834e6d7e834dd8ca: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: 3,096,107 YUSD ($3.10M). The price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC). `value.usd` counts none of it: our tool has no price for it.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x9e6aee62, a wallet contract tied to the owners, paid in $34k; where that came from isn't read, so it doesn't count as theirs. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xdfd5293d ($999k), 0x9696f59e ($999k), 0x21a31ee1 ($999k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: what it holds outside our price list now has the number of tokens, and DefiLlama's price at the block's time (#7395).
