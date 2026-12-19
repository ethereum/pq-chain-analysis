---
id: keymintgatev2-41ed7e9e-rotate-signer-before-migrating
format: 2
title: 'KEYMintGateV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The token no longer accepts mints from this gate. The owner can point it back; a real-code signer then breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  name: KEYMintGateV2
  code: verified
  code_url: https://etherscan.io/address/0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc488803b1dbc13754e1ca7241e9335e3777c1fec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAttestationSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  file: project/contracts/KEYMintGateV2.sol
  line: 146
  has: require(_recover(_typedDataHash(a), signature) == attestationSigner, "bad attestation");
  says: mintWithAttestation recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  file: project/contracts/KEYMintGateV2.sol
  line: 98
  has: function setAttestationSigner
  says: setAttestationSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  fn: attestationSigner()(address)
  is: '0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97'
  says: The signer it keeps in storage is 0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: d-mint-call
  source: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  file: project/contracts/KEYMintGateV2.sol
  line: 154
  has: 'token.mintByGate(a.recipient, a.rewardAmount);'
  says: The signed mint ends by minting on the token
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: d-token
  call: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  fn: token()(address)
  is: '0x75e463f6adfb96fbf2588e05ad73f87bc9126eb2'
  says: The token this gate mints on
  for:
  - what
  - evidence-2
  - notes
- id: d-gate
  call: '0x75e463f6adfb96fbf2588e05ad73f87bc9126eb2'
  fn: mintGate()(address)
  is: '0x856e53bcb3d4e085a266132144fc2ca93f32b28d'
  says: The token accepts mints only from another gate
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: d-setter
  selector: '0x75e463f6adfb96fbf2588e05ad73f87bc9126eb2'
  fn: setMintGate(address)
  says: The token has setMintGate
  for:
  - what
  - evidence-2
  - notes
- id: d-token-owner
  call: '0x75e463f6adfb96fbf2588e05ad73f87bc9126eb2'
  fn: owner()(address)
  is: '0xc488803b1dbc13754e1ca7241e9335e3777c1fec'
  says: The token's owner
  for:
  - what
  - evidence-3
  - notes
- id: d-owner
  call: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  fn: owner()(address)
  is: '0xc488803b1dbc13754e1ca7241e9335e3777c1fec'
  says: This gate's owner is the same account
  for:
  - what
  - evidence-3
  - notes
- id: d-owner-code
  code: '0xc488803b1dbc13754e1ca7241e9335e3777c1fec'
  is: empty
  says: The owner's code at the block
  for:
  - evidence-3
  - notes
- id: d-owner-nonce
  nonce: '0xc488803b1dbc13754e1ca7241e9335e3777c1fec'
  min: 15
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 146 checks an ECDSA recovery against the stored attestationSigner, with no 1271 path; setAttestationSigner (line 98) is owner-only and the owner is a live EOA; the signer is a code-less EOA."
  claims: "7ed212662e02ff2177f01edfc2a8a61efda3e7389fe11262f6abb16cf8ab6a67"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _recover (KEYMintGateV2.sol:146) is the only recovery; the KEY token's mintGate is another address, and its owner (also this gate's owner) has setMintGate"
  claims: "6dab0253666a09b13ee2c4c97debe4bad35eb37ea6803f002e2f7724520e70c9"
related: []
---

## What happens

This gate's mintWithAttestation is dormant: it mints on the KEY token, which accepts mints only from another gate. The token's owner, also this gate's owner, can point it back; mints then need the signer's ECDSA attestation and fail if that signer has real code. EIP-7702 delegations still work.

## Evidence

- [mintWithAttestation](https://etherscan.io/address/0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd#code) checks an ECDSA attestation against the stored signer, then calls the token's mintByGate.
- The [KEY token](https://etherscan.io/address/0x75e463f6adfb96fbf2588e05ad73f87bc9126eb2#code) names another address as its mint gate; its owner can change it with setMintGate.
- The token's owner and this gate's owner is [0xc488…1fec](https://etherscan.io/address/0xc488803b1dbc13754e1ca7241e9335e3777c1fec), an account without code.

## Reviewer notes

### Mechanism

mintWithAttestation (project/contracts/KEYMintGateV2.sol, line 135) recovers a signer on line 146 and tests it on line 146 against the signer it keeps in storage (attestationSigner() returns 0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97). Neither isValidSignature selector is in the code, so that account is never asked. setAttestationSigner (project/contracts/KEYMintGateV2.sol, line 98) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintWithAttestation (line 154) ends with token.mintByGate, and the token's mintGate() is 0x856e53bcb3d4e085a266132144fc2ca93f32b28d, not this gate, so every mint reverts. The token has setMintGate, and its owner (this gate's owner too), an account without code that has sent transactions, can point it back; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the KEY token's mint gate that names another address, and the token owner's setMintGate that reopens it; migration notice and rating stand.
