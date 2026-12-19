---
id: junglemaniacs-4c76d0be-rotate-signer-before-migrating
format: 2
title: 'Junglemaniacs: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale ended in 2022. If the owner reopens it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c76d0be8af64e17b95620958d62e423001bcb53'
  name: Junglemaniacs
  code: verified
  code_url: https://etherscan.io/address/0x4c76d0be8af64e17b95620958d62e423001bcb53#code
  copies: 1
  upgradeable: 'no'
  admin: '0x044b1e492e72073a311f0a209c318a229d542ef5'
value:
  usd: 522
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setPasswordSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4c76d0be8af64e17b95620958d62e423001bcb53'
  file: contracts/Junglemaniacs.sol
  line: 101
  has: return recoverSigner(message, signature) == passwordSigner;
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4c76d0be8af64e17b95620958d62e423001bcb53'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4c76d0be8af64e17b95620958d62e423001bcb53'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4c76d0be8af64e17b95620958d62e423001bcb53'
  file: contracts/Junglemaniacs.sol
  line: 179
  has: function setPasswordSigner
  says: setPasswordSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x36d8bfb015b07cda7bbfcb022910640d5b202196'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x4c76d0be8af64e17b95620958d62e423001bcb53'
  file: contracts/Junglemaniacs.sol
  line: 67
  has: if (currentTime > puSaleTime) revert PreSaleEnded();
  says: preSaleMint reverts once the public sale time has passed
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-end
  call: '0x4c76d0be8af64e17b95620958d62e423001bcb53'
  fn: puSaleTime()(uint256)
  is: 1656613200
  says: The presale ended at 1656613200 (2022-06-30 18:20 UTC), long before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-setter
  source: '0x4c76d0be8af64e17b95620958d62e423001bcb53'
  file: contracts/Junglemaniacs.sol
  lines:
  - 171
  - 172
  has: 'function setPuSaleTime(uint256 _puSaleTime) public onlyOwner { puSaleTime = _puSaleTime;'
  says: The owner can move the end of the presale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x4c76d0be8af64e17b95620958d62e423001bcb53'
  fn: owner()(address)
  is: '0x044b1e492e72073a311f0a209c318a229d542ef5'
  says: The owner can reopen the presale and replace the signer
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0x044b1e492e72073a311f0a209c318a229d542ef5'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x044b1e492e72073a311f0a209c318a229d542ef5'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint reverts after puSaleTime 1656613200 (line 67); owner can setPuSaleTime and setPasswordSigner; no 1271"
  claims: "6d9fbdc1be84d430fe918ae418aff4894f977603e48a5202f8752b3e5bc9333d"
related: []
---

## What happens

Junglemaniacs' preSaleMint, the only function that mints on a signature, is dormant: the presale ended on 2022-06-30. The owner can move that date; then presale mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [preSaleMint](https://etherscan.io/address/0x4c76d0be8af64e17b95620958d62e423001bcb53#code) checks an ECDSA signature in isWhitelisted against the stored signer and reverts once puSaleTime has passed.
- [setPuSaleTime and setPasswordSigner](https://etherscan.io/address/0x4c76d0be8af64e17b95620958d62e423001bcb53#code) move the presale's end and replace the signer; only the owner can call them.
- The presale ended at 1656613200 (2022-06-30); the owner is [0x044b…2ef5](https://etherscan.io/address/0x044b1e492e72073a311f0a209c318a229d542ef5), an account without code.

## Reviewer notes

### Mechanism

isWhitelisted (contracts/Junglemaniacs.sol, line 89) recovers a signer on line 101 and tests it on line 101 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setPasswordSigner (contracts/Junglemaniacs.sol, line 179) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: puSaleTime is 1656613200 (2022-06-30) and preSaleMint (line 67) reverts after it. The owner, an account without code that has sent transactions, can move it with setPuSaleTime (line 171); the path is not closed for good. The public sale (pubSaleMint) is on other terms: no signature, another price.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that the presale ended on 2022-06-30 and that the owner can move its end with setPuSaleTime; migration notice and rating stand.
