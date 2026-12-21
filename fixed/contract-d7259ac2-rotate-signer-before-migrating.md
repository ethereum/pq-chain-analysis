---
id: contract-d7259ac2-rotate-signer-before-migrating
format: 2
title: Proof verifier refuses enclave keys whose accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a registered enclave key's account moves to real code; a newly attested key can replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7259ac28bfbc26555a5cbafac117af20fe0233b'
  code: decompiled
  code_url: code/0xb190687a589aba22a2b856a20968e85a837bbf7a4533a09c84103d1771f4e9d7.sol
  proxy_of: '0x6a40efe72c9d51188604b4d83724fd3baf7d3589'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8a18184f27e9a3a255b131a50ae8052890af9cfa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3274
impact: liveness
action: Register a new enclave key by attestation before moving any registered prover key's account to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x6a40efe72c9d51188604b4d83724fd3baf7d3589'
  has: 611dac565b90506000611494846020015183611931
  says: the verification routine recovers the signer (internal routine 0x1dac) and passes it to the instance check
    checkProver (0x1931)
  for:
  - evidence-1
  - justification
  - what
- id: ecall
  bytecode: '0x6a40efe72c9d51188604b4d83724fd3baf7d3589'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: match
  call: '0xd7259ac28bfbc26555a5cbafac117af20fe0233b'
  data: '0xb93fe0c7000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000008f43c4f0b6d735d9c80f26e4b915d2d857450419'
  is: '0x0000000000000000000000008f43c4f0b6d735d9c80f26e4b915d2d857450419000000000000000000000000000000000000000000000000000000006b025bb700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001b0e8b6638bbe6e3bba99c9e65b6de4ad8d4be554f7145fcc7d4ab88cc260928a'
  says: checkProver accepts key 0x8f43…0419 for instance 13 and returns its stored record
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  call: '0xd7259ac28bfbc26555a5cbafac117af20fe0233b'
  data: '0xb93fe0c7000000000000000000000000000000000000000000000000000000000000000d000000000000000000000000c5c0d434b081beedcc605c46530faccdafbff65d'
  reverts_with: '0xbbda25cb'
  says: checkProver refuses an address that is not the key stored for instance 13
  for:
  - evidence-1
  - what
- id: expired
  call: '0xd7259ac28bfbc26555a5cbafac117af20fe0233b'
  data: '0xb93fe0c7000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000c5c0d434b081beedcc605c46530faccdafbff65d'
  reverts_with: '0x4c3013ee'
  says: checkProver refuses the right key of instance 12 because its validity has ended
  for:
  - evidence-2
  - what
- id: validity
  call: '0xd7259ac28bfbc26555a5cbafac117af20fe0233b'
  fn: attestValiditySeconds()(uint256)
  is: 1296000
  says: a registered key is valid for 1,296,000 seconds, 15 days
  for:
  - action
  - evidence-2
- id: regtx
  tx: '0x979475d2d85f0afa95c7829e9fdc8e417f26e94b60c2f1ab6dfdec505f568fdc'
  to: '0xd7259ac28bfbc26555a5cbafac117af20fe0233b'
  ok: true
  says: a registration transaction to this verifier succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reglog
  logs: '0xd7259ac28bfbc26555a5cbafac117af20fe0233b'
  topic: '0x0099f03f8aa4d6c23870c3781c3b04d6754369767f9ab6e4965c2a0d3ccc5b31'
  from: 26360171
  to: 26360171
  topics:
  - '0x000000000000000000000000000000000000000000000000000000000000000d'
  count: 1
  has: 8f43c4f0b6d735d9c80f26e4b915d2d857450419
  says: the verifier logged instance 13 with key 0x8f43…0419 in that block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd7259ac28bfbc26555a5cbafac117af20fe0233b'
  fn: owner()(address)
  is: '0xb083baa19681eefad1ce0a0d90b887f00948fbc3'
  says: the verifier's owner
  for:
  - notes
- id: adminowner
  call: '0x8a18184f27e9a3a255b131a50ae8052890af9cfa'
  fn: owner()(address)
  is: '0xb083baa19681eefad1ce0a0d90b887f00948fbc3'
  says: the same account owns the proxy admin
  for:
  - notes
- id: signer13
  code: '0x8f43c4f0b6d735d9c80f26e4b915d2d857450419'
  is: empty
  says: the key of instance 13 has no code at the block
  for:
  - notes
- id: dependent
  storage: '0x4890dcaa8c59e102390ed6196acaf9968f6bd20a'
  slot: '0x65'
  is: '0xd7259ac28bfbc26555a5cbafac117af20fe0233b'
  says: contract 0x4890…d20a stores this verifier's address
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7259ac2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To rotate-signer-before-migrating, INFORMATIONAL PQ-17: an SGX verifier whose enclave keys anyone
    can register again by attestation, without an upgrade; each key expires after 15 days. Author and refuter agree;
    verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers the signer into checkProver (rec, ecall); node shows stored-key match, mismatch and expiry reverts; tx 0x9794\u2026fdc (0x4c3ff301, non-owner) registered instance 13"
  claims: "ff512fed47a270c8990dbc414a18ad881c6a718e9c64e0fa8a0a7fd54a337313"
related: []
---

## What happens

This verifier accepts a proof only with an ECDSA signature from an SGX enclave key registered here and not yet expired. A key whose account moves to real code stops counting; an EIP-7702 delegation keeps working, and a new key can be registered with an attestation.

## Evidence

- The [implementation](https://etherscan.io/address/0x6a40efe72c9d51188604b4d83724fd3baf7d3589#code) recovers the signer and refuses a proof unless it is the key stored for the instance named.
- [A transaction](https://etherscan.io/tx/0x979475d2d85f0afa95c7829e9fdc8e417f26e94b60c2f1ab6dfdec505f568fdc) registered key 0x8f43…0419 as instance 13; each key is valid for 15 days.
- [Contract 0x4890…d20a](https://etherscan.io/address/0x4890dcaa8c59e102390ed6196acaf9968f6bd20a) stores this verifier's address.

## Reviewer notes

### Mechanism

Unverified implementation 0x6a40…3589 (version string 2.0.0-beta.1) behind an EIP-1967 proxy. The verification routine (offsets 0x147e-0x1490) runs an OpenZeppelin-style ECDSA recovery (precompile 0x01 called with all remaining gas, offset 0x2daa) on the proof's signature and passes the recovered address to checkProver(instanceId, address), which reverts with 0xbbda25cb when it differs from the key stored for that instance in mapping slot 0x6a, and with 0x4c3013ee when the instance's validUntil is past. Instances are added by selector 0x4c3ff301: it checks a recent block number and its blockhash, calls the attestation verifier stored at slot 0x65 (0x1b32…465b) forwarding msg.value, checks the user report data, then increments nextInstanceId and stores the key with validUntil = now + attestValiditySeconds (1,296,000 s). That entry point has no owner check in the bytecode; the registration of instance 13 was sent by 0x70c7…1048, not the owner. The owner 0xb083…fbc3 (an EOA, also owner of the proxy admin 0x8a18…9cfa) registers golden measurements and can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's claim): the trusted keys are not fixed by the implementation; new enclave keys are added by an attested registration without an upgrade (instances 1 to 14 hold nine distinct keys over time), and each expires after 15 days.
- Ruled out: an ERC-1271 path for a key with code: the implementation makes only two external calls, the attestation verifier call and the ecrecover staticcall; no isValidSignature call.
- Ruled out: a fixed gas amount at the recovery: the staticcall to precompile 0x01 passes GAS (all remaining gas).
- Ruled out: the key state: instance 13 holds 0x8f43…0419 and instance 14 holds 0xc5c0…ff65d, both valid at the block; both accounts have no code and nonce 0.
- Ruled out: a replay of transaction 0x845f3e09…5488 (sent to 0x4890…d20a) fails under EIP-8151 alone with the signers unchanged; that is a separate rated issue on this address (the sender-gas-limits row), not folded into this notice.

### Questions

- Which team runs this prover verifier and the contract 0x4890…d20a (the verifier stores chain ID 8686)? No verified source or on-chain name was found.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
