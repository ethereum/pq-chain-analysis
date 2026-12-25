---
id: contract-223ca78d-rotate-signer-before-migrating
format: 2
title: 'Token gateway users cannot withdraw if its one validator''s account takes code'
status: candidate
severity: CRITICAL
justification: 'Users submit the validator''s signature; a validator with code cannot vouch there, and only validators add one.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x223ca78df868367d214b444d561b9123c018963a'
  code: bytecode
  code_url: https://etherscan.io/address/0x223ca78df868367d214b444d561b9123c018963a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
value:
  usd: 43131
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Sign in a new validator key with addValidator before the current validator's account takes real code.
evidence_level: bytecode
checks:
- id: numval
  call: '0x223ca78df868367d214b444d561b9123c018963a'
  fn: numValidators()(uint256)
  args: []
  is: '1'
  says: the gateway has one validator
  for:
  - justification
  - what
- id: isval
  call: '0x223ca78df868367d214b444d561b9123c018963a'
  fn: checkValidator(address)(bool)
  args:
  - '0x8efd82f00b86702186d7ce5849de1d565ad2ec75'
  is: 'true'
  says: the key recovered in past withdrawals is the validator
  for:
  - action
  - justification
  - what
- id: withdraw-msg
  bytecode: '0x223ca78df868367d214b444d561b9123c018963a'
  has: 4d657373616765206e6f74207369676e656420627920612076616c696461746f
  says: withdrawals revert when the recovered signer is not a validator
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: quorum-msg
  bytecode: '0x223ca78df868367d214b444d561b9123c018963a'
  has: 4e6f74207369676e656420627920656e6f7567682076616c696461746f7273
  says: validator changes need signatures of enough validators
  for:
  - action
  - evidence-1
  - justification
- id: addval
  selector: '0x223ca78df868367d214b444d561b9123c018963a'
  fn: addValidator(address,uint8[],bytes32[],bytes32[])
  says: a function adds a validator from signatures
  for:
  - action
  - evidence-1
  - justification
- id: deposit
  selector: '0x223ca78df868367d214b444d561b9123c018963a'
  fn: depositERC20(uint256,address)
  says: users deposit tokens into the gateway
  for:
  - what
  - whose
- id: bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x223ca78df868367d214b444d561b9123c018963a'
  is: '72888505030000000000'
  says: the gateway holds 72.89 BNB at the block
  for:
  - what
  - whose
- id: bnb-2020
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x223ca78df868367d214b444d561b9123c018963a'
  is: '72888505030000000000'
  at: 9565000
  says: the same BNB balance in March 2020
  for:
  - what
- id: withdraw-needs-return
  bytecode: '0x223ca78df868367d214b444d561b9123c018963a'
  has: 3d6020811015610aaf57600080fd5b50511515610b0757
  says: after withdrawERC20's token.transfer the code reverts unless RETURNDATASIZE >= 32 and the returned word
    is true
  for:
  - what
- id: bnb-transfer-no-return
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  data: '0xa9059cbb0000000000000000000000008efd82f00b86702186d7ce5849de1d565ad2ec750000000000000000000000000000000000000000000000000000000000000001'
  from: '0x223ca78df868367d214b444d561b9123c018963a'
  is: 0x
  says: BNB's transfer, called by the gateway, succeeds and returns no data
  for:
  - what
- id: pay-caller
  bytecode: '0x223ca78df868367d214b444d561b9123c018963a'
  has: 7fa9059cbb000000000000000000000000000000000000000000000000000000008152336004820152
  says: the token withdrawal calls transfer with the caller (CALLER) as recipient
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-223ca78d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and the value line: the gateway''s only priced holding (72.89 BNB, $43k) cannot be withdrawn
    even today, because BNB''s transfer returns no data and withdrawERC20 reverts without a 32-byte true return;
    the card should say these funds are already stuck and a validator migration would lock only tokens deposited
    later, not the $43k it shows. (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A token gateway (unverified, decompiled): withdrawals pay msg.sender only on a signature that
    ecrecover maps to a stored validator, and there is one validator, 0x8efd...ec75, recovered in 44 past withdrawals;
    addValidator needs that validator''s signature (the owner alone is refused). If the validator takes real code,
    withdrawals stop: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, a candidate on bytecode
    evidence. The refuter objected that the 72.89 BNB held cannot be withdrawn even today: withdrawERC20 reverts
    unless the token''s transfer returns a 32-byte true, and BNB''s transfer returns no data. The reader agreed
    and corrected the second sentence with the refuter''s two checks; impact funds-locked stays for tokens that
    withdraw normally. Who holds the validator key and whether anyone runs the gateway stay open questions.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One validator (numValidators 1, checkValidator true); withdrawals and addValidator's threshold loop read only the validator map (slot 3), no owner bypass; BNB transfer returns no data"
  claims: "06dfb90db4b0f47d189a21780308bc349ecc8061ba72156eabbab001f182ac14"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The operator's key is fixed, or its setter recovers the same keys it replaces, and the payout is sent by users: the entry point takes any caller or pays the caller (the added open-call or pay-caller check). Under the amended text that is the third-party case: the users who lose send the transaction, and the operator's key accounts run no code there to vouch. It stays a migration notice at INFORMATIONAL, since nothing breaks unless a key holder takes real code."
  claims: "6f889d5f9dd9e3d46657cec74b4a9a3cea3b348742e4c8d651520c409318c7f9"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "77c60a36423307a4655e08ae26406ac566668f644743b083023dc9e18a7d8ce4"
related: []
---

## What happens

This gateway pays withdrawals to the caller only on a signature that recovers to its one stored validator. If that validator's account takes real code, it recovers nothing in the user's transaction, and adding a validator needs its signature too, so withdrawals stop. EIP-7702 still works.

## Evidence

- The [code](https://etherscan.io/address/0x223ca78df868367d214b444d561b9123c018963a#code) refuses a withdrawal 'not signed by a validator' and adds validators only when enough validators sign.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompilation. withdrawETH, withdrawERC20, withdrawERC721 and the ERC721X withdrawal take a 66-byte signature, recover its signer with ecrecover and require that signer to be in the validator map; otherwise they revert with 'Message not signed by a validator'. They then pay msg.sender and bump its nonce. addValidator and removeValidator take arrays of v, r, s, require 'Not enough votes' against a threshold of numValidators, and revert 'Not signed by enough validators' when a signature is not from a validator. numValidators() is 1 and checkValidator(0x8efd...ec75) is true at the block; that address is the one recovered in 44 past withdrawals. Calling addValidator with no signatures reverts, also from the owner, so the owner cannot replace the validator alone. removeValidator requires more than one validator. The BNB balance (72.89 BNB) is the same at blocks 9,565,000 and 26,438,999. Amended text: the token withdrawal pays the caller (pay-caller), so the user sends it; the validator's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner shortcut: addValidator and removeValidator with no signatures revert from the owner 0x620118ad98f2f2c02c823edf96555f8c6494c163 ('Incorrect number of params'); the owner passes checkValidator but the withdrawals read the validator map.
- Ruled out: an ERC-1271 path for a validator with code: none in the bytecode's selectors.

### Questions

- Who holds the validator key 0x8efd82f00b86702186d7ce5849de1d565ad2ec75, and is the gateway still operated? No transaction called it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
