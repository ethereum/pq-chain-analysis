---
id: contract-ed22a02c-rotate-signer-before-migrating
format: 2
title: Dormant offchain ENS resolver fails if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Dormant; if names point back, it fails once the signer's account takes real code. The owner Safe
  can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  code: bytecode
  code_url: https://etherscan.io/address/0xed22a02cccd409ff4d2e817424ef6439977e7823#code
  copies: 1
  upgradeable: 'no'
  admin: '0x02d2e05261b4a802945280a498a1a33305284e44'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSigner before the signing key's account moves to real code.
evidence_level: bytecode
checks:
- id: sim-ok
  call: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  data: '0xf4d4d2f8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000568656c6c6f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411e064831c5b46329d97308d630a319eb4fe23c3ebaf345b4c7521cf5820b72864d5845b177a9b7eff4ad4b544a283d28eef099ccbc878ef092b86e83e654fa261c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xed22a02cccd409ff4d2e817424ef6439977e7823':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000568656c6c6f000000000000000000000000000000000000000000000000000000
  says: with the signer slot set to a test key, a gateway answer signed by that key is accepted and its result returned
  for:
  - evidence-1
  - justification
  - what
- id: sim-bad
  call: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  data: '0xf4d4d2f8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000568656c6c6f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411e064831c5b46329d97308d630a319eb4fe23c3ebaf345b4c7521cf5820b72864d5845b177a9b7eff4ad4b544a283d28eef099ccbc878ef092b86e83e654fa261c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the same answer, not signed by the stored signer, reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  has: 6002546001600160a01b03166001600160a01b0390911603610baa57
  says: the recovered address is compared with slot 2 (the signer); a mismatch jumps to the InvalidSignature revert
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  has: 60015afa
  says: the signature is recovered with the ecrecover precompile, all gas forwarded
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: signer
  call: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  fn: signer()(address)
  is: '0x320B3967CF5d80fdd72C8C4C56b13b7f91Bec011'
  says: the stored signer is set
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x320b3967cf5d80fdd72c8c4c56b13b7f91bec011'
  is: empty
  says: the signer's account has no code today
  for:
  - what
- id: url
  call: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  fn: url()(string)
  is: https://gateway.moistly.xyz/v1/{sender}/{data}
  says: the resolver points clients to an offchain gateway
  for:
  - what
- id: rotate-ok
  call: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  data: '0x6c19e7830000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x02d2e05261b4a802945280a498a1a33305284e44'
  is: ''
  says: setSigner called by the owner Safe succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  data: '0x6c19e7830000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x320b3967cf5d80fdd72c8c4c56b13b7f91bec011'
  reverts_with: '0x118cdaa7'
  says: setSigner from anyone else reverts with OwnableUnauthorizedAccount
  for:
  - action
  - what
- id: owner
  call: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  fn: owner()(address)
  is: '0x02d2e05261b4a802945280a498a1a33305284e44'
  says: the owner is the Safe
  for:
  - action
  - justification
  - what
- id: threshold
  call: '0x02d2e05261b4a802945280a498a1a33305284e44'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs two signatures
  for:
  - what
- id: settx
  tx: '0xaab5a79a5b0c5480a9be1c4142620069da8d003105112216fcde69cfaaa49cbb'
  to: '0xed22a02cccd409ff4d2e817424ef6439977e7823'
  ok: true
  says: the deployer installed the current signer with setSigner
  for:
  - evidence-2
- id: set-here
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  from: 25748107
  to: 25750000
  has: ed22a02cccd409ff4d2e817424ef6439977e7823
  says: the ENS registry set names' resolver to this address just after it was deployed
  for:
  - what
- id: moved
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  from: 26436000
  to: 26437999
  has: d5eb0df00ac5d7798a2d559b65ce6f45291d4969
  says: the registry moved names to the new resolver around block 26,436,463
  for:
  - what
- id: moved-n1
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x0bab10441aeddc57e844f224247784d2bfcbddbaf6ffdcf352267191cd16a427'
  is: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  says: this name's resolver at the block is the new resolver, not this address
  for:
  - justification
  - what
- id: nodeowner-n1
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0x0bab10441aeddc57e844f224247784d2bfcbddbaf6ffdcf352267191cd16a427'
  is: '0x02d2e05261b4a802945280a498a1a33305284e44'
  says: the Safe owns this name and can set its resolver back
  for:
  - what
- id: moved-n2
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x4cd58be5866c1a933b0cff063580b9e6f1a8a8a527c3f75a13c415cc0529a11f'
  is: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  says: this name's resolver at the block is the new resolver, not this address
  for:
  - justification
  - what
- id: nodeowner-n2
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0x4cd58be5866c1a933b0cff063580b9e6f1a8a8a527c3f75a13c415cc0529a11f'
  is: '0x02d2e05261b4a802945280a498a1a33305284e44'
  says: the Safe owns this name and can set its resolver back
  for:
  - what
- id: moved-n3
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x70a17aa64fda5aa1e28e38674edfab5f058a94b06adcceebdee314350df16def'
  is: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  says: this name's resolver at the block is the new resolver, not this address
  for:
  - justification
  - what
- id: nodeowner-n3
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0x70a17aa64fda5aa1e28e38674edfab5f058a94b06adcceebdee314350df16def'
  is: '0x02d2e05261b4a802945280a498a1a33305284e44'
  says: the Safe owns this name and can set its resolver back
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed22a02c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title: ''the signer is set, so the path is live'' is wrong; at block the only three names
    with an l2Registry here use resolver 0xd5eb…4969, so this address resolves no known name; the card should say
    it is dormant (team moved names off it around block 26,436,466 and could move them back); wrong-code: the live
    resolution is on 0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969 (different code, same signer and owner), which needs
    its own card; whose: no check backs whose; the address holds 0 ETH (the card was edited after this answer)'
- who: reader-93, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ENS resolver (unverified): gateway answers accepted only when one stored signer signs with ECDSA,
    no ERC-1271; the 2-of-2 owner Safe can setSigner. Refuter''s objections resolved: the card now says the path
    is dormant (all three names moved to resolver 0xd5eb0df0 around block 26,436,466; the Safe can point them back)
    and whose stays empty. Key-rotation notice: INFORMATIONAL (PQ-17), from LOW. Candidate.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a4095f1f9036bafcc44013f10caaf5bebb4f64df04567815de27b2d1a0e0a986"
related: []
---

## What happens

This ENS resolver accepts a gateway answer only if a stored signer key signed it. It is dormant: its three names now use another resolver, though their owner can point them back. Answers then fail if the signer's account takes real code (EIP-7702 delegation works). The owner Safe can swap the key.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xed22a02cccd409ff4d2e817424ef6439977e7823#code) recovers the gateway's signature with ecrecover and reverts with InvalidSignature unless it matches the stored signer.
- [setSigner](https://etherscan.io/tx/0xaab5a79a5b0c5480a9be1c4142620069da8d003105112216fcde69cfaaa49cbb) installed the current signer; the owner can call it again.

## Reviewer notes

### Mechanism

Read from bytecode and calls with a replaced slot. resolve(bytes,bytes) sends clients to the gateway url (gateway.moistly.xyz). resolveWithProof(response, extraData) decodes (result, expires, sig), hashes 0x1900, this address, expires, keccak(extraData) and keccak(result), recovers the signer through the ecrecover precompile with all gas forwarded, checks expiry against the timestamp, loads slot 2 (signer()) and reverts with InvalidSignature (0x8baa579f) if the two differ. With slot 2 replaced by a test key, an answer signed by that key returns the result; the same answer against the real slot reverts with InvalidSignature. setSigner(address) is owner-only (OwnableUnauthorizedAccount 0x118cdaa7 for anyone else); the owner is a Safe 1.4.1 with two owners and threshold 2. Signing an answer needs one key; replacing it needs both Safe owners. The deployer set the signer and url, then handed ownership to the Safe in its last three transactions. The three ENS names set to this resolver at blocks 25,748,116 to 25,748,135 (owner: the same Safe) all point to 0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969 at the block (moved at 26,436,463 to 26,436,468; one passed through the public resolver first). It runs other code (its own row) with the same signer and owner. Nothing resolves through this address at the block, but the Safe can call setResolver to point the names back.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode, and the recovered address is only compared with slot 2.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: an unset key or a dead owner: signer() is an account without code, and the owner Safe has two owners and threshold 2.
- Ruled out: copies: the dossier lists no other address with this code; the code hash read matches the dossier's.
- Ruled out: live use: no ENS name points here at the block; the names' live resolver 0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969 is a separate row.

### Questions

- Who holds the signer key (the gateway operator or the Safe owners)? No check shows it.
- Whose value relies on the names it resolves? Nothing read shows it, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
