---
id: chimerapillars-6f3b255e-rotate-signer-before-migrating
format: 2
title: 'ChimeraPillars: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims are off. If the owner turns them on, a signer with real code breaks signed claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3'
  name: ChimeraPillars
  code: verified
  code_url: https://etherscan.io/address/0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbcda7d6f6788b5b77fd96232e489d5bda7b5cbfc'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the signer with setSignedConfig before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3'
  file: contracts/Blimpie/SignedSecret.sol
  line: 29
  has: return _signer == _recoverSigner( _createHash( data ), signature );
  says: _isAuthorizedSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3'
  file: contracts/Blimpie/SignedSecret.sol
  line: 19
  has: function setSignedConfig
  says: setSignedConfig changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x07743f7cce5893a00125cea50145cb394a58dffe'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3'
  file: '/contracts/ChimeraPillars.sol'
  line: 65
  has: 'require( CONFIG.isClaimActive, "claim is not active" );'
  says: 'claim, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3'
  fn: 'CONFIG()(uint64,uint16,uint16,uint16,bool,bool,bool)'
  is:
  - 20000000000000000
  - 8888
  - 8
  - 8888
  - false
  - false
  - true
  says: 'At the block the isClaimActive field of CONFIG() is false, so claim reverts'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3'
  file: '/contracts/ChimeraPillars.sol'
  lines:
  - 143
  - 144
  has: 'function setConfig( MintConfig calldata config ) external onlyDelegates{'
  says: 'The owner can turn them on with setConfig'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3'
  fn: 'owner()(address)'
  is: '0xbcda7d6f6788b5b77fd96232e489d5bda7b5cbfc'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-delegate
  call: '0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3'
  fn: 'isDelegate(address)(bool)'
  args:
  - '0xbcda7d6f6788b5b77fd96232e489d5bda7b5cbfc'
  from: '0xbcda7d6f6788b5b77fd96232e489d5bda7b5cbfc'
  is: true
  says: 'The owner is a delegate, so it can call setConfig'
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
  note: "tools/verify_card.py, another model, from --prepare: claim, the only signed entry, requires CONFIG.isClaimActive (line 65), which is false; mint takes no signature; setConfig needs a delegate and isDelegate(owner) is true from the owner. Every claim is backed."
  claims: "75013bcb13107bd446a781c2b1eb98a79e3abda90693115ef33a7bd0a3728fba"
related: []
---

## What happens

ChimeraPillars checks the signer's ECDSA signature for signed claims, but claims are off. The owner can turn them on; then a signer that takes real code breaks signed claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isAuthorizedSigner](https://etherscan.io/address/0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignedConfig and setConfig](https://etherscan.io/address/0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3#code) change the signer and turn claims on, which are off; the owner can call both.
- The address recovered in its latest signature check on record is [0x0774…dffe](https://etherscan.io/address/0x07743f7cce5893a00125cea50145cb394a58dffe), an account without code.

## Reviewer notes

### Mechanism

_isAuthorizedSigner (contracts/Blimpie/SignedSecret.sol, line 28) recovers a signer on line 29 and tests it on line 29 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignedConfig (contracts/Blimpie/SignedSecret.sol, line 19) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the isClaimActive field of CONFIG() is false, so claim, the only entry that checks a signature (line 85), reverts at line 65; mint, open in the main sale, takes no signature. setConfig (line 143) needs a delegate, and the owner, an account without code that has sent transactions, is one; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
