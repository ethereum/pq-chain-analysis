---
id: routedvault-17978241-rotate-signer-before-migrating
format: 2
title: Vault claims stop if the platform's signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims work until the signer's account takes real code; the router owner can then name a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x179782417cd132ff7e392598daa31626d535b271'
  name: routedvault
  code: verified
  code_url: https://etherscan.io/address/0xa8ab20b35debad4c37ea1af70fc7426dc3368bb2#code
  proxy_of: '0xa8ab20b35debad4c37ea1af70fc7426dc3368bb2'
  copies: 7
  family: d49d70cf9a2bcaf4a0b99f164b73dd92
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Name a new signer with the router's setSigner before the current signer account moves to real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x179782417cd132ff7e392598daa31626d535b271'
  has: a8ab20b35debad4c37ea1af70fc7426dc3368bb2
  says: the address is a minimal clone of the implementation 0xa8ab20b3
  for:
  - what
- id: router
  call: '0x179782417cd132ff7e392598daa31626d535b271'
  fn: router()(address)
  is: '0x60fb4426e95dcdc32caf4845d59ce8583fe3aaf0'
  says: the vault's router
  for:
  - what
- id: sig-ok
  call: '0x179782417cd132ff7e392598daa31626d535b271'
  data: '0x2ada8a32000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041ffc98b7b36d6fe2dbc946bf792f55bd30281cd8d4ecfbe702b2eb79b2de60b994ef11b4dffb3f731188132b1ad977ffb5bef76b0368d315301fec6bbf25b1e291c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x60fb4426e95dcdc32caf4845d59ce8583fe3aaf0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000bb8f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: a claim signed over the router's hashClaim by a test key succeeds when the router's signer slot holds that
    key
  for:
  - evidence-1
  - justification
  - what
- id: sig-bad
  call: '0x179782417cd132ff7e392598daa31626d535b271'
  data: '0x2ada8a32000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041ffc98b7b36d6fe2dbc946bf792f55bd30281cd8d4ecfbe702b2eb79b2de60b994ef11b4dffb3f731188132b1ad977ffb5bef76b0368d315301fec6bbf25b1e291c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x5cd5d233'
  says: the same claim reverts with BadSignature() when the real signer is stored
  for:
  - evidence-1
  - justification
  - what
- id: slot
  storage: '0x60fb4426e95dcdc32caf4845d59ce8583fe3aaf0'
  slot: 6
  is: '0x000000000000000000000bb831766388dbf990d4b277841409a75f4b8506c6fc'
  says: router slot 6 holds the signer in its low 160 bits
  for:
  - what
- id: signer
  call: '0x60fb4426e95dcdc32caf4845d59ce8583fe3aaf0'
  fn: signer()(address)
  is: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  says: the router's signer
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x60fb4426e95dcdc32caf4845d59ce8583fe3aaf0'
  fn: owner()(address)
  is: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  says: the router's owner is the same account as the signer
  for:
  - action
  - evidence-2
- id: eoa
  code: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
  - what
- id: eoa-live
  nonce: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  is: 76
  says: the signer account has sent 76 transactions
  for:
  - notes
- id: setter-code
  bytecode: '0x60fb4426e95dcdc32caf4845d59ce8583fe3aaf0'
  has: 600680546001600160a01b0319166001600160a01b038316908117909155
  says: the router's setSigner body replaces the address in slot 6
  for:
  - action
  - justification
- id: setter-owner
  call: '0x60fb4426e95dcdc32caf4845d59ce8583fe3aaf0'
  data: '0x6c19e783000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x31766388dbf990d4b277841409a75f4b8506c6fc'
  is: 0x
  says: the owner can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: setter-other
  call: '0x60fb4426e95dcdc32caf4845d59ce8583fe3aaf0'
  data: '0x6c19e783000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: anyone else gets OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
- id: no1271
  selector: '0xa8ab20b35debad4c37ea1af70fc7426dc3368bb2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
- id: paused
  call: '0x60fb4426e95dcdc32caf4845d59ce8583fe3aaf0'
  fn: claimsPaused()(bool)
  is: false
  says: claims are not paused
  for:
  - justification
- id: bal-token
  call: '0xed5a9ad958e965ee9a41313d55bdc260d0b7930d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x179782417cd132ff7e392598daa31626d535b271'
  is: 0
  says: the vault holds none of its token
  for:
  - what
- id: bal-quote
  call: '0x761d38e5ddf6ccf6cf7c55759d5210750b5d60f3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x179782417cd132ff7e392598daa31626d535b271'
  is: 0
  says: the vault holds none of its quote token
  for:
  - what
- id: token
  call: '0x179782417cd132ff7e392598daa31626d535b271'
  fn: token()(address)
  is: '0xed5a9ad958e965ee9a41313d55bdc260d0b7930d'
  says: the vault's token
  for:
  - what
- id: quote
  call: '0x179782417cd132ff7e392598daa31626d535b271'
  fn: quote()(address)
  is: '0x761d38e5ddf6ccf6cf7c55759d5210750b5d60f3'
  says: the vault's quote token
  for:
  - what
- id: cname
  source: '0xa8ab20b35debad4c37ea1af70fc7426dc3368bb2'
  file: src/v3/RoutedVault.sol
  line: 25
  has: contract RoutedVault is ReentrancyGuard {
  says: the code the clone runs is verified on Routescan as RoutedVault
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17978241, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the header says "Code: verified", but the dossier reads both the clone and implementation
    0xa8ab20b3 as unverified and the card cites only bytecode; the code field should be bytecode (Etherscan bytecode
    page). (the card was edited after this answer)'
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RoutedVault clone (implementation 0xa8ab20b3, verified on Routescan): claim pays out only when ECDSA
    recovers to the signer stored in its router, and no claim path skips the signature, so this is a key rotation,
    not a lost shortcut: moved to rotate-signer-before-migrating, INFORMATIONAL (PQ-17), from the study''s LOW.
    The router owner (the same plain account as the signer) can replace it with setSigner. The refuter objected
    that the code is unverified per the dossier; Routescan has the verified source, so the tool''s verified status
    stands, and I added a source check naming RoutedVault (the refuter''s answer on the unchanged claims stands).
    Candidate; whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "002a2fed3205733ba584704be2911d283754599dc44cac7562cf983e64d39438"
related: []
---

## What happens

This vault pays out its creator balance through claim, which accepts only an ECDSA signature from the signer stored in its router. If that signer's account takes real code, claims fail until a new signer is set; an EIP-7702 delegation keeps working. The vault holds none of its two tokens now.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0xa8ab20b35debad4c37ea1af70fc7426dc3368bb2#code) has claim reject a signature unless it recovers to the router's signer.
- The [router](https://etherscan.io/address/0x60fb4426e95dcdc32caf4845d59ce8583fe3aaf0#readContract) names one plain account as both signer and owner, and setSigner is open to the owner.

## Reviewer notes

### Mechanism

The address is a 45-byte clone of 0xa8ab20b3 (unverified). claim(recipient, deadline, nonce, signature) checks claimsPaused on the router and the deadline, asks the router for hashClaim(vault, identityType, identityId, recipient, nonce, deadline), recovers the signature with an ECDSA library (s-value and length checks), and reverts BadSignature unless the result equals router.signer(). It then consumes the nonce on the router and pays the creator balance. Simulated: a claim signed by a test key succeeds when router slot 6 holds that key, and the same call reverts BadSignature against the real slot. The router's setSigner is owner-only (OwnableUnauthorizedAccount for others), rejects zero and writes the low 160 bits of slot 6. Signer and owner are the same plain account (nonce 76).

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature selector, and claim recovers with ECDSA only.
- Ruled out: a signed shortcut beside a direct call: claim has no path for the creator without the signer's signature, so this is a stored signer the operator rotates, not a user's permit.
- Ruled out: a rated finding: no fixed gas to the precompile (the call forwards all gas), and the signature is checked in the same call that uses it.
- Ruled out: a dormant path: claimsPaused is false at the block and the signer is set.

### Questions

- Whose money the vault will hold once fees accrue (the creator's share against the platform's) is read only from unverified code, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
