---
id: carboncreditnft-84a98313-rotate-signer-before-migrating
format: 2
title: Carbon credit transfers stop when the backend signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The backend key stops counting once its account has real code; the access manager's admin can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84a983138ca21150f052d361ca325aec462eca3b'
  name: CarbonCreditNFT
  code: verified
  code_url: https://etherscan.io/address/0x55da2a5372291ad03d7906f383ecb11e3dc674dc#code
  proxy_of: '0x55da2a5372291ad03d7906f383ecb11e3dc674dc'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the backend role to a new key and revoke the old one before moving a backend signer's account to real
  code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x84a983138ca21150f052d361ca325aec462eca3b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000055da2a5372291ad03d7906f383ecb11e3dc674dc'
  says: the EIP-1967 slot holds the code that runs here, 0x55da2a53
  for:
  - notes
- id: proxy-code
  code: '0x84a983138ca21150f052d361ca325aec462eca3b'
  is: contract
  bytes: 680
  says: this address holds the 680-byte proxy code, not the token's code
  for:
  - notes
- id: access-manager
  call: '0x84a983138ca21150f052d361ca325aec462eca3b'
  fn: AccessManager()(address)
  is: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  says: the token reads its roles from this access manager
  for:
  - what
- id: paused
  call: '0x84a983138ca21150f052d361ca325aec462eca3b'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: name
  call: '0x84a983138ca21150f052d361ca325aec462eca3b'
  fn: name()(string)
  is: IMPT Carbon Credit
  says: the proxy answers with the token's name, so its storage is initialized
  for:
  - notes
- id: marketplace
  call: '0x84a983138ca21150f052d361ca325aec462eca3b'
  fn: MarketplaceContract()(address)
  is: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  says: a marketplace contract is set at the block
  for:
  - notes
- id: recover
  source: '0x55da2a5372291ad03d7906f383ecb11e3dc674dc'
  file: contracts/implementations/libraries/SigRecovery.sol
  line: 45
  has: recoveredAddress = ecrecover(hashOfMessage, v, r, s);
  says: the signer is recovered with ecrecover and no other scheme
  for:
  - evidence-1
  - justification
  - what
- id: role-constant
  source: '0x55da2a5372291ad03d7906f383ecb11e3dc674dc'
  file: contracts/implementations/libraries/LibIMPT.sol
  line: 14
  has: bytes32 public constant IMPT_BACKEND_ROLE = keccak256("IMPT_BACKEND_ROLE");
  says: the backend role is the keccak of IMPT_BACKEND_ROLE
  for:
  - notes
- id: role-gate
  source: '0x55da2a5372291ad03d7906f383ecb11e3dc674dc'
  file: contracts/implementations/CarbonCreditNFT.sol
  has: if (!AccessManager.hasRole(LibIMPT.IMPT_BACKEND_ROLE, recoveredAddress)) { revert LibIMPT.InvalidSignature();
    }
  says: a transfer authorisation counts only if the recovered address holds the backend role
  lines:
  - 103
  - 105
  for:
  - evidence-1
  - justification
  - what
- id: retire-role-gate
  source: '0x55da2a5372291ad03d7906f383ecb11e3dc674dc'
  file: contracts/implementations/CarbonCreditNFT.sol
  has: if (!AccessManager.hasRole(LibIMPT.IMPT_BACKEND_ROLE, recoveredAddress)) { revert LibIMPT.InvalidSignature();
    }
  says: a retirement counts only if the recovered address holds the backend role
  lines:
  - 138
  - 140
  for:
  - what
- id: transfer-gate
  source: '0x55da2a5372291ad03d7906f383ecb11e3dc674dc'
  file: contracts/implementations/CarbonCreditNFT.sol
  line: 244
  has: _verifyTransferRequest(transferAuthParams, backendSignature);
  says: transferFromBackendAuth verifies the backend signature before moving credits
  for:
  - evidence-2
  - what
- id: retire-gate
  source: '0x55da2a5372291ad03d7906f383ecb11e3dc674dc'
  file: contracts/implementations/CarbonCreditNFT.sol
  line: 150
  has: _verifyRetirementSignature(_retirementParams);
  says: retire verifies the backend signature before burning credits
  for:
  - evidence-2
  - what
- id: only-marketplace
  source: '0x55da2a5372291ad03d7906f383ecb11e3dc674dc'
  file: contracts/implementations/CarbonCreditNFT.sol
  lines:
  - 212
  - 216
  has: whenNotPaused onlyMarketplace
  says: safeTransferFrom is limited to the marketplace contract
  for:
  - notes
- id: no-1271
  bytecode: '0x55da2a5372291ad03d7906f383ecb11e3dc674dc'
  has: 1626ba7e
  absent: true
  says: the token's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x55da2a5372291ad03d7906f383ecb11e3dc674dc'
  has: 20c13b0b
  absent: true
  says: the token's code holds no legacy isValidSignature selector
  for:
  - notes
- id: backend-count
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  is: 1
  says: one address holds the backend role at the block
  for:
  - evidence-3
  - what
- id: backend-0
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - 0
  is: '0x0f904c1c2ce72a62564174f6e7ad7eff507192d8'
  says: the backend role's only member is 0x0f904c1c2ce72a62564174f6e7ad7eff507192d8
  for:
  - evidence-3
  - what
- id: signer-eoa
  code: '0x0f904c1c2ce72a62564174f6e7ad7eff507192d8'
  is: empty
  says: the backend signer's account holds no code at the block
  for:
  - justification
  - what
- id: zero-no-role
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address, what a failed recovery gives, holds no backend role
  for:
  - justification
  - what
- id: role-admin
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the backend role is administered by the default admin role
  for:
  - action
- id: admin-count
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one address holds the default admin role
  for:
  - action
  - evidence-3
- id: admin-member
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xeb7273e57db530c6f22bb4d1b8a725dc0596258e'
  says: the default admin role's only member is 0xeb7273e57db530c6f22bb4d1b8a725dc0596258e
  for:
  - action
  - evidence-3
- id: admin-eoa
  code: '0xeb7273e57db530c6f22bb4d1b8a725dc0596258e'
  is: empty
  says: the admin account holds no code at the block
  for:
  - action
- id: admin-live
  nonce: '0xeb7273e57db530c6f22bb4d1b8a725dc0596258e'
  min: 1
  says: the admin account has sent transactions, so it can still act
  for:
  - action
  - justification
- id: grant-src
  source: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole lets the role's admin grant it to any account
  for:
  - action
  - evidence-3
- id: revoke-src
  source: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: revokeRole lets the role's admin take the role back
  for:
  - action
- id: grant-ok
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: grantRole(bytes32,address)()
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - '0x1111111111111111111111111111111111111111'
  from: '0xeb7273e57db530c6f22bb4d1b8a725dc0596258e'
  is: []
  says: a read-only call from the admin grants the backend role without reverting
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke-ok
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - '0x0f904c1c2ce72a62564174f6e7ad7eff507192d8'
  from: '0xeb7273e57db530c6f22bb4d1b8a725dc0596258e'
  is: []
  says: a read-only call from the admin revokes the old backend key without reverting
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-84a98313, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The IMPT Carbon Credit proxy runs code that recovers a backend signer with ECDSA and requires it
    to hold the backend role in the access manager; the role admin is the default admin, a live EOA, which can grant
    the role to a new key. INFORMATIONAL, PQ-17: nothing fails unless that key''s account takes real code, and the
    role can move first. The proxy is in use (implementation 0x55da2a53, not paused), and the marketplace checks
    the same role, so no holder path avoids it. Refuter agreed, re-running the role path and the marketplace''s
    check.'
- who: "reader-89"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The implementation behind this proxy recovers a backend signer with ECDSA and requires it to hold the backend role in the access manager; the role admin is the default admin, a live EOA, which can grant the role to a new key. PQ-17 and INFORMATIONAL fit, and the marketplace checks the same role, so no holder path avoids it."
  claims: "e0366b498a0af124e54fe6ba5c0dc9337971fdba10ff5a1f11ab471ef2f86e25"
related: []
---

## What happens

Holders move credits with transferFromBackendAuth and retire them with retire; both check a signature from the backend key. That key holds the backend role in an access manager; once its account takes real code it recovers as nothing, and both calls revert until a new key is granted the role.

## Evidence

- [Signature check](https://etherscan.io/address/0x55da2a5372291ad03d7906f383ecb11e3dc674dc#code): the recovered address must hold the backend role, or the call reverts.
- [transferFromBackendAuth](https://etherscan.io/address/0x55da2a5372291ad03d7906f383ecb11e3dc674dc#code) and retire both check the backend signature before moving or burning credits.
- [Access manager](https://etherscan.io/address/0x113bc880af9ad5114e66615f151972c36c6b0617#code): one backend key at the block, and the default admin can grant the role to another.

## Reviewer notes

### Mechanism

This proxy keeps the token's code in its EIP-1967 slot and delegates every call to 0x55da2a53. SigRecovery.recoverAddressFromMessage (SigRecovery.sol:45) ecrecovers the prefixed keccak of the encoded request. _verifyTransferRequest (CarbonCreditNFT.sol:89-110) and _verifyRetirementSignature (120-145) revert InvalidSignature unless AccessManager.hasRole(IMPT_BACKEND_ROLE, recovered) is true, then check the expiry; neither has an ERC-1271 or code-size branch. transferFromBackendAuth (244), batchTransferFromBackendAuth (256) and retire (150) call them first. The role sits in the access manager 0x113bc880, whose AccessManager.sol inherits OpenZeppelin's AccessControlEnumerable without overriding grantRole or revokeRole (onlyRole(getRoleAdmin(role)), AccessControl.sol:144, :159). The backend role's admin is DEFAULT_ADMIN_ROLE, held by one account with no code that has sent transactions; read-only grantRole and revokeRole calls from it do not revert. Under EIP-8151 ecrecover returns nothing for an account with real code, hasRole(role, 0) is false, and both calls revert until the role is granted to a new key. paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: neither isValidSignature selector is in the token's code, and the two verifiers only recover an address and test the role (89-145).
- Ruled out: this address unused: it is the proxy in use, with the token's code in its slot, a name, an access manager, a marketplace and paused() false.
- Ruled out: the signed path closed: paused() is false and both signed functions are public; nothing here is closed for good.
- Ruled out: a direct path that skips the key: safeTransferFrom is limited to the marketplace contract, which is set at the block; what that contract checks is outside this card.
- Ruled out: the setter unusable: the role's admin is DEFAULT_ADMIN_ROLE, held by one account without code that has sent transactions; read-only grant and revoke calls from it do not revert.
- Ruled out: a later recheck instead of a notice: the signature is checked in the same call that uses it, so no other party relied on it earlier.
- Ruled out: a rated issue on activation day: no replay of this contract's transactions is in the dossier, and the code fixes no gas amount for the precompile.
- Ruled out: other addresses running this code: the dossier lists none, and the study's table is a lead, so this card speaks for this proxy alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
