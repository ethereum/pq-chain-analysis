---
id: contract-fcf1e3fa-rotate-signer-before-migrating
format: 2
title: LOOM vault withdrawals stop if its one validator's account takes real code
status: candidate
severity: CRITICAL
justification: Users send their own validator-signed withdrawals and cannot make it vouch; only validator signatures
  change the set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  code: bytecode
  code_url: https://etherscan.io/address/0xfcf1e3fa575a313fd81fea2caa06269b49f1a528#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a8cae62949f5b28a7ae0f47c802f33fc8f68702'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
unfixed: third-party
action: Add a second validator key with the add-validator function before the current validator's account takes
  real code.
evidence_level: bytecode
checks:
- id: caller-sends
  call: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  data: '0x2cd2e930000000000000000000000000000000000000000000000371d55c3338dc11996f000000000000000000000000000000000000000000000000000000000000006000000000000000000000000042476f744292107e34519f9c357927074ea3f75d00000000000000000000000000000000000000000000000000000000000000420124e8a5a182a8c6338022cf6cf8f7a43be1ea2f5ea9074756d82769e9540e87df2a21bf16427d2cf38376f811aeefcb665412c40063e2b4ac72286377034ee4221c000000000000000000000000000000000000000000000000000000000000'
  from: '0x77290b72244bdb5065e9691a1694650dc9ac6f0a'
  at: 26041474
  is: '0x'
  says: the payout of block 26,041,475 passes when its caller 0x7729...6f0a sends it, at the block before it ran
  for: [what, justification]
- id: bound-to-sender
  call: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  data: '0x2cd2e930000000000000000000000000000000000000000000000371d55c3338dc11996f000000000000000000000000000000000000000000000000000000000000006000000000000000000000000042476f744292107e34519f9c357927074ea3f75d00000000000000000000000000000000000000000000000000000000000000420124e8a5a182a8c6338022cf6cf8f7a43be1ea2f5ea9074756d82769e9540e87df2a21bf16427d2cf38376f811aeefcb665412c40063e2b4ac72286377034ee4221c000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  at: 26041474
  reverts_with: Message not signed by a validator
  says: the same payout sent by any other address is refused, so the validator signs for the user who sends it
  for: [what, justification]
- id: balance
  call: '0x42476f744292107e34519f9c357927074ea3f75d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  is: '33551921872543379593837086'
  says: the contract holds about 33.55 million LOOM
  for:
  - what
- id: signed-msg
  bytecode: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  has: 4d657373616765206e6f74207369676e656420627920612076616c696461746f72
  says: the code rejects a signature whose signer is not a validator
  for:
  - evidence-1
  - what
- id: validator
  call: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  data: '0x797327ae000000000000000000000000c662d58c3ba6060dc0bd0e655d21bcc63a50be9f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the recovered signer 0xc662... is a stored validator
  for:
  - evidence-1
  - evidence-3
  - what
- id: count
  call: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  data: '0x5d593f8d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the validator count read at slot 3 is 1
  for:
  - action
  - justification
  - what
- id: add-fn
  bytecode: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  has: 90b616c8
  says: the code has the function that adds a validator (selector 0x90b616c8)
  for:
  - action
  - justification
  - what
- id: remove-fn
  bytecode: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  has: c7e7f6f6
  says: the code has the function that removes a validator (selector 0xc7e7f6f6)
  for:
  - what
- id: votes
  bytecode: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  has: 4e6f7420656e6f75676820766f746573
  says: set changes need enough validator votes
  for:
  - action
  - what
- id: withdraw-tx
  tx: '0xd059539aeca7032865055dd94e900c32978be9e2edd138824113041451917143'
  to: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  ok: true
  says: a real payout call succeeded and sent LOOM to its caller
  for:
  - evidence-2
  - what
- id: validator-empty
  code: '0xc662d58c3ba6060dc0bd0e655d21bcc63a50be9f'
  is: empty
  says: the validator account has no code
  for:
  - evidence-3
- id: validator-nonce
  nonce: '0xc662d58c3ba6060dc0bd0e655d21bcc63a50be9f'
  is: 0
  says: the validator account has sent no transaction
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - what
- id: owner-loom
  call: '0xfcf1e3fa575a313fd81fea2caa06269b49f1a528'
  data: '0xc4e2c1e60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000042476f744292107e34519f9c357927074ea3f75d'
  from: '0x8a8cae62949f5b28a7ae0f47c802f33fc8f68702'
  reverts_with: 'LG: invalid token address'
  says: the owner's rescue function refuses the LOOM token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A LOOM vault with one validator key needs it rotated before real code. It holds 33.6 million LOOM
    and pays it out against a validator''s ECDSA signature. One validator is stored; changing the set also takes
    validator signatures. If its account takes real code, its signature stops counting; an EIP-7702 delegation keeps
    working. Add a second validator key with the add-validator function before the current validator''s account
    takes INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter unsure, objections kept as the reader''s
    notes, none a failing part: rechecked-later: the withdraw signature is bound to the caller and consumed with
    a per-caller counter, i.e. a voucher users hold; if signed receipts are outstanding after sidechain burns, PQ-15
    (rated) applies and this INFORMATIONAL notice is wrong; not checkable on Ethereum; whose: the card never says
    whose the 33.6M LOOM is (depositors'', released by the validator) and shows $0 because LOOM is unpriced; action:
    with one validator the lone key must sign the add call itself, so the card could say it needs that key''s signature.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the payout recovers a validator signature bound to its sender: it passes for its caller and reverts 'Message not signed by a validator' for any other (caller-sends, bound-to-sender); the one stored validator also approves set changes, so users cannot make it vouch and no direct setter replaces it: unfixed third-party. Every check re-ran ok."
  claims: "c342cde5ec1fb6d7ee18d35f3fdbfdd0938a9d202fd8f004ca62108c0234a2b1"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "d68f2ba29dad2ea814453e4c522e391a47ca00f99c93f6327574cc69f2bb0267"
related: []
---

## What happens

It holds 33.6 million LOOM and pays it to a user who sends a withdrawal signed with ECDSA by a stored validator. One validator is stored, and only validator signatures change the set. Users cannot make it vouch: if its account takes real code, no withdrawal or set change passes.

## Evidence

- [The contract's code](https://etherscan.io/address/0xfcf1e3fa575a313fd81fea2caa06269b49f1a528#code) rejects a signature unless it recovers to a stored validator.
- [A payout](https://etherscan.io/tx/0xd059539aeca7032865055dd94e900c32978be9e2edd138824113041451917143) sent 16,266 LOOM to its caller on 2026-09-23.
- [The validator](https://etherscan.io/address/0xc662d58c3ba6060dc0bd0e655d21bcc63a50be9f) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

Unverified code, read from heimdall's decompile (a lead) and checked against the bytecode. Selector 0x2cd2e930 (amount, signature, token) recovers a signature with ecrecover (all gas forwarded), requires the recovered address to be flagged in a mapping at slot 1 ('Message not signed by a validator'), requires token == the LOOM token stored at slot 6, then transfers LOOM to msg.sender (txs 0xd059...7143 and 0x6d20...8e19 show it). Selectors 0x90b616c8 and 0xc7e7f6f6 add and remove a validator when enough validators sign ('Not enough votes'); the set holds one validator (slot 3 = 1), so that validator's signature is what approves a change. The owner (slot 5) has transferOwnership, renounce and a token rescue that rejects LOOM.

### Checks

- Amended EIP-8151: a payout replayed from another address reverts 'Message not signed by a validator', so the signed
  message binds the sending user; users who withdraw send the transaction and cannot make the validator vouch, and the
  set changes only by validator signatures, which the lead's ruling on #3442 does not count as a setter (unfixed:
  third-party).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector in the code (checks no-1271, no-1271-legacy); the recovered address is looked up in a mapping.
- Ruled out: Fixed gas: the recovery staticcalls are preceded by GAS (offsets 0x10cd, 0x1400), so no amount is fixed.
- Ruled out: Owner exit: the owner's rescue function reverts for the LOOM token (check owner-loom), and no owner function in the decompile touches the validator set; the decompile is a lead.
- Ruled out: Signature held by another party: it is checked in the call that pays out, so not PQ-15.
- Ruled out: Not in a family: the dossier lists no other copy; the address was called twice in the 90 days to the block.

### Questions

- Whose is the LOOM held: depositors', or the operator's? Needs the logs of the deposit event (topic 0x91557346...), which the author cannot read.
- Who holds the validator key 0xc662...? Unknown, so the action is addressed to its holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: #3445: kept with unfixed: third-party; users send their own validator-signed withdrawals.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
