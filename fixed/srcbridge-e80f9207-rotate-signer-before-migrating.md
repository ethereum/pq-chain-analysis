---
id: srcbridge-e80f9207-rotate-signer-before-migrating
format: 2
title: Vest bridge operator keys must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an operator account takes real code; the admin multisig can grant the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  name: SrcBridge
  project: vest
  label: 'Vest: Deposit'
  code: verified
  code_url: https://etherscan.io/address/0xecd91c77b98d507e3c20bac86d2541ecbdc881e3#code
  proxy_of: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  copies: 2
  family: 2664bab46f355246759f1d21614f099c
  upgradeable: 'yes'
  admin: '0x76962391e8435f70e20753c09d0ceef31e58229e'
value:
  usd: 92829
  whose: users
  basis: held
activity:
  txs_90d: 232
impact: liveness
action: Grant the bridge operator role to a new key and revoke the old one before an operator's account moves to
  real code.
evidence_level: source
checks:
- id: validator
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  lines:
  - 285
  - 290
  has: address validator = ECDSAUpgradeable.recover(
  says: a caller without the operator role must bring a validator signature, recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  line: 291
  has: if (!hasRole(BRIDGE_OPERATOR_ROLE, validator)) revert InvalidValidatorSignature();
  says: the recovered address must hold the stored operator role
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  line: 333
  has: IERC20(token).safeTransfer(address(recipient), amount);
  says: the withdrawal pays the tokens to the recipient
  for:
  - what
- id: deposit
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  line: 113
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: users deposit their tokens into the bridge
  for:
  - whose
- id: balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe80f92077131b9890599e418ae323de71ce1c35a'
  is: 92851126475
  says: the bridge holds about 92,851 USDC of deposits
  for:
  - whose
- id: grant
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role to a new key
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke a role from an old key
  for:
  - action
- id: roleadmin
  call: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x7045adfe67d5f94dbfddcdb901e44bef55baacabb398c7cddda1bfd7620b1568'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the bridge operator role is administered by the default admin role
  for:
  - action
  - justification
  - what
- id: safeadmin
  call: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8d73fa192b9507fd6c96d1a35f58ef0cbb0b94a1'
  is: true
  says: the multisig 0x8d73fa19 holds the default admin role
  for:
  - action
  - justification
  - what
- id: safethreshold
  call: '0x8d73fa192b9507fd6c96d1a35f58ef0cbb0b94a1'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin is a Safe multisig with a threshold of 2
  for:
  - notes
- id: opholder
  call: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7045adfe67d5f94dbfddcdb901e44bef55baacabb398c7cddda1bfd7620b1568'
  - '0x0eee2e82d76cb655f57bb1a4b62610020d69ff85'
  is: true
  says: 0x0eee2e82 holds the bridge operator role
  for:
  - evidence-2
- id: opcode
  code: '0x0eee2e82d76cb655f57bb1a4b62610020d69ff85'
  is: empty
  says: the operator account has no code at the block
  for:
  - evidence-2
- id: tx1
  tx: '0xe15e25b57f69ae9e9ffe8cad106b4e802da6c21d1005c3a9667c3a29b5530579'
  to: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  ok: true
  says: a withdrawal the operator sent to the bridge succeeded
  for:
  - evidence-2
- id: paused
  call: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: pauseby
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  lines:
  - 204
  - 211
  has: function unpause() external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the operator role can pause and the admin role unpause
  for:
  - notes
- id: team
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  line: 22
  has: string public constant NAME = "VestRouterV2";
  says: the verified source names the contract VestRouterV2
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e80f9207, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SrcBridge: withdrawals by a caller without the operator role need an operator signature, ECDSA
    only; the 2-of-4 admin Safe can grant the role to a new key. PQ-17 notice, INFORMATIONAL from LOW; users'' signatures
    fall back to ERC-1271. The tight-gas replay (tx 0xe15e25b5) is the separate sender-gas-limits row of this address.
    Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawals by non-operators need an operator ECDSA signature; the 2-of-4 admin Safe can grantRole a new key"
  claims: "307059a9b5f10cab7e73f13f1bd6ef19e7df9d3df9f1612bc5161be90927c716"
related: []
---

## What happens

Vest's bridge pays out withdrawals that an operator submits, or that anyone submits with an operator's ECDSA signature. An operator whose account takes real code no longer counts as a signer; an EIP-7702 delegation keeps working. The admin multisig can grant the role to a new key.

## Evidence

- [withdraw](https://etherscan.io/address/0xecd91c77b98d507e3c20bac86d2541ecbdc881e3#code) recovers the validator signature with ECDSA and requires the bridge operator role when the caller lacks it.
- [A withdrawal](https://etherscan.io/tx/0xe15e25b57f69ae9e9ffe8cad106b4e802da6c21d1005c3a9667c3a29b5530579) sent by the operator account itself, which holds the role at the block.

## Reviewer notes

### Mechanism

_withdraw (SrcBridge.sol, lines 276-336): when msg.sender lacks BRIDGE_OPERATOR_ROLE, it recovers validatorSignature over the request with ECDSAUpgradeable.recover and reverts unless the recovered address holds BRIDGE_OPERATOR_ROLE (lines 285-291). There is no ERC-1271 path for this key. Then the user's request signature and the proof that the account approved the signer go through SignatureChecker (lines 321-327, 243-261), which falls back to ERC-1271. The tokens go to the recipient (line 333). BRIDGE_OPERATOR_ROLE is administered by DEFAULT_ADMIN_ROLE (getRoleAdmin is 0x00), held at the block by the Safe 0x8d73fa19 (2 of 4), which can grantRole and revokeRole. The operator 0x0eee2e82 (an EOA) holds the role and sends withdrawals itself with an empty validator signature. If an operator key moves to real code, withdrawals that others submit with its signature revert; operator-submitted withdrawals need no validator signature. The contract is not paused at the block; the operator role can pause (line 204) and the admin role unpause (line 211).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: user and approved-signer signatures: SignatureChecker tries ECDSA, then ERC-1271 (SignatureCheckerUpgradeable lines 24-29), so a user whose account takes real code with ERC-1271 still withdraws; not a notice for users.
- Ruled out: an operator-only direct path (msg.sender holds the role) does not replace the validator-signed path other callers take, so this is not a signed shortcut.
- Ruled out: the replay of 0xe15e25b5 under EIP-8151 alone reverts (today 113,334 gas used of a 120,313 limit; EIP-8151 run reverts at 118,884). The stored-key comparison is not involved (the sender holds the role and sends no validator signature); it looks like the operator's tight gas limit, a separate sender-gas-limits issue for this contract that the reader should file and check with a more-gas replay.
- Ruled out: the initial admin 0x1a32e4b0 and operator 0xb0bca192 granted at deployment (block 20,377,147) no longer hold either role at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
