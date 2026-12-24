---
id: asmaifaallstarscharacter-96be46c5-fixed-signer
format: 2
title: 'ASMAIFAAllStarsCharacter: its fixed signer must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, token holders lose the configuration and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96be46c50e882dbd373081d08e0cde2b055adf6c'
  name: ASMAIFAAllStarsCharacter
  code: verified
  code_url: https://etherscan.io/address/0x96be46c50e882dbd373081d08e0cde2b055adf6c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5f3f357194c32f9c2f1176cc39b9d6c214a1fdca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 138
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x96be46c50e882dbd373081d08e0cde2b055adf6c'
  file: contracts/ASMAIFAAllStarsCharacter.sol
  line: 58
  has: return (_recover(hash, token) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x96be46c50e882dbd373081d08e0cde2b055adf6c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x96be46c50e882dbd373081d08e0cde2b055adf6c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x96be46c50e882dbd373081d08e0cde2b055adf6c'
  file: contracts/ASMAIFAAllStarsCharacter.sol
  line: 37
  has: _signer = signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6cc65583bdef08e022af7d8ab0089e8feeffae94'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x96be46c50e882dbd373081d08e0cde2b055adf6c"
  file: "contracts/ASMAIFAAllStarsCharacter.sol"
  line: 122
  has: "require(ownerOf(tokenId) == msg.sender, 'Permission denied.');"
  says: "configure acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: token holders hold the key's signature and lose the configuration; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "07955cc3202a01f1f272192e83a33721e73da2e3f1c2fc141fd570c010074c36"
related: []
---

## What happens

ASMAIFAAllStarsCharacter checks an ECDSA signature in _verify and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Token holders cannot make it vouch; a 7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [_verify](https://etherscan.io/address/0x96be46c50e882dbd373081d08e0cde2b055adf6c#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x96be46c50e882dbd373081d08e0cde2b055adf6c#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x6cc6…ae94](https://etherscan.io/address/0x6cc65583bdef08e022af7d8ab0089e8feeffae94), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/ASMAIFAAllStarsCharacter.sol, line 53) recovers a signer on line 58 and tests it on line 58 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signer is written on line 37 of contracts/ASMAIFAAllStarsCharacter.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: token holders send the key's signature and lose the configuration when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: any token that is neither frozen nor configured can still be configured; there is no end.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
