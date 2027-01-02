---
id: safe-8d3633fd-owner-ecdsa-keys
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
  address: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c#code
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
  call: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  fn: "getOwners()(address[])"
  is: ["0x2dd3ef8c37311082b8766061d0fcde3ce6c41d63", "0x2dd6c209a50a0bdeea5c5b2d2d0e8ec3587c0be8", "0x645e162b759c3d258fee72f2a7bcc0f4007210aa"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x2dd3ef8c37311082b8766061d0fcde3ce6c41d63"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x2dd6c209a50a0bdeea5c5b2d2d0e8ec3587c0be8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x645e162b759c3d258fee72f2a7bcc0f4007210aa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  fn: "nonce()(uint256)"
  is: 7
  says: "the Safe has run 7 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x2f913c820ed3beb3a67391a6eff64e70c4b20b19"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"]
  is: 2730000090005949891222
  says: "the Safe holds 2,730 M-BTC"
  for: [what, evidence-3]
- id: taken
  call: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  data: "0x6a7612020000000000000000000000002f913c820ed3beb3a67391a6eff64e70c4b20b190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000093fe5ca9b33513c296000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e7697f002d8efe38f06d7b78e45b6dd84792f6ab4ac5cd6ac0ae2e81d640b9f010dad63ce7be60c21dab6a723780b4e9659c8834393bc01c6193a3e26109c6921c198478730858c1f75b65eeece0cc441824511383039700b135c6bc475b18f5d20570ffbdb3c86716a6822b5db66940b6df071194f24e44cfd78ecda431e516cd1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the M-BTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  data: "0x6a7612020000000000000000000000002f913c820ed3beb3a67391a6eff64e70c4b20b190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000093fe5ca9b33513c296000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e7697f002d8efe38f06d7b78e45b6dd84792f6ab4ac5cd6ac0ae2e81d640b9f010dad63ce7be60c21dab6a723780b4e9659c8834393bc01c6193a3e26109c6921c198478730858c1f75b65eeece0cc441824511383039700b135c6bc475b18f5d20570ffbdb3c86716a6822b5db66940b6df071194f24e44cfd78ecda431e516cd1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  data: "0x6a7612020000000000000000000000002f913c820ed3beb3a67391a6eff64e70c4b20b190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000093fe5ca9b33513c296000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e7697f002d8efe38f06d7b78e45b6dd84792f6ab4ac5cd6ac0ae2e81d640b9f010dad63ce7be60c21dab6a723780b4e9659c8834393bc01c6193a3e26109c6921c198478730858c1f75b65eeece0cc441824511383039700b135c6bc475b18f5d20570ffbdb3c86716a6822b5db66940b6df071194f24e44cfd78ecda431e516cd1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002dd3ef8c37311082b8766061d0fcde3ce6c41d63000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002dd3ef8c37311082b8766061d0fcde3ce6c41d63000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/safe-cards/whose/group-n1.md"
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

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,730 M-BTC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [M-BTC](https://etherscan.io/address/0x2f913c820ed3beb3a67391a6eff64e70c4b20b19?a=0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x8d3633fd31bf34e6133e1ac73d0ebaed4a432d6c: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: 2,730 M-BTC ($131.64M). The price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC). `value.usd` counts none of it: our tool has no price for it.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x645e162b paid in $35.8M; the owners took out $22k. Two former owners count as owners. A former owner, 0x28b70da8, paid in 2,000 M-BTC and an owner the other 730. But the former owner had drawn his 2,000 from a pool, 0x50834f6e, shortly before, 1,857 of them within the hour, and paid nothing into it on this chain. Whose money the pool gave out isn't shown, so it doesn't count as the owners'.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: what it holds outside our price list now has the number of tokens, and DefiLlama's price at the block's time (#7395).
