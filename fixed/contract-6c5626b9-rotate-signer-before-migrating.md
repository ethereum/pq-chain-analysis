---
id: contract-6c5626b9-rotate-signer-before-migrating
format: 2
title: A paymaster's signer must be replaced before that key takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until signer 0x49e3...db98 moves to real code; its owner Safe can install another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac'
  code: bytecode
  code_url: https://etherscan.io/address/0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6102c626c816184fb545fa75c595d9a7ddfd8f17'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Install a new signer with the owner's add-signer function (0x451263f4) before 0x49e3...db98 moves its account
  to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac'
  has: 60015afa
  says: the code calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL)
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: signer
  call: '0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac'
  data: '0x040c6e1400000000000000000000000049e3431d93ee4685674f463710c121da9389db98'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x49e3...db98 is an approved signer (getter 0x040c6e14)
  for:
  - justification
  - what
- id: signernonce
  nonce: '0x49e3431d93ee4685674f463710c121da9389db98'
  is: 0
  says: the signer has sent no transaction
  for:
  - justification
  - what
- id: owner
  storage: '0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac'
  slot: '0x0'
  is: '0x0000000000000000000000006102c626c816184fb545fa75c595d9a7ddfd8f17'
  says: the owner in slot 0 is the Safe 0x6102...8f17
  for:
  - action
  - justification
- id: safeowners
  call: '0x6102c626c816184fb545fa75c595d9a7ddfd8f17'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a 2-of-3 Safe
  for:
  - action
  - justification
- id: setowner
  call: '0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac'
  data: '0x451263f400000000000000000000000049e3431d93ee4685674f463710c121da9389db98'
  from: '0x6102c626c816184fb545fa75c595d9a7ddfd8f17'
  is: 0x
  says: the owner can add a signer (0x451263f4)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setother
  call: '0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac'
  data: '0x451263f400000000000000000000000049e3431d93ee4685674f463710c121da9389db98'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  call: '0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac'
  data: '0xc399ec88'
  is: '0x0000000000000000000000000000000000000000000000000352b91d8bec0d37'
  says: the EntryPoint deposit is 0.24 ETH (getDeposit)
  for:
  - whose
- id: withdraw
  call: '0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac'
  data: '0x205c28780000000000000000000000006102c626c816184fb545fa75c595d9a7ddfd8f170000000000000000000000000000000000000000000000000352b91d8bec0d37'
  from: '0x6102c626c816184fb545fa75c595d9a7ddfd8f17'
  is: 0x
  says: the owner withdraws the deposit without a signature (withdrawTo)
  for:
  - whose
- id: validate-sel
  bytecode: '0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac'
  has: 'f465c77e'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac"
  data: "0x451263f4000000000000000000000000abababababababababababababababababababab"
  from: "0x6102c626c816184fb545fa75c595d9a7ddfd8f17"
  is: "0x"
  says: the owner Safe replaces the signer by a direct call (0x451263f4), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac"
  data: "0x451263f4000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call through the owner Safe the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c5626b9, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A paymaster''s signer must be replaced before that key takes real code. This ERC-4337 paymaster sponsors
    user operations only when their paymaster signature recovers to an approved signer, today 0x49e3...db98. If
    that account takes real code, sponsored operations fail (an EIP-7702 delegation keeps working). Install a new
    signer with the owner''s add-signer function (0x451263f4) before 0x49e3...db98 moves its account INFORMATIONAL
    PQ-17 (candidate), kept from the old INFORMATIONAL entry. Refuter agreed.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored approved signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "0b4f02251c6765d82e0b29888068b20ca08a9b92010b9f40bde0e18277542cb1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "64f0630242239e6a429f0dece85a27a76cf5a65f270ca6919c9f5c83f415cf64"
related: []
---

## What happens

This ERC-4337 paymaster sponsors user operations only when their paymaster signature recovers to an approved signer, today 0x49e3...db98. If that account takes real code, sponsored operations fail until the owner Safe adds a new signer by a direct call.

## Evidence

- [The code](https://etherscan.io/address/0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac#code) recovers with the ecrecover precompile and checks an approved-signer map; owner-only 0x451263f4 and 0x252fe48f edit it.

## Reviewer notes

### Mechanism

Unverified code, read from the decompiler and the bytecode. validatePaymasterUserOp (0xf465c77e, EntryPoint v0.6) checks the sender is the EntryPoint, the tx.origin and the delegate codehash allowlists, then reads a 65-byte signature ('VerifyingPaymaster: invalid signature length') and calls the ecrecover precompile. Approved signers sit in a mapping at slot 1 (getter 0x040c6e14); 0x49e3...db98 is approved (no code, nonce 0). 0x451263f4 adds and 0x252fe48f removes a signer, both owner-only ('Ownable: caller is not the owner'); the owner in slot 0 is a 2-of-3 Safe 1.4.1. The 0.24 ETH EntryPoint deposit is the operator's: owner-only withdrawTo (0x205c2878).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a signer with code: no 0x1626ba7e selector in the code.
- Covered: the owner 0x6102…8f17 replaces the signer by 0x451263f4, a direct call sent by its Safe (`setter-ok`, `setter-refused`, `setter-run`).

### Questions

- Which addresses are approved signers at block 26,438,999 (events 0x418cbf94... add / 0x5cd25511... remove of 0x6c5626b9760c1d2adcc0bd10449186ad6d99b4ac)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
