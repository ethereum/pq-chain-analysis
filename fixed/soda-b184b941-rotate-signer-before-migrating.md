---
id: soda-b184b941-rotate-signer-before-migrating
format: 2
title: 'SODA: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off. If the owner turns it on, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb184b9414e7d7c436b7097ed2c774bb56fae392f'
  name: SODA
  code: verified
  code_url: https://etherscan.io/address/0xb184b9414e7d7c436b7097ed2c774bb56fae392f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe789d673dfb3c46801c6e1b1b707189a891b7fc8'
value:
  usd: 1980
  basis: held
activity:
  txs_90d: 190
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb184b9414e7d7c436b7097ed2c774bb56fae392f'
  file: SODA.sol
  line: 539
  has: address sig = ecrecover(message, _v, _r, _s);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb184b9414e7d7c436b7097ed2c774bb56fae392f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb184b9414e7d7c436b7097ed2c774bb56fae392f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb184b9414e7d7c436b7097ed2c774bb56fae392f'
  file: SODA.sol
  line: 541
  has: require(signerAddress == sig, "Signature does not match");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb184b9414e7d7c436b7097ed2c774bb56fae392f'
  file: SODA.sol
  line: 516
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb184b9414e7d7c436b7097ed2c774bb56fae392f'
  fn: signerAddress()(address)
  is: '0x5b2dd4138b38377590432b4ec777463ac35d86b6'
  says: The signer it keeps in storage is 0x5b2dd4138b38377590432b4ec777463ac35d86b6 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5b2dd4138b38377590432b4ec777463ac35d86b6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0xb184b9414e7d7c436b7097ed2c774bb56fae392f'
  file: SODA.sol
  line: 704
  has: 'require(presaleActive);'
  says: presaleMint needs presaleActive
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-off
  call: '0xb184b9414e7d7c436b7097ed2c774bb56fae392f'
  fn: presaleActive()(bool)
  is: 'false'
  says: presaleActive is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: presale-setter
  source: '0xb184b9414e7d7c436b7097ed2c774bb56fae392f'
  file: SODA.sol
  lines:
  - 756
  - 757
  has: 'function activatePresale() public onlyOwner { presaleActive = true;'
  says: The owner can turn the presale on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xb184b9414e7d7c436b7097ed2c774bb56fae392f'
  fn: owner()(address)
  is: '0xe789d673dfb3c46801c6e1b1b707189a891b7fc8'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xe789d673dfb3c46801c6e1b1b707189a891b7fc8'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xe789d673dfb3c46801c6e1b1b707189a891b7fc8'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint needs presaleActive (off, SODA.sol:704), signer ecrecover match (539-541); owner codeless can activatePresale and setSignerAddress"
  claims: "d6b634ca030635e48629c4be80f5d55831d0e65529ec818562fc03a4bbc3f190"
related: []
---

## What happens

SODA's signed presaleMint is dormant: the presale is off. The owner can reopen it; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setSignerAddress can replace the signer first.

## Evidence

- [presaleMint](https://etherscan.io/address/0xb184b9414e7d7c436b7097ed2c774bb56fae392f#code) needs presaleActive on before its ECDSA signature against the stored signer is accepted.
- [activatePresale](https://etherscan.io/address/0xb184b9414e7d7c436b7097ed2c774bb56fae392f#code) reopens the path; only the owner can call it. setSignerAddress replaces the signer.
- presaleActive is off; the owner is [0xe789…7fc8](https://etherscan.io/address/0xe789d673dfb3c46801c6e1b1b707189a891b7fc8), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (SODA.sol, line 529) recovers a signer on line 539 and tests it on line 541 against the signer it keeps in storage (signerAddress() returns 0x5b2dd4138b38377590432b4ec777463ac35d86b6). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (SODA.sol, line 516) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive is off and presaleMint (line 704) reverts on it, after its signature modifier. The owner, an account without code that has sent transactions, can reopen it with activatePresale (line 756); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the presale flag that is off and the owner's activatePresale that reopens it; migration notice and rating stand.
