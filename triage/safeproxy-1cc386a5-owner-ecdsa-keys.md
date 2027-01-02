---
id: safeproxy-1cc386a5-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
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
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  fn: "getOwners()(address[])"
  is: ["0x63ecafd27e0b86b37903c8aa64bed47244ad909a", "0x0d173c5d6d6018075f63f4977ae7561f7f9a40ef", "0x5ad5e75ee65aeae5422e8b9f2c6027ce416eae99"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x63ecafd27e0b86b37903c8aa64bed47244ad909a"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0d173c5d6d6018075f63f4977ae7561f7f9a40ef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x5ad5e75ee65aeae5422e8b9f2c6027ce416eae99"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-1-need
  call: "0x63ecafd27e0b86b37903c8aa64bed47244ad909a"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x61a075979fd5d9fc3b4f3db8ac77b710b03ecdc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"]
  is: 5000000000000000000000000
  says: "the Safe holds 5,000,000 emUSD"
  for: [what, evidence-3]
- id: taken
  call: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  data: "0x6a76120200000000000000000000000061a075979fd5d9fc3b4f3db8ac77b710b03ecdc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008213dffd822a7025fc48494d7e681074380fc69ae51286d08b6e0bdcf2a5e38b7a3fe72fb72fa6e92edc0527cbec177f928ad5222d808d95d90e1d2a3d6dd445a21c045cce23579cd91b84a0e3b854aaa08d5feea546d8799e5ef555e8130e0c2f8f05466a17c8607753cbd4d16b9fd7807f2b3bcdc5fbcb891f9f4fe8629aae57e31b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the emUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  data: "0x6a76120200000000000000000000000061a075979fd5d9fc3b4f3db8ac77b710b03ecdc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008213dffd822a7025fc48494d7e681074380fc69ae51286d08b6e0bdcf2a5e38b7a3fe72fb72fa6e92edc0527cbec177f928ad5222d808d95d90e1d2a3d6dd445a21c045cce23579cd91b84a0e3b854aaa08d5feea546d8799e5ef555e8130e0c2f8f05466a17c8607753cbd4d16b9fd7807f2b3bcdc5fbcb891f9f4fe8629aae57e31b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  data: "0x6a76120200000000000000000000000061a075979fd5d9fc3b4f3db8ac77b710b03ecdc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008213dffd822a7025fc48494d7e681074380fc69ae51286d08b6e0bdcf2a5e38b7a3fe72fb72fa6e92edc0527cbec177f928ad5222d808d95d90e1d2a3d6dd445a21c045cce23579cd91b84a0e3b854aaa08d5feea546d8799e5ef555e8130e0c2f8f05466a17c8607753cbd4d16b9fd7807f2b3bcdc5fbcb891f9f4fe8629aae57e31b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000063ecafd27e0b86b37903c8aa64bed47244ad909a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000063ecafd27e0b86b37903c8aa64bed47244ad909a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b3c8fbee3932e4cbc0f4983f7e0ea1b4dab0d369/safe-cards/whose/group-c1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. Two owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives two of them can take all it holds, above all 5,000,000 emUSD.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1#readProxyContract) needs two of its three owners; two are keys and one is itself a Safe.
- In a simulation, two test keys in the owners' places make the Safe send all its [emUSD](https://etherscan.io/address/0x61a075979fd5d9fc3b4f3db8ac77b710b03ecdc2?a=0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x1cc386a5173dcdbbfbac455f6668e1a0eedabaa1: verified, name SafeProxy
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: emUSD $5.00M. `value.usd` counts none of it: our tool has no price for it. That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x1af263ea ($5.0M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-02: filed for #6610, from a search of the Safes with version 1.5.0's short proxy.
