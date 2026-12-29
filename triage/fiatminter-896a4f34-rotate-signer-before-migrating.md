---
id: fiatminter-896a4f34-rotate-signer-before-migrating
format: 2
title: 'FiatMinter: replace a signer before its account moves to real code'
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x896a4f34ec6e9486c153b8c9d05281f79e0bf8ec'
  name: FiatMinter
  code: verified
  code_url: https://etherscan.io/address/0x896a4f34ec6e9486c153b8c9d05281f79e0bf8ec#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x896a4f34ec6e9486c153b8c9d05281f79e0bf8ec'
  file: contracts/FiatMinter.sol
  line: 244
  has: address verifiedAddress = messageHash.toEthSignedMessageHash().recover(signature_);
  says: acceptMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x896a4f34ec6e9486c153b8c9d05281f79e0bf8ec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x896a4f34ec6e9486c153b8c9d05281f79e0bf8ec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x896a4f34ec6e9486c153b8c9d05281f79e0bf8ec'
  file: contracts/FiatMinter.sol
  line: 245
  has: if (!hasRole(FIAT_MINTER_ROLE(companyId), verifiedAddress)) revert InvalidSignature();
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x896a4f34ec6e9486c153b8c9d05281f79e0bf8ec'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related: []
---

## What happens

FiatMinter accepts a call to acceptMint only with an ECDSA signature of a holder of its signing role. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. grantRole changes who may sign.

## Evidence

- [acceptMint](https://etherscan.io/address/0x896a4f34ec6e9486c153b8c9d05281f79e0bf8ec#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x896a4f34ec6e9486c153b8c9d05281f79e0bf8ec#code) changes who may sign.

## Reviewer notes

### Mechanism

acceptMint (contracts/FiatMinter.sol, line 229) recovers a signer on line 244 and tests it on line 245 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; 1 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: grantRole is gated by definition (onlyRole(getRoleAdmin(role))), but FIAT_MINTER_ROLE(companyId) is parameterized per company and this card names no admin candidate; getRoleMemberCount is absent (not enumerable) and a wider log scan is out of reach here, so who can actually call grantRole for a given company's role is unread. Moved from fixed/ to triage/, still a candidate, pending that answer.

### Questions

- Who holds the role that administers FIAT_MINTER_ROLE(companyId) for the company this contract's acceptMint checks, and is that account live? Not read.
