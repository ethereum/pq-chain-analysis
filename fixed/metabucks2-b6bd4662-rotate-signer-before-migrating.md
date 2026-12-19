---
id: metabucks2-b6bd4662-rotate-signer-before-migrating
format: 2
title: 'MetaBucks2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed minting is dormant at its supply cap; the owner can raise the cap and replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6bd46621c3085b7882937a84016be949b6fdd8c'
  name: MetaBucks2
  code: verified
  code_url: https://etherscan.io/address/0xb6bd46621c3085b7882937a84016be949b6fdd8c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x811c34b3b86efda06fe847a5efb2b69125918661'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb6bd46621c3085b7882937a84016be949b6fdd8c'
  file: contracts/MetaBucks2.sol
  line: 159
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb6bd46621c3085b7882937a84016be949b6fdd8c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb6bd46621c3085b7882937a84016be949b6fdd8c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb6bd46621c3085b7882937a84016be949b6fdd8c'
  file: contracts/MetaBucks2.sol
  line: 154
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-account
  code: '0x811c34b3b86efda06fe847a5efb2b69125918661'
  is: empty
  says: The owner is an account without code.
  for: [what, justification, evidence-2, action, notes]
- id: supply
  call: '0xb6bd46621c3085b7882937a84016be949b6fdd8c'
  fn: totalSupply()(uint256)
  is: 3333
  says: The supply has reached its cap.
  for: [what, justification, evidence-2, notes]
- id: capacity
  call: '0xb6bd46621c3085b7882937a84016be949b6fdd8c'
  fn: MAX_SUPPLY()(uint256)
  is: 3333
  says: The mint cap equals current supply.
  for: [what, justification, evidence-2, notes]
- id: cap-guard
  source: '0xb6bd46621c3085b7882937a84016be949b6fdd8c'
  file: contracts/MetaBucks2.sol
  line: 91
  has: require(numberOfTokens + totalSupply() <= MAX_SUPPLY
  says: A positive public mint needs remaining supply.
  for: [what, justification, notes]
- id: reopening
  source: '0xb6bd46621c3085b7882937a84016be949b6fdd8c'
  file: contracts/MetaBucks2.sol
  lines: [111, 113]
  has: MAX_SUPPLY = _supply;
  says: The owner can raise the mint cap.
  for: [what, justification, evidence-2, action, notes]
- id: live-owner
  call: '0xb6bd46621c3085b7882937a84016be949b6fdd8c'
  fn: owner()(address)
  is: '0x811c34b3b86efda06fe847a5efb2b69125918661'
  says: The configuration setters retain a nonzero owner.
  for: [what, justification, evidence-2, action, notes]
- id: sale-enabled
  call: '0xb6bd46621c3085b7882937a84016be949b6fdd8c'
  fn: isPublicSaleActive()(bool)
  is: true
  says: The public sale flag is already enabled.
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Public mint requires ECDSA recovery; source and pinned checks establish a reached cap, a live owner and setters to reopen minting and rotate the signer, with no equivalent unsigned path."
  claims: "17b65ed068fc2273a1144fcf2ff2d1939ed3d6070931bdc0b1c5552bd11a5be1"
related: []
---

## What happens

MetaBucks2's signed public mint is dormant because its supply cap is reached. The owner can raise the cap and replace its signer. If reopened after the signing account moves to real code, its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [isAuthorized](https://etherscan.io/address/0xb6bd46621c3085b7882937a84016be949b6fdd8c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [Supply controls](https://etherscan.io/address/0xb6bd46621c3085b7882937a84016be949b6fdd8c#code) show the mint cap reached; its live owner can raise it and change the signer.

## Reviewer notes

### Mechanism

publicMint calls isAuthorized (contracts/MetaBucks2.sol:158–159), which compares ECDSA recovery with its stored signer. setSigner on line 154 changes it. Under EIP-8151 recovery fails for an account with real code; a delegated account still recovers. The imported MetaBucks contract is a separate dependency for freeMint, not the implementation of this signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Supply and MAX_SUPPLY both equal 3333; publicMint's positive mint is closed. setMaxSupply has no upper bound, and the owner is a nonzero account without code.
- isPublicSaleActive is true. A fresh caller with a fresh per-signature expiry/digest and exact payment satisfies the remaining local guards once the cap rises. ERC721A._safeMint limits batch size, not total supply, and has no external hook beyond the recipient callback.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading finds the signed mint dormant at its owner-adjustable cap.
