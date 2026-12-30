---
id: pixelpups-c86f5685-fixed-signer
format: 2
title: 'PixelPups: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  name: PixelPups
  code: verified
  code_url: https://etherscan.io/address/0xc86f568522832eb7f031d77634aca6bc6cd82f68#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6851b1d68ca161e791114a4594004c758f29cbfe'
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
  source: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  file: contracts/PixelPups.sol
  line: 58
  has: address signer = ECDSA.recover(hash, _signatureV,  _signatureR,  _signatureS);
  says: mintWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  file: contracts/PixelPups.sol
  line: 60
  has: require(signer == _signerAddress, "Invalid signature");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  file: contracts/PixelPups.sol
  line: 31
  has: address public _signerAddress = 0xF6bA99F2E6ce96B74d4df667C01c5ed2EF249be2;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  fn: _signerAddress()(address)
  is: '0xf6ba99f2e6ce96b74d4df667c01c5ed2ef249be2'
  says: A signer fixed at deployment is 0xf6ba99f2e6ce96b74d4df667c01c5ed2ef249be2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf6ba99f2e6ce96b74d4df667c01c5ed2ef249be2'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  file: 'contracts/PixelPups.sol'
  line: 64
  has: '_safeMint(msg.sender, MAX_PUBLIC_TOKENS + numSoldWL + 1);'
  says: 'mintWhitelist gives the result to its sender, who brings the signature'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  data: '0x38f8f81500000000000000000000000000000000000000000000000000000000000000010101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 25000000000000000
  reverts_with: "Invalid signature"
  says: "a whitelist mint with a wrong signature passes the flag, the cap and the counter and stops at the signature"
  for: [notes]
- id: state-1
  call: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  fn: onSaleWhitelist()(bool)
  is: true
  says: "the whitelist sale is on"
  for: [notes]
- id: state-2
  call: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  fn: numSoldWL()(uint256)
  is: "20"
  says: "20 whitelist tokens minted"
  for: [notes]
- id: state-3
  call: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  fn: MAX_WL_TOKENS()(uint256)
  is: "350"
  says: "the whitelist cap, 350 tokens"
  for: [notes]
- id: guard-1
  source: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  file: "contracts/PixelPups.sol"
  line: 124
  has: "function changeOnSaleWhitelist() public onlyOwner(){"
  says: "the owner switches the whitelist sale"
  for: [notes]
- id: guard-2
  source: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  file: "contracts/PixelPups.sol"
  line: 56
  has: "require(mintedWL[msg.sender] < 2 || msg.sender == owner(), \"Purchase would exceed max tokens for presale\");"
  says: "the counter per account"
  for: [notes]
- id: owner-now
  call: '0xc86f568522832eb7f031d77634aca6bc6cd82f68'
  fn: owner()(address)
  is: '0x6851b1d68ca161e791114a4594004c758f29cbfe'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0x6851b1d68ca161e791114a4594004c758f29cbfe'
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
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "e4f6d1a12ede1fa50126de41c3a497ba5696552b132a9f5d54b0a4b59dc26a1a"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the full run of runs.json at 445367fc passes on a fork of the block with ecrecover answered as the signer, and the same call without that stops at the signature; the guards named match the source"
  claims: "cddef2ccbb49fb4e2993d82f28092dc455255afb591ddb4c0999bb1f82de5b1c"
related: []
---

## What happens

PixelPups accepts a call to mintWhitelist only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0xc86f568522832eb7f031d77634aca6bc6cd82f68#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xc86f568522832eb7f031d77634aca6bc6cd82f68#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xf6ba…9be2](https://etherscan.io/address/0xf6ba99f2e6ce96b74d4df667c01c5ed2ef249be2), an account without code.

## Reviewer notes

### Mechanism

mintWhitelist (contracts/PixelPups.sol, line 52) recovers a signer on line 58 and tests it on line 60 against a signer fixed at deployment (_signerAddress() returns 0xf6ba99f2e6ce96b74d4df667c01c5ed2ef249be2). Neither isValidSignature selector is in the code, so that account is never asked. _signerAddress is written on line 31 of contracts/PixelPups.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: mintWhitelist needs onSaleWhitelist on, as it is now. 20 of 350 whitelist tokens are minted, and an account can start a mint until it holds 2. Only the owner, the plain account 0x6851b1d6, can change that (changeOnSaleWhitelist). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-01-08, recovering 0xf6ba…9be2; 2 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
