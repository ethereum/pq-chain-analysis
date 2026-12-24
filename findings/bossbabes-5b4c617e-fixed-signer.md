---
id: bossbabes-5b4c617e-fixed-signer
format: 2
title: 'BossBabes: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b4c617e689a711cf7338dae7dcd02bdac49c1f9'
  name: BossBabes
  code: verified
  code_url: https://etherscan.io/address/0x5b4c617e689a711cf7338dae7dcd02bdac49c1f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5090e9c8e92063e731266bbb9b98cfbf88ad89e0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x5b4c617e689a711cf7338dae7dcd02bdac49c1f9'
  file: contracts/bb.sol
  line: 137
  has: return bypass == ECDSA.recover(hash, signature);
  says: matchSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5b4c617e689a711cf7338dae7dcd02bdac49c1f9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5b4c617e689a711cf7338dae7dcd02bdac49c1f9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x5b4c617e689a711cf7338dae7dcd02bdac49c1f9'
  file: contracts/bb.sol
  line: 14
  has: address public bypass = 0x8707dD111700AeCF93490e746eBA93A5eD631370;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5b4c617e689a711cf7338dae7dcd02bdac49c1f9'
  fn: bypass()(address)
  is: '0x8707dd111700aecf93490e746eba93a5ed631370'
  says: A signer fixed at deployment is 0x8707dd111700aecf93490e746eba93a5ed631370 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8707dd111700aecf93490e746eba93a5ed631370'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x5b4c617e689a711cf7338dae7dcd02bdac49c1f9"
  file: "contracts/bb.sol"
  line: 109
  has: "_safeMint(msg.sender, totalSupply + j + 1);"
  says: "mintTheNFT acts for its sender: the user sends it with the signature"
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
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "e50492c5bac3171f2a6aae1f392b47020ce4677c5092b22744cbfb59d67a653e"
related: []
---

## What happens

BossBabes checks an ECDSA signature in matchSigner and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Buyers cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [matchSigner](https://etherscan.io/address/0x5b4c617e689a711cf7338dae7dcd02bdac49c1f9#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x5b4c617e689a711cf7338dae7dcd02bdac49c1f9#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x8707…1370](https://etherscan.io/address/0x8707dd111700aecf93490e746eba93a5ed631370), an account without code.

## Reviewer notes

### Mechanism

matchSigner (contracts/bb.sol, line 132) recovers a signer on line 137 and tests it on line 137 against a signer fixed at deployment (bypass() returns 0x8707dd111700aecf93490e746eba93a5ed631370). Neither isValidSignature selector is in the code, so that account is never asked. bypass is written on line 14 of contracts/bb.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: the sale is open and 1,440 of 3,000 tokens are minted at the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
