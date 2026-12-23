---
id: pixelprimeapes-10efec00-fixed-signer
format: 2
title: 'PixelPrimeApes: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the presale mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10efec00f45f918c1f7095306c5f84a22b810023'
  name: PixelPrimeApes
  code: verified
  code_url: https://etherscan.io/address/0x10efec00f45f918c1f7095306c5f84a22b810023#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2aecc6ed8cf7d24a4e0322f6a1cbe6fa969e048c'
value:
  usd: 397
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x10efec00f45f918c1f7095306c5f84a22b810023'
  file: contracts/PixelPrimeApes.sol
  line: 72
  has: address signer = ecrecover(dig, notice.v, notice.r, notice.s);
  says: _isValidNotice recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x10efec00f45f918c1f7095306c5f84a22b810023'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x10efec00f45f918c1f7095306c5f84a22b810023'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x10efec00f45f918c1f7095306c5f84a22b810023'
  file: contracts/PixelPrimeApes.sol
  line: 73
  has: 'require(signer != address(0), ''ECDSA: Invalid signature'');'
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x10efec00f45f918c1f7095306c5f84a22b810023'
  file: contracts/PixelPrimeApes.sol
  line: 53
  has: _enforcerAddress = enforcerAddress_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x574a21f35c9b949836379d78bf77e8e6f11a72e3'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x10efec00f45f918c1f7095306c5f84a22b810023"
  file: "contracts/PixelPrimeApes.sol"
  line: 81
  has: "function ogMint(uint256 quantity, Notice memory notice) external payable callerIsUser verifyPayment(quantity){"
  says: "ogMint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x10efec00f45f918c1f7095306c5f84a22b810023"
  file: "contracts/PixelPrimeApes.sol"
  line: 144
  has: "function withdrawFunds() external onlyOwner nonReentrant {"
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
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the presale mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "1192ba30293b36b83f3cf9bc7a8e2f6de7d56447ce7c3496ccc201698c20d677"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the presale mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "3bde09dd32cc385b82862f54f6234d48115ad784a17cd81a93677434747f3e0e"
related: []
---

## What happens

PixelPrimeApes checks an ECDSA signature in _isValidNotice and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Buyers cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [_isValidNotice](https://etherscan.io/address/0x10efec00f45f918c1f7095306c5f84a22b810023#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x10efec00f45f918c1f7095306c5f84a22b810023#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x574a…72e3](https://etherscan.io/address/0x574a21f35c9b949836379d78bf77e8e6f11a72e3), an account without code.

## Reviewer notes

### Mechanism

_isValidNotice (contracts/PixelPrimeApes.sol, line 71) recovers a signer on line 72 and tests it on line 73 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _enforcerAddress is written on line 53 of contracts/PixelPrimeApes.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers send the key's signature and lose the presale mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: both signed sales are on and 506 of 5,555 tokens are minted at the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
