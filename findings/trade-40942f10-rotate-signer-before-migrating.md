---
id: trade-40942f10-rotate-signer-before-migrating
format: 2
title: Trade order signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer account takes real code; the owner can replace the stored signer before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0x40942f100fec5b33fcd254badef0d9f726ff3f86#code
  copies: 1
  upgradeable: 'no'
  admin: '0x44b454fa453a6d9907e4faed76313cd84fcc443b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  file: Trade.sol
  line: 496
  has: contract Trade is WhitelistChecker{
  says: the contract is declared Trade
  for:
  - name
- id: ecdsa
  source: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  file: Trade.sol
  line: 218
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with ecrecover
  for:
  - justification
- id: verify
  source: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  file: Trade.sol
  lines:
  - 423
  - 426
  has: return ECDSA.recover(digest, list.signature);
  says: _verify returns the ECDSA recovery of the order digest
  for:
  - what
- id: exec-h
  source: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  file: Trade.sol
  line: 576
  has: function executeOrder(whitelisted memory order) external payable {
  says: executeOrder header
  for:
  - evidence-1
  - what
- id: exec-cmp
  source: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  file: Trade.sol
  line: 578
  has: require(getSigner(order) == signer,"!Signer");
  says: executeOrder requires the recovered signer to equal the stored signer
  for:
  - evidence-1
  - what
- id: nft-h
  source: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  file: Trade.sol
  line: 592
  has: function createNFT(
  says: createNFT header
  for:
  - what
- id: nft-cmp
  source: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  file: Trade.sol
  line: 594
  has: require (getSigner(sign) == signer,'!Signer');
  says: createNFT requires the recovered signer to equal the stored signer
  for:
  - what
- id: setter
  source: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  file: Trade.sol
  lines:
  - 605
  - 607
  has: function setSigner (address _signer) external onlyOwner {
  says: setSigner stores a new signer and carries the onlyOwner modifier
  for:
  - justification
  - what
- id: guard
  source: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  file: Trade.sol
  lines:
  - 513
  - 516
  has: 'require(owner == msg.sender, "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the stored owner
  for:
  - justification
  - what
- id: owner
  call: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  fn: owner()(address)
  is: '0x44B454fA453a6d9907e4faeD76313Cd84fCC443B'
  says: the stored owner at the block
  for:
  - justification
  - what
- id: signer
  call: '0x40942f100fec5b33fcd254badef0d9f726ff3f86'
  fn: signer()(address)
  is: '0x2fEe2ab962b05f991B44725d9e69d648dF1d1773'
  says: the stored signer at the block
  for:
  - what
- id: scode
  code: '0x2fee2ab962b05f991b44725d9e69d648df1d1773'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: snonce
  nonce: '0x2fee2ab962b05f991b44725d9e69d648df1d1773'
  is: 0
  says: the signer account has sent no transaction
  for:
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
- who: r-0x40942f10, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the signer account takes real code; the owner can replace the
    stored signer before that.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify/exec-cmp/nft-cmp/setter/guard/owner/signer/scode/snonce back every sentence; no ERC-1271 branch, only onlyOwner setSigner replaces the signer"
  claims: "3c9494030ca9dd8e55403c8b63fb6e18cc235c14e499fe0b7b688655ce5925b1"
related: []
---

## What happens

executeOrder and createNFT require the ECDSA signer recovered from an order to equal the stored signer. The owner can replace it with setSigner. The signer account has no code and has sent no transaction.

## Evidence

- [executeOrder](https://etherscan.io/address/0x40942f100fec5b33fcd254badef0d9f726ff3f86#code) compares the recovered signer with the stored signer.

## Reviewer notes

### Mechanism

verify shows getSigner returns the ECDSA recovery of the order digest; exec-cmp and nft-cmp compare it with the stored signer; setter and guard show the owner-only replacement; signer, scode and snonce read the signer at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: verify shows the whole _verify body returns the ECDSA recovery and nothing else.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
