---
id: cryptonerdz-5a192ff1-rotate-signer-before-migrating
format: 2
title: 'CryptoNerdz: the presale signer can no longer be replaced'
status: candidate
severity: INFORMATIONAL
justification: 'The presale is off, and its owner is a contract that can neither turn it on nor change the signer.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a192ff14810ecea58b977f7479f893ae919c55d'
  name: CryptoNerdz
  code: verified
  code_url: https://etherscan.io/address/0x5a192ff14810ecea58b977f7479f893ae919c55d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x772220ae1553ac5f37b3475d1312a199a840c549'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: 
evidence_level: source
checks:
- id: recover
  source: '0x5a192ff14810ecea58b977f7479f893ae919c55d'
  file: contracts/ControlledAccess.sol
  line: 55
  has: address sig = ecrecover(message, _v, _r, _s);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5a192ff14810ecea58b977f7479f893ae919c55d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5a192ff14810ecea58b977f7479f893ae919c55d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5a192ff14810ecea58b977f7479f893ae919c55d'
  file: contracts/ControlledAccess.sol
  line: 56
  has: require(sig == signerAddress);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5a192ff14810ecea58b977f7479f893ae919c55d'
  file: contracts/ControlledAccess.sol
  line: 32
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5a192ff14810ecea58b977f7479f893ae919c55d'
  fn: signerAddress()(address)
  is: '0x5b2dd4138b38377590432b4ec777463ac35d86b6'
  says: The signer it keeps in storage is 0x5b2dd4138b38377590432b4ec777463ac35d86b6 at the block
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x5b2dd4138b38377590432b4ec777463ac35d86b6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x5a192ff14810ecea58b977f7479f893ae919c55d'
  file: 'Cryptonerdz.sol'
  line: 58
  has: 'require(presaleActive, "PresaleNotLive");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x5a192ff14810ecea58b977f7479f893ae919c55d'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'presaleActive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x5a192ff14810ecea58b977f7479f893ae919c55d'
  file: 'Cryptonerdz.sol'
  lines: [174, 175]
  has: 'function togglePresale() external onlyOwner { presaleActive = !presaleActive;'
  says: 'only the owner can turn it on with togglePresale'
  for: [what, evidence-2, notes]
- id: owner-no-toggle
  selector: '0x772220ae1553ac5f37b3475d1312a199a840c549'
  fn: togglePresale()
  absent: true
  says: "the owner contract's code doesn't hold the selector of togglePresale, so it can't call it"
  for: [what, justification, evidence-2, notes]
- id: owner-own-signer
  source: '0x772220ae1553ac5f37b3475d1312a199a840c549'
  file: src/ControlledAccess.sol
  lines: [28, 29]
  has: "signerAddress = newAddress;"
  says: "the owner contract's own setSignerAddress changes its own signer, not the token's"
  for: [what, justification, evidence-2, notes]
- id: shut-owner
  call: '0x5a192ff14810ecea58b977f7479f893ae919c55d'
  fn: 'owner()(address)'
  is: '0x772220ae1553ac5f37b3475d1312a199a840c549'
  says: 'the owner is a contract'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleActive() read; Cryptonerdz.sol:58); the owner can reopen it with togglePresale (line 174); recovery against the signer, no 1271 selector."
  claims: "462e6e4c4d7a9bf761a67439d2be3e1818534a726a35470c6cde8da5464560c4"
related: []
---

## What happens

CryptoNerdz's presaleMint takes only a mint that one stored key signed with ECDSA, and the presale is off. The token's owner is a minting contract with no call that turns the presale on or changes that key. If the presale were on, mints would stop once the key's account takes real code.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x5a192ff14810ecea58b977f7479f893ae919c55d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [The owner](https://etherscan.io/address/0x772220ae1553ac5f37b3475d1312a199a840c549#code), a verified minting contract, has no call to the token's setSignerAddress or togglePresale.
- The signer at the block is [0x5b2d…86b6](https://etherscan.io/address/0x5b2dd4138b38377590432b4ec777463ac35d86b6), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (contracts/ControlledAccess.sol, line 45) recovers a signer on line 55 and tests it on line 56 against the signer it keeps in storage (signerAddress() returns 0x5b2dd4138b38377590432b4ec777463ac35d86b6). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/ControlledAccess.sol, line 32) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is shut: presaleActive() is false, so presaleMint reverts at line 58. Only the owner can call togglePresale (line 174), and the owner contract 0x772220ae has no such call. Its own setSignerAddress and transferOwnership change its own signer and owner. A run of setSignerAddress on it leaves the token's signer unchanged. It is not a proxy.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### Questions

- The signed path is shut and nothing found can reopen it. Should this card be removed as not affected?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: re-read for #6132: the owner contract can neither replace the signer nor reopen the presale. Moved from `fixed/` to `triage/`.
