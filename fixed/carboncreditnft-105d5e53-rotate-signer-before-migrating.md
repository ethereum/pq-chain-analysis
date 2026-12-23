---
id: carboncreditnft-105d5e53-rotate-signer-before-migrating
format: 2
title: Carbon credit NFT backend keys must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Backend signatures stop counting once a signer takes real code; the role admin can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x105d5e535879c6225bdd5afdbe26b3e94579abd1'
  name: CarbonCreditNFT
  code: verified
  code_url: https://etherscan.io/address/0xf058b6b9e6dfc8d80e88e572b62f745d0fec6e20#code
  proxy_of: '0xf058b6b9e6dfc8d80e88e572b62f745d0fec6e20'
  copies: 3
  family: b7a7059091aa3e78805cfbfa1dde7666
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the backend role to a new key and revoke the old one before moving a backend signer's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xf058b6b9e6dfc8d80e88e572b62f745d0fec6e20'
  file: contracts/implementations/libraries/SigRecovery.sol
  line: 45
  has: recoveredAddress = ecrecover(hashOfMessage, v, r, s);
  says: the signer is recovered with ecrecover, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: role-gate
  source: '0xf058b6b9e6dfc8d80e88e572b62f745d0fec6e20'
  file: contracts/implementations/CarbonCreditNFT.sol
  line: 103
  has: if (!AccessManager.hasRole(LibIMPT.IMPT_BACKEND_ROLE, recoveredAddress)) {
  says: the recovered address must hold the backend role in the access manager
  for:
  - evidence-1
  - justification
  - what
- id: transfer-gate
  source: '0xf058b6b9e6dfc8d80e88e572b62f745d0fec6e20'
  file: contracts/implementations/CarbonCreditNFT.sol
  line: 244
  has: _verifyTransferRequest(transferAuthParams, backendSignature);
  says: transferFromBackendAuth verifies the backend signature before moving tokens
  for:
  - evidence-2
  - what
- id: retire-gate
  source: '0xf058b6b9e6dfc8d80e88e572b62f745d0fec6e20'
  file: contracts/implementations/CarbonCreditNFT.sol
  line: 150
  has: _verifyRetirementSignature(_retirementParams);
  says: retire verifies the backend signature before burning
  for:
  - evidence-2
  - what
- id: marketplace-unset
  call: '0x105d5e535879c6225bdd5afdbe26b3e94579abd1'
  fn: MarketplaceContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no marketplace is set, so the only direct transfer path (marketplace only) is closed
  for:
  - what
- id: paused
  call: '0x105d5e535879c6225bdd5afdbe26b3e94579abd1'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: backend-0
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - 0
  is: '0x5e9e847218EFDf916f7155E3b6dEa9A97FFddE1F'
  says: first backend-role member (role hash is keccak of IMPT_BACKEND_ROLE)
  for:
  - what
- id: backend-1
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - 1
  is: '0x0f904C1C2cE72A62564174f6e7AD7eff507192D8'
  says: second backend-role member
  for:
  - what
- id: backend-0-eoa
  code: '0x5e9e847218efdf916f7155e3b6dea9a97ffdde1f'
  is: empty
  says: the first backend signer has no code today
  for:
  - what
- id: backend-1-eoa
  code: '0x0f904c1c2ce72a62564174f6e7ad7eff507192d8'
  is: empty
  says: the second backend signer has no code today
  for:
  - what
- id: zero-no-role
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address, what a failed recovery gives, does not hold the backend role
  for:
  - justification
  - what
- id: role-admin
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the backend role is administered by the default admin role
  for:
  - action
  - justification
- id: admin-member
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x4FA92619b2fA7CF2c8E6eB5CFf6fEC868b1F20ea'
  says: the default admin role has this one member
  for:
  - action
  - justification
- id: admin-eoa
  nonce: '0x4fa92619b2fa7cf2c8e6eb5cff6fec868b1f20ea'
  min: 24
  says: the admin account has sent transactions (nonce at least 24), so it is live
  for:
  - action
  - justification
- id: grant-sel
  selector: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: grantRole(bytes32,address)
  says: the access manager has a grantRole function
  for:
  - action
  - justification
- id: revoke-sel
  selector: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: revokeRole(bytes32,address)
  says: the access manager has a revokeRole function
  for:
  - action
- id: grant-call
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: grantRole(bytes32,address)()
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - '0x1111111111111111111111111111111111111111'
  from: '0x4FA92619b2fA7CF2c8E6eB5CFf6fEC868b1F20ea'
  is: []
  says: a call from the admin account to grant the backend role does not revert
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-105d5e53, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose/use: dossier use shows 0 calls in 90 days and $0 held; AGENTS.md drops such an address,
    or the card must state the dormancy (a live admin could restart it); the card states neither'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Carbon credit NFT backend keys must rotate before their accounts take real code. This NFT contract
    moves or retires carbon credits only on a backend signature, checked with ECDSA against the backend role. A
    backend signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The contract
    is not paused. Grant the backend role to a new key and revoke the old one before moving a backend signer''s
    account to real INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter disagree, objections kept
    as the reader''s notes, none a failing part: whose/use: dossier use shows 0 calls in 90 days and $0 held; AGENTS.md
    drops such an address, or the card must state the dormancy (a live admin could restart it); the card states
    neither.'
related: []
---

## What happens

This NFT contract moves or retires carbon credits only on a backend signature, checked with ECDSA against the backend role. A backend signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The contract is not paused.

## Evidence

- [Signature check](https://etherscan.io/address/0xf058b6b9e6dfc8d80e88e572b62f745d0fec6e20#code): the recovered address must hold the backend role.
- [Retire](https://etherscan.io/address/0xf058b6b9e6dfc8d80e88e572b62f745d0fec6e20#code) and backend transfers both call that check first.

## Reviewer notes

### Mechanism

SigRecovery.recoverAddressFromMessage (SigRecovery.sol:45) calls ecrecover on the prefixed hash of the message. _verifyTransferRequest (CarbonCreditNFT.sol:89-110) and _verifyRetirementSignature (120-145) revert InvalidSignature unless AccessManager.hasRole(IMPT_BACKEND_ROLE, recovered) is true; there is no ERC-1271 or code-size branch. transferFromBackendAuth, batchTransferFromBackendAuth and retire call them first. safeTransferFrom is limited to MarketplaceContract, which is the zero address at the block, so users have no direct transfer. The role sits in a separate access manager: two EOA members at the block, role admin is the default admin role, held by one EOA. If a member moved to real code, EIP-8151 makes ecrecover return nothing, hasRole(role, 0) is false, and the signature is refused until the admin grants the role to another key.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 or code-size path for signers with code: none in the verifier (CarbonCreditNFT.sol 89-145).
- Ruled out: A direct path: safeTransferFrom needs msg.sender to be the marketplace, which is unset; bulkRetire needs the sales manager; retire needs the signature.
- Ruled out: Setter unusable: the role admin of the backend role is the default admin, held by an EOA (no code, nonce 24); that account is live. The access manager's source is not in the dossier, so grantRole's body is read only from its selector and a successful read-only call from the admin.
- Ruled out: Dossier: the row says 2 calls in 90 days, the use table says 0. Not relied on; the card does not claim use.
- Ruled out: A rated issue on the same contract: nothing here has a gas amount or a signature held by another party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
