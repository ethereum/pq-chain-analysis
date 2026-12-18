---
id: portshibdeposit-b47f2357-rotate-signer-before-migrating
format: 2
title: Withdrawals stop if the bridge signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Migration notice: the signer key stops counting if its account takes real code; the admin can replace
  it first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  name: PortShibDeposit
  project: shibarium-dao
  code: verified
  code_url: https://etherscan.io/address/0xb47f2357fd469c2f4293eebe25732722f8c82acb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the bridge signer with grantRole and revokeRole before its account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: team
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 10
  - 11
  has: 'Website: https://shibariumdao.io'
  says: the source header names the Shibarium DAO website and Telegram
  for:
  - project
- id: token
  call: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  fn: TOKEN()(address)
  is: '0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8'
  says: the contract's immutable token is 0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8
  for:
  - what
- id: symbol
  call: '0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8'
  fn: symbol()(string)
  is: SHIBDAO
  says: the token's symbol is SHIBDAO
  for:
  - evidence-3
  - what
- id: bridge-role
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  line: 26
  has: bytes32 public constant BRIDGE_ROLE = keccak256("BRIDGE_ROLE");
  says: BRIDGE_ROLE is the keccak256 of the name BRIDGE_ROLE
  for:
  - evidence-1
  - what
- id: deposit
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 43
  - 53
  has: bool success = TOKEN.transferFrom(msg.sender, address(this), amount);
  says: depositTokens pulls the token from the caller into the contract
  for:
  - what
  - whose
- id: recover
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  line: 68
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: withdrawTokens recovers the permit signer with ECDSA from the EIP-712 digest
  for:
  - action
  - evidence-1
  - justification
  - what
- id: role
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 74
  - 77
  has: hasRole(BRIDGE_ROLE, signer)
  says: withdrawTokens requires the recovered signer to hold BRIDGE_ROLE
  for:
  - evidence-1
  - what
- id: typehash
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 27
  - 28
  has: keccak256("WithdrawPermit(uint256 nonce,address to,uint256 amount,uint256 deadline)")
  says: the signed struct is WithdrawPermit(nonce,to,amount,deadline)
  for:
  - evidence-2
- id: domain
  call: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x96edcbf771e29854e0d9d6fabb7079a9f3748b33ca58da49d499a5c2c86d386c'
  says: the contract's EIP-712 domain separator at the block
  for:
  - evidence-2
- id: ecrecover
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover precompile
  for:
  - action
  - justification
  - what
- id: zero
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 154
  has: if (signer == address(0)) {
  says: a recovery that returns address(0) is treated as an invalid signature
  for:
  - what
- id: revert
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts with invalid signature
  for:
  - what
- id: grant
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole adds a role member and only the role's admin can call it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revokeRole removes a role member and only the role's admin can call it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: role-admin
  call: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: BRIDGE_ROLE's admin is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-held
  call: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd4960267891f83f53979ce5a439849efa81b7549'
  is: true
  says: the account 0xd4960267891f83f53979ce5a439849efa81b7549 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-role
  call: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f'
  - '0x63e7ab94ea068edd7c359fd3b4273425cf60214f'
  is: true
  says: the account 0x63e7ab94ea068edd7c359fd3b4273425cf60214f holds BRIDGE_ROLE at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-admin
  call: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x63e7ab94ea068edd7c359fd3b4273425cf60214f'
  is: false
  says: the BRIDGE_ROLE signer does not hold DEFAULT_ADMIN_ROLE at the block
  for:
  - notes
- id: signer-code
  code: '0x63e7ab94ea068edd7c359fd3b4273425cf60214f'
  is: empty
  says: the BRIDGE_ROLE signer account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: withdraw-tx
  tx: '0xdf936f32483ae5876f1e8454fc136114d44e40076b832e93f95ce9ee1a5e2b50'
  to: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  ok: true
  says: a withdrawal transaction to this contract succeeded
  for:
  - evidence-2
- id: precompile
  call: '0x0000000000000000000000000000000000000001'
  data: '0xc6cd980ae17f4412e4e3577bea13603621ea04e6be2ef7601dd1e7e9031b77b9000000000000000000000000000000000000000000000000000000000000001b3debaead12ed6c3d91332103e2151fc90228f77e69926279f8debc3a00b8d07a5f71fed1736a81d646cd8e74535c133b609dd962243398bb9779d4830fa625d7'
  is: '0x00000000000000000000000063e7ab94ea068edd7c359fd3b4273425cf60214f'
  says: ecrecover of the withdrawal permit digest returns the BRIDGE_ROLE signer 0x63e7ab94ea068edd7c359fd3b4273425cf60214f
  for:
  - evidence-2
- id: held
  call: '0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  is: 134974829437658924697359391
  says: the contract holds 134,974,829.437658924697359391 SHIBDAO at the block
  for:
  - evidence-3
  - whose
- id: payout
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 85
  - 86
  has: bool success = TOKEN.transfer(to, amount);
  says: withdrawTokens pays the token out to the address named in the permit
  for:
  - whose
- id: setup
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  line: 39
  has: _setupRole(DEFAULT_ADMIN_ROLE, msg.sender);
  says: the constructor gives DEFAULT_ADMIN_ROLE to the deployer
  for:
  - notes
- id: clear-balance
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 91
  - 99
  has: hasRole(DEFAULT_ADMIN_ROLE, msg.sender)
  says: clearBalance requires DEFAULT_ADMIN_ROLE and transfers the token to the caller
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
- who: r-b47f2357, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Nothing breaks unless the signer''s account takes real code'' is false - the
    cited withdrawal tx 0xdf936f32483ae5876f1e8454fc136114d44e40076b832e93f95ce9ee1a5e2b50 has gas 0x141f4 = 82,420
    and receipt gasUsed 0x141f4 = 82,420 (status 1), zero headroom, so under EIP-8151 its ecrecover (200 gas more
    warm, 3,100 more cold; the signer is cold) runs out of gas with nobody migrating.; breaks-by-itself: a rated
    PQ-18 sender-gas-limits finding (breaks-at-activation, LOW) is missing for thi (the card was edited after this
    answer)'
- who: reader-130, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): PortShibDeposit holds users'' SHIBDAO; withdrawTokens
    recovers an EIP-712 permit signer with ECDSA.recover and requires BRIDGE_ROLE, with no ERC-1271 path. At block
    26,438,999 the signer 0x63e7ab94... has empty code (nonce 0) and holds BRIDGE_ROLE; DEFAULT_ADMIN_ROLE holder
    0xd496... is a live EOA (nonce 362) and can grant and revoke the role, so the live path is open and the admin
    can replace the signer. A signer account taking real code stops recovering until replaced; an EIP-7702 delegation
    keeps working. Refuter disagreed on two points and both are resolved: (1) the justification''s false claim that
    nothing breaks without migration was reworded to a migration notice; (2) the real withdrawal tx 0xdf936f...
    used its full 82,420 gas limit, so a companion PQ-18 sender-gas-limits row was added for this address (sender
    re-estimates the withdrawal gas limit), and this PQ-17 card stands beside it. Refuter-before-edit kept; no other
    correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show withdrawTokens recovers ECDSA permit signer with BRIDGE_ROLE; signer code-less, admin live can grant/revoke, 134.97M SHIBDAO held."
  claims: "27282b2ea25120d42223ff6b28287015aa667f93cc3ef668ddac1135a4eb2b71"
related: []
---

## What happens

Users deposit SHIBDAO here; withdrawals need a permit from a bridge-role holder, recovered with ECDSA and checked against that role. If the signer's account takes real code, its signatures stop recovering and withdrawals revert until the admin adds a signer; an EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0xb47f2357fd469c2f4293eebe25732722f8c82acb#code) recovers each withdrawal permit with ECDSA and requires the signer to hold the bridge role.
- [Withdrawal 0xdf936f…](https://etherscan.io/tx/0xdf936f32483ae5876f1e8454fc136114d44e40076b832e93f95ce9ee1a5e2b50) used a permit from 0x63e7ab94…, which holds the bridge role and has empty code at the block.
- The contract holds 134,974,829.437658924697359391 [SHIBDAO](https://etherscan.io/address/0xB197a6Fdd8AB825332eDEbA1AB5C4D1Bf97fb9A8#code); 0xd496… holds DEFAULT_ADMIN_ROLE and can grant or revoke the bridge role.

## Reviewer notes

### Mechanism

PortShibDeposit inherits AccessControl and EIP712. depositTokens (PortShibDeposit.sol 43-53) pulls TOKEN from msg.sender into the contract. withdrawTokens (55-89) hashes the EIP-712 WithdrawPermit(nonce,to,amount,deadline) (27-28, 64-67), recovers the signer with ECDSA.recover(digest,v,r,s) (68), requires the nonce unused (70-73), hasRole(BRIDGE_ROLE, signer) (74-77) and block.timestamp <= deadline (78-81), marks the nonce used and transfers TOKEN to the recipient (83-86). ECDSA.tryRecover calls ecrecover (ECDSA.sol 152) and returns InvalidSignature when it gives address(0) (153-154), which ECDSA.recover reverts on (27). Under EIP-8151 ecrecover returns empty for an account with real code, so a BRIDGE_ROLE holder that takes real code can no longer authorise withdrawals until the role is replaced. BRIDGE_ROLE's admin is DEFAULT_ADMIN_ROLE (role-admin), held at the block by 0xd4960267891f83f53979ce5a439849efa81b7549 (admin-held); grantRole and revokeRole (AccessControl.sol 144-161) let that admin add a new signer and remove the old one. At the block 0x63e7ab94ea068edd7c359fd3b4273425cf60214f holds BRIDGE_ROLE (signer-role) with empty code (signer-code); the contract holds 134,974,829.437658924697359391 SHIBDAO (held). clearBalance (91-99) is an admin-only token sweep and does not release funds to depositors.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: withdrawTokens takes (v, r, s) and calls ECDSA.recover directly; no isValidSignature call exists in the source.
- Ruled out: Later re-check: the signature is recovered and used in the same withdrawTokens call, not checked later on chain, so this is a notice, not PQ-15.
- Ruled out: Direct path: users have no direct withdrawal; clearBalance is DEFAULT_ADMIN_ROLE only and sends tokens to the admin, and the BRIDGE_ROLE signer 0x63e7ab94ea068edd7c359fd3b4273425cf60214f does not hold DEFAULT_ADMIN_ROLE (signer-admin).
- Ruled out: Fixed gas: withdrawTokens forwards all gas to ECDSA.recover; no constant gas amount below 6,100.
- Ruled out: Path state at the block: BRIDGE_ROLE is held by 0x63e7ab94ea068edd7c359fd3b4273425cf60214f (EOA, empty code, nonce 0) and DEFAULT_ADMIN_ROLE by 0xd4960267891f83f53979ce5a439849efa81b7549 (EOA, nonce 362), so the signed path is live and the admin can rotate it. Other role members can only be listed from event logs, which this review cannot read; no claim is made that these are the only holders.
- Ruled out: Value: the contract holds 134,974,829.437658924697359391 SHIBDAO (unpriced, so the header value is $0) and 0 ETH; the tokens are deposits users withdraw through the signed path.
- Ruled out: Other copies: the study row lists one address for this code; none checked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
