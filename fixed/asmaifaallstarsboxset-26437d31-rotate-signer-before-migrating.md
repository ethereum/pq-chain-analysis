---
id: asmaifaallstarsboxset-26437d31-rotate-signer-before-migrating
format: 2
title: 'ASMAIFAAllStarsBoxSet: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is finished. If the owner sets the stage back, a signer with real code breaks presale and sale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313'
  name: ASMAIFAAllStarsBoxSet
  code: verified
  code_url: https://etherscan.io/address/0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5f3f357194c32f9c2f1176cc39b9d6c214a1fdca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 61
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313'
  file: contracts/ASMAIFAAllStarsBoxSet.sol
  line: 69
  has: return (_recover(hash, token) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313'
  file: contracts/ASMAIFAAllStarsBoxSet.sol
  line: 163
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x60c2e8c73716ec13d5d21c62c0d540c521697530'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313'
  file: 'contracts/ASMAIFAAllStarsBoxSet.sol'
  line: 85
  has: 'require(status == Status.PreSale, ''Presale is not active.'');'
  says: presaleMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313'
  fn: 'status()(uint8)'
  is: 3
  says: At the block status() is 3, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313'
  file: 'contracts/ASMAIFAAllStarsBoxSet.sol'
  lines:
  - 158
  - 159
  has: 'function setStatus(Status _status) external onlyOwner {'
  says: The owner can set the stage back with setStatus
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313'
  fn: 'owner()(address)'
  is: '0x5f3f357194c32f9c2f1176cc39b9d6c214a1fdca'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: sale-condition
  source: '0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313'
  file: 'contracts/ASMAIFAAllStarsBoxSet.sol'
  line: 115
  has: 'require(status == Status.PublicSale, ''Sale is not active.'');'
  says: mint, the other signed entry, needs the public sale stage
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
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(status == Status.PreSale, ''Presale is not active.'');') that fails at the block ( fn: 'status()(uint8)'  is: 3 ); the owner, an account without code, can reopen it ('function setStatus(Status _status) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "0ab1c3efe3423fa97d576752bdb18885f56065b85cf89d44aae89139041959ad"
related: []
---

## What happens

ASMAIFAAllStarsBoxSet checks the signer's ECDSA signature for presale and sale mints, but the sale is finished. The owner can set the stage back; then a signer that takes real code breaks presale and sale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setStatus](https://etherscan.io/address/0x26437d312fb36bdd7ac9f322a6d4ccfe0c4fa313#code) change the signer and set the sale stage back, which is finished; only the owner can call them.
- The address recovered in its latest signature check on record is [0x60c2…7530](https://etherscan.io/address/0x60c2e8c73716ec13d5d21c62c0d540c521697530), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/ASMAIFAAllStarsBoxSet.sol, line 64) recovers a signer on line 69 and tests it on line 69 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/ASMAIFAAllStarsBoxSet.sol, line 163) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 3, Finished, so presaleMint, the signed entry, reverts at line 85. The owner, an account without code that has sent transactions, can set the stage back with setStatus (line 158); the path is not closed for good. mint, the other signed entry, needs the PublicSale stage (line 115) and is shut the same way.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
