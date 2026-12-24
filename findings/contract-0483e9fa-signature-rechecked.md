---
id: contract-0483e9fa-signature-rechecked
format: 2
title: A filler moving its key to real code voids the proofs that would slash it
status: confirmed
severity: MEDIUM
justification: A filler could void its slashing proofs and keep its stake, but no filler has a stake at the block.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0483e9fa69cb9d91b834036117e6a5768a18a421#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x70e02cb838e0706a8eebbb5efbd331bcadba915f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Check filler misconduct proofs without ecrecover in a new market before EIP-8151 activates, and move fillers to it.
evidence_level: bytecode
checks:
- id: slash-entries
  bytecode: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  has: "635045a758"
  says: the dispatcher has the two-signature slashing entry 0x5045a758 (the others are 0xe8123bd5 and 0x12680411)
  for:
  - what
  - notes
- id: filler-compare
  bytecode: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  has: 5b92909161480292615984565b6040909101516001600160a01b039081169116818103614820575050565b631256f4ab60e01b
  says: the slashing entries recover a signature and require it to equal the key stored in the filler's record, else revert 0x1256f4ab
  for:
  - what
  - evidence-1
  - justification
- id: recover
  bytecode: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  has: 601b8260ff1c0160205260405260018060ff1b03166060526020600160805f825afa
  says: the signer is recovered with the ecrecover precompile
  for:
  - what
  - evidence-1
- id: no1271
  bytecode: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code, so a filler key with code cannot answer for its signatures
  for:
  - what
  - justification
  - action
- id: slashed-event
  bytecode: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  has: 7f2724d1068325cfe4ee8cca928c7157a64db661359caf537be30848d71bdcdc2760203393a3
  says: a slashing proof flags the filler as slashed and logs the caller as reporter
  for:
  - what
  - notes
- id: burn
  bytecode: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  has: 73deaddeaddeaddeaddeaddeaddeaddeaddeaddead5af1
  says: the slashing routine sends part of the filler's ETH stake to the burn address
  for:
  - what
  - justification
  - notes
- id: filler-0
  call: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  data: "0x82091a6b0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000089920a7e4e139ea0546b68e157beb21a88bcfa31000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000493e00000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000000708ce010e60afedb22717bd63192f54145a3f965a33bb82d2c7029eb2ce1e20826400000000000000000000000000000000000000000000000000000000000003840000000000000000000000000000000000000000000000000000000000000040"
  says: filler 0 is registered with key 0x89920a7e4e139ea0546b68e157beb21a88bcfa31
  for:
  - evidence-2
  - notes
- id: filler-1
  call: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  data: "0x82091a6b0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: no filler 1 is registered
  for:
  - evidence-2
  - notes
- id: key-unused
  nonce: "0x89920a7e4e139ea0546b68e157beb21a88bcfa31"
  is: 0
  says: the filler key has never sent a transaction
  for:
  - notes
- id: no-stake
  call: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  data: "0x7a6d0ceb0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: filler 0 has no stake at the block
  for:
  - evidence-2
  - justification
  - notes
- id: owner
  call: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  fn: owner()(address)
  is: "0x70e02cb838e0706a8eebbb5efbd331bcadba915f"
  says: the contract has one owner, 0x70e02cb8
  for:
  - notes
- id: sample
  tx: "0x81b08cef43d63468b43cf6db5243b2179dc532038ab909a0781774a0350a9146"
  to: "0x0483e9fa69cb9d91b834036117e6a5768a18a421"
  ok: true
  says: the owner published filler vouchers with publishVouchers
  for:
  - evidence-3
  - notes
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-4743, Grok"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the slashing entries recover the filler's signature and compare it with its stored key, 1626ba7e is absent, and filler 0 has no stake at the block"
  claims: "a3a1bf5aaa581fff75be239c6c4e89ee84cd9cd3634d769904803fb35afc9695"
related: []
---

## What happens

Fillers register a key and stake to publish signed vouchers. Three functions slash a filler on proof made of its own signatures, recovered with ecrecover. A filler whose key takes real code first makes every such proof fail and keeps its stake; the reporter and users who relied on it lose.

## Evidence

- [The slashing check](https://etherscan.io/address/0x0483e9fa69cb9d91b834036117e6a5768a18a421#code) accepts only a signature that recovers to the filler's stored key; the code has no ERC-1271 path and no upgrade.
- The [contract](https://etherscan.io/address/0x0483e9fa69cb9d91b834036117e6a5768a18a421) has one filler at the block, with no stake.
- Its [owner published vouchers](https://etherscan.io/tx/0x81b08cef43d63468b43cf6db5243b2179dc532038ab909a0781774a0350a9146) through it.

## Reviewer notes

### Mechanism

A voucher market with ERC-721 posts (version string 0.0.2-Alpha). Fillers register (0x853671f4, no owner check seen in the decompile), stake and publish vouchers. 0xe8123bd5 takes one signature, 0x5045a758 and 0x12680411 two (0x5045a758 also wants two calldata values to differ, revert 0x0b85c393, which reads as two conflicting signed statements). Each loads the filler (routine 0x46e1, which emits FillerSlashedFlagged with the caller), recovers each signature with the ecrecover precompile (routine 0x5984) and requires it to equal the filler record's key (0x47f6, revert 0x1256f4ab). The slash routine (0x4848) takes the filler's stake, divides it by ten and sends ETH to 0xdead. Under EIP-8151 a key with real code recovers to nothing, so every proof reverts and the filler keeps its stake; the filler gains, so it does not vouch. The owner can pause a filler, set a URI generator and transfer ownership; none of these replaces the proof. No proxy, no upgrade.

### Checks

- eth_getCode at block 26,680,000: 24,562 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,680,000: 0x70e02cb838e0706a8eebbb5efbd331bcadba915f
- Sourcify and Routescan for 0x0483e9fa69cb9d91b834036117e6a5768a18a421: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- The contract holds 57,990,000 wei. availableBalanceOfFiller(0) is 15,000,240; stakeOfFiller(0) is all zero.
- The census counts one caller and 30 recoveries in its window; the sample is the owner's publishVouchers.
- Ruled out: ERC-1271 (no 1626ba7e); an owner fix (no setter of the slashing check, no proxy).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block, on the lead's ruling that it is a PQ-15 shape.
- 2026-12-24: checked for #4743 by siriusthemaster:reader-4743 (Grok). Shape confirmed, re-rated CRITICAL to MEDIUM. The rubric for voided-by-migration rates CRITICAL only when people who did nothing lose funds. At block 26,680,000 filler 0 has no stake and the contract holds 57,990,000 wei and no USDT, so nobody loses funds if the filler key takes real code. Not only the owner calls it: the deployer 0x7e063b84 sent most calls, and 0x7af28841 and 0x1d17c0f9 called requestVoucher six times; 0x7af28841 received 2 USDT.
