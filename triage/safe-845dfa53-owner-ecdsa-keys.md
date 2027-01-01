---
id: safe-845dfa53-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x845dfa5366776fe44aa49e630c0c86a069d5acd4#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3418335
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
  call: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  fn: "getOwners()(address[])"
  is: ["0x7738ffd97de947a520ce80964f1dc08742c7ec5a", "0x3e1794f86d75541f7df1925d69c7f3c425f5d9de", "0x0b85473af9f29e82f2782d1b9378a010250dec81", "0xec0cdd88c80b60081efde4dc0665adcf03c1bf82", "0x24cd6cac6abab39a5e52f2d2c50d4e5409ed771b", "0x3ce26369d611679796e6cba679232c611482dd1f", "0x9179f60ad6aa8127bde61eb7f1cb9157a62ee977", "0xc07b7b900550d632efb4f9b5338f13dddf59f93b"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7738ffd97de947a520ce80964f1dc08742c7ec5a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x3e1794f86d75541f7df1925d69c7f3c425f5d9de"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0b85473af9f29e82f2782d1b9378a010250dec81"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xec0cdd88c80b60081efde4dc0665adcf03c1bf82"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x24cd6cac6abab39a5e52f2d2c50d4e5409ed771b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x3ce26369d611679796e6cba679232c611482dd1f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x9179f60ad6aa8127bde61eb7f1cb9157a62ee977"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xc07b7b900550d632efb4f9b5338f13dddf59f93b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  fn: "nonce()(uint256)"
  is: 54
  says: "the Safe has run 54 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x845dfa5366776fe44aa49e630c0c86a069d5acd4"]
  is: 3340459278280
  says: "the Safe holds 3,340,459 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000309c2e37fc800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010469a50fd0db23202c257b3832b153c8b3476043368750035f6dfe58968eeb950811c12f190b344b138de26e7621ea30d614f7d0edeac0f92b8114e05ac54764831c84111292d47a4ef196ff9e8ea8468264a7dc6d8e03b055ba563b20ea191845a32ae570383d2ff88f761e5734995e92d3c18e00b7f07e26557e9a8627916ebef01c9145333b1a422e7f0c84c161a01805b0d23b9ae7e68b5f18e39d0fbf533fa1f71d2b78cc357cfe7d37ab7cfa430f37776471cd6f4d8fc19927609c480751e83e1cd558a7d4d1d845a3a59b33eae18506806af7b313ae35a3cc3a64539f89ec5bcd3e4c3a2644ff8a6e3c20a501432fd2d2d990127078b8f6588833b3ddcb5708be1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x845dfa5366776fe44aa49e630c0c86a069d5acd4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000309c2e37fc800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010469a50fd0db23202c257b3832b153c8b3476043368750035f6dfe58968eeb950811c12f190b344b138de26e7621ea30d614f7d0edeac0f92b8114e05ac54764831c84111292d47a4ef196ff9e8ea8468264a7dc6d8e03b055ba563b20ea191845a32ae570383d2ff88f761e5734995e92d3c18e00b7f07e26557e9a8627916ebef01c9145333b1a422e7f0c84c161a01805b0d23b9ae7e68b5f18e39d0fbf533fa1f71d2b78cc357cfe7d37ab7cfa430f37776471cd6f4d8fc19927609c480751e83e1cd558a7d4d1d845a3a59b33eae18506806af7b313ae35a3cc3a64539f89ec5bcd3e4c3a2644ff8a6e3c20a501432fd2d2d990127078b8f6588833b3ddcb5708be1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000309c2e37fc800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010469a50fd0db23202c257b3832b153c8b3476043368750035f6dfe58968eeb950811c12f190b344b138de26e7621ea30d614f7d0edeac0f92b8114e05ac54764831c84111292d47a4ef196ff9e8ea8468264a7dc6d8e03b055ba563b20ea191845a32ae570383d2ff88f761e5734995e92d3c18e00b7f07e26557e9a8627916ebef01c9145333b1a422e7f0c84c161a01805b0d23b9ae7e68b5f18e39d0fbf533fa1f71d2b78cc357cfe7d37ab7cfa430f37776471cd6f4d8fc19927609c480751e83e1cd558a7d4d1d845a3a59b33eae18506806af7b313ae35a3cc3a64539f89ec5bcd3e4c3a2644ff8a6e3c20a501432fd2d2d990127078b8f6588833b3ddcb5708be1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x845dfa5366776fe44aa49e630c0c86a069d5acd4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007738ffd97de947a520ce80964f1dc08742c7ec5a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x845dfa5366776fe44aa49e630c0c86a069d5acd4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007738ffd97de947a520ce80964f1dc08742c7ec5a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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

This Safe runs any transaction that four of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 3,340,459 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x845dfa5366776fe44aa49e630c0c86a069d5acd4#readProxyContract) needs four of its eight owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x845dfa5366776fe44aa49e630c0c86a069d5acd4) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x845dfa5366776fe44aa49e630c0c86a069d5acd4: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.05 ETH + 2 priced tokens = $3,418,335
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $3.3M, USDT $79k; $3.4M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Seven former owners count as owners. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x09602140 ($28.7M), 0x39d34c84 ($9.8M), 0x9f82521f ($1.2M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
