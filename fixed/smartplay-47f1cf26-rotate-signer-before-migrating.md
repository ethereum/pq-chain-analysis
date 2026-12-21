---
id: smartplay-47f1cf26-rotate-signer-before-migrating
format: 2
title: SmartPlay's withdrawal signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer key moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47f1cf26cafcb5cef46de254ad27c12156124f59'
  name: SmartPlay
  code: verified
  code_url: https://etherscan.io/address/0x47f1cf26cafcb5cef46de254ad27c12156124f59#code
  copies: 4
  family: 0f4327e01df507277ae9e7605ca986b1
  upgradeable: 'no'
  admin: '0x7faf5e2d34107bfbd7e3a8037fdcd113148e9c84'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x47f1cf26cafcb5cef46de254ad27c12156124f59'
  file: SmartPlay.sol
  line: 542
  has: require(signer == verifySignature(_user,_amount ,_expiry,sig), "Invalid Signer");
  says: withdraw requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x47f1cf26cafcb5cef46de254ad27c12156124f59'
  file: SmartPlay.sol
  line: 588
  has: signatureAddress = messageHash.recover(sig.v, sig.r, sig.s);
  says: the signature is recovered with ECDSA
  for:
  - what
- id: rotate
  source: '0x47f1cf26cafcb5cef46de254ad27c12156124f59'
  file: SmartPlay.sol
  lines:
  - 510
  - 517
  has: function setSigner(address newSigner) external onlyOwner{
  says: the owner replaces the stored signer
  for:
  - action
  - justification
- id: owner
  call: '0x47f1cf26cafcb5cef46de254ad27c12156124f59'
  fn: owner()(address)
  is: '0x7faf5e2d34107bfbd7e3a8037fdcd113148e9c84'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x7faf5e2d34107bfbd7e3a8037fdcd113148e9c84'
  is: 7
  says: the owner is a live EOA that has sent transactions
  for:
  - action
  - justification
- id: signer
  call: '0x47f1cf26cafcb5cef46de254ad27c12156124f59'
  fn: signer()(address)
  is: '0x46650951d074357bdd7697a0931413e7339a03e8'
  says: one signer key is set
  for:
  - what
- id: bal
  call: '0xf102f0f2157d9164efc83841ef91d2240ec912b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x47f1cf26cafcb5cef46de254ad27c12156124f59'
  is: '0'
  says: the contract holds none of its token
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
- who: r-47f1cf26, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SmartPlay (verified): withdraw pays only on an ECDSA signature from one stored signer, no ERC-1271;
    the owner, a live key account, can replace it with setSigner (which refuses a signer with code). Holds none
    of its token at the block. Re-rated from LOW to INFORMATIONAL PQ-17, as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks show that withdraw requires the ECDSA-recovered address to equal one stored signer, and that the owner (a live EOA) can replace that signer with setSigner. On the node, the signer is an EOA with nonce 0 and the contract holds none of its token, so PQ-17 as an INFORMATIONAL migration notice with impact liveness follows the rules."
  claims: "8d75cce9df4b15d4bdf0e88fcc36966d3ce602e8e4ac5b5594742d5479b4ed48"
related: []
---

## What happens

SmartPlay pays out its token on withdraw only with an ECDSA signature from one stored signer key. If that key's account moves to real code, withdrawals stop; an EIP-7702 delegation keeps working. It holds no tokens at the block.

## Evidence

- [withdraw](https://etherscan.io/address/0x47f1cf26cafcb5cef46de254ad27c12156124f59#code) requires the recovered address to equal the stored signer.

## Reviewer notes

### Mechanism

withdraw (line 542) requires signer == verifySignature(...); verifySignature (lines 582-589) hashes user, amount, expiry, this address and the user's nonce, and recovers it with ECDSA (ecrecover, line 80) with no ERC-1271 path. setSigner (lines 510-512) is onlyOwner and calls _setSigner, which refuses a signer with code (line 514, NotContract). The owner is an EOA with nonce 7. The signer is an EOA with nonce 0, and the contract is not paused. The token balance is zero, so no withdrawal can pay out until deposits arrive.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for the signer: verifySignature only recovers (lines 582-589).
- Ruled out: a direct path for users: the only other payout is emergencyWithdraw, which is owner-only (lines 548-552).
- Ruled out: a dead owner: owner() is an EOA with nonce 7 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
