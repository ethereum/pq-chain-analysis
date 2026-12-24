---
id: signedpriceadapter-3e4b3baf-fixed-signer
format: 2
title: 'SignedPriceAdapter: its signer cannot be replaced and must not take real code'
status: candidate
severity: INFORMATIONAL
justification: If the key takes real code, readers of the feed lose the fresh price and can't make it vouch; nothing replaces
  it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94"
  name: "SignedPriceAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94'
  file: src/adapters/SignedPriceAdapter.sol
  line: 76
  has: address recovered = ecrecover(digest, v, r, s);
  says: post recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94'
  file: src/adapters/SignedPriceAdapter.sol
  line: 77
  has: if (recovered == address(0) || recovered != signer) revert BadSignature();
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94'
  file: src/adapters/SignedPriceAdapter.sol
  line: 42
  has: signer = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: who-sends
  source: '0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94'
  file: src/adapters/SignedPriceAdapter.sol
  line: 61
  has: function post(address _token, uint256 price1e8, uint256 timestamp, uint8 v, bytes32 r, bytes32 s)
  says: post does not test its sender; whoever holds the signature sends it
  for:
  - what
  - justification
  - notes
- id: signer
  call: '0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94'
  fn: signer()(address)
  is: '0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f'
  says: the signer fixed at deployment is 0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f at the block
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f'
  is: empty
  says: the signer's account at the block
  for:
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f'
  is: 0
  says: the signer has sent 0 transactions
  for:
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- signedpriceadapter-ecedc5e0-fixed-signer
---

## What happens

SignedPriceAdapter accepts a call to post only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. The verified source has no function that replaces the signer. Readers of the feed can't make the key vouch.

## Evidence

- [post](https://etherscan.io/address/0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x2f30...a35f](https://etherscan.io/address/0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f), an account without code.

## Reviewer notes

### Mechanism

The same verified SignedPriceAdapter as the card signedpriceadapter-ecedc5e0-fixed-signer. post (src/adapters/SignedPriceAdapter.sol, line 61) recovers a signer on line 76 and tests it on line 77 against the signer written on line 42 at deployment; no other function writes it, and neither isValidSignature selector is in the code. At the block signer() is 0x2f30f7911f5d53c6284e380f3df8fd40b1cca35f (empty, nonce 0). Readers of the feed lose when posts stop, and the contract never calls the key's account, so nobody who loses can make it vouch: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 1,920 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0x3e4b3baf7dd24e2c23db9f137cef6d04a8417d94: verified, name SignedPriceAdapter
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Not read: whether readers depend on the feed today, or how fresh its last post is.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of signedpriceadapter-ecedc5e0-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
