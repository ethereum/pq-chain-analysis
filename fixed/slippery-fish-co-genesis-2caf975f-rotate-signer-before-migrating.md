---
id: slippery-fish-co-genesis-2caf975f-rotate-signer-before-migrating
format: 2
title: 'Slippery_Fish_Co_Genesis: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off. If the owner turns it on, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2caf975f4375bc9ed6966e73b23133f071ae6a31'
  name: Slippery_Fish_Co_Genesis
  code: verified
  code_url: https://etherscan.io/address/0x2caf975f4375bc9ed6966e73b23133f071ae6a31#code
  copies: 1
  upgradeable: 'no'
  admin: '0x721c60038f6da862c8f686bcfa89ca8fad9b7677'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2caf975f4375bc9ed6966e73b23133f071ae6a31'
  file: contracts/slipperyfishco.sol
  line: 191
  has: return hash.toEthSignedMessageHash().recover(signature) == owner();
  says: verifyOwnerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2caf975f4375bc9ed6966e73b23133f071ae6a31'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2caf975f4375bc9ed6966e73b23133f071ae6a31'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x2caf975f4375bc9ed6966e73b23133f071ae6a31'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2caf975f4375bc9ed6966e73b23133f071ae6a31'
  fn: owner()(address)
  is: '0x721c60038f6da862c8f686bcfa89ca8fad9b7677'
  says: Its owner is 0x721c60038f6da862c8f686bcfa89ca8fad9b7677 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x721c60038f6da862c8f686bcfa89ca8fad9b7677'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0x2caf975f4375bc9ed6966e73b23133f071ae6a31'
  file: contracts/slipperyfishco.sol
  line: 118
  has: 'require(presaleActive, "Presale is not active");'
  says: presaleMint needs presaleActive before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-off
  call: '0x2caf975f4375bc9ed6966e73b23133f071ae6a31'
  fn: presaleActive()(bool)
  is: 'false'
  says: presaleActive is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: presale-setter
  source: '0x2caf975f4375bc9ed6966e73b23133f071ae6a31'
  file: contracts/slipperyfishco.sol
  lines:
  - 166
  - 167
  has: 'function setPresaleActive(bool _active) external onlyOwner { presaleActive = _active;'
  says: The owner can turn the presale on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x2caf975f4375bc9ed6966e73b23133f071ae6a31'
  fn: owner()(address)
  is: '0x721c60038f6da862c8f686bcfa89ca8fad9b7677'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x721c60038f6da862c8f686bcfa89ca8fad9b7677'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x721c60038f6da862c8f686bcfa89ca8fad9b7677'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint needs presaleActive (off) then owner's ECDSA sig (slipperyfishco.sol:118,191); owner codeless, setPresaleActive and transferOwnership exist"
  claims: "538a902c7cf9174f4069a1e6ed30529a8e753bbaa5b5c105dd11e9f7e080bb76"
related: []
---

## What happens

Slippery_Fish_Co_Genesis's signed presaleMint is dormant: the presale is off. The owner can reopen it; then the owner's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. transferOwnership can replace the signer first.

## Evidence

- [presaleMint](https://etherscan.io/address/0x2caf975f4375bc9ed6966e73b23133f071ae6a31#code) needs presaleActive on before its ECDSA signature against the owner is accepted.
- [setPresaleActive](https://etherscan.io/address/0x2caf975f4375bc9ed6966e73b23133f071ae6a31#code) reopens the path; only the owner can call it. transferOwnership replaces the signer.
- presaleActive is off; the owner is [0x721c…7677](https://etherscan.io/address/0x721c60038f6da862c8f686bcfa89ca8fad9b7677), an account without code.

## Reviewer notes

### Mechanism

verifyOwnerSignature (contracts/slipperyfishco.sol, line 190) recovers a signer on line 191 and tests it on line 191 against its owner (owner() returns 0x721c60038f6da862c8f686bcfa89ca8fad9b7677). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive is off and presaleMint (line 118) needs it before the owner's signature is checked. The owner, an account without code that has sent transactions, can reopen it with setPresaleActive (line 166); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the presale flag that is off and the owner's setPresaleActive that reopens it; migration notice and rating stand.
