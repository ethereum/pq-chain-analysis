---
id: preservedseed-4fcb3939-fixed-signer
format: 2
title: 'PreservedSeed: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fcb3939240b3daa790d0b7005a939e2842a7a0d'
  name: PreservedSeed
  code: verified
  code_url: https://etherscan.io/address/0x4fcb3939240b3daa790d0b7005a939e2842a7a0d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x71ddd9b4c03cbb1104eeea5a0167a2eb05afbce3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x4fcb3939240b3daa790d0b7005a939e2842a7a0d'
  file: PreservedSeed.sol
  line: 274
  has: return ECDSA.recover(digest, signature) == _signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4fcb3939240b3daa790d0b7005a939e2842a7a0d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4fcb3939240b3daa790d0b7005a939e2842a7a0d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x4fcb3939240b3daa790d0b7005a939e2842a7a0d'
  file: PreservedSeed.sol
  line: 108
  has: _signer = signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5c863ba28f926d235550426f0b3e2b27786b66a5'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x4fcb3939240b3daa790d0b7005a939e2842a7a0d'
  file: 'PreservedSeed.sol'
  line: 150
  has: 'if(mintKey.wallet != msg.sender) {'
  says: 'anyone can send the signed mint: this line only counts a sender who is not the named wallet, which gets the token'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x4fcb3939240b3daa790d0b7005a939e2842a7a0d'
  data: '0x6c49ec6900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000003d09000000000000000000000000007e57000000000000000000000000000000000abc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 100000000000000000
  reverts_with: "INVALID MINT KEY"
  says: "a mint with a wrong signature passes every other test and stops at the signature"
  for: [notes]
- id: state-1
  call: '0x4fcb3939240b3daa790d0b7005a939e2842a7a0d'
  fn: totalSupply()(uint256)
  is: "386"
  says: "386 seeds minted"
  for: [notes]
- id: guard-1
  source: '0x4fcb3939240b3daa790d0b7005a939e2842a7a0d'
  file: "PreservedSeed.sol"
  line: 143
  has: "require(!hasSeedBeenPreserved(mintKey.seed_id), \"SEED ALREADY MINTED\");"
  says: "each seed is minted once"
  for: [notes]
- id: full-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/445367fc9a05aeaf906524e9c6e9f3e32e71f928/signed-path-runs/README.md'
  says: "the run of the whole signed function at the block, with the signature test answered as the signer would"
  for: [notes]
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
  claims: "75aebab2013bb7fbd71a38655f3f8c9126cd59774d886f0043f87b14e1955f3e"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the full run of runs.json at 445367fc passes on a fork of the block with ecrecover answered as the signer, and the same call without that stops at the signature; the guards named match the source"
  claims: "4243049688bdecff93b7d474cd98d3b37592fb052afb00c702405bdc8e016ae0"
related: []
---

## What happens

PreservedSeed checks an ECDSA signature in verify and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [verify](https://etherscan.io/address/0x4fcb3939240b3daa790d0b7005a939e2842a7a0d#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x4fcb3939240b3daa790d0b7005a939e2842a7a0d#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x5c86…66a5](https://etherscan.io/address/0x5c863ba28f926d235550426f0b3e2b27786b66a5), an account without code.

## Reviewer notes

### Mechanism

verify (PreservedSeed.sol, line 261) recovers a signer on line 274 and tests it on line 274 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signer is written on line 108 of PreservedSeed.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: preserveSeed has no flag, cap or pause. A signed key covers one seed, which must be unminted; past its deadline it still works at the full price. The function that mints nine seeds on one signature tests the same. 386 seeds are minted. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2023-05-07, recovering 0x5c86…66a5; 1 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
