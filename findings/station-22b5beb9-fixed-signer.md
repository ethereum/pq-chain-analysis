---
id: station-22b5beb9-fixed-signer
format: 2
title: Station Callisto-6 sale stops if its fixed signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22b5beb998f1b4ef08071617b3ae7aba2c494b89'
  name: Station
  code: verified
  code_url: https://etherscan.io/address/0x22b5beb998f1b4ef08071617b3ae7aba2c494b89#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code, or deploy a new sale with a new signer before it migrates.
evidence_level: source
checks:
- id: ecdsa
  source: '0x22b5beb998f1b4ef08071617b3ae7aba2c494b89'
  file: contracts/Station.sol
  line: 52
  has: require(verifyHash(_hash, _v, _r, _s) == signer);
  says: buy requires the ECDSA-recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x22b5beb998f1b4ef08071617b3ae7aba2c494b89'
  file: contracts/Station.sol
  line: 147
  has: return ecrecover(messageDigest, _v, _r, _s);
  says: verifyHash only calls ecrecover, with no ERC-1271 branch
  for:
  - what
- id: setonce
  source: '0x22b5beb998f1b4ef08071617b3ae7aba2c494b89'
  file: contracts/Station.sol
  line: 30
  has: signer = _signer;
  says: the constructor sets the signer, and no other line of the contract writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: price
  source: '0x22b5beb998f1b4ef08071617b3ae7aba2c494b89'
  file: contracts/Station.sol
  line: 10
  has: uint256 public constant PRICE = 0.08 ether;
  says: each token costs 0.08 ETH
  for:
  - what
- id: name
  call: '0x22b5beb998f1b4ef08071617b3ae7aba2c494b89'
  fn: name()(string)
  is: 'Station: Callisto-6'
  says: the token is named Station Callisto-6 on chain
  for:
  - what
- id: signer
  call: '0x22b5beb998f1b4ef08071617b3ae7aba2c494b89'
  fn: signer()(address)
  is: '0x9dBfB700505854c2ab7d545482cec74D4771A091'
  says: the stored signing key at the block
  for:
  - action
- id: signer-code
  code: '0x9dbfb700505854c2ab7d545482cec74d4771a091'
  is: empty
  says: the signing key's account has no code at the block, so it signs today
  for:
  - what
- id: sale
  call: '0x22b5beb998f1b4ef08071617b3ae7aba2c494b89'
  fn: saleIsActive()(bool)
  is: true
  says: the sale is switched on at the block
  for:
  - action
  - what
- id: sold
  call: '0x22b5beb998f1b4ef08071617b3ae7aba2c494b89'
  fn: sold()(uint256)
  is: 223
  says: 223 of the 9,000 sale tokens are sold, so stock remains
  for:
  - what
- id: limit
  source: '0x22b5beb998f1b4ef08071617b3ae7aba2c494b89'
  file: contracts/Station.sol
  line: 8
  has: uint256 public constant SALE_LIMIT = 9000;
  says: the sale is capped at 9,000 tokens
  for:
  - what
- id: "who-sends"
  source: "0x22b5beb998f1b4ef08071617b3ae7aba2c494b89"
  file: "contracts/Station.sol"
  line: 51
  has: "bytes32 _hash = keccak256(abi.encodePacked(msg.sender, _maxCount));"
  says: "buy acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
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
- who: r-22b5beb9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Station: buy accepts only a signature that recovers the stored signer, which the constructor set.
    Moved by the author from rotate-signer-before-migrating to fixed-signer. Sale open (223 of 9,000 sold). Migration
    notice, PQ-17, INFORMATIONAL. Refuter agreed. Corrections by the reader after verify_card rejections: removed
    the sentences, action wording and notes lines that said what no function or caller can do, keeping what the
    constructor set.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy requires ecrecover == signer (Station.sol:52,147), signer set only in constructor (:30); at the block signer has no code, saleIsActive true, sold 223 of 9000"
  claims: "2098c89ddf13a44f94776cb758a1eabeaf4a78072f45bda516eb65f69d639f17"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only the 0.08 ETH purchase is lost; payments are forwarded in the same call and 0 ETH is held; the signer is constructor-set with no setter, so third-party holds."
  claims: "1fa8c27f16a8e4df4aa4ce2790a82eebbc603f878c9856882237c1c21856f0d6"
related: []
---

## What happens

This contract sells Callisto-6 NFTs at 0.08 ETH; each buyer needs a signature from one stored key, checked by ECDSA. The constructor set that key. The sale is open, with 223 of 9,000 sold. If that key's account takes real code, buying stops. Buyers cannot make it vouch.

## Evidence

- [buy](https://etherscan.io/address/0x22b5beb998f1b4ef08071617b3ae7aba2c494b89#code) requires the recovered address to equal the stored signer, which the constructor sets.

## Reviewer notes

### Mechanism

buy (Station.sol, lines 46-63) checks count, stock (SALE_LIMIT 9000 minus sold), saleIsActive and the per-buyer bought cap, hashes msg.sender and _maxCount, and requires verifyHash (lines 145-148, ecrecover over an eth_sign digest) to equal the stored signer (line 52). The constructor sets signer (line 30). At the block signer is 0x9dbfb700505854c2ab7d545482cec74d4771a091, an account with no code and nonce 0 (never sent a transaction, so presumed live); saleIsActive is true and sold is 223. The operator (a contract, 0x91f06a77f5664cfc17cfc022f03dfe24bd0ceb3b) can switch the sale off and on (setSaleStatus) and can mint up to 1,000 team tokens with mintTo. Payments are forwarded to stationLabs in the same call; the contract holds no ETH at the block. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifyHash only calls ecrecover (lines 145-148).
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover, which forwards all gas.
- Ruled out: a proxy or copies: the address is not a proxy and the dossier lists no copies or dependents.
- Ruled out: a signature held by another party: each signature is checked in the same call that uses it, so nothing breaks unless the key holder migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
