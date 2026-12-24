---
id: collections-4b91742e-fixed-signer
format: 2
title: 'Collections: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, creators lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b91742e0427f561ecf8483c5cf04c88bc37c24b'
  name: Collections
  code: verified
  code_url: https://etherscan.io/address/0x4b91742e0427f561ecf8483c5cf04c88bc37c24b#code
  copies: 2
  family: 26e2790edb5ae926092a704aebcd1022
  upgradeable: 'no'
  admin: '0x937f99b2fdb82b746a73faa92576cd3f7f1c7959'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x4b91742e0427f561ecf8483c5cf04c88bc37c24b'
  file: contracts/Collections.sol
  line: 107
  has: return messageHash.recover(signature) == _verificationAddress;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4b91742e0427f561ecf8483c5cf04c88bc37c24b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4b91742e0427f561ecf8483c5cf04c88bc37c24b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x4b91742e0427f561ecf8483c5cf04c88bc37c24b'
  file: contracts/Collections.sol
  line: 45
  has: _verificationAddress = verificationAddress_;
  says: the signer is written here, once, at initialization
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x86bc420ae367fb19fb7786cda2e0c2d88d27bab1'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x4b91742e0427f561ecf8483c5cf04c88bc37c24b"
  file: "contracts/Collections.sol"
  line: 66
  has: "_safeMint(msg.sender, _tokenId);"
  says: "create acts for its sender: the user sends it with the signature"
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
  note: "tools/verify_card.py, another model, from --prepare: creators hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "455366d9c1441ea214dc938210922506d651c887b2737a6766b230986d8df457"
related: []
---

## What happens

Collections checks an ECDSA signature in _verify and accepts only a signer fixed at initialization. If that account takes real code its signatures are refused. Creators cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [_verify](https://etherscan.io/address/0x4b91742e0427f561ecf8483c5cf04c88bc37c24b#code) recovers the signature with ECDSA and accepts only a signer fixed at initialization; the code never asks that account.
- The signer is written [once, at initialization](https://etherscan.io/address/0x4b91742e0427f561ecf8483c5cf04c88bc37c24b#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x86bc…bab1](https://etherscan.io/address/0x86bc420ae367fb19fb7786cda2e0c2d88d27bab1), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/Collections.sol, line 93) recovers a signer on line 107 and tests it on line 107 against a signer fixed at initialization. Neither isValidSignature selector is in the code, so that account is never asked. _verificationAddress is written on line 45 of contracts/Collections.sol (once, at initialization); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: creators send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: creation has no pause, end or cap; one token exists at the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
