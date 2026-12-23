---
id: nashsavingsledgeraave-0c432335-signed-shortcut-lost
format: 2
title: Nash savings users with real code can no longer sign balance debits
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a user who moves to real code; that user can still withdraw directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c432335a0f4280d348e5ff865e02cc5e9562b3d'
  name: NashSavingsLedgerAave
  code: verified
  code_url: https://etherscan.io/address/0x0c432335a0f4280d348e5ff865e02cc5e9562b3d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5f6161e2db9b73100e3e651b038b5acd9e0ff3ec'
value:
  usd: 49940
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to withdraw their balance with withdraw() before moving their accounts to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0c432335a0f4280d348e5ff865e02cc5e9562b3d'
  file: contracts/NashSavingsLedgerAave.sol
  line: 178
  has: require(ecrecover(message, update.v, update.r, update.s) == update.user, "Invalid signature");
  says: a debit is accepted only if ecrecover returns the user it names
  for:
  - evidence-1
  - justification
  - what
- id: positive
  source: '0x0c432335a0f4280d348e5ff865e02cc5e9562b3d'
  file: contracts/NashSavingsLedgerAave.sol
  lines:
  - 162
  - 169
  has: update.deltas[0] >= 0 &&
  says: updates that only add to a balance skip the signature
  for:
  - evidence-1
- id: update
  source: '0x0c432335a0f4280d348e5ff865e02cc5e9562b3d'
  file: contracts/NashSavingsLedgerAave.sol
  lines:
  - 216
  - 225
  has: verifyProof(update, user[0]);
  says: updateBalances, owner only, verifies each update against its user
  for:
  - what
- id: withdraw
  source: '0x0c432335a0f4280d348e5ff865e02cc5e9562b3d'
  file: contracts/NashSavingsLedgerAave.sol
  lines:
  - 291
  - 320
  has: readUser(user, userStates[msg.sender]);
  says: withdraw lets the caller take its own ledger balance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: alloc
  storage: '0x0c432335a0f4280d348e5ff865e02cc5e9562b3d'
  slot: '0x1'
  is: '0x00000000000000000000f7930000000000000000000000000000000000000000'
  says: the total credited to users at the block
  for:
  - what
- id: alloc-old
  storage: '0x0c432335a0f4280d348e5ff865e02cc5e9562b3d'
  slot: '0x1'
  at: 13000000
  is: '0x00000000000000000000f7930000000000000000000000000000000000000000'
  says: the same total at block 13,000,000
  for:
  - notes
- id: users-total
  call: '0x0c432335a0f4280d348e5ff865e02cc5e9562b3d'
  fn: calcAmounts(uint256[5])(uint256[5])
  args:
  - - 0
    - 63379
    - 0
    - 0
    - 0
  is:
  - 0
  - 75564
  - 0
  - 0
  - 0
  says: users' credited principal converts to 75,564 units at the 6-decimal scale
  for:
  - what
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c432335a0f4280d348e5ff865e02cc5e9562b3d'
  is: 49990000000
  says: the contract holds 49,990 USDT as plain USDT
  for:
  - what
- id: ausdt-none
  call: '0x3ed3b47dd13ec9a98b44e6204a523e766b225811'
  fn: scaledBalanceOf(address)(uint256)
  args:
  - '0x0c432335a0f4280d348e5ff865e02cc5e9562b3d'
  is: 0
  says: the contract has no aUSDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c432335, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose/value: users'' ledger balances total about 0.08 DAI; the $49,940 shown is 49,990 USDT held
    as plain USDT, which no user''s balance covers and withdraw() cannot pay out (deposit() reverts). The card should
    say users are owed under $1 and that the held value is not what users can withdraw (the card was edited after
    this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nash''s savings ledger on Aave: the owner''s updateBalances lowers a user''s ledger balance only
    with that user''s signature recovered by ecrecover in verifyProof, while withdraw lets the user take its own
    balance with no signature. A user whose account takes real code loses only the signed debit: a migration notice
    (PQ-19), re-rated from the old LOW to INFORMATIONAL. The refuter objected that the card''s value was misleading;
    the reader agreed and corrected it: the third sentence now says users are credited far less than the 49,990
    USDT held outside Aave (no aUSDT held), with the refuter''s three checks added, and the notes say no user balance
    covers that USDT and whose it is stays open. The model check noted the ledger''s unit is not USDT; the reader
    removed the unit from the notes.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyProof (NashSavingsLedgerAave.sol:178) needs the named user's ecrecover for owner debits; withdraw (291-320) lets that user exit directly with no signature"
  claims: "33c7a6a698f8c014244aeb25c637a44681f372ba47ba32e1d21ca2942d10ed40"
related: []
---

## What happens

Nash's owner lowers a user's ledger balance only with that user's ECDSA signature; a user can also withdraw directly. A user whose account takes real code can no longer sign that debit; an EIP-7702 delegation keeps working. Users are credited far less than the 49,990 USDT it holds outside Aave.

## Evidence

- [verifyProof](https://etherscan.io/address/0x0c432335a0f4280d348e5ff865e02cc5e9562b3d#code) requires ecrecover to return the user named in a balance update that lowers a balance.
- [withdraw](https://etherscan.io/address/0x0c432335a0f4280d348e5ff865e02cc5e9562b3d#code) pays the caller from its own ledger balance with no signature.

## Reviewer notes

### Mechanism

updateBalances (owner only, lines 216-256) reads each named user's state and calls verifyProof (lines 161-179). If every delta is non-negative no signature is checked; otherwise ecrecover over the deltas and the user's nonce must equal update.user. withdraw (lines 291-323) lets msg.sender withdraw its own ledger balance directly from Aave. The total credited to users is packed in allocatedFunds (slot 1), which reads the same at blocks 13,000,000 and 26,438,999, and which calcAmounts converts to 75,564 base units (under one whole token at 6 or 18 decimals). The 49,990 USDT the contract holds is plain USDT, not in Aave (no aUSDT), so no user balance covers it and withdraw cannot pay it out; whose it is stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verifyProof has none (lines 161-179).
- Ruled out: a lock: withdraw needs no signature, so a user with real code keeps its exit.
- Ruled out: a gas amount fixed in code: the recovery uses the Solidity ecrecover builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
