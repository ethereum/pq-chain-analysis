---
id: enatburnwrapped20-56d06158-fixed-signer
format: 2
title: 'eNAT wrapping stops if its fixed operator key takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the wrapped tokens; they cannot make it vouch, and nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  name: eNATBurnWrapped20
  code: verified
  code_url: https://etherscan.io/address/0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d: 26340
impact: liveness
unfixed: third-party
action: 'Clear open receipts before the operator''s account takes real code, or deploy a new wrapper; the key cannot change.'
evidence_level: source
checks:
- id: recover
  source: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  file: src/wrappers/eNATBurnWrapped20.sol
  line: 240
  has: address signer = ECDSA.recover(digest, sig);
  says: _deposit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  file: src/wrappers/eNATBurnWrapped20.sol
  line: 241
  has: if (signer != _protocolOperator) revert BadOperatorSig();
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  file: src/wrappers/eNATBurnWrapped20.sol
  line: 113
  has: _protocolOperator = operator_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  fn: PROTOCOL_OPERATOR()(address)
  is: '0x342bf88482af5e58c8e2868cd8366d4e571c0a21'
  says: A signer fixed at deployment is 0x342bf88482af5e58c8e2868cd8366d4e571c0a21 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x342bf88482af5e58c8e2868cd8366d4e571c0a21'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x59d3728b2ca7d5274de864aa2ea874a4fcd6ac7a887cb69fcfd046bc6a75241e'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: "who-sends"
  source: "0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064"
  file: "src/wrappers/eNATBurnWrapped20.sol"
  line: 215
  has: "if (r.recipient != _msgSender()) revert RecipientMismatch();"
  says: "the receipt names the sender of deposit: the user sends it"
  for:
  - what
  - justification
  - notes
- id: "mints"
  source: "0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064"
  file: "src/wrappers/eNATBurnWrapped20.sol"
  line: 245
  has: "_mint(_msgSender(), amount);"
  says: "the wrapped tokens are minted only after the receipt check"
  for:
  - what
  - justification
  - notes
- id: "fragments"
  source: "0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064"
  file: "src/wrappers/eNATBurnWrapped20.sol"
  line: 25
  has: "`PROTOCOL_OPERATOR` 的碎片队列"
  says: "the code comment says the fragments sit in the operator's own queue, not in this contract"
  for:
  - what
  - notes
- id: "stray"
  tx: "0x8ecac80c585603d4d27bacbb0f6f36489683b1cf30d678e16527420cfa6adaf2"
  ok: true
  says: "a plain transfer from a user brought the 3 USDT, which no function moves"
  for:
  - whose
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: users hold the key's signature and lose the wrapped tokens for what they sent; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "642551f78c7f1a86571741f39d6fcba2a034263449f92b0a4b54a71ce6939bdf"
related: []
---

## What happens

Users send burn fragments to an operator and mint wrapped tokens here with its signed receipt. If the operator key, fixed at deployment, takes real code, they get no wrapped tokens and cannot make it vouch; an EIP-7702 delegation keeps working. The operator can send the fragments back.

## Evidence

- [_deposit](https://etherscan.io/address/0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x342b…0a21](https://etherscan.io/address/0x342bf88482af5e58c8e2868cd8366d4e571c0a21), an account without code.

## Reviewer notes

### Mechanism

_deposit (src/wrappers/eNATBurnWrapped20.sol, line 207) recovers a signer on line 240 and tests it on line 241 against a signer fixed at deployment (PROTOCOL_OPERATOR() returns 0x342bf88482af5e58c8e2868cd8366d4e571c0a21). Neither isValidSignature selector is in the code, so that account is never asked. _protocolOperator is written on line 113 of src/wrappers/eNATBurnWrapped20.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: users send the key's signature and lose the wrapped tokens for what they sent when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The 3 USDT held came from one plain transfer and have no exit whatever the signer does.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: deposit has no pause, end or cap; 26,340 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
