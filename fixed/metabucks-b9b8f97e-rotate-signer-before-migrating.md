---
id: metabucks-b9b8f97e-rotate-signer-before-migrating
format: 2
title: 'MetaBucks: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed minting is dormant; the owner can reopen it and replace the signer before it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53'
  name: MetaBucks
  code: verified
  code_url: https://etherscan.io/address/0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53#code
  copies: 1
  upgradeable: 'no'
  admin: '0x811c34b3b86efda06fe847a5efb2b69125918661'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53'
  file: contracts/MetaBucks.sol
  line: 215
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53'
  file: contracts/MetaBucks.sol
  line: 210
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
- id: sale-closed
  call: '0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53'
  fn: isPublicSaleActive()(bool)
  is: false
  says: The signed public sale is disabled.
  for: [what, justification, evidence-2, notes]
- id: sale-guard
  source: '0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53'
  file: contracts/MetaBucks.sol
  lines: [81, 83]
  has: require(isPublicSaleActive
  says: The public-mint modifier requires the sale to be active.
  for: [what, justification, notes]
- id: reopening
  source: '0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53'
  file: contracts/MetaBucks.sol
  lines: [161, 163]
  has: isPublicSaleActive = !isPublicSaleActive;
  says: The owner can reopen the public sale.
  for: [what, justification, evidence-2, action, notes]
- id: live-owner
  call: '0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53'
  fn: owner()(address)
  is: '0x811c34b3b86efda06fe847a5efb2b69125918661'
  says: The configuration setters retain a nonzero owner.
  for: [what, justification, evidence-2, action, notes]
- id: supply
  call: '0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53'
  fn: totalSupply()(uint256)
  is: 556
  says: Supply remains below the mint cap.
  for: [notes]
- id: capacity
  call: '0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53'
  fn: MAX_SUPPLY()(uint256)
  is: 3333
  says: The supply cap is above current supply.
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
  note: "tools/verify_card.py, another model, from --prepare: publicMint requires the stored signer's ECDSA signature; source and pinned checks show a disabled sale with spare supply and a live owner able to reopen it and replace the signer."
  claims: "97fbffbb3c249243499b5a6ef5045d3542bde547ba987e4e87f8a2de2251dfc0"
related: []
---

## What happens

MetaBucks' signed public mint is dormant because its sale is disabled. The owner can reopen it and replace its signer. If reopened after the signing account moves to real code, its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [isAuthorized](https://etherscan.io/address/0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [Sale controls](https://etherscan.io/address/0xb9b8f97ef48127a8915c689c0e3ebcf0d74acc53#code) show the public sale disabled; its live owner can reopen it and change the signer.

## Reviewer notes

### Mechanism

isAuthorized (contracts/MetaBucks.sol, line 214) recovers a signer on line 215 and tests it on line 215 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MetaBucks.sol, line 210) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- publicMint uses isSecured(4), which requires isPublicSaleActive; it is false. togglePublicMintStatus can reopen it. The owner is nonzero with no code.
- Supply 556 remains below 3333. A fresh caller and per-signature expiry/digest avoid the wallet and reuse guards. Exact payment and a positive one-token mint pass the remaining local checks; ERC721A has no external mint hook beyond the recipient callback.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading finds the public sale dormant and reopenable by its owner.
