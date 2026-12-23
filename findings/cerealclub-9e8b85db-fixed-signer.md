---
id: cerealclub-9e8b85db-fixed-signer
format: 2
title: 'CerealClub: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e8b85dbb082255bd81c5b25323b694bc799a616'
  name: CerealClub
  code: verified
  code_url: https://etherscan.io/address/0x9e8b85dbb082255bd81c5b25323b694bc799a616#code
  copies: 1
  upgradeable: 'no'
  admin: '0x239ce3b4bedc7b9b5e5efb1c3a45d54655e87c92'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 159
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x9e8b85dbb082255bd81c5b25323b694bc799a616'
  file: contracts/CerealClub.sol
  line: 113
  has: return ECDSA.recover(keccak256(abi.encodePacked(account)).toEthSignedMessageHash(), sig) == _verifier;
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9e8b85dbb082255bd81c5b25323b694bc799a616'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9e8b85dbb082255bd81c5b25323b694bc799a616'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x9e8b85dbb082255bd81c5b25323b694bc799a616'
  file: contracts/CerealClub.sol
  line: 48
  has: _verifier = verifier;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x8d502e4e80425f3902aba462529a058776296260'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x9e8b85dbb082255bd81c5b25323b694bc799a616"
  file: "contracts/CerealClub.sol"
  line: 99
  has: "if (!isWhitelisted(msg.sender, sig)) revert AccountNotWhitelisted();"
  says: "presaleMint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x9e8b85dbb082255bd81c5b25323b694bc799a616"
  file: "contracts/CerealClub.sol"
  line: 250
  has: "payable(owner()).transfer(address(this).balance);"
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
  note: "tools/verify_card.py, another model, from --prepare: presale buyers hold the key's signature and lose the presale mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "e6750b52acf425ddbe2785b662c0702c1684f5bb281aa3bb644472d67ec6d0e4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale buyers hold the key's signature and lose the presale mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "cdee872064d760667bad88526fa819d7e3e88710decac32b045221b487906a98"
related: []
---

## What happens

CerealClub checks an ECDSA signature in isWhitelisted and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Presale buyers cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x9e8b85dbb082255bd81c5b25323b694bc799a616#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x9e8b85dbb082255bd81c5b25323b694bc799a616#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x8d50…6260](https://etherscan.io/address/0x8d502e4e80425f3902aba462529a058776296260), an account without code.

## Reviewer notes

### Mechanism

isWhitelisted (contracts/CerealClub.sol, line 112) recovers a signer on line 113 and tests it on line 113 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _verifier is written on line 48 of contracts/CerealClub.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: presale buyers send the key's signature and lose the presale mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: the presale is active and 9,956 of 10,000 tokens are minted at the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
