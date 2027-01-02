---
id: safe-5d87fa99-owner-ecdsa-keys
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
  address: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb#code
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
  call: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  fn: "getOwners()(address[])"
  is: ["0x3c3edd8d323df98fdcd6a2030b5dad66e535c873", "0xd62919af565f1fb2c15acfa0fc59b5bc0f93162e", "0x69e39d28049a1ec04277bd1ccbcb695f5295a2f6"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x3c3edd8d323df98fdcd6a2030b5dad66e535c873"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd62919af565f1fb2c15acfa0fc59b5bc0f93162e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x69e39d28049a1ec04277bd1ccbcb695f5295a2f6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  fn: "nonce()(uint256)"
  is: 8
  says: "the Safe has run 8 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x1b19c19393e2d034d8ff31ff34c81252fcbbee92"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"]
  is: 261208832946397099514954
  says: "the Safe holds 261,209 OUSG"
  for: [what, evidence-3]
- id: taken
  call: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  data: "0x6a7612020000000000000000000000009641d764fc13c8b624c04430c7356c1c7c8102e20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000002448d80ff0a000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001eb001b19c19393e2d034d8ff31ff34c81252fcbbee9200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044095ea7b300000000000000000000000093358db73b6cd4b98d89c8f5f230e81a95c2643a000000000000000000000000000000000000000000000dd40a3075426f8000000093358db73b6cd4b98d89c8f5f230e81a95c2643a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064d8780161000000000000000000000000000000000000000000000dd40a3075426f800000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000006f2e8d8a222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c2095a58243349b9a5522c2292016eeb33fa7041401f949df0768a810b5f93643bf07c25e3d073fe87acc43967774cb7f84e17efceaf476e290552784a7d0aa91cd175ce4e0a494cacdd303f7107e413e2cd88fc46c8e2a554c9d675d26b1860553a6881cc7cf8b96b3fb59110929b3be1a54f5974326fa75fe06a278ea139556c1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys as owners, one transaction redeems 65,302 OUSG and sends 7,640,358 USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  data: "0x6a7612020000000000000000000000009641d764fc13c8b624c04430c7356c1c7c8102e20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000002448d80ff0a000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001eb001b19c19393e2d034d8ff31ff34c81252fcbbee9200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044095ea7b300000000000000000000000093358db73b6cd4b98d89c8f5f230e81a95c2643a000000000000000000000000000000000000000000000dd40a3075426f8000000093358db73b6cd4b98d89c8f5f230e81a95c2643a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064d8780161000000000000000000000000000000000000000000000dd40a3075426f800000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000006f2e8d8a222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c2095a58243349b9a5522c2292016eeb33fa7041401f949df0768a810b5f93643bf07c25e3d073fe87acc43967774cb7f84e17efceaf476e290552784a7d0aa91cd175ce4e0a494cacdd303f7107e413e2cd88fc46c8e2a554c9d675d26b1860553a6881cc7cf8b96b3fb59110929b3be1a54f5974326fa75fe06a278ea139556c1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  data: "0x6a7612020000000000000000000000009641d764fc13c8b624c04430c7356c1c7c8102e20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000002448d80ff0a000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001eb001b19c19393e2d034d8ff31ff34c81252fcbbee9200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044095ea7b300000000000000000000000093358db73b6cd4b98d89c8f5f230e81a95c2643a000000000000000000000000000000000000000000000dd40a3075426f8000000093358db73b6cd4b98d89c8f5f230e81a95c2643a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064d8780161000000000000000000000000000000000000000000000dd40a3075426f800000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000006f2e8d8a222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c2095a58243349b9a5522c2292016eeb33fa7041401f949df0768a810b5f93643bf07c25e3d073fe87acc43967774cb7f84e17efceaf476e290552784a7d0aa91cd175ce4e0a494cacdd303f7107e413e2cd88fc46c8e2a554c9d675d26b1860553a6881cc7cf8b96b3fb59110929b3be1a54f5974326fa75fe06a278ea139556c1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003c3edd8d323df98fdcd6a2030b5dad66e535c873000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003c3edd8d323df98fdcd6a2030b5dad66e535c873000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: not-to-strangers
  call: "0x1b19c19393e2d034d8ff31ff34c81252fcbbee92"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb"
  reverts: true
  says: "OUSG itself moves only to accounts that Ondo allows"
  for: [what, notes]
- id: redeem-open
  call: "0x93358db73b6cd4b98d89c8f5f230e81a95c2643a"
  fn: "redeemPaused()(bool)"
  is: false
  says: "Ondo's instant redemption pays USDC for OUSG"
  for: [what, notes]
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

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 261,209 OUSG, by redeeming it for USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe redeem a quarter of its [OUSG](https://etherscan.io/address/0x1b19c19393e2d034d8ff31ff34c81252fcbbee92?a=0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb) and send the 7,640,358 USDC to a stranger; with its real owners it refuses.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x5d87fa995c54fff52cfe1c18d8ebf79f0eeb3aeb: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: 261,209 OUSG ($30.77M). The price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC). `value.usd` counts none of it: our tool has no price for it.
- The simulation writes test keys into the owner list and changes nothing else. Half of the OUSG in one redemption failed and a quarter passed; why was not read. More can follow in later redemptions.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xe61fdd2b ($70.0M), 0x61ba2aeb ($45.6M), 0xf396d2c1 ($42.4M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: what it holds outside our price list now has the number of tokens, and DefiLlama's price at the block's time (#7395).
