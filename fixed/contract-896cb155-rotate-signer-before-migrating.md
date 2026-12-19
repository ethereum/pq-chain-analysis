---
id: contract-896cb155-rotate-signer-before-migrating
format: 2
title: Token registry's verifier key to replace before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier's account takes real code; the owner, a live account, can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x896cb15542a50e084cb01138211daa110b1fe8f2'
  label: '20lab: ERC1967Proxy - uRegistryV5'
  code: bytecode
  code_url: https://etherscan.io/address/0x896cb15542a50e084cb01138211daa110b1fe8f2#code
  proxy_of: '0x643c30c0495c609ea723f0d55a44f7da4473dcfe'
  copies: 2
  family: 2869370976ef074b8d0e7bcb48930631
  upgradeable: 'yes'
  admin: '0x021a2431a2f8ec2517ff433b6ad64dd78fa4ee55'
value:
  usd: 665
  whose: operator
  basis: held
activity:
  txs_90d: 64
impact: liveness
action: Replace the verifier key with setVerifier before that key's account takes real code.
evidence_level: executed
checks:
- id: verifier
  call: '0x896cb15542a50e084cb01138211daa110b1fe8f2'
  fn: verifier()(address)
  is: '0x8e037d2bcaf31dbc2fd0b7b5b3d72043381a6ec9'
  says: the stored verifier key is 0x8e03...6ec9
  for:
  - justification
  - what
- id: old-verifier
  call: '0x896cb15542a50e084cb01138211daa110b1fe8f2'
  fn: verifier()(address)
  is: '0x46bd6f8021ccb6369147821ab99119fc253120bf'
  at: 24678216
  says: at block 24,678,216 the verifier was another key, so the key has been replaced before
  for:
  - evidence-2
- id: verifier-code
  code: '0x8e037d2bcaf31dbc2fd0b7b5b3d72043381a6ec9'
  is: empty
  says: the verifier's account has no code
  for:
  - justification
- id: owner
  call: '0x896cb15542a50e084cb01138211daa110b1fe8f2'
  fn: owner()(address)
  is: '0x021a2431a2f8ec2517ff433b6ad64dd78fa4ee55'
  says: the owner is 0x021a...ee55
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x021a2431a2f8ec2517ff433b6ad64dd78fa4ee55'
  min: 138
  says: the owner is a live account that has sent 138 transactions
  for:
  - evidence-2
  - justification
- id: set-owner
  call: '0x896cb15542a50e084cb01138211daa110b1fe8f2'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x021a2431a2f8ec2517ff433b6ad64dd78fa4ee55'
  is: 0x
  says: the owner can replace the verifier key (setVerifier)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x896cb15542a50e084cb01138211daa110b1fe8f2'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can
  for:
  - evidence-2
- id: withdraw-owner
  call: '0x896cb15542a50e084cb01138211daa110b1fe8f2'
  fn: withdraw()(bool)
  from: '0x021a2431a2f8ec2517ff433b6ad64dd78fa4ee55'
  is: 'true'
  says: the owner can withdraw what the registry holds
  for:
  - whose
- id: withdraw-other
  call: '0x896cb15542a50e084cb01138211daa110b1fe8f2'
  fn: withdraw()(bool)
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can withdraw
  for:
  - whose
- id: ecrecover-call
  bytecode: '0x643c30c0495c609ea723f0d55a44f7da4473dcfe'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls ecrecover (address 1) with all remaining gas
  for:
  - what
- id: no-1271
  bytecode: '0x643c30c0495c609ea723f0d55a44f7da4473dcfe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: paid
  tx: '0xe0f15c53a7105b519cdd44d4077bae41efc3b03e570d9dedd2442ca117993269'
  to: '0x896cb15542a50e084cb01138211daa110b1fe8f2'
  ok: true
  says: a user paid this registry 0.0369 ETH in a signed deployment request that succeeded
  for:
  - evidence-1
  - what
  - whose
- id: deployed-before
  code: '0xb95749fd66467eaba94f8b96f43d8fb2e4174f2c'
  is: empty
  at: 26343808
  says: the token named in that request had no code before it
  for:
  - what
- id: deployed
  code: '0xb95749fd66467eaba94f8b96f43d8fb2e4174f2c'
  is: contract
  at: 26343809
  says: the request deployed the token
  for:
  - what
- id: rtoday
  replay: '0xe0f15c53a7105b519cdd44d4077bae41efc3b03e570d9dedd2442ca117993269'
  run: today
  ok: true
  says: the replay passes today
  for:
  - evidence-1
- id: r8151
  replay: '0xe0f15c53a7105b519cdd44d4077bae41efc3b03e570d9dedd2442ca117993269'
  run: eip8151
  ok: true
  says: it passes under EIP-8151 alone
  for:
  - evidence-1
- id: rcode
  replay: '0xe0f15c53a7105b519cdd44d4077bae41efc3b03e570d9dedd2442ca117993269'
  run: eip8151_signer_code
  ok: false
  says: it reverts with real code at the verifier's account
  for:
  - evidence-1
  - what
- id: rdeleg
  replay: '0xe0f15c53a7105b519cdd44d4077bae41efc3b03e570d9dedd2442ca117993269'
  run: eip8151_signer_delegated
  ok: true
  says: it passes with a delegation at the verifier's account
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-896cb155, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A token registry behind an upgradeable proxy (20lab uRegistryV5): paid deployments and two other
    paid functions need an ECDSA signature by the stored verifier() key (a replay with the verifier as code reverts;
    with a delegation it passes), and the owner, a live account, can replace it with setVerifier (used once already).
    A verifier that takes real code stops these requests until then: a migration notice (PQ-17), re-rated from the
    old LOW to INFORMATIONAL, impact liveness. In use: 64 transactions in 90 days. The refuter agreed and noted
    the two other paid functions; a model check found the notes'' ''only recovery'' too narrow, so the reader reworded
    it to say every recovery compares with the verifier.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifier() is a code-less key, setVerifier works only for the live owner, and the paid 0x8287f7bc tx deployed the token; the implementation has the recovery and its revert strings"
  claims: "61dbc4a685102fe0bbb3eb1b1b418bf81aea2c4ce5fcb281ae6ea7e9551b0a63"
related: []
---

## What happens

This registry deploys a user's token for a fee when the request carries an ECDSA signature by its stored verifier key. If that key's account takes real code, such requests are refused until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [A paid deployment](https://etherscan.io/tx/0xe0f15c53a7105b519cdd44d4077bae41efc3b03e570d9dedd2442ca117993269) signed by the verifier reverts when replayed with real code at its account, and succeeds with a delegation.
- The [owner](https://etherscan.io/address/0x021a2431a2f8ec2517ff433b6ad64dd78fa4ee55), an account with 138 transactions, can replace the key with setVerifier, and did so once before.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x643c30c0. Its payable function 0x8287f7bc takes a token's creation code, a fee, a deadline and a 65-byte signature; it first requires msg.value to equal the signed fee ('Incorrect payment amount'), then recovers the signer through the ecrecover precompile with all remaining gas (OpenZeppelin ECDSA: a malformed signature reverts 'ECDSA: invalid signature', a different recovered address reverts 'uRegistryV4: Invalid signature'), and deploys the token. The recovered address in real transactions is the stored verifier(): 0x46bd6f80 up to block 24.7M, then 0x8e037d2b, which verifier() returns at the block. setVerifier(address) (0x5437988d) is owner-only (Ownable); the owner 0x021a2431 is an account with no code and 138 transactions, also receiver(). withdraw() is owner-only. The replay of a real deployment reverts at 262k gas with real code at the verifier, before the token is deployed, and passes under EIP-8151 alone and with a delegation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation holds no 0x1626ba7e selector, and every recovery in it (the deployment and two other paid functions, 0x44fae747 and 0x8652daf4) is compared with the verifier.
- Ruled out: a break by itself: the same transaction replays successfully under EIP-8151 alone, and the recovery forwards all remaining gas (no fixed gas amount).
- Ruled out: another contract checking the same signer in the replayed transaction: the storage contract it calls (0x12a4c5a8, implementation 0x15eaa8c7) has no ecrecover call; the reverting run stops at 262k gas, before the deployment.
- Ruled out: a dead setter: setVerifier succeeds from the owner and reverts for anyone else; the key was already rotated once (0x46bd6f80 to 0x8e037d2b) under the same implementation.
- Ruled out: the key already being a contract: the verifier 0x8e037d2b has no code at the block (nonce 0, a signing key that never sends transactions).
- Ruled out: the one other address running this code is not named in the dossier; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
