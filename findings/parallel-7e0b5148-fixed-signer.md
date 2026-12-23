---
id: parallel-7e0b5148-fixed-signer
format: 2
title: 'Parallel: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e0b5148048ff5af376f29d3fd1011a7ff72e4d6'
  name: Parallel
  code: verified
  code_url: https://etherscan.io/address/0x7e0b5148048ff5af376f29d3fd1011a7ff72e4d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x14f36d9f6fdbc00d92591b35ed410c0f65d216d4'
value:
  usd: 401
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
  source: '0x7e0b5148048ff5af376f29d3fd1011a7ff72e4d6'
  file: contracts/parallel.sol
  line: 245
  has: address recoveredAddress = ECDSA.recover(_signedMessageHash, _signature);
  says: signatureIsValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7e0b5148048ff5af376f29d3fd1011a7ff72e4d6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7e0b5148048ff5af376f29d3fd1011a7ff72e4d6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7e0b5148048ff5af376f29d3fd1011a7ff72e4d6'
  file: contracts/parallel.sol
  line: 247
  has: return recoveredAddress == ELYX_SIGNER_WALLET;
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x7e0b5148048ff5af376f29d3fd1011a7ff72e4d6'
  file: contracts/parallel.sol
  line: 229
  has: address private constant ELYX_SIGNER_WALLET = 0x348c2FfB9Ba0431BC40118BbbeB968a6d1122212;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x348c2ffb9ba0431bc40118bbbeb968a6d1122212'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x7e0b5148048ff5af376f29d3fd1011a7ff72e4d6"
  file: "contracts/parallel.sol"
  line: 145
  has: "phygitalTokenIds[tokenId] = msg.sender;"
  says: "phygitalMint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x7e0b5148048ff5af376f29d3fd1011a7ff72e4d6"
  file: "contracts/parallel.sol"
  line: 219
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
  rating: HIGH
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "36f6855ad4171a38cf8f5efc6c6a59bde340f2743bd5cc1e87b67957ac249603"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "d4ee4360ac9734908ac62509c782855131752580317e2fe0c961db743a40df33"
related: []
---

## What happens

Parallel checks an ECDSA signature in signatureIsValid and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [signatureIsValid](https://etherscan.io/address/0x7e0b5148048ff5af376f29d3fd1011a7ff72e4d6#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x7e0b5148048ff5af376f29d3fd1011a7ff72e4d6#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x348c…2212](https://etherscan.io/address/0x348c2ffb9ba0431bc40118bbbeb968a6d1122212), an account without code.

## Reviewer notes

### Mechanism

signatureIsValid (contracts/parallel.sol, line 232) recovers a signer on line 245 and tests it on line 247 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. ELYX_SIGNER_WALLET is written on line 229 of contracts/parallel.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: the contract is not paused and 202 of the greenlist tokens are left at the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
