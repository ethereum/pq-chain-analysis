---
id: lpfstore-86595e49-fixed-signer
format: 2
title: 'LPFStore: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86595e4950634c7f2a94a67d112cc11c3c1a2309'
  name: LPFStore
  code: verified
  code_url: https://etherscan.io/address/0x86595e4950634c7f2a94a67d112cc11c3c1a2309#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7cf8fd37fb9670bd61e37843c747478a1d859be'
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
  source: '0x86595e4950634c7f2a94a67d112cc11c3c1a2309'
  file: LPFStore.sol
  line: 88
  has: return _signerAddress == ECDSA.recover(hash, signature);
  says: _isTrustedSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x86595e4950634c7f2a94a67d112cc11c3c1a2309'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x86595e4950634c7f2a94a67d112cc11c3c1a2309'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x86595e4950634c7f2a94a67d112cc11c3c1a2309'
  file: LPFStore.sol
  line: 47
  has: address constant private _signerAddress = 0xC783A70A08922Df8EB023061d4a034552F906273;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xc783a70a08922df8eb023061d4a034552f906273'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x86595e4950634c7f2a94a67d112cc11c3c1a2309'
  file: 'LPFStore.sol'
  line: 55
  has: 'function claim(Order memory order)'
  says: 'claim does not test its sender: any account can send it with the signature'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x86595e4950634c7f2a94a67d112cc11c3c1a2309'
  data: '0x2801d2170000000000000000000000000000000000000000000000000000000000000020e3c047600cb6ed1729e348739b15b384e9f6bd195289dc13322183f50a2a5c1a00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000f977814e90da44bfa03b6295a0616a897441acec00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001070707070707070707070707070707070000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "Untrusted signature provided."
  says: "a claim with a wrong signature passes the cap and stops at the signature"
  for: [notes]
- id: state-1
  call: '0x86595e4950634c7f2a94a67d112cc11c3c1a2309'
  fn: totalSupply(uint256)(uint256)
  args: ["1"]
  is: "33"
  says: "33 of token 1 minted"
  for: [notes]
- id: state-2
  call: '0x86595e4950634c7f2a94a67d112cc11c3c1a2309'
  fn: maxSupply(uint256)(uint64)
  args: ["1"]
  is: "50"
  says: "the cap of token 1, 50"
  for: [notes]
- id: guard-1
  source: '0x86595e4950634c7f2a94a67d112cc11c3c1a2309'
  file: "LPFStore.sol"
  line: 92
  has: "function setTokenData(uint256 tokenId, TokenData memory newTokenData)"
  says: "the function that sets a token's cap, onlyOwner two lines below"
  for: [notes]
- id: owner-now
  call: '0x86595e4950634c7f2a94a67d112cc11c3c1a2309'
  fn: owner()(address)
  is: '0xb7cf8fd37fb9670bd61e37843c747478a1d859be'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0xb7cf8fd37fb9670bd61e37843c747478a1d859be'
  is: empty
  says: "the owner is a plain account"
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
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "f2c274f09ed96c527c0c11f43faa5323d6a7e8f7f84e9e61838f7f6150b427f9"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "15cd86eab28f7d422178edb351a6dc4999bacf463d5cc328e16d39fc5cf8dcc3"
related: []
---

## What happens

LPFStore checks an ECDSA signature in _isTrustedSigner and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [_isTrustedSigner](https://etherscan.io/address/0x86595e4950634c7f2a94a67d112cc11c3c1a2309#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x86595e4950634c7f2a94a67d112cc11c3c1a2309#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0xc783…6273](https://etherscan.io/address/0xc783a70a08922df8eb023061d4a034552f906273), an account without code.

## Reviewer notes

### Mechanism

_isTrustedSigner (LPFStore.sol, line 87) recovers a signer on line 88 and tests it on line 88 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signerAddress is written on line 47 of LPFStore.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: claim needs a token with room under its cap, and token 1 stands at 33 of 50. Each signed order works once, until its own deadline; there is no pause. Only the owner, the plain account 0xb7cf8fd3, can change that (setTokenData). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2024-09-22, recovering 0xc783…6273; 1 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
