---
id: safe-a0526349-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  name: "Safe"
  project: thedao-fund
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa0526349a100618ee4f981b016a51c53ff0dec07#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: operator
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
  call: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  fn: "getOwners()(address[])"
  is: ["0x519d04b37bfff9667f03ea83d3346d6d85301ccb", "0x5afec9174f9eb82ddfb185228d508737776acda0", "0x3ab53464e05b4f6e84bb5406c3a5c406d1ea68ca", "0xd8da6bf26964af9d7eed9e03e53415d37aa96045", "0xc836f65589cbfff17d0a0e790ec376325686015b", "0x7050f139b611e4ffe7c44649782c6d0ced409853", "0xdf8adc09a51166375c72479985d9242d0b9b68cf"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x519d04b37bfff9667f03ea83d3346d6d85301ccb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5afec9174f9eb82ddfb185228d508737776acda0"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x3ab53464e05b4f6e84bb5406c3a5c406d1ea68ca"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xd8da6bf26964af9d7eed9e03e53415d37aa96045"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xc836f65589cbfff17d0a0e790ec376325686015b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x7050f139b611e4ffe7c44649782c6d0ced409853"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xdf8adc09a51166375c72479985d9242d0b9b68cf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2-need
  call: "0x5afec9174f9eb82ddfb185228d508737776acda0"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: owner-6-need
  call: "0x7050f139b611e4ffe7c44649782c6d0ced409853"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  fn: "nonce()(uint256)"
  is: 3
  says: "the Safe has run 3 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbb9bc244d798123fde783fcc1c72d3bb8c189413"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa0526349a100618ee4f981b016a51c53ff0dec07"]
  is: 3906449784195676216677
  says: "the Safe holds 390,645 TheDAO"
  for: [what, evidence-3]
- id: taken
  call: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  data: "0x6a761202000000000000000000000000bb9bc244d798123fde783fcc1c72d3bb8c1894130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000d3c4e19577cca59d650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001041e2069a2ca0ca2d61e4b2afc1c8357e5b8d2f764b50dc0ba9f5a57ba9bd39d66470e4b67b4981165be4385a5db42a2dde1eed7e9abb3d104da1cceb626c74e7a1b1d831b0265a725ac20d9c250c19fea3fea851c700920e59a69fa559c8ee83c0f242cdac2abcdbd6c6d0be0e6d39a12956a629f3216e707e8c0248b1852d2d1bd1cf8c1b20dabb14760535a9f9d770521f39361afc4d3fa7523da96dab6ce46f2184e4686c7154ac330283b5c2a33f31935bb76651570e1aed0cd5b66ef39f27a7e1c3ea62395bd8bf2a3a77756e7a6cdd29b0055269ca4a9a3e478b3726d31c7dfbf43f1f343e59f0554ad970343e0be2a7a1025a3bef11eaf61f4af1f0fda5a64771b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa0526349a100618ee4f981b016a51c53ff0dec07":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the TheDAO to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  data: "0x6a761202000000000000000000000000bb9bc244d798123fde783fcc1c72d3bb8c1894130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000d3c4e19577cca59d650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001041e2069a2ca0ca2d61e4b2afc1c8357e5b8d2f764b50dc0ba9f5a57ba9bd39d66470e4b67b4981165be4385a5db42a2dde1eed7e9abb3d104da1cceb626c74e7a1b1d831b0265a725ac20d9c250c19fea3fea851c700920e59a69fa559c8ee83c0f242cdac2abcdbd6c6d0be0e6d39a12956a629f3216e707e8c0248b1852d2d1bd1cf8c1b20dabb14760535a9f9d770521f39361afc4d3fa7523da96dab6ce46f2184e4686c7154ac330283b5c2a33f31935bb76651570e1aed0cd5b66ef39f27a7e1c3ea62395bd8bf2a3a77756e7a6cdd29b0055269ca4a9a3e478b3726d31c7dfbf43f1f343e59f0554ad970343e0be2a7a1025a3bef11eaf61f4af1f0fda5a64771b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  data: "0x6a761202000000000000000000000000bb9bc244d798123fde783fcc1c72d3bb8c1894130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000d3c4e19577cca59d650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001041e2069a2ca0ca2d61e4b2afc1c8357e5b8d2f764b50dc0ba9f5a57ba9bd39d66470e4b67b4981165be4385a5db42a2dde1eed7e9abb3d104da1cceb626c74e7a1b1d831b0265a725ac20d9c250c19fea3fea851c700920e59a69fa559c8ee83c0f242cdac2abcdbd6c6d0be0e6d39a12956a629f3216e707e8c0248b1852d2d1bd1cf8c1b20dabb14760535a9f9d770521f39361afc4d3fa7523da96dab6ce46f2184e4686c7154ac330283b5c2a33f31935bb76651570e1aed0cd5b66ef39f27a7e1c3ea62395bd8bf2a3a77756e7a6cdd29b0055269ca4a9a3e478b3726d31c7dfbf43f1f343e59f0554ad970343e0be2a7a1025a3bef11eaf61f4af1f0fda5a64771b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa0526349a100618ee4f981b016a51c53ff0dec07":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000519d04b37bfff9667f03ea83d3346d6d85301ccb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa0526349a100618ee4f981b016a51c53ff0dec07"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000519d04b37bfff9667f03ea83d3346d6d85301ccb000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/880852a8abbd1eeaf6ee0f8954cc5a5ff77cd035/safe-cards/whose/group-n1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: paid-by
  logs: "0xbb9bc244d798123fde783fcc1c72d3bb8c189413"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000005256d6d94ed14667fa1661a99f5b142b1e051b8e", "0x000000000000000000000000a0526349a100618ee4f981b016a51c53ff0dec07"]
  from: 26638039
  to: 26638039
  count: 1
  has: "0000000000000000000000000000000000000000000000d3c4e19577cca59d65"
  says: "0x5256d6d9 sent this Safe the 390,645 TheDAO it holds"
  for: [whose, notes]
- id: named-by
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/money-owners/named-safes.md"
  says: "the fund's website code lists this Safe among its treasury addresses"
  for: [project, whose, notes]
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

This Safe runs any transaction that four of its seven owners sign. Five owners are ECDSA keys, and two are themselves Safes. A quantum attacker who derives four of them can take all it holds, above all 390,645 TheDAO.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa0526349a100618ee4f981b016a51c53ff0dec07#readProxyContract) needs four of its seven owners; five are keys and two are themselves Safes.
- In a simulation, four test keys in the owners' places make the Safe send all its [TheDAO tokens](https://etherscan.io/address/0xbb9bc244d798123fde783fcc1c72d3bb8c189413?a=0xa0526349a100618ee4f981b016a51c53ff0dec07) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xa0526349a100618ee4f981b016a51c53ff0dec07: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: 390,645 TheDAO ($6.00M). The price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC). `value.usd` counts none of it: our tool has no price for it. It also holds 49.3 SAI and 18.8 DGD.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. The DAO fund's own website code lists this Safe as `ogCuratorsMultisig` among its treasury addresses (check named-by). The TheDAO tokens came from the fund's other Safe, 0x5256d6d9, listed beside it (check paid-by). So it is read as the fund's own treasury.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: what it holds outside our price list now has the number of tokens, and DefiLlama's price at the block's time (#7395).
