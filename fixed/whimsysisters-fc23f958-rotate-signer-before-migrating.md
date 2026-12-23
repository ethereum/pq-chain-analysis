---
id: whimsysisters-fc23f958-rotate-signer-before-migrating
format: 2
title: 'WhimsySisters: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has passed. If the owner moves it, a signer with real code stops it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc23f958c86d944418d7965a5f6582d1e96db1be'
  name: WhimsySisters
  code: verified
  code_url: https://etherscan.io/address/0xfc23f958c86d944418d7965a5f6582d1e96db1be#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa12eeeaad1d13f0938febd6a1b0e8b10ab31dbd6'
value:
  usd: 40
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with configure before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfc23f958c86d944418d7965a5f6582d1e96db1be'
  file: contracts/WhimsySisters.sol
  line: 71
  has: 'require(signature.length > 0 && recoverSignerAddress(_msgSender(), signature) == authorizedSigner, "tx sender '
  says: presale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfc23f958c86d944418d7965a5f6582d1e96db1be'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfc23f958c86d944418d7965a5f6582d1e96db1be'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfc23f958c86d944418d7965a5f6582d1e96db1be'
  file: contracts/WhimsySisters.sol
  line: 39
  has: function configure
  says: configure changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfc23f958c86d944418d7965a5f6582d1e96db1be'
  fn: authorizedSigner()(address)
  is: '0xf89c869460aa20b8a0982a5d90f2470e8f6ebc65'
  says: The signer it keeps in storage is 0xf89c869460aa20b8a0982a5d90f2470e8f6ebc65 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xf89c869460aa20b8a0982a5d90f2470e8f6ebc65'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard
  source: '0xfc23f958c86d944418d7965a5f6582d1e96db1be'
  file: 'contracts/WhimsySisters.sol'
  line: 70
  has: 'require(block.timestamp >= presaleStartTimestamp && block.timestamp < publicSaleStartTimestamp, "Presale minting is not available");'
  says: 'presale runs only before the public sale starts, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0xfc23f958c86d944418d7965a5f6582d1e96db1be'
  fn: 'publicSaleStartTimestamp()(uint256)'
  is: '1651953600'
  says: 'The public sale started at timestamp 1651953600, before the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0xfc23f958c86d944418d7965a5f6582d1e96db1be'
  file: 'contracts/WhimsySisters.sol'
  line: 50
  has: 'publicSaleStartTimestamp = _publicSaleStartTimestamp;'
  says: 'configure sets the sale times'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0xfc23f958c86d944418d7965a5f6582d1e96db1be'
  fn: 'owner()(address)'
  is: '0xa12eeeaad1d13f0938febd6a1b0e8b10ab31dbd6'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0xa12eeeaad1d13f0938febd6a1b0e8b10ab31dbd6'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0xa12eeeaad1d13f0938febd6a1b0e8b10ab31dbd6'
  min: 2609
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: configure
  source: '0xfc23f958c86d944418d7965a5f6582d1e96db1be'
  file: 'contracts/WhimsySisters.sol'
  line: 46
  has: ') external onlyOwner {'
  says: 'Only the owner can call configure'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: presale window passed (public start 1651953600); owner EOA can move it via configure (onlyOwner, sets times and signer); _verify-free ECDSA, no 1271"
  claims: "aa4a7d8687b2bc9675472c67dcfb078d28a7ccdc41d5995d6b4d581a62b325ca"
related: []
---

## What happens

WhimsySisters' presale is dormant: its window ended when the public sale began. The owner can move it with configure; then presale mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [presale](https://etherscan.io/address/0xfc23f958c86d944418d7965a5f6582d1e96db1be#code) runs only before the public sale starts, then checks an ECDSA signature against the stored signer.
- [configure](https://etherscan.io/address/0xfc23f958c86d944418d7965a5f6582d1e96db1be#code) sets the sale times and the signer; only the owner can call it.
- The public sale started at timestamp 1651953600; the owner is [0xa12e…dbd6](https://etherscan.io/address/0xa12eeeaad1d13f0938febd6a1b0e8b10ab31dbd6), an account without code.

## Reviewer notes

### Mechanism

presale (contracts/WhimsySisters.sol, line 69) recovers a signer on line 71 and tests it on line 71 against the signer it keeps in storage (authorizedSigner() returns 0xf89c869460aa20b8a0982a5d90f2470e8f6ebc65). Neither isValidSignature selector is in the code, so that account is never asked. configure (contracts/WhimsySisters.sol, line 39) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSaleStartTimestamp is 1651953600, before the block, and presale (line 70) needs a time before it. The owner, an account without code that has sent transactions, can move it with configure (lines 46, 50); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the presale window that has passed and the owner's configure that reopens it; migration notice and rating stand.
