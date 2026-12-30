---
id: spiralfrequencies-320e2fa9-fixed-signer
format: 2
title: 'SpiralFrequencies: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x320e2fa93a4010ba47edcde762802374bac8d3f7'
  name: SpiralFrequencies
  code: verified
  code_url: https://etherscan.io/address/0x320e2fa93a4010ba47edcde762802374bac8d3f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 48
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x320e2fa93a4010ba47edcde762802374bac8d3f7'
  file: contracts/GeneticChain721.sol
  line: 103
  has: return msgHash.recover(signature) == _signer;
  says: validateSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x320e2fa93a4010ba47edcde762802374bac8d3f7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x320e2fa93a4010ba47edcde762802374bac8d3f7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x320e2fa93a4010ba47edcde762802374bac8d3f7'
  file: contracts/GeneticChain721.sol
  line: 47
  has: address private _signer = 0x9bf0E17205F269494DFc7957b9Da48f4F088478d;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9bf0e17205f269494dfc7957b9da48f4f088478d'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x320e2fa93a4010ba47edcde762802374bac8d3f7'
  file: '/contracts/GeneticChain721.sol'
  line: 148
  has: 'require(validateHash(msgHash, msg.sender, allocation, count, nonce), "invalid hash");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x320e2fa93a4010ba47edcde762802374bac8d3f7'
  data: '0x80a1962f54178f9fb0b9b5b945f691c95d6922da779899599274d23224cdc2658a604fbb00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000027a7a000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "invalid signer"
  says: "a mint with a wrong signature passes the nonce, the caps and the allowance and stops at the signature"
  for: [notes]
- id: state-1
  call: '0x320e2fa93a4010ba47edcde762802374bac8d3f7'
  fn: publicMinted()(uint256)
  is: "6300"
  says: "6,300 public tokens minted"
  for: [notes]
- id: state-2
  call: '0x320e2fa93a4010ba47edcde762802374bac8d3f7'
  fn: publicMax()(uint256)
  is: "7000"
  says: "the public cap, 7,000 tokens"
  for: [notes]
- id: guard-1
  source: '0x320e2fa93a4010ba47edcde762802374bac8d3f7'
  file: "/contracts/GeneticChain721.sol"
  line: 146
  has: "require(_mints[msg.sender] + count <= allocation, \"exceed allocation\");"
  says: "an account may mint what its signed allowance says"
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
  claims: "3cf5ba4c02b3d0ef07db5f0bc7d44ee00d849d9d5a02477289cb3a4e66eabd09"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the full run of runs.json at 445367fc passes on a fork of the block with ecrecover answered as the signer, and the same call without that stops at the signature; the guards named match the source"
  claims: "6e772daf1e3a16d04a0a36473f329310f71364269a2b5615da62fb455c71f306"
related: []
---

## What happens

SpiralFrequencies checks an ECDSA signature in validateSigner and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [validateSigner](https://etherscan.io/address/0x320e2fa93a4010ba47edcde762802374bac8d3f7#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x320e2fa93a4010ba47edcde762802374bac8d3f7#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x9bf0…478d](https://etherscan.io/address/0x9bf0e17205f269494dfc7957b9da48f4f088478d), an account without code.

## Reviewer notes

### Mechanism

validateSigner (contracts/GeneticChain721.sol, line 98) recovers a signer on line 103 and tests it on line 103 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signer is written on line 47 of contracts/GeneticChain721.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: secureMint has no flag, window or pause. 6,300 of 7,000 public tokens are minted, and no function changes that cap. The signature sets how many an account may mint, and each signed nonce works once. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2021-11-22, recovering 0x9bf0…478d; 48 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
