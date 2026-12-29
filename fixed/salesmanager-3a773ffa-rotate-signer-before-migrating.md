---
id: salesmanager-3a773ffa-rotate-signer-before-migrating
format: 2
title: IMPT sales stop if a backend signer key moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a backend key moves to real code; the access manager's admin can grant the role to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a773ffaaf44baa79bb09daedc67f261f5964612'
  name: SalesManager
  project: impt
  code: verified
  code_url: https://etherscan.io/address/0x52f62f7f6f15ab0ec4521262190ed067875e75b2#code
  proxy_of: '0x52f62f7f6f15ab0ec4521262190ed067875e75b2'
  copies: 3
  family: 3adfc0f6ccff463822d11ae3804c4b7d
  upgradeable: 'yes'
value:
  usd: 25
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Grant the backend role to a new key and revoke the old one before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x52f62f7f6f15ab0ec4521262190ed067875e75b2'
  file: contracts/implementations/SalesManager.sol
  line: 93
  has: address recoveredAddress = SigRecovery.recoverAddressFromMessage(
  says: the purchase path recovers the signer from the signature
  for:
  - what
- id: ecrec
  source: '0x52f62f7f6f15ab0ec4521262190ed067875e75b2'
  file: contracts/implementations/libraries/SigRecovery.sol
  line: 45
  has: recoveredAddress = ecrecover(hashOfMessage, v, r, s);
  says: the recovery is a plain ecrecover with no ERC-1271 or code check
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x52f62f7f6f15ab0ec4521262190ed067875e75b2'
  file: contracts/implementations/SalesManager.sol
  line: 98
  has: if (!AccessManager.hasRole(LibIMPT.IMPT_BACKEND_ROLE, recoveredAddress)) {
  says: a purchase signature counts only if the recovered address has the backend role
  for:
  - evidence-1
  - justification
  - what
- id: claimrole
  source: '0x52f62f7f6f15ab0ec4521262190ed067875e75b2'
  file: contracts/implementations/SalesManager.sol
  line: 577
  has: if (!AccessManager.hasRole(LibIMPT.IMPT_BACKEND_ROLE, recoveredAddress)) {
  says: a reward claim signature counts only if the recovered address has the backend role
  for:
  - evidence-1
  - what
- id: am
  call: '0x3a773ffaaf44baa79bb09daedc67f261f5964612'
  fn: AccessManager()(address)
  is: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  says: the access manager this contract asks for roles
  for:
  - evidence-2
  - what
- id: paused
  call: '0x3a773ffaaf44baa79bb09daedc67f261f5964612'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: bkcount
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  is: 2
  says: two accounts hold the backend role
  for:
  - evidence-2
- id: bk0
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - 0
  is: '0x5e9e847218efdf916f7155e3b6dea9a97ffdde1f'
  says: the first backend key
  for:
  - evidence-2
- id: bk1
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - 1
  is: '0x0f904c1c2ce72a62564174f6e7ad7eff507192d8'
  says: the second backend key
  for:
  - evidence-2
- id: bk0code
  code: '0x5e9e847218efdf916f7155e3b6dea9a97ffdde1f'
  is: empty
  says: the first backend key is an account without code
  for:
  - evidence-2
- id: bk1code
  code: '0x0f904c1c2ce72a62564174f6e7ad7eff507192d8'
  is: empty
  says: the second backend key is an account without code
  for:
  - evidence-2
- id: roleadmin
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the backend role
  for:
  - action
  - evidence-2
  - justification
- id: dadmin
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x4fa92619b2fa7cf2c8e6eb5cff6fec868b1f20ea'
  says: the default admin of the access manager
  for:
  - action
  - evidence-2
  - justification
- id: dadminnonce
  nonce: '0x4fa92619b2fa7cf2c8e6eb5cff6fec868b1f20ea'
  is: 24
  says: the default admin has sent transactions, so it is a live key
  for:
  - action
  - justification
- id: grant
  selector: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: grantRole(bytes32,address)
  says: the access manager has grantRole
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  selector: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: revokeRole(bytes32,address)
  says: the access manager has revokeRole
  for:
  - action
  - evidence-2
  - justification
- id: team
  source: '0x52f62f7f6f15ab0ec4521262190ed067875e75b2'
  file: contracts/interfaces/IAccessManager.sol
  line: 8
  has: within the IMPT contract eco-system
  says: the verified source names the IMPT ecosystem
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a773ffa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IMPT SalesManager proxy: purchases and reward claims accept only an ecrecover signer holding
    the backend role in access manager 0xb736f8d3, no ERC-1271; its default admin, a live plain account, grants
    and revokes that role. LOW to INFORMATIONAL migration notice (PQ-17); not paused. Refuter agrees; verify_card
    accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchases and claims accept only ecrecover results holding the backend role (ecrec, role, claimrole); the access manager's admin can grant and revoke it (grant, revoke)"
  claims: "f8a5528ac322a7b013742dd0c1f3b2e1e1b56ba6278451036c4885838fcd4038"
related: []
---

## What happens

This contract runs IMPT purchases and reward claims only when a key with the backend role signs them with ECDSA; it is not paused. A backend key whose account moves to real code stops counting, so its signed purchases and claims fail; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x52f62f7f6f15ab0ec4521262190ed067875e75b2#code) recovers each signature with ecrecover and accepts it only from an address with the backend role.
- The [access manager](https://etherscan.io/address/0xb736f8d3d19fab43ac1065a95843ae6106b646f2) lists two backend keys, both accounts without code; its default admin grants and revokes that role.

## Reviewer notes

### Mechanism

purchaseWithIMPT, purchaseWithIMPTWithoutSwap and purchaseSoulboundToken (whenNotPaused) call _verifyPurchaseSignature (SalesManager.sol lines 71-103); userRewardsClaim (no pause guard) calls _verifyUserRewardClaimSignature (lines 556-583). Both check expiry and a used request id, then SigRecovery.recoverAddressFromMessage (SigRecovery.sol line 45, a plain ecrecover over an eth_sign-prefixed hash, no ERC-1271 or code check) and require AccessManager.hasRole(IMPT_BACKEND_ROLE, recovered). AccessManager is set only in initialize; at block 26,438,999 it is 0xb736...46f2, which lists two backend members (0x5e9e...de1f, nonce 0, and 0x0f90...92d8, nonce 550), both without code. getRoleAdmin(IMPT_BACKEND_ROLE) is DEFAULT_ADMIN_ROLE, held by one account without code (0x4fa9...20ea, nonce 24), and the access manager has grantRole and revokeRole. The contract is not paused. Solidity's ecrecover forwards all gas, so no fixed gas amount is involved.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 or code-size path for a backend signer with code: SigRecovery has only ecrecover (line 45), and the hasRole check (lines 98, 577) has no alternative branch.
- Ruled out: A signature another party already holds and acted on (rechecked later): purchase signatures are checked in the same call that uses them, and reward claims can be re-signed for the same unused request id by a newly granted backend key, so this is a notice, not a rated finding.
- Ruled out: A direct path for the same act: bulkPurchaseAndRetire (lines 454-461) lets a backend key act by a direct call, but it buys and retires into this contract, not a user's purchase or reward claim; the admin's withdrawERC20 (lines 613-619) can move tokens but is not the signed act.
- Ruled out: Path closed or dormant: paused() is false and both backend keys are accounts without code; the 90-day calls seen were withdrawERC20 and bulkPurchaseAndRetire, the last dossier-listed recovery lead is at block 24,518,637 by 0x0f90...92d8.
- Ruled out: CarbonCreditNFT, which this contract calls to mint, runs its own backend-signature check; it is a separate contract and not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass's probed role bytes32 did not match IMPT_BACKEND_ROLE's own hash; the access manager's default admin (nonce 24, live) can grant and revoke the role, as this card already documents. Holds.
