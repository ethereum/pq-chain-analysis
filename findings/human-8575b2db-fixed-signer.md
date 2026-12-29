---
id: human-8575b2db-fixed-signer
format: 2
title: 'Human: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  name: Human
  code: verified
  code_url: https://etherscan.io/address/0x8575b2dbbd7608a1629adaa952aba74bcc53d22a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeecc5388cb9a5c1ffe53f0a3dc19e968e9251e36'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  file: contracts/HumansERC721.sol
  line: 405
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  file: contracts/HumansERC721.sol
  line: 406
  has: 'require(signer != address(0), ''ECDSA: invalid signature'');'
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  file: contracts/HumansERC721.sol
  line: 131
  has: _adminSigner = adminSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xc7eb865d2d4f6033cae0e81248173209a2e6843d'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  file: 'contracts/HumansERC721.sol'
  line: 257
  has: 'abi.encode(CouponType.Author, allotted, msg.sender)'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  data: '0x0034d9fe0000000000000000000000007e57000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "Invalid coupon"
  says: "a claim of token 1 with a wrong signature passes the flag and stops at the signature"
  for: [notes]
- id: stops-1
  call: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  data: '0xcd923b84000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 25000000000000000
  reverts_with: "Requested number of tokens not available"
  says: "the presale mint has no supply left"
  for: [notes]
- id: stops-2
  call: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  data: '0x91a622610000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "Requested number of tokens not available"
  says: "the author claim has no supply left"
  for: [notes]
- id: stops-3
  call: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  data: '0x6352211e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "ERC721: owner query for nonexistent token"
  says: "token 1 is unclaimed"
  for: [notes]
- id: state-1
  call: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  fn: claimActive()(bool)
  is: true
  says: "the claim flag is on"
  for: [notes]
- id: state-2
  call: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  fn: tokenCount()(uint256)
  is: "1236"
  says: "1,236 tokens of the open supply minted"
  for: [notes]
- id: state-3
  call: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  fn: maxAvailableSupply()(uint256)
  is: "1236"
  says: "the open supply, 1,236 tokens"
  for: [notes]
- id: guard-1
  source: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  file: "contracts/HumansERC721.sol"
  line: 423
  has: "assert(id <= NUMBER_OF_GENESIS_HUMANS + NUMBER_OF_RESERVED_HUMANS);"
  says: "a claim takes one of the reserved tokens"
  for: [notes]
- id: guard-2
  source: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  file: "contracts/WithLimitedSupply.sol"
  line: 11
  has: "uint256 private immutable _maxAvailableSupply;"
  says: "the open supply is fixed at deployment"
  for: [notes]
- id: guard-3
  source: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  file: "contracts/HumansERC721.sol"
  line: 173
  has: "claimActive = true;"
  says: "the one place that writes the claim flag turns it on"
  for: [notes]
- id: guard-4
  source: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  file: "contracts/HumansERC721.sol"
  line: 62
  has: "uint256 private constant NUMBER_OF_GENESIS_HUMANS = 229; // there are 229 Humans in the Genesis Collection"
  says: "229 genesis tokens"
  for: [notes]
- id: guard-5
  source: '0x8575b2dbbd7608a1629adaa952aba74bcc53d22a'
  file: "contracts/HumansERC721.sol"
  line: 63
  has: "uint256 private constant NUMBER_OF_RESERVED_HUMANS = 35;"
  says: "and 35 more are reserved: 264 in all"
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
  claims: "3471a14f39861a82ea06af7a94b4fcf75b2b42f990d741ea3e01bdfa3a343e79"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "7bc42db08968aa7818cf713bd6e01bed6a0e6ab42263f1e6546b5567fbf6b72b"
related: []
---

## What happens

Human checks an ECDSA signature in _isVerifiedCoupon and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0x8575b2dbbd7608a1629adaa952aba74bcc53d22a#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x8575b2dbbd7608a1629adaa952aba74bcc53d22a#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0xc7eb…843d](https://etherscan.io/address/0xc7eb865d2d4f6033cae0e81248173209a2e6843d), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (contracts/HumansERC721.sol, line 399) recovers a signer on line 405 and tests it on line 406 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _adminSigner is written on line 131 of contracts/HumansERC721.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: the two claims of reserved tokens do. onERC1155Received swaps an older token sent in from OpenSea's shared contract and has no flag. claimReservedTokensByIds needs claimActive on, as it is now; the only function that sets it turns it on. Tokens 1 to 264 are reserved for claims, and token 1 is still unclaimed. The other two are closed for good: mintPresale and claimAuthorTokens need free supply, and all 1,236 tokens of that supply are minted; the cap is fixed at deployment. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-06-29, recovering 0xc7eb…843d; 13 transactions called the address in the 90 days before the block. 3 different addresses were recovered on record (a wrong signature recovers a random one).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
