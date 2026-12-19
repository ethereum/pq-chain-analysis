---
id: goatsoup-608c2feb-rotate-signer-before-migrating
format: 2
title: 'GoatSoup: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0'
  name: GoatSoup
  code: verified
  code_url: https://etherscan.io/address/0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdffa053e43c3285f2e865c4619edda94f84284bc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 87
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0'
  file: GoatSoup.sol
  line: 46
  has: return _signer == hash.recover(signature);
  says: verifyPublicMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0'
  file: GoatSoup.sol
  line: 107
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x818cda2ba9cbc2de202105e08df37a26793f96a1'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0'
  file: 'GoatSoup.sol'
  line: 55
  has: 'require(saleLive, "NOT_RELEASED");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0'
  fn: 'saleLive()(bool)'
  is: false
  says: 'saleLive at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0'
  file: 'GoatSoup.sol'
  lines: [99, 100]
  has: 'function flipSaleState() external onlyOwner { saleLive = !saleLive;'
  says: 'the owner can turn it on with flipSaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0'
  fn: 'owner()(address)'
  is: '0xdffa053e43c3285f2e865c4619edda94f84284bc'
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (saleLive() read; GoatSoup.sol:55); the owner can reopen it with flipSaleState (line 99); recovery against the signer, no 1271 selector."
  claims: "b74b6d41421484ec8271b7bee1a335c176e78e899240ee550ef1f908af5bf2fa"
related: []
---

## What happens

GoatSoup's mint checks the stored signer's ECDSA signature, and at the block mint is shut: saleLive is off. The owner can turn it on; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyPublicMint](https://etherscan.io/address/0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and flipSaleState](https://etherscan.io/address/0x608c2feb6b80993b26ffb6fa84f454ad3ac38bf0#code) change the signer and reopen mint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x818c…96a1](https://etherscan.io/address/0x818cda2ba9cbc2de202105e08df37a26793f96a1), an account without code.

## Reviewer notes

### Mechanism

verifyPublicMint (GoatSoup.sol, line 44) recovers a signer on line 46 and tests it on line 46 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (GoatSoup.sol, line 107) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleLive() is false at the block, so mint reverts (line 55). The owner, an account without code that has sent transactions, can turn it on with flipSaleState (line 99); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
