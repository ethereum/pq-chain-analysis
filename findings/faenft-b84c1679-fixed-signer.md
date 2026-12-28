---
id: faenft-b84c1679-fixed-signer
format: 2
title: 'FaeNFT: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb84c167940b33e14285e2526b25af4116af313da'
  name: FaeNFT
  code: verified
  code_url: https://etherscan.io/address/0xb84c167940b33e14285e2526b25af4116af313da#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa4d702d54b7f7585970a49ace998ba565f82859f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xb84c167940b33e14285e2526b25af4116af313da'
  file: FaeNFT.sol
  line: 1347
  has: return signerAddress == hash.recover(signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb84c167940b33e14285e2526b25af4116af313da'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb84c167940b33e14285e2526b25af4116af313da'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xb84c167940b33e14285e2526b25af4116af313da'
  file: FaeNFT.sol
  line: 1221
  has: address private signerAddress = 0xDD01b77662E97AD121E3D1676fE618a2fe28A6E1;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xdd01b77662e97ad121e3d1676fe618a2fe28a6e1'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0xb84c167940b33e14285e2526b25af4116af313da'
  file: 'FaeNFT.sol'
  line: 1281
  has: '_mint( msg.sender, mintIndex );'
  says: 'buy gives the result to its sender, who brings the signature'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0xb84c167940b33e14285e2526b25af4116af313da'
  data: '0xb4f149a40101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 60000000000000000
  reverts_with: "NO_DIRECT_MINT"
  says: "a presale mint with a wrong signature passes the flags and caps and stops at the signature"
  for: [notes]
- id: stops-1
  call: '0xb84c167940b33e14285e2526b25af4116af313da'
  data: '0xdf03bd380101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 100000000000000000
  reverts_with: "SALE_CLOSED"
  says: "the public sale is closed"
  for: [notes]
- id: state-1
  call: '0xb84c167940b33e14285e2526b25af4116af313da'
  fn: presaleLive()(bool)
  is: true
  says: "the presale flag is on"
  for: [notes]
- id: state-2
  call: '0xb84c167940b33e14285e2526b25af4116af313da'
  fn: saleLive()(bool)
  is: false
  says: "the public sale flag is off"
  for: [notes]
- id: state-3
  call: '0xb84c167940b33e14285e2526b25af4116af313da'
  fn: totalSupply()(uint256)
  is: "626"
  says: "626 tokens minted"
  for: [notes]
- id: state-4
  call: '0xb84c167940b33e14285e2526b25af4116af313da'
  fn: COLLECTIBLE_MAX()(uint256)
  is: "5556"
  says: "the cap, 5,556 tokens"
  for: [notes]
- id: state-5
  call: '0xb84c167940b33e14285e2526b25af4116af313da'
  fn: COLLECTIBLE_PRESALE_PURCHASE_LIMIT()(uint256)
  is: "5"
  says: "5 presale tokens per account"
  for: [notes]
- id: guard-1
  source: '0xb84c167940b33e14285e2526b25af4116af313da'
  file: "FaeNFT.sol"
  line: 1321
  has: "function togglePresaleStatus() external onlyOwner {"
  says: "the owner switches the presale"
  for: [notes]
- id: guard-2
  source: '0xb84c167940b33e14285e2526b25af4116af313da'
  file: "FaeNFT.sol"
  line: 1325
  has: "function toggleSaleStatus() external onlyOwner {"
  says: "the owner switches the public sale"
  for: [notes]
- id: owner-now
  call: '0xb84c167940b33e14285e2526b25af4116af313da'
  fn: owner()(address)
  is: '0xa4d702d54b7f7585970a49ace998ba565f82859f'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0xa4d702d54b7f7585970a49ace998ba565f82859f'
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
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "ae3364e362793f746b61839126fef228e8bd9caa4ab5c45f2c9420e4518fc407"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "432f6f0bb7114aa55cfb87a5b9ae61e9955d69452d937bd05a2972a979556f88"
related: []
---

## What happens

FaeNFT checks an ECDSA signature in matchAddressSigner and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [matchAddressSigner](https://etherscan.io/address/0xb84c167940b33e14285e2526b25af4116af313da#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xb84c167940b33e14285e2526b25af4116af313da#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0xdd01…a6e1](https://etherscan.io/address/0xdd01b77662e97ad121e3d1676fe618a2fe28a6e1), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (FaeNFT.sol, line 1346) recovers a signer on line 1347 and tests it on line 1347 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 1221 of FaeNFT.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: presaleBuy needs presaleLive on and saleLive off, as they are now. 626 of 5,556 tokens are minted, and an account can buy 5. buy(), the other signed function, is closed while saleLive is off. Only the owner, the plain account 0xa4d702d5, can change that (togglePresaleStatus, toggleSaleStatus). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-05-14, recovering 0xdd01…a6e1; 3 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
