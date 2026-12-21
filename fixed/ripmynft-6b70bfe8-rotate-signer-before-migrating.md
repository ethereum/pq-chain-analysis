---
id: ripmynft-6b70bfe8-rotate-signer-before-migrating
format: 2
title: 'RIPmyNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b70bfe8aafc67c7556543b0b1c8325378dcc35a'
  name: RIPmyNFT
  code: verified
  code_url: https://etherscan.io/address/0x6b70bfe8aafc67c7556543b0b1c8325378dcc35a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x35b62283161f9daa3e4c4107c2b7b56bbe6900d0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6b70bfe8aafc67c7556543b0b1c8325378dcc35a'
  file: contracts/RIPmyNFT.sol
  line: 136
  has: address thisSigner = messagehash.toEthSignedMessageHash().recover(signature);
  says: verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6b70bfe8aafc67c7556543b0b1c8325378dcc35a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6b70bfe8aafc67c7556543b0b1c8325378dcc35a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6b70bfe8aafc67c7556543b0b1c8325378dcc35a'
  file: contracts/RIPmyNFT.sol
  line: 137
  has: if (signAddr==thisSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6b70bfe8aafc67c7556543b0b1c8325378dcc35a'
  file: contracts/RIPmyNFT.sol
  line: 189
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6b70bfe8aafc67c7556543b0b1c8325378dcc35a'
  fn: signAddr()(address)
  is: '0xddaf83be85c54dd398747b3541a99f55713ca69f'
  says: The signer it keeps in storage is 0xddaf83be85c54dd398747b3541a99f55713ca69f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xddaf83be85c54dd398747b3541a99f55713ca69f'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyMessage (RIPmyNFT.sol:136-137) compares the ECDSA recovery with stored signAddr, which has no code; there is no 1271 path, and the owner can call setSigner (line 189)."
  claims: "45d97e2b398e3a3ece21bf4bf3780d1232d07699d87cbc656fb05a76a0b1fc13"
related: []
---

## What happens

RIPmyNFT checks an ECDSA signature in verifyMessage and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [verifyMessage](https://etherscan.io/address/0x6b70bfe8aafc67c7556543b0b1c8325378dcc35a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x6b70bfe8aafc67c7556543b0b1c8325378dcc35a#code) changes the signer; only the owner can call it.
- The signer at the block is [0xddaf…a69f](https://etherscan.io/address/0xddaf83be85c54dd398747b3541a99f55713ca69f), an account without code.

## Reviewer notes

### Mechanism

verifyMessage (contracts/RIPmyNFT.sol, line 125) recovers a signer on line 136 and tests it on line 137 against the signer it keeps in storage (signAddr() returns 0xddaf83be85c54dd398747b3541a99f55713ca69f). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/RIPmyNFT.sol, line 189) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
