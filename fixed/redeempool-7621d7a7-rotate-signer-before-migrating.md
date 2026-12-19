---
id: redeempool-7621d7a7-rotate-signer-before-migrating
format: 2
title: Redeem signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Stops counting once the signer holds real code; setSigner lets an owner replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7621d7a7af395fb8929034b07e6f5e1fb2088245'
  name: RedeemPool
  code: verified
  code_url: https://etherscan.io/address/0x7621d7a7af395fb8929034b07e6f5e1fb2088245#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before its account moves to real code.
evidence_level: source
checks:
- id: contract
  source: '0x7621d7a7af395fb8929034b07e6f5e1fb2088245'
  file: RedeemPool.sol
  line: 70
  has: contract RedeemPool is Ownable, IERC721Receiver {
  says: the contract declaration line
  for:
  - name
  - what
- id: validate
  source: '0x7621d7a7af395fb8929034b07e6f5e1fb2088245'
  file: RedeemPool.sol
  lines:
  - 162
  - 166
  has: function validateRedeemCode(string memory _redeemCode) private view returns (uint256) {
  says: the whole function compares the recovered address with signer
  for:
  - evidence-1
  - what
- id: redeem
  source: '0x7621d7a7af395fb8929034b07e6f5e1fb2088245'
  file: RedeemPool.sol
  lines:
  - 102
  - 109
  has: function redeem(string memory _redeemCode) external returns (bool) {
  says: redeem calls validateRedeemCode and transfers the token
  for:
  - what
- id: recover
  source: '0x7621d7a7af395fb8929034b07e6f5e1fb2088245'
  file: RedeemPool.sol
  lines:
  - 189
  - 217
  has: function recover(bytes32 _hash, bytes memory _sig) private pure returns (address) {
  says: the recover function returns address(0) in two places and otherwise returns the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7621d7a7af395fb8929034b07e6f5e1fb2088245'
  file: RedeemPool.sol
  lines:
  - 127
  - 130
  has: function setSigner(address _signer) external onlyOwner returns (bool) {
  says: setSigner carries the onlyOwner modifier and stores the new signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0x7621d7a7af395fb8929034b07e6f5e1fb2088245'
  slot: '0x5'
  is: '0x0000000000000000000000002f24fb1e05f33523a0ee9cb9706af9af224199bb'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x2f24fb1e05f33523a0ee9cb9706af9af224199bb'
  is: empty
  says: the signer holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x2f24fb1e05f33523a0ee9cb9706af9af224199bb'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: sig1
  storage: '0x7621d7a7af395fb8929034b07e6f5e1fb2088245'
  slot: '0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000083'
  says: the stored signature for token 1 has 65 bytes
  for:
  - what
- id: owner1
  call: '0x779893ea89c57a288be8a148d7d7d1ee9b9b44d9'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x7621d7a7af395fb8929034b07e6f5e1fb2088245'
  says: the pool owns token 1
  for:
  - what
- id: modifier
  source: '0x7621d7a7af395fb8929034b07e6f5e1fb2088245'
  file: RedeemPool.sol
  lines:
  - 55
  - 58
  has: 'require(owners[msg.sender], "Ownable: caller is not the owner");'
  says: onlyOwner requires the owners mapping entry of the caller
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x7621d7a7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Stops counting once the signer holds real code; setSigner lets an owner
    replace it first. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a passing check: ecrecover compare with signer (validate, recover), setSigner onlyOwner (setter, modifier), signer no code and nonce 0, token 1 signature 65 bytes (slot 0x83 = long-bytes length 65) and pool-owned. Rule 6: live/dormant is not claimed; what is read is stated and the rest (owners grants, whether the stored signature recovers to the signer) is left as open questions of a candidate."
  claims: "997404e99fb2df13497544e0c3d2b127c972e248ac4a25b90f8b4efc2f3c23f1"
related: []
---

## What happens

RedeemPool gives out a token when a redeem code's signature recovers to the stored signer. The stored signer is an account with no code that has sent no transaction. A signer that moves its account to real code stops counting. A signature is stored for token 1, and the pool owns token 1.

## Evidence

- [validateRedeemCode](https://etherscan.io/address/0x7621d7a7af395fb8929034b07e6f5e1fb2088245#code) compares the address that ecrecover returns with the stored signer.
- [setSigner](https://etherscan.io/address/0x7621d7a7af395fb8929034b07e6f5e1fb2088245#code) carries onlyOwner, which requires the owners entry of the caller.

## Reviewer notes

### Mechanism

validate and recover show the compare of the recovered address with the stored signer; signer, signer-code and signer-nonce read that signer; setter and modifier show the replacement guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the recover function shows none (whole function).

### Questions

- Who holds an owners entry is not read; the grants are in logs.
- Whether the signature stored for token 1 recovers to the stored signer is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
