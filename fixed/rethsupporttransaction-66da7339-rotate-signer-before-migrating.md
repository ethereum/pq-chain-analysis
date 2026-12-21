---
id: rethsupporttransaction-66da7339-rotate-signer-before-migrating
format: 2
title: Signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: swapIN compares an ECDSA recovery with a stored signer that the owner-only changeSigner replaces.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  name: RETHSupportTransaction
  code: verified
  code_url: https://etherscan.io/address/0x66da73396368b78e6f391d5c83a53cb64a9908e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd230357013a0788eb9146b4e8660a7fce11c23f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with changeSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  file: RETHSupportTransaction.sol
  line: 437
  has: contract RETHSupportTransaction is Ownable, ReentrancyGuard {
  says: the contract's name
  for:
  - name
- id: cmp
  source: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  file: RETHSupportTransaction.sol
  lines:
  - 479
  - 487
  has: _signerAddress ==
  says: swapIN requires the stored signer address to equal the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  file: RETHSupportTransaction.sol
  line: 321
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: whole
  source: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  file: RETHSupportTransaction.sol
  lines:
  - 472
  - 493
  has: function swapIN(
  says: the whole swapIN body
  for:
  - notes
- id: setter
  source: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  file: RETHSupportTransaction.sol
  lines:
  - 456
  - 458
  has: function changeSigner(address _signer) public onlyOwner {
  says: changeSigner is owner-only
  for:
  - action
  - justification
  - what
- id: ownerguard
  source: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  file: RETHSupportTransaction.sol
  line: 129
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  fn: owner()(address)
  is: '0xD230357013a0788eb9146b4e8660a7fcE11C23F9'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xd230357013a0788eb9146b4e8660a7fce11c23f9'
  is: empty
  says: the owner account holds no code
  for:
  - justification
- id: slot
  storage: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  slot: '0x2'
  is: '0x0000000000000000000000000bc28ed5095394177724c5cfd171c1d94249f837'
  says: the stored signer address
  for:
  - what
- id: sigcode
  code: '0x0bc28ed5095394177724c5cfd171c1d94249f837'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: swapon
  call: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  fn: swapOn()(bool)
  is: true
  says: swapOn reads true
  for:
  - what
- id: swapsrc
  source: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  file: RETHSupportTransaction.sol
  line: 469
  has: require(swapOn==true, "Swap is not Allowed");
  says: swapIN requires swapOn
  for:
  - what
- id: tok
  call: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  fn: tokenAddress()(address)
  is: '0x75546ccb9d41FC5bCcE4ffd6Aec315487e43BaBf'
  says: the token address stored in this contract
  for:
  - what
- id: forbid
  call: '0x75546ccb9d41fc5bcce4ffd6aec315487e43babf'
  fn: Swapin(bytes32,address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x66da73396368b78e6f391d5c83a53cb64a9908e4'
  reverts_with: FORBIDDEN
  says: the token's Swapin, called from this contract, reverts with FORBIDDEN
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
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: swapIN compares a stored signer with the recovered address and the owner-only
    changeSigner replaces it; a call to the token''s Swapin from this contract reverts with FORBIDDEN at the block
    (stated as a read value); the refuter and a reviewer objected only to a justification that assumed the path
    was live, which the author reworded.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swapIN (RETHSupportTransaction.sol:479-487) requires _signerAddress == ecrecover result (line 321); changeSigner onlyOwner (456-458); slot 2 signer has no code; swapOn true; Swapin revert read."
  claims: "f04cab37a7041eaa0002b1fb0a029defb88ae39230c8cec578341e1a0e134697"
related: []
---

## What happens

swapIN compares a stored signer address with the address recovered from the signature. changeSigner is owner-only and replaces it. The signer account holds no code; swapOn reads true. A call to the token's Swapin from this contract reverts with FORBIDDEN.

## Evidence

- [swapIN](https://etherscan.io/address/0x66da73396368b78e6f391d5c83a53cb64a9908e4#code) requires the stored signer address to equal the recovered address.

## Reviewer notes

### Mechanism

cmp and rec show swapIN matching the stored signer (slot) with the recovered address; setter shows the owner-only replacement.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: whole shows: the body of swapIN has no isValidSignature call (lines 472-493).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
