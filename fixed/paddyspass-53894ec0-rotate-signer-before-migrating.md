---
id: paddyspass-53894ec0-rotate-signer-before-migrating
format: 2
title: 'PaddysPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The only pass has sold out at the block. If the owner raises its supply, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53894ec021245adb6a7c556bb0f0ad83544c0e33'
  name: PaddysPass
  code: verified
  code_url: https://etherscan.io/address/0xc9546e05d2fdb6a81f5f9b7ebe2242056cd2e5ea#code
  proxy_of: '0xc9546e05d2fdb6a81f5f9b7ebe2242056cd2e5ea'
  copies: 2
  family: 9144c020946d0c4782a2d7e805e75511
  upgradeable: 'yes'
  admin: '0xd6dc5d560694609642e3ded3516c01a4b5703e48'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 56
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc9546e05d2fdb6a81f5f9b7ebe2242056cd2e5ea'
  file: contracts/PaddysPass.sol
  line: 251
  has: return signer == MessageHashUtils.toEthSignedMessageHash(messageHash).recover(signature);
  says: _verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc9546e05d2fdb6a81f5f9b7ebe2242056cd2e5ea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc9546e05d2fdb6a81f5f9b7ebe2242056cd2e5ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc9546e05d2fdb6a81f5f9b7ebe2242056cd2e5ea'
  file: contracts/PaddysPass.sol
  line: 72
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6b2341bf6d8e7f914a1afee9fbdc7449f875f61f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc9546e05d2fdb6a81f5f9b7ebe2242056cd2e5ea'
  file: 'contracts/PaddysPass.sol'
  line: 120
  has: 'if( tokenInfo.totalSupply + amount > tokenInfo.maxSupply ) revert SoldOut();'
  says: 'privateMint reverts when the mint would pass the token''s max supply'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x53894ec021245adb6a7c556bb0f0ad83544c0e33'
  fn: 'totalSupply(uint256)(uint256)'
  args: [1]
  is: 2869
  says: '2,869 passes of token 1 are minted at the block'
  for: [what, evidence-2, notes]
- id: shut-flag-2
  call: '0x53894ec021245adb6a7c556bb0f0ad83544c0e33'
  fn: 'maxSupply(uint256)(uint256)'
  args: [1]
  is: 2869
  says: 'the max supply of token 1 is 2,869: it has sold out, so privateMint is shut'
  for: [what, evidence-2, notes]
- id: shut-flag-3
  logs: '0x53894ec021245adb6a7c556bb0f0ad83544c0e33'
  topic: '0x1e7e8957753fb6f3c2ca3be4f9e467c2648f8beaaba9adc46bdc342087d7472b'
  from: 18876994
  to: 18881401
  count: 3
  has: '0000000000000000000000000000000000000000000000000000000000000b35'
  says: 'the token data was set three times after deployment, for token 1 with a max supply of 2,869'
  for: [what, notes]
- id: shut-setter
  source: '0xc9546e05d2fdb6a81f5f9b7ebe2242056cd2e5ea'
  file: 'contracts/PaddysPass.sol'
  lines: [88, 90]
  has: 'function setTokenData(uint256 tokenId, uint256 _totalSupply, uint256 _maxSupply, uint256 publicPrice, uint256 publicStart, uint256 publicMaxMint) external onlyOwner { tokenData[tokenId] = Token('
  says: 'the owner can raise the max supply or set up a new token with setTokenData'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x53894ec021245adb6a7c556bb0f0ad83544c0e33'
  fn: 'owner()(address)'
  is: '0x9189cd0baa36db375588b55f3a5c772d1620f593'
  says: 'the owner at the block'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0x9189cd0baa36db375588b55f3a5c772d1620f593'
  is: empty
  says: 'the owner is an account without code'
  for: [what, notes]
- id: shut-owner-nonce
  nonce: '0x9189cd0baa36db375588b55f3a5c772d1620f593'
  is: 0
  says: 'the owner has never sent a transaction: a key presumed live'
  for: [what, notes]
- id: shut-owner-before
  call: '0x53894ec021245adb6a7c556bb0f0ad83544c0e33'
  fn: 'owner()(address)'
  at: 19719643
  is: '0x8539a95f95b97db8a4a0d20e77ba4aebea0dcd13'
  says: 'the current owner took over at block 19,719,644; it has sent nothing since'
  for: [notes]
- id: shut-owner-call
  call: '0x53894ec021245adb6a7c556bb0f0ad83544c0e33'
  data: '0x39b5999b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000b350000000000000000000000000000000000000000000000000000000000000bb8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005'
  from: '0x9189cd0baa36db375588b55f3a5c772d1620f593'
  is: '0x'
  says: 'a simulated setTokenData from the owner raising the max supply of token 1 to 3,000 succeeds at the block'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySig (PaddysPass.sol:251) compares ECDSA recovery with private signer; slot 3 at block 26438999 holds 0x6b23\u2026f61f (no code); setSigner and setTokenData are onlyOwner"
  claims: "541f7d01537a6d298182ec9ba396ffa51927f247cfed2c36fdf324eca383b98c"
related: []
---

## What happens

PaddysPass's privateMint checks the stored signer's ECDSA signature, and at the block privateMint is shut: its only pass has sold out. The owner can raise the supply; then a signer that takes real code breaks privateMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifySig](https://etherscan.io/address/0xc9546e05d2fdb6a81f5f9b7ebe2242056cd2e5ea#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xc9546e05d2fdb6a81f5f9b7ebe2242056cd2e5ea#code) changes the signer; only the owner can call it. privateMint is shut at the block (2,869 of 2,869 minted); the owner reopens it with [setTokenData](https://etherscan.io/address/0xc9546e05d2fdb6a81f5f9b7ebe2242056cd2e5ea#code).
- The address recovered in its latest signature check on record is [0x6b23…f61f](https://etherscan.io/address/0x6b2341bf6d8e7f914a1afee9fbdc7449f875f61f), an account without code.

## Reviewer notes

### Mechanism

_verifySig (contracts/PaddysPass.sol, line 249) recovers a signer on line 251 and tests it on line 251 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/PaddysPass.sol, line 72) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply(1) and maxSupply(1) are both 2,869 at the block, so privateMint reverts with SoldOut (line 120); a zero-amount call passes but mints nothing. The only token data set from deployment to the owner change at block 19,719,644 is for token 1. The owner since then, 0x9189…f593, an account without code that has never sent a transaction, can raise the supply or add a token with setTokenData (line 88; a simulated call succeeds); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
