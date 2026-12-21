---
id: contract-7c68b962-rotate-signer-before-migrating
format: 2
title: Signed sale vouchers stop working if the operator's key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator's account takes real code; the operator can add another signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  code: bytecode
  code_url: https://etherscan.io/address/0x7c68b962e029bc5365d9781fed954bdcd406f8ea#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw the operator's balance and add a second signer with setSigner before the operator's account moves
  to real code.
evidence_level: bytecode
checks:
- id: sigchk
  bytecode: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  has: 600260008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff161515148061166b57508361010001602081019061163c9190612bf3565b73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: after the ECDSA recovery, redeeming requires signers[recovered] (slot-2 mapping) or recovered equal to the
    voucher's address at offset 0x100
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  has: 5b60008054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146104e557600080fd5b600073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff161415610555576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161054c90613843565b60405180910390fd5b8060026000
  says: setSigner's body requires the caller to be the operator in slot 0, then writes the flag into the slot-2
    signer mapping
  for:
  - action
  - evidence-2
  - justification
- id: setsel
  selector: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  fn: setSigner(address,bool)
  says: the code dispatches setSigner(address,bool)
  for:
  - action
  - evidence-2
  - justification
- id: op
  call: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  fn: operator()(address)
  args: []
  is: '0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1'
  says: the operator is 0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sig
  call: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  fn: signers(address)(bool)
  args:
  - '0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1'
  is: true
  says: the operator's address is an approved signer
  for:
  - what
- id: eoa
  code: '0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1'
  is: empty
  says: the operator's account has no code at the block
  for:
  - what
- id: tx
  tx: '0xa9fb944e366417143c685b588d133fa1465a82d34a1f869061f0660e4d7bc446'
  to: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  ok: true
  says: a buyer's redemption of a signed voucher (0xcdd69bdc) succeeded
  for:
  - evidence-3
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  is: 600000000000000
  says: the contract holds 0.0006 ETH
  for:
  - whose
- id: bal-op
  call: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  data: '0x73ef9154'
  from: '0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1'
  is: '0x000000000000000000000000000000000000000000000000000221b262dd80000000000000000000000000000000000000000000000000000000000000000000'
  says: the whole 0.0006 ETH is the operator's own withdrawable balance
  for:
  - whose
- id: recgas
  bytecode: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  has: 840390855afa
  says: the recovery call forwards all remaining gas
  for:
  - notes
- id: no1271
  bytecode: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: wd-transfer
  bytecode: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  has: 6000600760003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002054600660003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168152602001908152602001600020546108d79190613a37565b90503373ffffffffffffffffffffffffffffffffffffffff166108fc829081150290604051600060405180830381858888f1
  says: withdrawBalance sums the caller's slot-6 and slot-7 balances and sends them with a 2,300-gas transfer to
    the caller
  for:
  - action
- id: bal-slot6
  storage: '0x7c68b962e029bc5365d9781fed954bdcd406f8ea'
  slot: '0xc25c07550be8f49a21eaad40c1146c1d5e37aecd7ea34f17b33625f76516fc67'
  is: '0x000000000000000000000000000000000000000000000000000221b262dd8000'
  says: the operator's slot-6 balance is 0.0006 ETH
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7c68b962, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: the operator''s 0.0006 ETH leaves only via withdrawBalance, a 2,300-gas transfer to msg.sender,
    so impact should be funds-locked, not liveness; action: should also tell the operator to withdraw its balance
    before migrating, besides adding a signer with setSigner (the card was edited after this answer)'
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the voucher sale accepts vouchers
    signed with ECDSA by an approved signer; the only known signer is the operator''s own plain account, which can
    add another with setSigner. Corrections from the refuter''s objection: impact set to funds-locked, because the
    operator''s 0.0006 ETH leaves only through withdrawBalance, a 2,300-gas transfer; the action now also says to
    withdraw first (checks added).'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: vouchers need an ECDSA signature from an approved signer, the operator's own account; setSigner adds another key; and the operator's balance leaves only by a 2,300-gas transfer, so funds-locked is right. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "5ab82663a6fec0e6c6b1e6809bfbd910d8c59f4658687cc166b12c09db2b7b37"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: withdrawBalance pays the caller — the operator withdrawing its own balance sends the push itself, and a holder''s own withdrawal runs the holder''s code first, so the push arrives warm (the owners'' option-B ruling, #3455); the card names no receive code that cannot take the stipend even warm, and the voucher lock is covered by the operator rotating the voucher key with setSigner (PQ-17''s rotation case: buyers send the vouchers, so the key cannot vouch)'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing re-run check, and the option-B ground holds: withdrawBalance (0x5fd8c710) sweeps the caller's own slot-6/7 balance and pushes it to msg.sender, so the operator sends the push itself; the card names no receive code that cannot take the stipend even warm, and the voucher key is rotatable by setSigner behind a plain operator check, so PQ-17 is covered."
  claims: "5ab82663a6fec0e6c6b1e6809bfbd910d8c59f4658687cc166b12c09db2b7b37"
related: []
---

## What happens

Buyers redeem vouchers signed with ECDSA by an approved signer or by an address the voucher names. The operator's own key is the approved signer. If that account takes real code, its vouchers fail; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x7c68b962e029bc5365d9781fed954bdcd406f8ea#code): redeeming requires the recovered address to be an approved signer or the address the voucher names.
- [Bytecode](https://etherscan.io/address/0x7c68b962e029bc5365d9781fed954bdcd406f8ea#code): setSigner adds or removes a signer, and only the operator can call it.
- [A redemption](https://etherscan.io/tx/0xa9fb944e366417143c685b588d133fa1465a82d34a1f869061f0660e4d7bc446) of a signed voucher by a buyer.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The two payable redeem functions (0xcdd69bdc, 0xe6c92d73) take a voucher tuple and a signature, hash the voucher, and recover the signer with the standard ECDSA library through a STATICCALL to the precompile that forwards all gas (0x2a14). At 0x15d3-0x166a the code requires signers[recovered] (mapping at slot 2) to be true, or recovered to equal the address at offset 0x100 of the voucher (its ninth field), else it reverts with 'Invalid signer'. setSigner(address,bool) (0x31cb6105 -> 0x048d) requires msg.sender == operator (slot 0) and writes the flag into the slot-2 mapping; changeOperator replaces the operator under the same guard. At the block the operator is 0x8c5d99676e1bd8f2f3b6bcc5edf1e707c0be2fd1, an account without code (nonce 28) that is also an approved signer; it is also the address recovered in all six known redemptions (2022). The ETH held (0.0006) is the operator's own withdrawable balance (viewBalances from it).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery STATICCALL forwards GAS (bytes 840390855afa), so no constant below 6,100 is given to the precompile.
- Ruled out: ERC-1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears in the code; a signer with real code is not asked another way.
- Ruled out: signature-rechecked: a buyer pays only at redemption, so a signer that stops signing voids no payment already made; a migration notice.
- Ruled out: the second branch (an address named in the voucher signs it) also stops for a named address whose account takes real code; the operator can still approve another signer key. Not rated separately here.
- Ruled out: activity: no calls in the 90 days to the block per the dossier; the card states no dormancy claim because no check here reads the last redemption.
- Ruled out: Impact liveness: the operator's 0.0006 ETH leaves only through withdrawBalance, a 2,300-gas transfer to the caller, so an operator account with real code may not receive it (funds-locked).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: moved under the owners' option-B ruling (#3455): the operator's own withdrawal sends the push to itself and runs its code first, so the exit does not lock absent named receive code that cannot take the stipend even warm.