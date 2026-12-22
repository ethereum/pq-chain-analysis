---
id: tribepass-6f7dbd1f-rotate-signer-before-migrating
format: 2
title: 'tribepass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'presaleLive is off. If the owner turns it on, a signer with real code breaks presaleBuy; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851'
  name: tribepass
  code: verified
  code_url: https://etherscan.io/address/0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851#code
  copies: 1
  upgradeable: 'no'
  admin: '0x47870099eadc18dad6f85676220839afacbc322d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851'
  file: tribepass.sol
  line: 1682
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851'
  file: tribepass.sol
  line: 1757
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5d0c83a6bd7bf1986e5519c766f6568d2b390de0'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851'
  file: tribepass.sol
  line: 1721
  has: 'require (presaleLive, "PRESALE_CLOSED");'
  says: 'presaleBuy requires presaleLive before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state
  call: '0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851'
  fn: 'presaleLive()(bool)'
  is: false
  says: 'presaleLive is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851'
  file: tribepass.sol
  line: 1748
  has: 'function togglePresaleStatus() external onlyOwner {'
  says: 'Only the owner can turn presaleLive back on with togglePresaleStatus'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851'
  fn: 'owner()(address)'
  is: '0x47870099eadc18dad6f85676220839afacbc322d'
  says: 'The owner can turn the switch on and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x47870099eadc18dad6f85676220839afacbc322d'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x47870099eadc18dad6f85676220839afacbc322d'
  min: 1
  says: 'The owner has sent transactions, so its key can still call togglePresaleStatus'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleBuy needs presaleLive (false); owner's togglePresaleStatus reopens, setSignerAddress rotates; no 1271"
  claims: "a2a793de999f8805b907e52ca08e93efb3f024f202d9b0c1e77c8252d9e16208"
related: []
---

## What happens

TribePass's presaleBuy is dormant: presaleLive is off. The owner can turn it on with togglePresaleStatus; then calls need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [presaleBuy](https://etherscan.io/address/0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851#code) requires presaleLive, then checks an ECDSA signature against the stored signer.
- [togglePresaleStatus](https://etherscan.io/address/0x6f7dbd1f1b238eeb29c3306d7f9ad29c43ae9851#code) turns presaleLive back on; only the owner can call it.
- presaleLive is off at the block; the owner is [0x4787…322d](https://etherscan.io/address/0x47870099eadc18dad6f85676220839afacbc322d), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

matchAddresSigner (tribepass.sol, line 1677) recovers a signer on line 1682 and tests it on line 1682 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (tribepass.sol, line 1757) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleLive is off at the block and presaleBuy (line 1721) requires it. The owner, an account without code that has sent transactions, can turn it on with togglePresaleStatus (line 1748); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states presaleLive off at the block and how it reopens; migration notice and rating stand.
