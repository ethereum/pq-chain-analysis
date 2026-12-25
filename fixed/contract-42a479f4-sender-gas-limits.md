---
id: contract-42a479f4-sender-gas-limits
format: 2
title: Signed execute calls sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real call left 892 gas spare and fails under EIP-8151 as sent. The sender sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42a479f4973c173ef640e729453c630c6388949b'
  code: decompiled
  code_url: code/0xa8fac72d8056810afac91739803ecb1206ff82a39bb2ba79d74e527b9a60b283.sol
  copies: 3
  family: 3d2d96577e8848253c36826ff690703a
value:
  usd: 0
  basis: held
activity:
  txs_90d: 69
impact: liveness
action: Re-estimate the gas limit of execute calls under EIP-8151 before it activates; one real call left only 892
  gas spare.
evidence_level: executed
checks:
- id: tx
  tx: '0x44e27d6f8ada67f4d54c76b0ca862914cae90135a01ac5262757e3705018ed02'
  to: '0x42a479f4973c173ef640e729453c630c6388949b'
  ok: true
  says: a real execute call from 0x109e7cde5620d521ede0487dcc1d787c0f6a3f12 with gas limit 78,716; it used 77,824
    and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rtoday
  replay: '0x44e27d6f8ada67f4d54c76b0ca862914cae90135a01ac5262757e3705018ed02'
  run: today
  ok: true
  says: the replay under today's rules succeeds as the receipt did
  for:
  - evidence-1
  - justification
  - what
- id: r8151
  replay: '0x44e27d6f8ada67f4d54c76b0ca862914cae90135a01ac5262757e3705018ed02'
  run: eip8151
  ok: false
  says: the same transaction under EIP-8151, with its own gas limit, runs out of gas
  for:
  - evidence-1
  - justification
  - what
- id: ecgas
  bytecode: '0x42a479f4973c173ef640e729453c630c6388949b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - evidence-2
  - what
- id: quorum
  call: '0x42a479f4973c173ef640e729453c630c6388949b'
  fn: quorum()(uint64)
  is: 2
  says: two signer signatures are required
  for:
  - what
- id: sendcode
  code: '0x109e7cde5620d521ede0487dcc1d787c0f6a3f12'
  is: empty
  says: the sender is a plain account that sets its own gas limit
  for:
  - action
- id: sig1
  code: '0x79fe51e97fbb1a73ad54c22c87bdce80bf9a1278'
  is: empty
  at: 26372912
  says: a recovered signer had no code at that block, so EIP-8151 recovers it and charges the code check
  for:
  - what
- id: sig2
  code: '0xafb01bfbca73f9712063e48e736af8af616f3d82'
  is: empty
  at: 26372912
  says: the other recovered signer had no code at that block
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - what
- id: adminrole
  bytecode: '0x42a479f4973c173ef640e729453c630c6388949b'
  has: a49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
  says: the code holds keccak256("ADMIN_ROLE"), the admin role's id
  for:
  - what
- id: senderadmin
  call: '0x42a479f4973c173ef640e729453c630c6388949b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x109E7CdE5620D521EdE0487DcC1d787C0f6A3f12'
  is: true
  says: the transaction's sender holds ADMIN_ROLE
  for:
  - action
  - what
- id: deadnotadmin
  call: '0x42a479f4973c173ef640e729453c630c6388949b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x000000000000000000000000000000000000dEaD'
  is: false
  says: an arbitrary address does not hold ADMIN_ROLE
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42a479f4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/action: ''allowed senders'' is backed by hasAcl, which is true for every address (allowlist
    empty) and is not execute''s gate; back it with hasRole(ADMIN_ROLE, 0x109e…3f12) = true instead. The rest of
    the card holds. (the card was edited after this answer)'
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified LayerZero-V2-DVN-like verifier: a real execute (tx 0x44e27d6f…) used 77,824 of its sender''s
    78,716 gas and runs out of gas when replayed under EIP-8151; the recovery forwards all gas, so the sender''s
    limit decides and the admin sender (holds ADMIN_ROLE) can raise it. PQ-18, LOW, candidate (no replay with more
    gas recorded). Refuter''s objection (hasAcl is true for anyone) resolved: the author replaced it with hasRole(ADMIN_ROLE)
    checks for the sender and 0x…dEaD.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: tx gas 78,716, used 77,824, empty access list; two cold signer recoveries add 6,200 gas under EIP-8151 (spec), far over the 892 margin; STATICCALL passes GAS"
  claims: "f7a8ae43df9e64ee041ac774f4f63e28363647c7b1d9c927e937c0374e9b3c8d"
related: [contract-42a479f4-dvn-signer-quorum]
---

## What happens

An admin of this contract calls execute, which recovers its signers' ECDSA signatures with all remaining gas; the quorum is two signers. A real call left 892 gas spare. Under EIP-8151 each recovery costs more, and the same call runs out of gas.

## Evidence

- [This execute call](https://etherscan.io/tx/0x44e27d6f8ada67f4d54c76b0ca862914cae90135a01ac5262757e3705018ed02) used 77,824 of its 78,716 gas limit; replayed under EIP-8151, it runs out of gas.
- [The contract's code](https://etherscan.io/address/0x42a479f4973c173ef640e729453c630c6388949b#code) calls the recovery precompile with all remaining gas; it fixes no gas amount itself.

## Reviewer notes

### Mechanism

execute (selector 0xb143044b, unverified; names from the decompiler) is called by the sender 0x109e7cde..., which holds ADMIN_ROLE (keccak256("ADMIN_ROLE"), in the bytecode); 0x...dEaD does not hold it. It recovers each signer's ECDSA signature with a STATICCALL to address 1 that passes GAS (bytecode ...60019060a0016020604051602081039080840390855afa), counts the signers against a quorum of 2 (quorum() at the block), then calls the target in the parameter. In tx 0x44e27d6f... (block 26,372,912) the sender gave 78,716 gas and the call used 77,824, a margin of 892. Both recovered signers (0x79fe51e9..., 0xafb01bfb...) had no code at that block, so under EIP-8151 each recovery pays the extra code check, and the replay under EIP-8151 alone ends OutOfGas at the 78,716 limit. The sender is a plain account that sets its own limit.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a gas amount fixed in the code: all four STATICCALLs in the bytecode pass GAS (opcode 5a before fa); the recovery's call is the one with PUSH1 1 as target.
- Ruled out: another step checking the same signers: the transaction calls this address directly and its only other call is to the target contract 0xc02ab410..., which receives the verification; the signatures are recovered here.
- Ruled out: the replay with signer code (eip8151_signer_code) ends without a revert using less gas; that concerns signers moving to real code, the subject of this address's separate rotate-signer row, not this card.
- Ruled out: the two other addresses running the same code: their state and senders are their own and are not part of this card.
- Ruled out: hasAcl as the gate: it returns true for any address (the allowlist is empty), so the card relies on ADMIN_ROLE instead.

### Questions

- No replay of this transaction with more gas is recorded; that a higher limit makes it pass rests on the recovery forwarding all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
