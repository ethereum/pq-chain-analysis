---
id: parallaxgenesis-eecd1c04-rotate-signer-before-migrating
format: 2
title: 'ParallaxGenesis: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PrivateMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeecd1c042c378676ee1985dd66481b2589a809f9'
  name: ParallaxGenesis
  code: verified
  code_url: https://etherscan.io/address/0xeecd1c042c378676ee1985dd66481b2589a809f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x74852c9d93378f70b683883554a1b8a644d7136b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 27
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xeecd1c042c378676ee1985dd66481b2589a809f9'
  file: contracts/ParallaxGenesis.sol
  line: 176
  has: return signerAddress == hash.recover(signature);
  says: whitelistSigned recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xeecd1c042c378676ee1985dd66481b2589a809f9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeecd1c042c378676ee1985dd66481b2589a809f9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xeecd1c042c378676ee1985dd66481b2589a809f9'
  file: contracts/ParallaxGenesis.sol
  line: 256
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xa627eadbb3efb587ff9114f193dbfb9e53644165'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xeecd1c042c378676ee1985dd66481b2589a809f9'
  file: 'ParallaxGenesis.sol'
  line: 104
  has: 'require(presaleActive, "PARALLAX: PRIVATE SALE CLOSED");'
  says: 'privateMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xeecd1c042c378676ee1985dd66481b2589a809f9'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'presaleActive at the block: privateMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xeecd1c042c378676ee1985dd66481b2589a809f9'
  file: 'ParallaxGenesis.sol'
  lines: [208, 209]
  has: 'function setPresaleState(bool _presaleState) external onlyOwner { presaleActive = _presaleState;'
  says: 'the owner can turn it on with setPresaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xeecd1c042c378676ee1985dd66481b2589a809f9'
  fn: 'owner()(address)'
  is: '0x74852c9d93378f70b683883554a1b8a644d7136b'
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
  note: "tools/verify_card.py, another model, from --prepare: privateMint is shut at the block (presaleActive() read; ParallaxGenesis.sol:104); the owner can reopen it with setPresaleState (line 208); recovery against the signer, no 1271 selector."
  claims: "38b2eff196169955647102e16b525d1189ea86e4a56e210afd5b316f34ff8bb5"
related: []
---

## What happens

ParallaxGenesis's privateMint checks the stored signer's ECDSA signature, and at the block privateMint is shut: presaleActive is off. The owner can turn it on; then a signer that takes real code breaks privateMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whitelistSigned](https://etherscan.io/address/0xeecd1c042c378676ee1985dd66481b2589a809f9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPresaleState](https://etherscan.io/address/0xeecd1c042c378676ee1985dd66481b2589a809f9#code) change the signer and reopen privateMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xa627…4165](https://etherscan.io/address/0xa627eadbb3efb587ff9114f193dbfb9e53644165), an account without code.

## Reviewer notes

### Mechanism

whitelistSigned (contracts/ParallaxGenesis.sol, line 170) recovers a signer on line 176 and tests it on line 176 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/ParallaxGenesis.sol, line 256) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false at the block, so privateMint reverts (line 104). The owner, an account without code that has sent transactions, can turn it on with setPresaleState (line 208); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
