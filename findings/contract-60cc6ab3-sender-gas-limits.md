---
id: contract-60cc6ab3-sender-gas-limits
format: 2
title: Calls with tight gas limits fail once signature checks cost more
status: candidate
severity: LOW
justification: A real call reverts under EIP-8151 with its sender's gas limit; the code itself fixes no gas amount.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  code: bytecode
  code_url: https://etherscan.io/address/0x60cc6ab378949475a3bc8fe463682d458c0bfe59#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Re-estimate the gas limit of calls to this contract under EIP-8151 and raise it before the fork activates.
evidence_level: bytecode
checks:
- id: fwd
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 60019060a0016020604051602081039080840390855afa158015613b11573d5f803e3d5ffd
  says: the call to the ecrecover precompile (address 1) gets all remaining gas (GAS before STATICCALL), and a failed
    call reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel
  bytecode: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  has: 63d12c9a43
  says: the code dispatches selector 0xd12c9a43, the root call of the replayed transaction
  for:
  - notes
- id: tx
  tx: '0x842db3a8c22df3aa1bb01caf0cb37c9a9d56d507813fcb138a761d10874da92a'
  to: '0x60cc6ab378949475a3bc8fe463682d458c0bfe59'
  ok: true
  says: the transaction is sent to this contract and succeeds
  for:
  - evidence-1
  - what
- id: today
  replay: '0x842db3a8c22df3aa1bb01caf0cb37c9a9d56d507813fcb138a761d10874da92a'
  run: today
  ok: true
  says: the replay as sent, before EIP-8151, succeeds like the real transaction
  for:
  - evidence-1
  - what
- id: eip8151
  replay: '0x842db3a8c22df3aa1bb01caf0cb37c9a9d56d507813fcb138a761d10874da92a'
  run: eip8151
  ok: false
  says: the same transaction with its own gas limit reverts under EIP-8151
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  code: '0xee1d1a3bf7baca3b4ff897115091eceb350eebcf'
  is: empty
  at: 26434795
  says: the recovered signer has no code at the transaction's block, so EIP-8151 changes only the recovery's price
    for it
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60cc6ab3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: 'agree: Not an objection: no eip8151_more_gas replay exists for tx 0x842db3a8, so success with a higher
    limit is inferred from the code, not run. The card carries this as an open question, which keeps it a candidate.'
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified code, read from its bytes: a vault factory whose one recovery gets all remaining gas;
    a real call from its operator succeeds today and reverts under EIP-8151 with its gas limit in the published
    replay. Kept at LOW (PQ-18); a candidate, at bytecode level and with no run with more gas. The refuter agreed
    after reads of its keys and balance; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a real call succeeds today and reverts under EIP-8151 (tx, today, eip8151); the recovery gets all remaining gas (fwd); signer has no code (signer); open question keeps it a candidate"
  claims: "5b16347db0629f0b389ecc147154b6e97c002e2fa98191d137965d3416c17208"
related: []
---

## What happens

This contract checks ECDSA signatures and gives the check all the gas left, reverting if the check fails. A real call to it succeeds today and reverts under EIP-8151, where a check costs up to 3,100 gas more; its signer's account has no code.

## Evidence

- [This call](https://etherscan.io/tx/0x842db3a8c22df3aa1bb01caf0cb37c9a9d56d507813fcb138a761d10874da92a) to the contract succeeds today and reverts when replayed under EIP-8151.
- [The code](https://etherscan.io/address/0x60cc6ab378949475a3bc8fe463682d458c0bfe59#code) passes all remaining gas to the signature check and reverts when that check fails.

## Reviewer notes

### Mechanism

The runtime code (unverified, 17,618 bytes) calls the ecrecover precompile once, at byte 15,106: PUSH1 0x01 as the target, GAS as the gas, STATICCALL; on failure it copies the return data and reverts. No gas amount is fixed for the recovery. Function 0xd12c9a43 (its selector is pushed once in the dispatcher) is the root call of transaction 0x842db3a8 (block 26,434,795), sent by 0x6b99a373 straight to this contract, which recovered 0xee1d1a3b. Its fields: gas limit 178,716, gas used 168,024. The study's replay succeeds as sent (168,024) and reverts under EIP-8151 after using 177,092, 1,624 below the limit; that is under 1/64 of the limit, as when a call that forwards all gas runs out and its caller keeps the 1/64 share, but the record does not give the revert reason. The signer has no code, so the only change on that path is the higher price of a recovery. With all remaining gas forwarded, a revert for lack of gas comes from the limit the sender set, not from the contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the one call to the precompile passes GAS (check fwd); the other STATICCALLs (bytes 5,044, 5,370, 11,980, 12,138) are balanceOf calls and the CALLs (bytes 4,001, 5,194, 9,213, 14,244) also pass GAS, read from the opcode listing.
- Ruled out: code at the signer as the cause: 0xee1d1a3b has no code (check signer), so the replay's eip8151 run changes only the price of the recovery.
- Ruled out: the migration notice on this address's stored signer is a separate row (rotate-signer-before-migrating) and is not folded in here.

### Questions

- Does transaction 0x842db3a8c22df3aa1bb01caf0cb37c9a9d56d507813fcb138a761d10874da92a succeed under EIP-8151 with a higher gas limit? The replay record has no eip8151_more_gas run for it, and its failing eip8151 run (177,092 used of a 178,716 limit) records no revert reason, so 'a higher limit fixes it' rests on the code forwarding all remaining gas to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
