---
id: paperclaim-28b702a9-rotate-signer-before-migrating
format: 2
title: 'PaperClaim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'ClaimTokens is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207'
  name: PaperClaim
  code: verified
  code_url: https://etherscan.io/address/0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207#code
  copies: 1
  upgradeable: 'no'
  admin: '0x64969d0bae6ec1633b0ffc5c232b353f6560a403'
value:
  usd: 19
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207'
  file: contracts/PaperClaim.sol
  line: 57
  has: return ECDSA.recover(hash, signature) == signerAddress;
  says: verifySender recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207'
  file: contracts/PaperClaim.sol
  line: 123
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207'
  fn: signerAddress()(address)
  is: '0xa8e29a2566a9f7c485955b3267352663e6db854f'
  says: The signer it keeps in storage is 0xa8e29a2566a9f7c485955b3267352663e6db854f at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xa8e29a2566a9f7c485955b3267352663e6db854f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207'
  file: 'PaperClaim.sol'
  line: 62
  has: 'require (isActive, "Contract is not active");'
  says: 'claimTokens reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207'
  fn: 'isActive()(bool)'
  is: false
  says: 'isActive at the block: claimTokens is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207'
  file: 'PaperClaim.sol'
  lines: [106, 108]
  has: 'function setActive(bool newIsActive) external onlyOwner { if( isActive != newIsActive ) isActive = newIsActive;'
  says: 'the owner can turn it on with setActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207'
  fn: 'owner()(address)'
  is: '0x64969d0bae6ec1633b0ffc5c232b353f6560a403'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimTokens is shut at the block (isActive() read; PaperClaim.sol:62); the owner can reopen it with setActive (line 106); recovery against the signer, no 1271 selector."
  claims: "bae01dae0c3fd9b35387e9a8dc443e220355a1e94e3f57c5c710951bd48af236"
related: []
---

## What happens

PaperClaim's claimTokens checks the stored signer's ECDSA signature, and at the block claimTokens is shut: isActive is off. The owner can turn it on; then a signer that takes real code breaks claimTokens. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySender](https://etherscan.io/address/0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setActive](https://etherscan.io/address/0x28b702a9f771bfc04fa95ca57ad4a29ff4b39207#code) change the signer and reopen claimTokens, which is shut at the block.
- The signer at the block is [0xa8e2…854f](https://etherscan.io/address/0xa8e29a2566a9f7c485955b3267352663e6db854f), an account without code.

## Reviewer notes

### Mechanism

verifySender (contracts/PaperClaim.sol, line 55) recovers a signer on line 57 and tests it on line 57 against the signer it keeps in storage (signerAddress() returns 0xa8e29a2566a9f7c485955b3267352663e6db854f). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/PaperClaim.sol, line 123) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isActive() is false at the block, so claimTokens reverts (line 62). The owner, an account without code that has sent transactions, can turn it on with setActive (line 106); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
