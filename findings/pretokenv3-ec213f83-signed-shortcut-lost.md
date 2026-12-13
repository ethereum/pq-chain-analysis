---
id: pretokenv3-ec213f83-signed-shortcut-lost
format: 2
title: Presearch token's signed transfers stop for an authorized account with real code
status: confirmed
severity: INFORMATIONAL
justification: Signed transfers stop for an authorized account that takes real code; it can still transfer by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec213f83defb583af3a000b1c0ada660b1902a0f'
  name: PRETokenV3
  code: verified
  code_url: https://etherscan.io/address/0x0d4206fcfa419b954f0b91db7ca8189f75cad226#code
  proxy_of: '0x0d4206fcfa419b954f0b91db7ca8189f75cad226'
  copies: 1
  upgradeable: 'yes'
  admin: '0xaed776166c3fe75c2cb012c67faa7bef6580ee2b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the authorized account send transfers directly, or grant the transfer role to a new key, before its
  account takes real code.
evidence_level: source
checks:
- id: role-gate
  source: '0x0d4206fcfa419b954f0b91db7ca8189f75cad226'
  file: PRETokenV3.sol
  line: 1969
  has: require(hasRole(TRANSFER_AUTHORIZER_ROLE, from)
  says: transferWithAuthorization requires the payer to hold the transfer role
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0d4206fcfa419b954f0b91db7ca8189f75cad226'
  file: PRETokenV3.sol
  line: 2093
  has: ECDSAUpgradeable.recover(typedDataHash, v, r, s) == from
  says: the signed transfer requires ECDSA to recover the payer
  for:
  - evidence-1
  - justification
  - what
- id: signed-transfer
  source: '0x0d4206fcfa419b954f0b91db7ca8189f75cad226'
  file: PRETokenV3.sol
  line: 2100
  has: _transfer(from, to, value);
  says: a valid authorization moves the payer's tokens
  for:
  - justification
  - what
- id: direct
  source: '0x0d4206fcfa419b954f0b91db7ca8189f75cad226'
  file: PRETokenV3.sol
  line: 979
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x0d4206fcfa419b954f0b91db7ca8189f75cad226'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: paused
  call: '0xec213f83defb583af3a000b1c0ada660b1902a0f'
  fn: paused()(bool)
  is: 'false'
  says: transfers are not paused at the block
  for:
  - what
- id: auth-count
  call: '0xec213f83defb583af3a000b1c0ada660b1902a0f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0145ec83de98ec9ff3906ce497599ec4cc735cb31fdfcf0cae278829ca569d00'
  is: '4'
  says: four accounts hold the transfer role
  for:
  - evidence-2
  - what
- id: auth-0
  call: '0xec213f83defb583af3a000b1c0ada660b1902a0f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0145ec83de98ec9ff3906ce497599ec4cc735cb31fdfcf0cae278829ca569d00'
  - '0'
  is: '0x11261a7480f42D1f1a7c04343918a525E32E63Ac'
  says: first transfer role holder
  for:
  - what
- id: auth-1
  call: '0xec213f83defb583af3a000b1c0ada660b1902a0f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0145ec83de98ec9ff3906ce497599ec4cc735cb31fdfcf0cae278829ca569d00'
  - '1'
  is: '0xF07796e2D23B0742A63Ac432De0434AFf6092021'
  says: second transfer role holder
  for:
  - evidence-2
  - what
- id: auth-2
  call: '0xec213f83defb583af3a000b1c0ada660b1902a0f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0145ec83de98ec9ff3906ce497599ec4cc735cb31fdfcf0cae278829ca569d00'
  - '2'
  is: '0x06b978B64BcC3180C4d429592CEDe387f8Eb6E48'
  says: third transfer role holder
  for:
  - what
- id: auth-3
  call: '0xec213f83defb583af3a000b1c0ada660b1902a0f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0145ec83de98ec9ff3906ce497599ec4cc735cb31fdfcf0cae278829ca569d00'
  - '3'
  is: '0x6f4CfF6193A11aE83CDE68320190f1851500c6b1'
  says: fourth transfer role holder
  for:
  - what
- id: safe-0
  call: '0x11261a7480f42d1f1a7c04343918a525e32e63ac'
  fn: VERSION()(string)
  is: 1.3.0
  says: the first holder is a Safe multisig
  for:
  - what
- id: safe-2
  call: '0x06b978b64bcc3180c4d429592cede387f8eb6e48'
  fn: VERSION()(string)
  is: 1.3.0
  says: the third holder is a Safe multisig
  for:
  - what
- id: safe-3
  call: '0x6f4cff6193a11ae83cde68320190f1851500c6b1'
  fn: VERSION()(string)
  is: 1.3.0
  says: the fourth holder is a Safe multisig
  for:
  - what
- id: eoa-code
  code: '0xf07796e2d23b0742a63ac432de0434aff6092021'
  is: empty
  says: the second holder is an ordinary account without code
  for:
  - evidence-2
  - what
- id: eoa-nonce
  nonce: '0xf07796e2d23b0742a63ac432de0434aff6092021'
  min: 15631
  says: that account has sent transactions, so its key is live
  for:
  - what
- id: grant
  source: '0x0d4206fcfa419b954f0b91db7ca8189f75cad226'
  file: PRETokenV3.sol
  line: 696
  has: require(hasRole(_roles[role].adminRole, _msgSender())
  says: the role's admin can grant a role to another account
  for:
  - action
- id: role-admin
  call: '0xec213f83defb583af3a000b1c0ada660b1902a0f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0145ec83de98ec9ff3906ce497599ec4cc735cb31fdfcf0cae278829ca569d00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the transfer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
- id: admin-count
  call: '0xec213f83defb583af3a000b1c0ada660b1902a0f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one account holds DEFAULT_ADMIN_ROLE
  for:
  - action
- id: admin-member
  call: '0xec213f83defb583af3a000b1c0ada660b1902a0f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x06b978B64BcC3180C4d429592CEDe387f8Eb6E48'
  says: the admin is the Safe 0x06b978b6
  for:
  - action
- id: admin-safe-nonce
  call: '0x06b978b64bcc3180c4d429592cede387f8eb6e48'
  fn: nonce()(uint256)
  is: '21'
  says: the admin Safe has executed 21 transactions, so it is live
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
- who: r-ec213f83, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: Presearch PRE''s signed transfers are open only to transfer-role holders and
    checked by ECDSA, no ERC-1271 path; the one role holder with its own key (0xf07796e2) keeps direct transfer.
    Live at the block: not paused. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: role-gate and recover: signed transfers only for transfer-role holders by ECDSA; direct transfer stays; step 6: live, not paused"
  claims: "274ba225456480903d092681c988919cb5376fc2b26c00877340185e6b098a21"
related: []
---

## What happens

This token moves tokens on a signed authorization, only from the four accounts given the transfer role. Transfers are not paused. Three holders are multisigs; one ordinary account can sign. If it takes real code, its signed transfers stop (an EIP-7702 delegation still works); direct transfers stay.

## Evidence

- [transferWithAuthorization](https://etherscan.io/address/0x0d4206fcfa419b954f0b91db7ca8189f75cad226#code) requires the payer to hold the transfer role and ECDSA to recover the payer.
- [getRoleMember](https://etherscan.io/address/0xec213f83defb583af3a000b1c0ada660b1902a0f#readProxyContract) lists four holders of the transfer role; only 0xf07796e2 has no code.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to PRETokenV3 0x0d4206fc. transferWithAuthorization (line 1969) and receiveWithAuthorization (line 2011, also requires the payee as caller) require hasRole(TRANSFER_AUTHORIZER_ROLE, from), then _transferWithAuthorization checks validAfter/validBefore (lines 2076-2077, signer-chosen), an unused nonce (line 2078), ECDSA recovery equal to from (line 2093), and moves the tokens with _transfer (line 2100), which reverts while paused (line 1378). Guards read at block 26,438,999: paused() is false; the transfer role has 4 members: Safes 0x11261a74, 0x06b978b6, 0x6f4cff61 (Safe 1.3.0 proxies, no ECDSA key of their own, so the signed path never worked for them) and the account 0xf07796e2 (no code, nonce 15,631, holds 16,193,749.85 PRE). Setters that change the guards: grantRole/revokeRole (line 696, 711) by the role's admin, DEFAULT_ADMIN_ROLE (getRoleAdmin is 0x00), held only by Safe 0x06b978b6 (threshold 4 of 5, Safe nonce 21); pause/unpause (lines 1350, 1364) by PAUSER_ROLE, held by Safes 0x6f4cff61 and 0x06b978b6. The proxy admin 0xaed77616 is owned by Safe 0x06b978b6, which can also upgrade. cancelAuthorization (line 2056) needs no role but only marks a nonce used. Direct transfer (line 979) takes the caller and needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a role holder with code: selector 0x1626ba7e is absent from the implementation's runtime code.
- Ruled out: a path for ordinary holders: transferWithAuthorization and receiveWithAuthorization require the payer to hold the transfer role (lines 1969, 2011); the token has no permit.
- Ruled out: the path closed: paused() is false and one role holder, 0xf07796e2, is an ordinary account with nonce 15,631; the admin Safe can grant the role to more accounts.
- Ruled out: a fixed gas amount: recovery is ECDSAUpgradeable.recover over the Solidity ecrecover (line 1663), which forwards all gas.
- Ruled out: copies: the dossier lists none.
- Ruled out: project: the source names the token Presearch but no @author or copyright line names the team; left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
