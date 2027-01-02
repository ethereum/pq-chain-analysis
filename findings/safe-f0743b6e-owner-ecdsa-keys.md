---
id: safe-f0743b6e-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf0743b6ea7673c0866767da7a04e6574d6f5ca37#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1729479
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
  call: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  fn: "getOwners()(address[])"
  is: ["0xaaa4f4a61391e0c4d17853fae4b1e5331d855d39", "0xf34725dac3f93b9be182d64a340c5813c67bbb3a", "0xf0c127d958ffddda739072f61299f1148c0a23cd", "0xc3c9a7d867d301d7c5ccfe1e7b44cbbd9317c188"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xaaa4f4a61391e0c4d17853fae4b1e5331d855d39"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf34725dac3f93b9be182d64a340c5813c67bbb3a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf0c127d958ffddda739072f61299f1148c0a23cd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xc3c9a7d867d301d7c5ccfe1e7b44cbbd9317c188"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  fn: "nonce()(uint256)"
  is: 142
  says: "the Safe has run 142 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"]
  is: 900660781517901974496
  says: "the Safe holds 901 wstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000030d32de0e29c40cbe00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828230a9e8a4262c1c276a129dcfbf917719ffa41c03aa0f51fd14792ab88fdb870907d200630edb190367873431be28afef528cce95f1c34219a131522772df191b4af48170f278ab483b7f429a31411e87137f64aef0adc75d1fec594400ec1778155f3335b37cc2dc6639180bfd23d9cbeb75e9d499c41b75141de0e375c86af51b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the wstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000030d32de0e29c40cbe00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828230a9e8a4262c1c276a129dcfbf917719ffa41c03aa0f51fd14792ab88fdb870907d200630edb190367873431be28afef528cce95f1c34219a131522772df191b4af48170f278ab483b7f429a31411e87137f64aef0adc75d1fec594400ec1778155f3335b37cc2dc6639180bfd23d9cbeb75e9d499c41b75141de0e375c86af51b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000030d32de0e29c40cbe00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828230a9e8a4262c1c276a129dcfbf917719ffa41c03aa0f51fd14792ab88fdb870907d200630edb190367873431be28afef528cce95f1c34219a131522772df191b4af48170f278ab483b7f429a31411e87137f64aef0adc75d1fec594400ec1778155f3335b37cc2dc6639180bfd23d9cbeb75e9d499c41b75141de0e375c86af51b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000aaa4f4a61391e0c4d17853fae4b1e5331d855d39000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf0743b6ea7673c0866767da7a04e6574d6f5ca37"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000aaa4f4a61391e0c4d17853fae4b1e5331d855d39000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d52f-eadc-74e7-8487-8ae3bde8a32b, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2 of 4 plain-key owners read, no module or guard; owner-key run moves the 901 wstETH; no Liquity trove or stake; whose: owner side paid in all, none untied"
  claims: "21993563579a38450a161d54f96ec521289e25ce6a922465c7ff39046fde6cb9"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 901 wstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf0743b6ea7673c0866767da7a04e6574d6f5ca37#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [wstETH](https://etherscan.io/address/0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0?a=0xf0743b6ea7673c0866767da7a04e6574d6f5ca37) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xf0743b6ea7673c0866767da7a04e6574d6f5ca37: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $1,729,479
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: wstETH $1.73M. `value.usd` doesn't count LQTY $6k. That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xf0c127d9 paid in $614k; the owners took out $4.1M. 0xcc7344a5 paid in $10.1M, and gave an owner most of its ETH before that owner ran the Safe. 0x8e71c964 paid in $77k, and gave an owner most of its ETH before that owner ran the Safe. Six former owners count as owners. No other account left money here. So the money is read as the owners' own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
