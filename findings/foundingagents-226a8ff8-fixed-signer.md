---
id: foundingagents-226a8ff8-fixed-signer
format: 2
title: 'FoundingAgents: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x226a8ff878737179101701ac16d071cd80cec1e2'
  name: FoundingAgents
  code: verified
  code_url: https://etherscan.io/address/0x226a8ff878737179101701ac16d071cd80cec1e2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x124de657f82ba13a8f071d76ed1a8d94f979b193'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x226a8ff878737179101701ac16d071cd80cec1e2'
  file: FoundingAgents.sol
  line: 1439
  has: return signer == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), _v, _r,
    _s);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x226a8ff878737179101701ac16d071cd80cec1e2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x226a8ff878737179101701ac16d071cd80cec1e2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x226a8ff878737179101701ac16d071cd80cec1e2'
  file: FoundingAgents.sol
  line: 1386
  has: address private signer = 0x80E4929c869102140E69550BBECC20bEd61B080c;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x80e4929c869102140e69550bbecc20bed61b080c'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x226a8ff878737179101701ac16d071cd80cec1e2'
  file: 'FoundingAgents.sol'
  line: 1424
  has: 'require( isValidAccessMessage(msg.sender,_v,_r,_s, sale), ''Invalid Signature'' );'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "fe1d4c0e841af83fab7457b61ddb456c9d5646fa7f21bc9419ee1d0439ff942b"
related: []
---

## What happens

FoundingAgents checks an ECDSA signature in isValidAccessMessage and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. The verified source has no function that replaces the signer. Minters can't make the key vouch.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x226a8ff878737179101701ac16d071cd80cec1e2#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x226a8ff878737179101701ac16d071cd80cec1e2#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x80e4…080c](https://etherscan.io/address/0x80e4929c869102140e69550bbecc20bed61b080c), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (FoundingAgents.sol, line 1437) recovers a signer on line 1439 and tests it on line 1439 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 1386 of FoundingAgents.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2022-11-18, recovering 0x80e4…080c; 2 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
