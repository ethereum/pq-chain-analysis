---
id: easy3earlybird-3c9f33ef-rotate-signer-before-migrating
format: 2
title: 'Easy3EarlyBird: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c9f33efb29e170a662ea62229b1a7d21510d5c8'
  name: Easy3EarlyBird
  code: verified
  code_url: https://etherscan.io/address/0x3c9f33efb29e170a662ea62229b1a7d21510d5c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7dc7d0bfcf0a3569c99eaf26aace359b6ba572f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRemoteSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3c9f33efb29e170a662ea62229b1a7d21510d5c8'
  file: Easy3EarlyBird.sol
  line: 609
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(msgHash), signature);
  says: _validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3c9f33efb29e170a662ea62229b1a7d21510d5c8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3c9f33efb29e170a662ea62229b1a7d21510d5c8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3c9f33efb29e170a662ea62229b1a7d21510d5c8'
  file: Easy3EarlyBird.sol
  line: 610
  has: require(signer == remoteSigner, "invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3c9f33efb29e170a662ea62229b1a7d21510d5c8'
  file: Easy3EarlyBird.sol
  line: 1185
  has: function setRemoteSigner
  says: setRemoteSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3c9f33efb29e170a662ea62229b1a7d21510d5c8'
  fn: remoteSigner()(address)
  is: '0x423e3e1de6dcdafdae15b4bb13b32db7dd671dec'
  says: The signer it keeps in storage is 0x423e3e1de6dcdafdae15b4bb13b32db7dd671dec at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x423e3e1de6dcdafdae15b4bb13b32db7dd671dec'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 609-610 compare an ECDSA-recovered address with stored remoteSigner (0x423e\u20261dec, no code); onlyOwner setRemoteSigner (line 1185) can replace it; no ERC-1271 path."
  claims: "52711d59f2bea7cc579bad3aaee179f16bc30167bae28985f467e926d37f7c65"
related: []
---

## What happens

Easy3EarlyBird checks an ECDSA signature in _validSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setRemoteSigner changes the signer.

## Evidence

- [_validSignature](https://etherscan.io/address/0x3c9f33efb29e170a662ea62229b1a7d21510d5c8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setRemoteSigner](https://etherscan.io/address/0x3c9f33efb29e170a662ea62229b1a7d21510d5c8#code) changes the signer (through _setRemoteSigner); only the owner can call it.
- The signer at the block is [0x423e…1dec](https://etherscan.io/address/0x423e3e1de6dcdafdae15b4bb13b32db7dd671dec), an account without code.

## Reviewer notes

### Mechanism

_validSignature (Easy3EarlyBird.sol, line 608) recovers a signer on line 609 and tests it on line 610 against the signer it keeps in storage (remoteSigner() returns 0x423e3e1de6dcdafdae15b4bb13b32db7dd671dec). Neither isValidSignature selector is in the code, so that account is never asked. _setRemoteSigner (Easy3EarlyBird.sol, line 604) writes it, called by setRemoteSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
