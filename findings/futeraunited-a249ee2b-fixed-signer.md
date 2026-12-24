---
id: futeraunited-a249ee2b-fixed-signer
format: 2
title: 'FuteraUnited: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa249ee2b3dca97019b4bfc4dbe0485a05c6dc156'
  name: FuteraUnited
  code: verified
  code_url: https://etherscan.io/address/0xa249ee2b3dca97019b4bfc4dbe0485a05c6dc156#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbb39d3ee3760133d0fb40a61e83c18eb924250c5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xa249ee2b3dca97019b4bfc4dbe0485a05c6dc156'
  file: contracts/FuteraUnited.sol
  line: 172
  has: return ECDSA.recover(digest, signature) == _signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa249ee2b3dca97019b4bfc4dbe0485a05c6dc156'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa249ee2b3dca97019b4bfc4dbe0485a05c6dc156'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xa249ee2b3dca97019b4bfc4dbe0485a05c6dc156'
  file: contracts/FuteraUnited.sol
  line: 86
  has: _signer = signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x8cb97ac0413b9ade44cd663561ceed155c031db5'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0xa249ee2b3dca97019b4bfc4dbe0485a05c6dc156'
  file: 'contracts/FuteraUnited.sol'
  line: 122
  has: 'function mint(bytes calldata signature, MintKey calldata mintKey) external payable {'
  says: 'mint does not test its sender: any account can send it with the signature'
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
  claims: "a71af9dae62d1aba8b6ad23c2383eda2337647b1c57b68d27fda8ac69992aba4"
related: []
---

## What happens

FuteraUnited checks an ECDSA signature in verify and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [verify](https://etherscan.io/address/0xa249ee2b3dca97019b4bfc4dbe0485a05c6dc156#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xa249ee2b3dca97019b4bfc4dbe0485a05c6dc156#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x8cb9…1db5](https://etherscan.io/address/0x8cb97ac0413b9ade44cd663561ceed155c031db5), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/FuteraUnited.sol, line 161) recovers a signer on line 172 and tests it on line 172 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signer is written on line 86 of contracts/FuteraUnited.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2022-03-03, recovering 0x8cb9…1db5; 20 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
