---
id: fractaluniverse-0e4dfc33-fixed-signer
format: 2
title: 'FractalUniverse: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e4dfc3328f10e3c6e3016b90a68f09fb0f72293'
  name: FractalUniverse
  code: verified
  code_url: https://etherscan.io/address/0x0e4dfc3328f10e3c6e3016b90a68f09fb0f72293#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab8da4a15424e0a51b31317f3a69f76f1c4033c1'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 5
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x0e4dfc3328f10e3c6e3016b90a68f09fb0f72293'
  file: FractalUniverse.sol
  line: 105
  has: return _signerAddress == ECDSA.recover(hash, signature);
  says: _isTrustedSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e4dfc3328f10e3c6e3016b90a68f09fb0f72293'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e4dfc3328f10e3c6e3016b90a68f09fb0f72293'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x0e4dfc3328f10e3c6e3016b90a68f09fb0f72293'
  file: FractalUniverse.sol
  line: 40
  has: address constant private _signerAddress = 0x0d80a03C234f9464c046481F554FE0948D299F3f;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0d80a03c234f9464c046481f554fe0948d299f3f'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x0e4dfc3328f10e3c6e3016b90a68f09fb0f72293"
  file: "FractalUniverse.sol"
  line: 62
  has: "require(numberMinted(msg.sender) + quantity <= maxTokens, \"Exceeding claiming limit for this account\");"
  says: "claimMint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x0e4dfc3328f10e3c6e3016b90a68f09fb0f72293"
  file: "FractalUniverse.sol"
  line: 109
  has: "function withdrawMoney() external onlyOwner nonReentrant {"
  says: "only the owner takes out the whole ETH balance"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "0a6ad2b31d04327f092a21549f24493e1b4112d97758492878ed01b502268ba1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "e0cf534aa0163f11214a8b474e79e0a0ddc5e2c836b55bec43f967dc03eab79a"
related: []
---

## What happens

FractalUniverse checks an ECDSA signature in _isTrustedSigner and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Claimants cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [_isTrustedSigner](https://etherscan.io/address/0x0e4dfc3328f10e3c6e3016b90a68f09fb0f72293#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x0e4dfc3328f10e3c6e3016b90a68f09fb0f72293#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x0d80…9f3f](https://etherscan.io/address/0x0d80a03c234f9464c046481f554fe0948d299f3f), an account without code.

## Reviewer notes

### Mechanism

_isTrustedSigner (FractalUniverse.sol, line 104) recovers a signer on line 105 and tests it on line 105 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signerAddress is written on line 40 of FractalUniverse.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: the holders' claim is on and 438 of 999 tokens are minted at the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
