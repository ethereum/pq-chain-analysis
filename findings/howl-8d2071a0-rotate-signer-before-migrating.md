---
id: howl-8d2071a0-rotate-signer-before-migrating
format: 2
title: Voucher signer key must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Voucher mints keep working until the signer account takes real code; the owner can replace the key
  before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  name: Howl
  code: verified
  code_url: https://etherscan.io/address/0x8d2071a02608f337baae8da64f93b37abd6bde39#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b1d44776d18f0625ac36eefae17db236f9ab1af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the voucher signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  file: Howl_flat.sol
  line: 1369
  has: contract Howl is ERC721Burnable, Ownable {
  says: the contract is named Howl
  for:
  - name
- id: redeem
  source: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  file: Howl_flat.sol
  line: 1714
  has: _verifySignature(signer, hash, _voucher),
  says: the voucher mint checks the stored signer
  for:
  - evidence-1
  - what
- id: verify
  source: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  file: Howl_flat.sol
  lines:
  - 2064
  - 2066
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature)
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  file: Howl_flat.sol
  lines:
  - 1534
  - 1535
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner replaces the signer and is owner-only
  for:
  - action
  - justification
- id: ownerguard
  source: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  file: Howl_flat.sol
  line: 406
  has: require(owner() == _msgSender()
  says: onlyOwner requires the caller to be the owner
  for:
  - action
- id: owner
  call: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  fn: owner()(address)
  args: []
  is: '0x0B1D44776D18f0625ac36eEfaE17DB236f9AB1aF'
  says: the owner at the block
  for:
  - action
  - justification
- id: signer
  call: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  fn: signer()(address)
  args: []
  is: '0x44a9D5F4B36987EDEF050DEc15202A9dB0bd7331'
  says: the stored signer at the block
  for:
  - justification
  - what
- id: sgcode
  code: '0x44a9d5f4b36987edef050dec15202a9db0bd7331'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
  - what
- id: signernonce
  nonce: '0x44a9d5f4b36987edef050dec15202a9db0bd7331'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - notes
- id: gcount
  call: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  fn: genesisTokenIdCounter()(uint256)
  args: []
  is: '4726'
  says: the genesis counter
  for:
  - what
- id: gcap
  source: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  file: Howl_flat.sol
  line: 1417
  has: GENESIS_MAX_SUPPLY = 8888;
  says: the genesis cap is 8888
  for:
  - what
- id: rcount
  call: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  fn: genesisReserveTokenIdCounter()(uint256)
  args: []
  is: '834'
  says: the reserve counter
  for:
  - what
- id: rcap
  source: '0x8d2071a02608f337baae8da64f93b37abd6bde39'
  file: Howl_flat.sol
  line: 1418
  has: RESERVE_QTY = 888;
  says: the reserve cap is 888
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x8d2071a0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a voucher mint trusts one stored signer checked with ECDSA only (no ERC-1271
    branch); the owner can replace it, both supply counters are below their caps; refuter agreed, no objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemVoucher (Howl_flat.sol:1714) checks only the stored signer via ECDSA.recover (2064-2066); no pause or phase guard, counters 4726<8888 and 834<888 read; setSigner is onlyOwner."
  claims: "3840be7acf2c2215cf1a3bdc520630630d9fd83ed7c331c0513f59eb172ebef1"
related: []
---

## What happens

The contract mints on a voucher signed by one stored key, checked with ECDSA only. If that signer's account takes real code, vouchers stop minting. The mint path is open: both supply counters are below their caps.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x8d2071a02608f337baae8da64f93b37abd6bde39#code) compares the stored signer with the ECDSA-recovered address.

## Reviewer notes

### Mechanism

redeem checks the voucher through verify (ECDSA recovery compared with the stored signer, no ERC-1271 branch); signer reads the stored key, sgcode and signernonce read its account; setsigner with ownerguard and owner show who replaces it. gcount/gcap and rcount/rcap show the two supply counters below their caps.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verify has none.
- Ruled out: a closed path: gcount below gcap and rcount below rcap.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
