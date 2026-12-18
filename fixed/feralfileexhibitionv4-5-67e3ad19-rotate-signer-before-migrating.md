---
id: feralfileexhibitionv4-5-67e3ad19-rotate-signer-before-migrating
format: 2
title: Sale signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed sales stop working if the stored signer's account takes real code; the owner can replace the
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  name: FeralfileExhibitionV4_5
  code: verified
  code_url: https://etherscan.io/address/0x67e3ad1902a55074aadd84d9b335105b2d52b813#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Call setSigner with a new key before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  file: contracts/FeralfileExhibitionV4_5.sol
  lines:
  - 1877
  - 1883
  has: return reqSigner == _signer;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sale-sig
  source: '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  file: contracts/FeralfileExhibitionV4_5.sol
  lines:
  - 2636
  - 2637
  has: revert InvalidSignature();
  says: the purchase reverts when the signature check fails
  for:
  - what
- id: setter
  source: '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  file: contracts/FeralfileExhibitionV4_5.sol
  lines:
  - 1888
  - 1891
  has: function setSigner(address signer_) external onlyOwner {
  says: setSigner replaces the signer and is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  file: contracts/FeralfileExhibitionV4_5.sol
  lines:
  - 1454
  - 1456
  has: require(owner() == _msgSender()
  says: onlyOwner requires the caller to be the owner
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  fn: owner()(address)
  args: []
  is: '0x1d05cf6c6BEb0c869851BFdb9510D4E44E855ad6'
  says: the owner is a nonzero address
  for:
  - action
  - justification
  - what
- id: signer-now
  call: '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  fn: signer()(address)
  args: []
  is: '0xBEb9F810862c40A144925f568b1853d72Acc492F'
  says: the stored signer
  for:
  - justification
  - what
- id: signer-code
  code: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  min: 1
  says: the signer account has sent transactions
  for:
  - what
- id: selling
  call: '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  fn: selling()(bool)
  args: []
  is: true
  says: the sale flag is on
  for:
  - what
- id: held
  call: '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  fn: balanceOf(address)(uint256)
  args:
  - '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  is: 0
  says: the contract owns no token
  for:
  - what
- id: tokencheck
  source: '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  file: contracts/FeralfileExhibitionV4_5.sol
  lines:
  - 2109
  - 2115
  has: No token owned by the contract
  says: the check reverts when the contract owns no token
  for:
  - what
- id: buy
  source: '0x67e3ad1902a55074aadd84d9b335105b2d52b813'
  file: contracts/FeralfileExhibitionV4_5.sol
  lines:
  - 2621
  - 2622
  has: super._checkContractOwnedToken();
  says: the purchase function runs that check before the signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x67e3ad19, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner or admin can replace; the signer''s account state and the live/dormant/closed state are stated from checks;
    refuter agreed, no objections (808e27b5: the refuter was unsure only because the authorised-signer list cannot
    be enumerated through the gateway).'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (FeralfileExhibitionV4_5.sol:1877-1883) returns reqSigner == _signer; setSigner onlyOwner (1888); purchase reverts first on no owned token (2621) with balanceOf 0, so dormant."
  claims: "9d33a73d8077e8823839b9f4d6c0ab24a7210b208957cc98dd735d15d7d8aac7"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All twelve checks re-ran clean at block 26438999. The signature path is real: isValidSignature compares the ECDSA-recovered address to the stored signer (lines 1877-1883) and the purchase reverts InvalidSignature when it fails (2636-2637). setSigner is owner-only (1888-1891, guard at 1454-1456) and the owner 0x1d05...ad6 is nonzero, so the fix is a simple setting. The signer 0xbeb9...92f holds no code and has sent 25,740 transactions, so the key is live and the notice is forward-looking, exactly PQ-17's shape. The dormancy claim is checked, not asserted: selling is on, balanceOf(this) is 0, and _checkContractOwnedToken reverts before the signature check runs. Impact liveness is right: nothing is taken or locked, sales just stop until the owner rotates. INFORMATIONAL migration-notice fits."
  claims: "9d33a73d8077e8823839b9f4d6c0ab24a7210b208957cc98dd735d15d7d8aac7"
related: []
---

## What happens

A sale is accepted only if its signature recovers by ECDSA to the stored signer, an account with no code. Sales are dormant: the sale flag is on, but the contract owns no token, so a purchase reverts. If the signer took real code, its signatures would stop counting; the owner can set a new signer.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x67e3ad1902a55074aadd84d9b335105b2d52b813#code) compares the ECDSA-recovered address with the stored signer.
- [setSigner](https://etherscan.io/address/0x67e3ad1902a55074aadd84d9b335105b2d52b813#code) replaces the signer and is restricted to the owner.

## Reviewer notes

### Mechanism

ecdsa: the recovered address is compared with the stored signer; sale-sig: the purchase function rejects when that fails; setter and guard: the owner replaces the signer; selling, held, tokencheck and buy: the purchase path is dormant at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: ecdsa shows a plain comparison with the stored signer, no contract-signature branch is read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
