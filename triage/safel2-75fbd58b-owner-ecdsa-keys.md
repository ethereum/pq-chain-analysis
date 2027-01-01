---
id: safel2-75fbd58b-owner-ecdsa-keys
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
  address: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  name: "SafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980#code
  proxy_of: "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2791232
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
  call: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  fn: "getOwners()(address[])"
  is: ["0x996e61b1641883b47394aeff3b632a3fe4bfe2ad", "0xfdc679deba1b5855e831d03dab145cfe5ebca43b", "0xc8d5fdf31f7a9f705f2dba25954cbac5070f8bc8", "0x0e8f01aec1834885c75d1a9ffd7c497ac8e4f3f3", "0x0bf5a48ff4efdebcd8993313d1aeb7dd8c0b09bc"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x996e61b1641883b47394aeff3b632a3fe4bfe2ad"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xfdc679deba1b5855e831d03dab145cfe5ebca43b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc8d5fdf31f7a9f705f2dba25954cbac5070f8bc8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x0e8f01aec1834885c75d1a9ffd7c497ac8e4f3f3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x0bf5a48ff4efdebcd8993313d1aeb7dd8c0b09bc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  slot: "0x0"
  is: "0x00000000000000000000000029fcb43b46531bca003ddc8fcb67ffe91900c762"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  fn: "nonce()(uint256)"
  is: 20
  says: "the Safe has run 20 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"]
  is: 303000001610000000000000
  says: "the Safe holds 303,000 LINK"
  for: [what, evidence-3]
- id: taken
  call: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000004029a9ba657bd576a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824a6491de3657a8760665ceb1834ba88c7af0ba48f1a62838b8591256cd6b3f3939df8d8ba959eb64dd93ea33dd8bf6137ebb6bd24cd455029101196a764c0ff21c8d6c1bf2b8784433ccd43bee7de76d27af29073b062360bb96a22dc50c9dd85a1eaea4f1a4c0b04117847c2fe3bd3edc38cca0b0c8b03e8457428d5e09746d7b1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the LINK to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000004029a9ba657bd576a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824a6491de3657a8760665ceb1834ba88c7af0ba48f1a62838b8591256cd6b3f3939df8d8ba959eb64dd93ea33dd8bf6137ebb6bd24cd455029101196a764c0ff21c8d6c1bf2b8784433ccd43bee7de76d27af29073b062360bb96a22dc50c9dd85a1eaea4f1a4c0b04117847c2fe3bd3edc38cca0b0c8b03e8457428d5e09746d7b1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000004029a9ba657bd576a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824a6491de3657a8760665ceb1834ba88c7af0ba48f1a62838b8591256cd6b3f3939df8d8ba959eb64dd93ea33dd8bf6137ebb6bd24cd455029101196a764c0ff21c8d6c1bf2b8784433ccd43bee7de76d27af29073b062360bb96a22dc50c9dd85a1eaea4f1a4c0b04117847c2fe3bd3edc38cca0b0c8b03e8457428d5e09746d7b1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000996e61b1641883b47394aeff3b632a3fe4bfe2ad000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000996e61b1641883b47394aeff3b632a3fe4bfe2ad000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  fn: "balanceOf(address)(uint256)"
  args: ["0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980"]
  is: 179000000103240000000000000000
  says: "and 179,000,000,103 SHIB"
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
related: []
---

## What happens

This Safe runs any transaction that two of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 303,000 LINK and 179,000,000,103 SHIB.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x29fcb43b46531bca003ddc8fcb67ffe91900c762#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [LINK](https://etherscan.io/address/0x514910771af9ca656af840dff83e8264ecf986ca?a=0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x29fcb43b46531bca003ddc8fcb67ffe91900c762
- Sourcify for 0x75fbd58ba18c80955bbb4c9fd46b83dc6bb68980: verified, name SafeProxy
- Sourcify for 0x29fcb43b46531bca003ddc8fcb67ffe91900c762: verified, name SafeL2
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $2,791,232
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: LINK $2.2M, SHIB $546k; $2.8M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x8ce13c17 ($44.2M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
