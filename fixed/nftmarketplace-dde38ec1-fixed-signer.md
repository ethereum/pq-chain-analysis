---
id: nftmarketplace-dde38ec1-fixed-signer
format: 2
title: Order signer is set at deployment and must keep an account without real code
status: confirmed
severity: INFORMATIONAL
justification: The recovered address is compared with a signer written at deployment; no ERC-1271 selector is in
  the code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdde38ec15dc7d6f56c03c48b59b81fb53b89c4d3'
  name: NFTMarketplace
  code: verified
  code_url: https://etherscan.io/address/0xdde38ec15dc7d6f56c03c48b59b81fb53b89c4d3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb199fe138f4392f776b46b7a71ff5e20b68ea380'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xdde38ec15dc7d6f56c03c48b59b81fb53b89c4d3'
  file: contracts/NFTMarketplace.sol
  line: 11
  has: contract NFTMarketplace is BaseMarketPlace {
  says: the contract's name
  for:
  - name
- id: header
  source: '0xdde38ec15dc7d6f56c03c48b59b81fb53b89c4d3'
  file: contracts/NFTMarketplace.sol
  lines:
  - 74
  - 80
  has: function executeOrder(
  says: executeOrder is a function of the contract
  for:
  - evidence-1
  - what
- id: compare
  source: '0xdde38ec15dc7d6f56c03c48b59b81fb53b89c4d3'
  file: contracts/NFTMarketplace.sol
  line: 84
  has: require(recoverSigner(message, signature) == _admin , 'wrong signature');
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xdde38ec15dc7d6f56c03c48b59b81fb53b89c4d3'
  file: contracts/SignatureHash.sol
  lines:
  - 18
  - 30
  has: return ecrecover(message, v, r, s);
  says: recoverSigner returns the ecrecover result
  for:
  - what
- id: written
  source: '0xdde38ec15dc7d6f56c03c48b59b81fb53b89c4d3'
  file: contracts/SignatureHash.sol
  lines:
  - 7
  - 9
  has: _admin = admin;
  says: the signer is written in the constructor
  for:
  - justification
  - what
- id: signer-slot
  storage: '0xdde38ec15dc7d6f56c03c48b59b81fb53b89c4d3'
  slot: '0x1'
  is: '0x000000000000000000000000dfcfae056c94ba14623491a88c373132a540d155'
  says: slot 1 holds the signer address read here
  for:
  - what
- id: signer-code
  code: '0xdfcfae056c94ba14623491a88c373132a540d155'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xdfcfae056c94ba14623491a88c373132a540d155'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - what
- id: no-1271
  bytecode: '0xdde38ec15dc7d6f56c03c48b59b81fb53b89c4d3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xdde38ec1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The recovered address is compared with a signer written at deployment; no
    ERC-1271 selector is in the code.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every sentence is backed: compare (NFTMarketplace.sol:84), recover (ecrecover), written (constructor), signer-slot/code/nonce read the signer; no-1271 absent; no function changes _admin"
  claims: "7635b6fc489a22eda89e637fffea284cb6635cb42bf3cd703ac38a1bd6fbe202"
related: []
---

## What happens

executeOrder recovers a signature with ECDSA and compares it with the stored signer. The signer is written in the constructor. Its account reads no code and has sent no transaction. The code holds no ERC-1271 selector.

## Evidence

- [executeOrder](https://etherscan.io/address/0xdde38ec15dc7d6f56c03c48b59b81fb53b89c4d3#code) compares the recovered address with the stored signer.

## Reviewer notes

### Mechanism

header, compare and recover show the signed call; written shows where the signer is set; signer-slot, signer-code and signer-nonce read it at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no-1271 reads no isValidSignature selector in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
