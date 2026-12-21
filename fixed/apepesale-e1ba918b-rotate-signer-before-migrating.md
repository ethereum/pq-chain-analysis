---
id: apepesale-e1ba918b-rotate-signer-before-migrating
format: 2
title: ApepeSale signer keys must be replaced before a signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting; the role admin can grant and revoke signer
  keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1ba918b4478e0499cb8fc51cafbbc4ad7dd835c'
  name: ApepeSale
  code: verified
  code_url: https://etherscan.io/address/0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc#code
  proxy_of: '0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x03eb36a62fcddb5dc59f75e8faba95a7515bbeeb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant a new signer key and revoke the old one before a signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  file: ApepeSale.sol
  lines:
  - 4621
  - 4653
  has: ECDSA.recover(
  says: each buy or claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  file: ApepeSale.sol
  line: 4654
  has: if (hasRole(SIGNER_ROLE, intermediate.signerAddress)) {
  says: the recovered address counts only if it holds the signer role
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  file: ApepeSale.sol
  lines:
  - 4487
  - 4504
  has: _checkSignatures(
  says: claim checks the signatures it is given
  for:
  - what
- id: claimpay
  source: '0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  file: ApepeSale.sol
  lines:
  - 4506
  - 4510
  has: IERC20(apepeToken).safeTransfer(sender, withdrawalAmount);
  says: claim sends APEPE tokens to the caller
  for:
  - what
- id: buy
  source: '0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  file: ApepeSale.sol
  lines:
  - 4521
  - 4554
  has: _checkSignatures(
  says: buy checks the signatures it is given
  for:
  - what
- id: buypay
  source: '0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  file: ApepeSale.sol
  lines:
  - 4566
  - 4570
  has: IERC20(apepeToken).safeTransfer(sender, withdrawalAmount);
  says: buy sends APEPE tokens to the buyer
  for:
  - what
- id: init
  source: '0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  file: ApepeSale.sol
  lines:
  - 4424
  - 4430
  has: _grantRole(SIGNER_ROLE, _signers[i]);
  says: initialize grants the signer role to its initial signers
  for:
  - notes
- id: grant
  source: '0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  file: ApepeSale.sol
  lines:
  - 589
  - 591
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole adds an account to a role for the role's admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  file: ApepeSale.sol
  lines:
  - 604
  - 606
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: revokeRole removes an account from a role for the role's admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0xe1ba918b4478e0499cb8fc51cafbbc4ad7dd835c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minsig
  call: '0xe1ba918b4478e0499cb8fc51cafbbc4ad7dd835c'
  fn: minSignatures()(uint256)
  is: 1
  says: the sale requires one signature at the block
  for:
  - evidence-3
- id: token
  call: '0xe1ba918b4478e0499cb8fc51cafbbc4ad7dd835c'
  fn: apepeToken()(address)
  is: '0x6bdd54f1714b7aFae7EC6273d6586d78AdD2E8D2'
  says: the sale's token is set at the block
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x6bdd54f1714b7afae7ec6273d6586d78add2e8d2'
  fn: symbol()(string)
  is: APEPE
  says: the sale's token is APEPE
  for:
  - evidence-3
  - what
- id: balance
  call: '0x6bdd54f1714b7afae7ec6273d6586d78add2e8d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe1ba918b4478e0499cb8fc51cafbbc4ad7dd835c'
  is: 389998865939345900718
  says: the sale holds APEPE tokens at the block
  for:
  - evidence-3
- id: impl
  storage: '0xe1ba918b4478e0499cb8fc51cafbbc4ad7dd835c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  says: the proxy delegates to the ApepeSale implementation
  for:
  - notes
- id: admin
  storage: '0xe1ba918b4478e0499cb8fc51cafbbc4ad7dd835c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000003eb36a62fcddb5dc59f75e8faba95a7515bbeeb'
  says: the proxy admin is the ProxyAdmin contract
  for:
  - notes
- id: erc1271
  selector: '0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the implementation
  for:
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
- who: r-e1ba918b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): ApepeSale trusts ECDSA signatures from accounts
    holding SIGNER_ROLE; a signer that takes real code stops counting, and the role admin can grant and revoke signer
    keys. At block 26,438,999 the proxy is upgradeable via its ProxyAdmin (a second way to change the check), value.usd
    is /bin/bash while the sale holds APEPE tokens (decimals 9), and which accounts hold SIGNER_ROLE is only in
    logs so the card claims no count or keys. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the proxy's live sale recovers ECDSA signatures against SIGNER_ROLE, whose admin can grant and revoke keys; ERC-1271 is absent."
  claims: "a20940fc98d109b933a4c7992e94c4c8bd5ac96bdbe3abf427b531482bfaf437"
related: []
---

## What happens

The sale releases APEPE tokens on buy and claim when callers present ECDSA signatures from accounts holding its signer role. A signer whose account takes real code stops being recovered, so its signatures revert; an EIP-7702 delegation keeps working. The role admin can grant and revoke signer keys.

## Evidence

- [ApepeSale's verified source](https://etherscan.io/address/0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc#code) recovers each signature with ECDSA and counts it only if the signer holds the signer role.
- Its [signer role](https://etherscan.io/address/0xb8bd56aa18bd9f7ef109c01b5f2949a0f7a843bc#code) is granted and revoked by the role's admin through grantRole and revokeRole.
- The [proxy](https://etherscan.io/address/0xe1ba918b4478e0499cb8fc51cafbbc4ad7dd835c#code) requires one signature and holds APEPE tokens at the block.

## Reviewer notes

### Mechanism

The proxy at 0xe1ba... runs ApepeSale at 0xb8bd... (EIP-1967 implementation slot). buy and claim call _checkSignatures, which for each signature builds the EIP-712 digest and calls ECDSA.recover; the recovered address counts only when hasRole(SIGNER_ROLE, recovered) is true, and minSignatures is 1 at the block. ECDSA.tryRecover reverts when ecrecover returns address(0), which EIP-8151 does for an account with real code; an EIP-7702 delegation still recovers. SIGNER_ROLE is granted at initialize and can be granted or revoked with grantRole and revokeRole, callable by holders of getRoleAdmin(SIGNER_ROLE), the zero default admin role. There is no ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: _checkSignatures calls only ECDSA.recover and checks hasRole (lines 4621-4654), and the ERC-1271 selector 0x1626ba7e is absent from the implementation bytecode.
- Ruled out: The signed path is live at the block: the proxy is initialized (minSignatures 1, apepeToken set) and holds APEPE tokens; which accounts hold SIGNER_ROLE is only in logs and is not claimed.
- Ruled out: The proxy is upgradeable: its implementation slot holds 0xb8bd... and its admin slot holds the ProxyAdmin 0x03eb..., so an upgrade is a second way to change the signing check.
- Ruled out: No other address is listed as running this code (recipes.runners returned none); this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
