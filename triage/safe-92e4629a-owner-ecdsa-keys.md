---
id: safe-92e4629a-owner-ecdsa-keys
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
  address: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  name: "Safe"
  project: spark
  label:
  code: verified
  code_url: https://etherscan.io/address/0x92e4629a4510af5819d7d1601464c233599ff5ec#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2163220
  whose: mixed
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
  call: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  fn: "getOwners()(address[])"
  is: ["0xcd36f55ec7df25bc454af331539bc972b2329705", "0xeac3ffe16da735e50237deaa85694d586019e8b7", "0xe8a31cda649efeef42283f0c9b42faa5f0857724", "0xf01d0a6f78180c4c9583a848192dd2f250ef4b8f", "0x1172a59c7c96de47ac7b58d31328b9417362ad80"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xcd36f55ec7df25bc454af331539bc972b2329705"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xeac3ffe16da735e50237deaa85694d586019e8b7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe8a31cda649efeef42283f0c9b42faa5f0857724"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf01d0a6f78180c4c9583a848192dd2f250ef4b8f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x1172a59c7c96de47ac7b58d31328b9417362ad80"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  fn: "nonce()(uint256)"
  is: 187
  says: "the Safe has run 187 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x92e4629a4510af5819d7d1601464c233599ff5ec"]
  is: 2128170792200000000000000
  says: "the Safe holds 2,128,171 USDS"
  for: [what, evidence-3]
- id: taken
  call: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001c2a85eac45cba17880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c319cc04e9df88ef30db4d7c81eecb1d7baaec0e7188608e39a1ca9134c0c33aaf04331540bf07d8143f42eea86efbd2afb5ae0e0d1c4276ccabd2be421d0e3c3d1c5292427cf4d39d15f8a06f68cf3a97805e597628f818b38b74b08e3b31de7d7e171c5ec4b2a50e5c562364c04701d2396a70523f0be85c96c24e97b682dbd0bb1c549cb18302e2611136b5d98643035dfadd9c27325d5325da77c01a7dd3bd0779517a2e4b3446ed07bfee05bbf91fa836829ba632252f748db52e97c4f53631ab1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x92e4629a4510af5819d7d1601464c233599ff5ec":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001c2a85eac45cba17880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c319cc04e9df88ef30db4d7c81eecb1d7baaec0e7188608e39a1ca9134c0c33aaf04331540bf07d8143f42eea86efbd2afb5ae0e0d1c4276ccabd2be421d0e3c3d1c5292427cf4d39d15f8a06f68cf3a97805e597628f818b38b74b08e3b31de7d7e171c5ec4b2a50e5c562364c04701d2396a70523f0be85c96c24e97b682dbd0bb1c549cb18302e2611136b5d98643035dfadd9c27325d5325da77c01a7dd3bd0779517a2e4b3446ed07bfee05bbf91fa836829ba632252f748db52e97c4f53631ab1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001c2a85eac45cba17880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c319cc04e9df88ef30db4d7c81eecb1d7baaec0e7188608e39a1ca9134c0c33aaf04331540bf07d8143f42eea86efbd2afb5ae0e0d1c4276ccabd2be421d0e3c3d1c5292427cf4d39d15f8a06f68cf3a97805e597628f818b38b74b08e3b31de7d7e171c5ec4b2a50e5c562364c04701d2396a70523f0be85c96c24e97b682dbd0bb1c549cb18302e2611136b5d98643035dfadd9c27325d5325da77c01a7dd3bd0779517a2e4b3446ed07bfee05bbf91fa836829ba632252f748db52e97c4f53631ab1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x92e4629a4510af5819d7d1601464c233599ff5ec":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cd36f55ec7df25bc454af331539bc972b2329705000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x92e4629a4510af5819d7d1601464c233599ff5ec"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cd36f55ec7df25bc454af331539bc972b2329705000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/13a508fbf370aab10b09fcafacc07dee84b05687/safe-cards/whose/group-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: named
  ref: "https://github.com/sparkdotfi/spark-address-registry/blob/494f592c4522ec6571164416a1f1828f345b1a58/src/Ethereum.sol#L200"
  says: "Spark's own list of addresses calls this Safe the Spark Foundation's multisig"
  for: [project, whose, notes]
- id: payer-spark
  ref: "https://github.com/sparkdotfi/spark-address-registry/blob/494f592c4522ec6571164416a1f1828f345b1a58/src/Ethereum.sol#L19"
  says: "Spark's own list names 0x3300f198, the largest payer, as its proxy contract"
  for: [whose, notes]
- id: paid-spark
  logs: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003300f198988e4c9c63f75df86de36421f06af8c4", "0x00000000000000000000000092e4629a4510af5819d7d1601464c233599ff5ec"]
  from: 26708801
  to: 26708801
  count: 1
  has: "b72bbe7429953aa00000"
  says: "865,000 USDS from 0x3300f198, its latest payment"
  for: [whose, notes]
- id: payer-sky
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a3fcfb2e307ce1bbcee8100df6e04c66f7f3f721/money-owners/project-pages/sky.md"
  says: "Sky's own page names 0xf0e22ba1 as the Sky Frontier Foundation's operational multisig"
  for: [whose, notes]
- id: paid-sky
  logs: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000f0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a", "0x00000000000000000000000092e4629a4510af5819d7d1601464c233599ff5ec"]
  from: 25250255
  to: 25250255
  count: 1
  has: "3f870857a3e0e3800000"
  says: "300,000 USDS from 0xf0e22ba1"
  for: [whose, notes]
- id: shares
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7ed12e0a3bf9ac8482d9b554b58df15db2a4889b/money-owners/spark-foundation.md"
  says: "each payer's share of what the Safe holds today, counted three ways"
  for: [whose, notes]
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,128,171 USDS.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x92e4629a4510af5819d7d1601464c233599ff5ec#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDS](https://etherscan.io/address/0xdc035d45d973e3ec169d2276ddab16f1e407384f?a=0x92e4629a4510af5819d7d1601464c233599ff5ec) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x92e4629a4510af5819d7d1601464c233599ff5ec: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 4 priced tokens = $2,163,220
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDS $2.13M, sUSDS $33k, USDC $2k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: mostly Spark's. Spark's own list of addresses calls this Safe the Spark Foundation's multisig (check named) and names its largest payer, 0x3300f198, as Spark's proxy contract (payer-spark). That contract paid in $25.1M. Counted three ways, 99.6%, 90.5% and 99.6% of today's money is from it. Part is not Spark's: 0xf0e22ba1, the Sky Frontier Foundation's multisig by Sky's own page, paid in $300k, which is 0.3%, 9.5% and 0.3% of today's money. The ways are: an outflow takes every source in proportion; the newest money leaves first; an outflow comes off that payer's part first. Read from Etherscan's full lists up to block 26,740,000 (who-paid, shares).

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-01: `whose` from `operator` to `mixed`: a Safe of the Sky Frontier Foundation paid in part of it (the census on #7365).
