---
id: ownbitmultisig-ac48c371-owner-ecdsa-keys
format: 2
title: "A quantum attacker with two owner keys empties this Ownbit wallet"
status: candidate
severity: CRITICAL
justification: "Two forged keys take everything; nobody can change the signers, and it isn't shown whose money it is."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xac48c3712cc677d59566c37e6eb5eccccd207d1b"
  name: "OwnbitMultiSig"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xac48c3712cc677d59566c37e6eb5eccccd207d1b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1226289
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the signers move the money to a wallet that checks post-quantum signatures, before a quantum computer can forge theirs."
evidence_level: executed
checks:
- id: recover
  source: "0xac48c3712cc677d59566c37e6eb5eccccd207d1b"
  file: OwnbitMultiSig.sol
  line: 167
  has: "ecrecover(message, vs[i]+27, rs[i], ss[i])"
  says: "each signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: once
  source: "0xac48c3712cc677d59566c37e6eb5eccccd207d1b"
  file: OwnbitMultiSig.sol
  line: 70
  has: "isOwner[_owners[i]] = true;"
  says: "only the constructor writes the owners"
  for: [evidence-3, justification]
- id: owners
  call: "0xac48c3712cc677d59566c37e6eb5eccccd207d1b"
  fn: getOwners()(address[])
  is: ["0x3b221ec25ecf0363248f2873feca92d3fb001b23", "0xa905a19a37ccb071a2cc2e5ec89a506865fa5b7d"]
  says: "the owners"
  for: [what]
- id: threshold
  call: "0xac48c3712cc677d59566c37e6eb5eccccd207d1b"
  fn: getRequired()(uint256)
  is: 2
  says: "signatures a payment needs"
  for: [what, evidence-1, justification]
- id: held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xac48c3712cc677d59566c37e6eb5eccccd207d1b"]
  is: 1227639826105
  says: "the wallet's USDT, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620001e4620000715f395f5f620001e45f5f73ac48c3712cc677d59566c37e6eb5eccccd207d1b5af162000035573d5f5f3e3d5ffd5b62000024620002555f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af16200006c573d5f5f3e3d5ffd5b60205ff30117367200000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000011dd50926b900000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e3f3788f2b73702345c0664c55e34bde24a890d9c6a0e73341d10e315aa9607f679dcd7dea505e821d3c5d5b2b06220fccde22a09716f15966de5bf969fe3fb600000000000000000000000000000000000000000000000000000000000000026db01dc9657e4954f32396f24f3ed5ea04741b02545230b3bf45a55f01345d134c230052a567245e05541e38c5f1d9401d507ec09dc0ae916092d198abe04e2870a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0xac48c3712cc677d59566c37e6eb5eccccd207d1b":
      stateDiff:
        "0x82a3ab258626feea2dde11f4623ba83f8ea125ccfa4850dba05a4719a41db208": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xef315bd0c78255fc0916f950d4a31eae9471cc89204c32d46ed24ce620c8101b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000011dd50926b9"
  says: "with two test keys listed as signers, their signatures send the wallet's whole USDT to the attacker"
  for: [what, evidence-2, justification, action]
- id: one-short
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000184620000715f395f5f620001845f5f73ac48c3712cc677d59566c37e6eb5eccccd207d1b5af162000035573d5f5f3e3d5ffd5b62000024620001f55f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af16200006c573d5f5f3e3d5ffd5b60205ff30117367200000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000011dd50926b900000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001e3f3788f2b73702345c0664c55e34bde24a890d9c6a0e73341d10e315aa9607f00000000000000000000000000000000000000000000000000000000000000016db01dc9657e4954f32396f24f3ed5ea04741b02545230b3bf45a55f01345d1370a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0xac48c3712cc677d59566c37e6eb5eccccd207d1b":
      stateDiff:
        "0x82a3ab258626feea2dde11f4623ba83f8ea125ccfa4850dba05a4719a41db208": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xef315bd0c78255fc0916f950d4a31eae9471cc89204c32d46ed24ce620c8101b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one signature fewer the payment is refused"
  for: [evidence-2]
- id: same-twice
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620001e4620000715f395f5f620001e45f5f73ac48c3712cc677d59566c37e6eb5eccccd207d1b5af162000035573d5f5f3e3d5ffd5b62000024620002555f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af16200006c573d5f5f3e3d5ffd5b60205ff30117367200000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000011dd50926b900000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002e3f3788f2b73702345c0664c55e34bde24a890d9c6a0e73341d10e315aa9607fe3f3788f2b73702345c0664c55e34bde24a890d9c6a0e73341d10e315aa9607f00000000000000000000000000000000000000000000000000000000000000026db01dc9657e4954f32396f24f3ed5ea04741b02545230b3bf45a55f01345d136db01dc9657e4954f32396f24f3ed5ea04741b02545230b3bf45a55f01345d1370a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0xac48c3712cc677d59566c37e6eb5eccccd207d1b":
      stateDiff:
        "0x82a3ab258626feea2dde11f4623ba83f8ea125ccfa4850dba05a4719a41db208": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "one signature given twice does not count as two"
  for: [notes]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620001e4620000715f395f5f620001e45f5f73ac48c3712cc677d59566c37e6eb5eccccd207d1b5af162000035573d5f5f3e3d5ffd5b62000024620002555f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af16200006c573d5f5f3e3d5ffd5b60205ff30117367200000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000011dd50926b900000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e3f3788f2b73702345c0664c55e34bde24a890d9c6a0e73341d10e315aa9607f679dcd7dea505e821d3c5d5b2b06220fccde22a09716f15966de5bf969fe3fb600000000000000000000000000000000000000000000000000000000000000026db01dc9657e4954f32396f24f3ed5ea04741b02545230b3bf45a55f01345d134c230052a567245e05541e38c5f1d9401d507ec09dc0ae916092d198abe04e2870a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test keys on the list, the same call is refused"
  for: [notes]
- id: payer-owners
  call: "0x0d2fa638754b9d50239139d4d5cebf32f5ae0125"
  fn: "getOwners()(address[])"
  is: ["0xdd0da82345d576908dc1d219ce94e4f6f45c57b7", "0x3a84a63c1d324af8808785470271884602b0667f", "0xa905a19a37ccb071a2cc2e5ec89a506865fa5b7d"]
  at: 12177932
  says: "the wallet that paid in has three owners, and 0xa905a19a is an owner of both"
  for: [notes]
- id: payer-needs-all
  call: "0x0d2fa638754b9d50239139d4d5cebf32f5ae0125"
  fn: "getRequired()(uint256)"
  is: 3
  at: 12177932
  says: "it pays only when all three sign, so 0xa905a19a signed the payment"
  for: [justification, notes]
- id: paid-in
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000d2fa638754b9d50239139d4d5cebf32f5ae0125", "0x000000000000000000000000ac48c3712cc677d59566c37e6eb5eccccd207d1b"]
  from: 12177933
  to: 12177933
  count: 1
  says: "that wallet sent this one 1,227,539.83 USDT"
  for: [justification, notes]
- id: paid-in-first
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000d2fa638754b9d50239139d4d5cebf32f5ae0125", "0x000000000000000000000000ac48c3712cc677d59566c37e6eb5eccccd207d1b"]
  from: 12177925
  to: 12177925
  count: 1
  says: "and 100 USDT before it; the two make up the whole balance"
  for: [notes]
- id: not-a-proxy
  storage: "0xac48c3712cc677d59566c37e6eb5eccccd207d1b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: no-upgrade-to
  selector: "0xac48c3712cc677d59566c37e6eb5eccccd207d1b"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0xac48c3712cc677d59566c37e6eb5eccccd207d1b"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, notes]
- id: no-owner
  selector: "0xac48c3712cc677d59566c37e6eb5eccccd207d1b"
  fn: "owner()"
  absent: true
  says: "it has no owner function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0xac48c3712cc677d59566c37e6eb5eccccd207d1b"
  has: "5af4"
  absent: true
  says: "it never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: payer-inflow-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000681d8db095565fe8a346fa0277bffde9c0edbbf", "0x0000000000000000000000000d2fa638754b9d50239139d4d5cebf32f5ae0125"]
  from: 12166557
  to: 12166557
  count: 1
  says: "the paying wallet got 692,466.72 USDT from 0x0681d8db"
  for: [notes]
- id: payer-source-1
  nonce: "0x0681d8db095565fe8a346fa0277bffde9c0edbbf"
  min: 4471573
  at: 12166557
  says: "0x0681d8db had sent 4,471,573 transactions by then: it pays out for many"
  for: [notes]
- id: payer-inflow-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008f22f2063d253846b53609231ed80fa571bc0c8f", "0x0000000000000000000000000d2fa638754b9d50239139d4d5cebf32f5ae0125"]
  from: 12166622
  to: 12166622
  count: 1
  says: "the paying wallet got 535,173.11 USDT from 0x8f22f206"
  for: [notes]
- id: payer-source-2
  nonce: "0x8f22f2063d253846b53609231ed80fa571bc0c8f"
  min: 192706
  at: 12166557
  says: "0x8f22f206 had sent 192,706 transactions by then: it pays out for many"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [ownbitmultisig-ac48c371-wallets-fixed-signers]
---

## What happens

This Ownbit wallet pays out when two of its two owners sign with ECDSA, and anyone may submit the signatures. Its owners can never be changed. A quantum attacker who recovers two keys sends everything it holds to itself.

## Evidence

- [_validSignature](https://etherscan.io/address/0xac48c3712cc677d59566c37e6eb5eccccd207d1b#code) recovers each signature with ecrecover and requires two distinct owners.
- In a simulation, two test keys send all 1,227,640 USDT of [the wallet](https://etherscan.io/address/0xac48c3712cc677d59566c37e6eb5eccccd207d1b) to the attacker; with one signature fewer it fails.
- [The code](https://etherscan.io/address/0xac48c3712cc677d59566c37e6eb5eccccd207d1b#code) sets the owners once, at deployment, and has no function that changes them.

## Reviewer notes

### Mechanism

spendERC20 (OwnbitMultiSig.sol 130) hashes the wallet, the token, the recipient, the amount and a counter, recovers each signature (167) and transfers the tokens. The attacker signs a payment to itself and sends it from any account.

Nobody administers the wallet: no owner change and no upgrade. Rated CRITICAL (exposure rubric, step 4): the one thing left to the signers is to pay the money out, and that is a fix only if the money is theirs, which nothing shows.

### Checks

- eth_getCode at block 26,732,540: 5,011 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0xac48c3712cc677d59566c37e6eb5eccccd207d1b: verified, name OwnbitMultiSig
- value at block 26,732,540: 0.00 ETH + 2 priced tokens = $1,226,289
- Who paid in: another wallet that needs three owners, one of whom owns this wallet too (checks `payer-owners`, `payer-needs-all`, `paid-in`). That shows who kept the money before, not whose it is. The paying wallet got all of it from two accounts with hundreds of thousands to millions of transactions, which look like an exchange's (`payer-inflow-1`, `payer-inflow-2`). Nothing names who ordered that.

### Questions

Is the money the signers' own, or deposits of other people? The chain does not show it. A check that shows it is the signers' own makes the card MEDIUM.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: MEDIUM to CRITICAL: `whose` is open and nobody can change the signers, so step 4 decides (the census on #6482, 2026-12-29 17:20).
- 2026-12-29: CRITICAL to MEDIUM by step 3: checks show that a signer controls the account the money came from, so `whose` is operator (the census on #6497, 2026-12-29 18:55).
- 2026-12-29: checks for no owner and no upgrade.
- 2026-12-30: MEDIUM to CRITICAL with `whose` open, and back to triage/ without its confirmation, by the census's ruling (#6632): a payment from another wallet of the same signers counts only if that wallet's own money is shown to be theirs, and it is not (step 4).
