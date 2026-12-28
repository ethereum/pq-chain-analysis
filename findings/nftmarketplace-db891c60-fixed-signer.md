---
id: nftmarketplace-db891c60-fixed-signer
format: 2
title: Order signer's account must stay free of real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the order and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971'
  name: NFTMarketplace
  code: verified
  code_url: https://etherscan.io/address/0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb199fe138f4392f776b46b7a71ff5e20b68ea380'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the order signer's account plain, or deploy a new marketplace with a replaceable signer first."
evidence_level: source
checks:
- id: name
  source: '0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971'
  file: contracts/NFTMarketplace.sol
  line: 12
  has: contract NFTMarketplace is BaseMarketPlace {
  says: the contract's name
  for:
  - name
- id: cmp
  source: '0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971'
  file: contracts/NFTMarketplace.sol
  line: 76
  has: require(recoverSigner(message, signature) == _admin, 'wrong signature');
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971'
  file: contracts/SignatureHash.sol
  line: 29
  has: return ecrecover(message, v, r, s);
  says: the recovery is ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971'
  file: contracts/SignatureHash.sol
  lines:
  - 7
  - 9
  has: _admin = admin;
  says: the constructor stores the signer
  for:
  - action
  - what
  - action
- id: signer
  call: '0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971'
  fn: _admin()(address)
  is: '0xdfcFae056C94Ba14623491a88C373132A540d155'
  says: the stored signer
  for:
  - justification
  - what
- id: signer-code
  code: '0xdfcfae056c94ba14623491a88c373132a540d155'
  is: empty
  says: the signer's address has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xdfcfae056c94ba14623491a88c373132a540d155'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: guards
  source: '0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971'
  file: contracts/NFTMarketplace.sol
  lines:
  - 65
  - 126
  has: require(orderId != 0, 'Asset order not created');
  says: executeOrder requires an order id that is not zero; the whole function is in the lines
  for:
  - what
- id: price
  source: '0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971'
  file: contracts/NFTMarketplace.sol
  line: 81
  has: require(price == msg.value, 'Invalid pay amount');
  says: the price must equal the value sent
  for:
  - what
- id: "who-sends"
  source: "0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971"
  file: "contracts/NFTMarketplace.sol"
  line: 83
  has: "address buyer = _msgSender();"
  says: "executeOrder acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971"
  file: "contracts/NFTMarketplace.sol"
  lines: [56, 58]
  has: "function cancelOrder(address nftAddress, uint256 assetId) external {"
  says: "a seller cancels without a signature"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xdb891c60, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Order signatures are recovered with ECDSA and compared to a stored signer,
    which reads an address without code. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeOrder (NFTMarketplace.sol:76) requires ecrecover (SignatureHash.sol:29) to equal _admin, whose value has no code and nonce 0; price (81) and orderId != 0 (65-126) are read."
  claims: "cd88a851e36593de66a5625ec2f370c65c551aafaa381a13acb87054b34d4eba"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code"
  claims: "33d94ee0d424319240a4f0d6217628f9ce7c7bcd9f801bb6922b0bbe79a36cea"
related: []
---

## What happens

executeOrder sells a listed NFT only with an ECDSA signature of one signer the constructor sets. If its account takes real code, orders fail and buyers can't make it vouch; an EIP-7702 delegation still works. Sellers keep their NFTs in their own wallets and can cancel an order without a signature.

## Evidence

- [executeOrder](https://etherscan.io/address/0xdb891c608eeb12c1a0842cb2a96bc58e65e5d971#code) requires the recovered address to equal the stored signer.

## Reviewer notes

### Mechanism

cmp: executeOrder compares the recovered address with the stored signer. recover: the recovery is ecrecover. ctor: the constructor stores the signer. signer, signer-code, signer-nonce: the stored signer's address, code and nonce at the block. Amended text: buyers need the key's signature and lose the order when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 call appears in the lines of the recover and cmp checks.
- Last use: 18 executeOrder calls, the last at block 15,230,780. Open orders can't be listed without their keys; createOrder is open to any seller, so orders can come.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
