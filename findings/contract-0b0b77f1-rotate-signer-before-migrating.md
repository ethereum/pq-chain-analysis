---
id: contract-0b0b77f1-rotate-signer-before-migrating
format: 2
title: Payout vault's live operator stops verifying if its account takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the operator's account takes real code, and the owner re-keys the operator without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0b0b77f15370efa3a8138f19fde20067015d8456"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0b0b77f15370efa3a8138f19fde20067015d8456#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8eacebc4dd5416807f5491bee4354f3e0fdf9ab4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new operator before replacing the operator account's code; the owner can do it at once.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x0b0b77f15370efa3a8138f19fde20067015d8456"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout, where the address is pushed 20 bytes before GAS
  for: [what, evidence-1]
- id: payout-shape
  selector: "0x0b0b77f15370efa3a8138f19fde20067015d8456"
  fn: payout(bytes32,address,address,uint256)
  says: the code pays out against CLAIM_TYPEHASH signatures beside claimUsed(bytes32), per-address limits and a cold wallet
  for: [what]
- id: operator
  call: "0x0b0b77f15370efa3a8138f19fde20067015d8456"
  fn: operator()(address)
  is: "0xe58d54296937ad25462aaa028d24c8a40b486ed8"
  says: the stored operator at the block
  for: [what, evidence-2]
- id: operator-code
  code: "0xe58d54296937ad25462aaa028d24c8a40b486ed8"
  is: empty
  says: the operator's account is a plain key today, so it still signs
  for: [justification]
- id: owner-code
  code: "0x8eacebc4dd5416807f5491bee4354f3e0fdf9ab4"
  is: empty
  says: the owner is a plain key at the block, so it can re-key
  for: [justification]
- id: no-upgrade
  selector: "0x0b0b77f15370efa3a8138f19fde20067015d8456"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade selector, so the deployment is not upgradeable
  for: [upgradeable]
- id: setop-owner
  call: "0x0b0b77f15370efa3a8138f19fde20067015d8456"
  fn: setOperator(address)()
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x8eacebc4dd5416807f5491bee4354f3e0fdf9ab4"
  is: []
  says: the owner can replace the operator
  for: [notes, action]
- id: setop-other
  call: "0x0b0b77f15370efa3a8138f19fde20067015d8456"
  fn: setOperator(address)()
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x000000000000000000000000000000000000bEEF"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef"
  says: anyone else is refused
  for: [notes]
- id: not-paused
  call: "0x0b0b77f15370efa3a8138f19fde20067015d8456"
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L501
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: claim-shape
  selector: '0x0b0b77f15370efa3a8138f19fde20067015d8456'
  fn: claim(bytes32,address,address,uint256,uint256,bytes)
  says: claim is the entry that takes the operator's signature
  for: [what, evidence-1]
- id: claim-compare
  bytecode: '0x0b0b77f15370efa3a8138f19fde20067015d8456'
  has: '6005546001600160a01b0383811691161415'
  says: claim compares the recovered signer with slot 5, the value operator() returns, and reverts InvalidSignature (0x8baa579f) otherwise
  for: [what, evidence-1]
- id: claim-badsig
  call: '0x0b0b77f15370efa3a8138f19fde20067015d8456'
  fn: claim(bytes32,address,address,uint256,uint256,bytes)()
  args: ['0x00000000000000000000000000000000000000000000000000000000000000ab', '0x000000000000000000000000000000000000beef', '0x0000000000000000000000000000000000000000', 1, 9999999999, '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b']
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x8baa579f'
  says: a claim whose signature does not recover to the operator is refused with InvalidSignature
  for: [what, notes]
- id: payout-operator-only
  call: '0x0b0b77f15370efa3a8138f19fde20067015d8456'
  fn: payout(bytes32,address,address,uint256)()
  args: ['0x00000000000000000000000000000000000000000000000000000000000000ab', '0x000000000000000000000000000000000000beef', '0x0000000000000000000000000000000000000000', 1]
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x7c214f04'
  says: payout takes no signature but refuses any caller but the operator
  for: [notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares the recovered signer with operator() (claim-compare); a bad signature reverts InvalidSignature on the node; setOperator is owner-only; payout is the operator's own direct path"
  claims: "51ca9dca02b3cd3e5e1f3fb1be39df4301910722a98a161453949742c73b404c"
related: []
---

## What happens

An unverified payout vault pays claims against CLAIM_TYPEHASH signatures, one-use by claim hash, under per-address limits, with a cold wallet for sweeps. The stored operator signs the payouts and is a plain key at the block.

## Evidence

- The [code](https://etherscan.io/address/0x0b0b77f15370efa3a8138f19fde20067015d8456#code) carries `claim`, which recovers a CLAIM_TYPEHASH signature and requires the stored operator, beside `payout` and `setOperator(address)`.
- `operator()` reads 0xe58d5429…6ed8, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0x0b0b77f15370efa3a8138f19fde20067015d8456)).

## Reviewer notes

### Mechanism

claim (0xe82f1f83) takes a claim id, a recipient, a token, an amount, a deadline and a signature: it rebuilds the CLAIM_TYPEHASH digest under the EIP-712 domain, recovers it with ecrecover and requires the operator stored in slot 5 (InvalidSignature 0x8baa579f otherwise), marks the claim used, applies the per-address daily limit and pays. payout (0x40104763) does the same payment for a call from the operator itself, with no signature. setOperator is owner-only; ownership moves in two steps. Under EIP-8151 an operator whose account takes real code stops signed claims, while the operator can still pay through payout and the owner can set a new operator; both roles are plain keys at the block.

### Checks

- eth_getCode at block 26,590,000: 6,365 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source.
- limits and spentToday read their defaults; paused() false; value $0.
- Only the owner re-keys the operator (setOperator from the owner runs, from anyone else reverts OwnableUnauthorizedAccount). claim with a signature that does not recover to the operator reverts InvalidSignature, and payout refuses any caller but the operator.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the signed entry is claim, compared with operator(); payout is the operator's own direct path; question closed.
