---
id: nftygify-77a2ae79-fixed-signer
format: 2
title: 'NFTYGiFY: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77a2ae79d314686b2a66a5cbc9f58ad1f345bbe1'
  name: NFTYGiFY
  code: verified
  code_url: https://etherscan.io/address/0x77a2ae79d314686b2a66a5cbc9f58ad1f345bbe1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x70a98009bd8ca9ce9473e2dc52d1900178e328ff'
value:
  usd: 13
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x77a2ae79d314686b2a66a5cbc9f58ad1f345bbe1'
  file: NFTYGiFY.sol
  line: 1282
  has: require(ecrecover(message, _v, _r, _s) == signing_address,
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x77a2ae79d314686b2a66a5cbc9f58ad1f345bbe1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x77a2ae79d314686b2a66a5cbc9f58ad1f345bbe1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x77a2ae79d314686b2a66a5cbc9f58ad1f345bbe1'
  file: NFTYGiFY.sol
  line: 1244
  has: address internal signing_address = 0xE605261D47f60f25a222358a8e42eE2a6ae7d66D;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xe605261d47f60f25a222358a8e42ee2a6ae7d66d'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x77a2ae79d314686b2a66a5cbc9f58ad1f345bbe1"
  file: "NFTYGiFY.sol"
  line: 1291
  has: "if (msg.sender != _artistAddress) {"
  says: "mint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x77a2ae79d314686b2a66a5cbc9f58ad1f345bbe1"
  file: "NFTYGiFY.sol"
  line: 1513
  has: "function withdraw() external onlyOwner {"
  says: "only the owner takes out the whole ETH balance"
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "bf2f65ac2d2f94bb44a2d1b3c1915226b37dfc9c571513b603afccf788b7637a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "66628f9a9b3cd1560ade72c180610cebc100807a15fcaee415b2b64fe9575b58"
related: []
---

## What happens

NFTYGiFY accepts a call to mint only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Minters cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [mint](https://etherscan.io/address/0x77a2ae79d314686b2a66a5cbc9f58ad1f345bbe1#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x77a2ae79d314686b2a66a5cbc9f58ad1f345bbe1#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0xe605…d66d](https://etherscan.io/address/0xe605261d47f60f25a222358a8e42ee2a6ae7d66d), an account without code.

## Reviewer notes

### Mechanism

mint (NFTYGiFY.sol, line 1264) recovers a signer on line 1282 and tests it on line 1282 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signing_address is written on line 1244 of NFTYGiFY.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: the mint has no pause, end or cap.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
