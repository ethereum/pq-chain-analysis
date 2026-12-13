---
id: contract-fc36891a-rotate-signer-before-migrating
format: 2
title: Tier attestation signers must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  code: bytecode
  code_url: https://etherscan.io/address/0xfc36891a2b6b157422228c706bdf14757376bc46#code
  copies: 1
  admin: '0x7f4a8ff98b2b2996dc96d95a358ecf9f7473b397'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setTierSigner or setRelayer before any authorized signer's account takes real code.
evidence_level: bytecode
checks:
- id: accept
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  data: '0xb5332c1d00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000001388000000000000000000000000000000000000000000000000000000006afd0fc300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041be72c562118db9122a9aa4bc257f1e907f0c8082c5468ca6f2194eece638d8ed16aa65b7c7f640442ae97cd1f9514d1a2663535ffe49680015f693904ce3201d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x149492d98db5eca77d232990607914adc3894242'
  override:
    '0xfc36891a2b6b157422228c706bdf14757376bc46':
      stateDiff:
        '0xd31ffcbaed90c87f21bd1e23c30df0b26dc85ef83ef6921ca3a8d83a154df3ce': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000138800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000138800000000000000000000000000000000000000000000000000000000000000cc'
  says: a manager's call with a valid signature passes once that key is flagged authorized (hypothetical storage)
  for:
  - evidence-1
  - justification
  - what
- id: refuse
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  data: '0xb5332c1d00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000001388000000000000000000000000000000000000000000000000000000006afd0fc300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041be72c562118db9122a9aa4bc257f1e907f0c8082c5468ca6f2194eece638d8ed16aa65b7c7f640442ae97cd1f9514d1a2663535ffe49680015f693904ce3201d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x149492d98db5eca77d232990607914adc3894242'
  reverts_with: '0xbd8ba84d'
  says: 'the same call with the real storage reverts with InvalidAttestation: the throwaway key is not an authorized
    relayer'
  for:
  - evidence-1
  - justification
  - what
- id: notmgr
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  data: '0xb5332c1d00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000001388000000000000000000000000000000000000000000000000000000006afd0fc300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041be72c562118db9122a9aa4bc257f1e907f0c8082c5468ca6f2194eece638d8ed16aa65b7c7f640442ae97cd1f9514d1a2663535ffe49680015f693904ce3201d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: '0xc0fc8a8a'
  says: a caller that is not a registered manager reverts with NotManager
  for:
  - what
- id: mgr1
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  fn: managers(address)(bool)
  args:
  - '0x149492d98db5eca77d232990607914adc3894242'
  is: true
  says: the first registered manager is flagged as a manager
  for:
  - what
- id: mgr1code
  code: '0x149492d98db5eca77d232990607914adc3894242'
  is: contract
  says: the first manager is a contract
  for:
  - what
- id: mgr2
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  fn: managers(address)(bool)
  args:
  - '0x7eac87da43c6ccbf54fc9bad1113a38fffbbdf41'
  is: true
  says: the second registered manager is flagged as a manager
  for:
  - what
- id: mgr2code
  code: '0x7eac87da43c6ccbf54fc9bad1113a38fffbbdf41'
  is: contract
  says: the second manager is a contract
  for:
  - what
- id: signer
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  fn: tierSigner()(address)
  is: '0xD7bB87916B9820430D807585D79514BC37567bFF'
  says: the stored tier signer is this address
  for:
  - what
- id: signerflag
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  fn: authorizedRelayers(address)(bool)
  args:
  - '0xD7bB87916B9820430D807585D79514BC37567bFF'
  is: true
  says: that signer is flagged as an authorized relayer
  for:
  - what
- id: signercode
  code: '0xd7bb87916b9820430d807585d79514bc37567bff'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0xd7bb87916b9820430d807585d79514bc37567bff'
  is: 3
  says: the signer account has sent 3 transactions
  for:
  - what
- id: no1271
  bytecode: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  fn: owner()(address)
  is: '0x7f4a8ff98b2b2996dc96d95a358ecf9f7473b397'
  says: the contract's owner
  for:
  - action
- id: ownercode
  code: '0x7f4a8ff98b2b2996dc96d95a358ecf9f7473b397'
  is: empty
  says: the owner account has no code
  for:
  - action
- id: ownerrelayer
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  data: '0xecd8dc3a0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7f4a8ff98b2b2996dc96d95a358ecf9f7473b397'
  is: ''
  says: the owner can call setRelayer
  for:
  - action
  - justification
- id: otherrelayer
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  data: '0xecd8dc3a0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x149492d98db5eca77d232990607914adc3894242'
  reverts_with: '0x30cd7471'
  says: another caller reverts on setRelayer
  for:
  - action
- id: ownersigner
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  data: '0x0e0306170000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x7f4a8ff98b2b2996dc96d95a358ecf9f7473b397'
  is: ''
  says: the owner can call setTierSigner
  for:
  - action
  - justification
- id: othersigner
  call: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  data: '0x0e0306170000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x149492d98db5eca77d232990607914adc3894242'
  reverts_with: '0x30cd7471'
  says: another caller reverts on setTierSigner
  for:
  - action
- id: nopause
  selector: '0xfc36891a2b6b157422228c706bdf14757376bc46'
  fn: paused()(bool)
  absent: true
  says: the code has no paused() function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fc36891a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): the signed call is accepted only for a signer flagged
    as an authorised relayer, with no ERC-1271 branch; the owner replaces the signer or relayer with setTierSigner
    or setRelayer; two manager contracts are registered and there is no pause function (live as read); unverified
    code, a candidate at bytecode level.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accept/refuse show the signed call recovers a key and requires the authorized-relayer flag (signer flagged, no code, no ERC-1271); owner-only setters setTierSigner/setRelayer allow rotation first."
  claims: "13a4d5048f935299303eefa3c5a2952f5e46ae976231379dfedd505d97cc462c"
related: []
---

## What happens

Two registered manager contracts can ask this contract to check a signed tier attestation; it accepts a signature only from an authorized relayer key. The stored signer is an account with no code. A signer that moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0xfc36891a2b6b157422228c706bdf14757376bc46#code) accepts a recovered signer only if its authorized-relayer flag is set, and has no ERC-1271 path.

## Reviewer notes

### Mechanism

Checks accept and refuse show the signed call recovers a key and compares it with the authorized-relayer flag; no1271 shows no contract-signature path. ownerrelayer, otherrelayer, ownersigner and othersigner show the owner-only setters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for signers with code: no1271.
- Ruled out: A pause switch: nopause shows none; the call in accept runs at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
