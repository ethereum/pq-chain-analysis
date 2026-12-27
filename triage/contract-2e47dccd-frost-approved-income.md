---
id: contract-2e47dccd-frost-approved-income
format: 2
title: A Bitcoin pool's income rules rest on one signing group's recoverable key
status: candidate
severity: MEDIUM
justification: Three forged keys pay the income to the forger; post-quantum accounts for the two custodians end it.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the two custodians in the registry with accounts that check post-quantum signatures.
evidence_level: executed
checks:
- id: approver
  bytecode: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  has: "4e677e6d523981d7c810a0af008dc4aeda64787c"
  says: "the approval contract is a constant of this code"
  for: [what, evidence-1, notes]
- id: group
  call: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: threshold()(uint256)
  is: 2
  says: "two participants sign as one key"
  for: [what, notes]
- id: sent
  tx: "0xaa7cc1df4d7c4763896b5000c7efb6e9ebbe2d0b4ed391827de959edef88b092"
  to: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  ok: true
  says: "the operation went through"
  for: [evidence-2]
- id: approved
  call: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  data: "0xd27a05f9000000000000000000000000e0257a443f0f5c6faf4c7ebfbb36382a969e29b5d34508f66c6e493b4342c9258f3941f1b60fde28b844d0fcc5c1d30808ef89df"
  from: "0x46cbf0964bce33b818bc08e9224bec1e99e9496a"
  at: 26603264
  is: "0x"
  says: "the operation passes one block before it was sent, with the group's approval recorded"
  for: [what, evidence-2, notes]
- id: not-approved
  call: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  data: "0xd27a05f9000000000000000000000000e0257a443f0f5c6faf4c7ebfbb36382a969e29b5d34508f66c6e493b4342c9258f3941f1b60fde28b844d0fcc5c1d30808ef89df"
  from: "0x46cbf0964bce33b818bc08e9224bec1e99e9496a"
  at: 26603264
  override:
    "0x4e677e6d523981d7c810a0af008dc4aeda64787c":
      stateDiff:
        "0x72db732903e81eca881c2740ccc241d7e6069e5c76329f974105f17d8a6d9fbd": "0x0000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xf354d336"
  says: "the same call is refused once that approval is taken out of the approval contract"
  for: [what, evidence-2, notes]
- id: holds
  call: "0xf94e45d79384df125c8b33118188be9a754364c4"
  fn: balanceOf(address)(uint256)
  args: ["0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"]
  is: 340550000000
  says: "the vault holds pool shares worth 34 satoshi at 18 decimals"
  for: [what, notes]
- id: fork-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/d0a9933d5064d74835c63ec404560475ed62079d/frost-income/README.md
  says: "a forged approval alone is refused; with both custodians' acknowledgements the forger claims a day's income"
  for: [what, evidence-3, justification, notes]
- id: switch-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/d0a9933d5064d74835c63ec404560475ed62079d/frost-income/README.md#new-custodians-end-it
  says: "with two contract accounts as new custodians, the forged payout is refused and a staker still claims the income"
  for: [justification, action, notes]
- id: custodian-1
  code: "0xba3d60883b35eb8836b38af0d4780833805bf5be"
  is: empty
  says: "the first custodian is a plain account"
  for: [notes]
- id: custodian-1-key
  nonce: "0xba3d60883b35eb8836b38af0d4780833805bf5be"
  min: 1
  says: "it has sent transactions, so its public key is known"
  for: [justification, notes]
- id: custodian-2-key
  nonce: "0x200e2e1cefd40708a43fa4ec88d6c9c3fcbebc58"
  min: 1
  says: "so has the second"
  for: [justification, notes]
- id: no-setter
  selector: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  fn: "transferOwnership(address)"
  absent: true
  says: "the vault has no owner to hand over"
  for: [justification, action]
- id: registry-fixed
  bytecode: "0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad"
  has: "7c399e6c6dbfc361fd7f8e3eaf1fe1e70882cc5e"
  says: "the custodian registry is a constant of the code too"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-4e677e6d-frost-approved-withdrawal]
---

## What happens

This vault holds the fee income of a Bitcoin pool and pays it to stakers. Its settings and each day's distribution need an approval that a 2-of-2 signing group gives with one secp256k1 key. A quantum attacker with that key and the two custodians' account keys can pay the income to itself.

## Evidence

- The [code](https://etherscan.io/address/0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad#code) uses up an approval of the [approval contract](https://etherscan.io/address/0x4e677e6d523981d7c810a0af008dc4aeda64787c#code) before it acts.
- [The approved operation](https://etherscan.io/tx/0xaa7cc1df4d7c4763896b5000c7efb6e9ebbe2d0b4ed391827de959edef88b092) that set the vault's income source uses up an approval of that contract; with the approval taken out, the same call is refused.
- [On a fork](https://github.com/ethereum/pq-chain-analysis/blob/d0a9933d5064d74835c63ec404560475ed62079d/frost-income/README.md), a forged approval with both custodians' acknowledgements paid a day's income to the forger; the approval alone was refused.

## Reviewer notes

### Mechanism

Part of the Bitcoin custody system whose approval contract, 0x4e677e6d, is a card of its own (contract-4e677e6d-frost-approved-withdrawal). A 2-of-2 FROST group signs one secp256k1 Schnorr signature over an operation; the coordinator 0x1e7aaacb checks it and 0x4e677e6d records the operation as approved, for one named contract to use once. Three kinds of call use an approval here: approving a token, setting the two addresses income comes from, and starting a day's distribution, which also adds reimbursements owed to named accounts (claimReimbursement pays them). Each also asks the custodian registry 0x7c399e6c for an acknowledgement of the operation by both custodians, sent from their own accounts, so a forger needs those two account keys as well. Rated MEDIUM (exposure rubric): the custodians are a second lock that two parties can change. The registry asks only who sends an acknowledgement, and with the group's approval and both acknowledgements it takes new custodians, contract accounts included; the approval alone is refused. On the fork, once two new accounts had replaced the custodians, the old keys no longer paid the forger and a staker claimed the day's income. Moving the custodians' present accounts to post-quantum authorisation does the same without a change here. The group's own key stays forgeable, but an approval alone pays nothing.

### Checks

- eth_getCode at block 26,720,000: 16,492 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify and Etherscan for 0x2e47dccdeb2b28dc7a2671db3fd2238a67c49cad: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- Read from the decompiled bytecode and from the traces of the transactions; no source is verified.
- The system is small: 826 satoshi of shares in all at the block, and the group's deployer and two participants have sent every approved operation.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: reported for #5792: this contract began to use the group's approvals after the block #247 was scanned to.
- 2026-12-27: the open question answered on a fork (what a forged approval pays out); severity, impact and action filled. MEDIUM, not CRITICAL like contract-4e677e6d: there nothing but the group's key stands in the way.
