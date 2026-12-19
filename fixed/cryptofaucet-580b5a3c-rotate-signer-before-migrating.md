---
id: cryptofaucet-580b5a3c-rotate-signer-before-migrating
format: 2
title: Faucet operators must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Payouts stop when an operator's account takes real code; the admin can grant the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x580b5a3c5be43dec600d44012fd8c06191af2498'
  name: CryptoFaucet
  code: verified
  code_url: https://etherscan.io/address/0x580b5a3c5be43dec600d44012fd8c06191af2498#code
  copies: 3
  family: 9109344d98c0900eef9ce933647af50a
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant the operator role to a new key with grantRole before moving an operator's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x580b5a3c5be43dec600d44012fd8c06191af2498'
  file: contracts/CryptoFaucet.sol
  line: 90
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: giveMeMoney recovers the signer of the request with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x580b5a3c5be43dec600d44012fd8c06191af2498'
  file: contracts/CryptoFaucet.sol
  line: 91
  has: _checkRole(OPERATOR_ROLE, recoveredSigner);
  says: the recovered address must hold the operator role
  for:
  - evidence-1
  - justification
  - what
- id: send
  source: '0x580b5a3c5be43dec600d44012fd8c06191af2498'
  file: contracts/CryptoFaucet.sol
  line: 93
  has: Address.sendValue(recipient, amount);
  says: a valid request sends the ETH to the recipient
  for:
  - evidence-1
  - what
- id: bal-check
  source: '0x580b5a3c5be43dec600d44012fd8c06191af2498'
  file: contracts/CryptoFaucet.sol
  line: 84
  has: if (address(this).balance < amount) revert InsufficientBalance();
  says: a request above the balance reverts
  for:
  - what
- id: withdraw
  source: '0x580b5a3c5be43dec600d44012fd8c06191af2498'
  file: contracts/CryptoFaucet.sol
  line: 130
  has: function withdrawAllETH(address payable to) external onlyRole(ADMIN_ROLE) {
  says: 'the admin can take all the ETH out: the money is the operator''s'
  for:
  - whose
- id: grant
  source: '0x580b5a3c5be43dec600d44012fd8c06191af2498'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants a role to a new address
  for:
  - action
  - justification
- id: role-admin
  call: '0x580b5a3c5be43dec600d44012fd8c06191af2498'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role is administered by the default admin role
  for:
  - action
  - justification
- id: admin
  call: '0x580b5a3c5be43dec600d44012fd8c06191af2498'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x472afd5a5303ac2799475687e943bba72846bd6b'
  is: 'true'
  says: an account holds the admin role at the block
  for:
  - action
  - justification
- id: admin-live
  nonce: '0x472afd5a5303ac2799475687e943bba72846bd6b'
  is: 21
  says: the admin is an account that has sent transactions
  for:
  - action
- id: operator
  call: '0x580b5a3c5be43dec600d44012fd8c06191af2498'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xd5d0a8df076cd5fc7317c39f2cdf133472b36e90'
  is: 'true'
  says: an operator key is set at the block
  for:
  - justification
- id: operator-eoa
  code: '0xd5d0a8df076cd5fc7317c39f2cdf133472b36e90'
  is: empty
  says: the operator account has no code at the block
  for:
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x580b5a3c5be43dec600d44012fd8c06191af2498'
  is: '0'
  says: the faucet holds no ETH at the block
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
- who: r-580b5a3c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: CryptoFaucet pays out only on an operator''s ECDSA signature, and
    the live admin can grant a new operator with grantRole. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: giveMeMoney recovers the signer with ECDSA and requires OPERATOR_ROLE (CryptoFaucet.sol:90-91); the live admin can grantRole a new operator, as getRoleAdmin and hasRole show"
  claims: "c928c484fa324f4e10c5ffe24cc9272d0b06f82de3fd0e78dc718476eb0bc624"
related: []
---

## What happens

This faucet pays out ETH to a recipient when an address holding the operator role signs the request with ECDSA. If an operator's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The faucet holds no ETH at this block, so payouts wait for a top-up.

## Evidence

- [giveMeMoney](https://etherscan.io/address/0x580b5a3c5be43dec600d44012fd8c06191af2498#code) recovers the signer with ECDSA and requires it to hold the operator role before sending ETH.

## Reviewer notes

### Mechanism

giveMeMoney (CryptoFaucet.sol, lines 78-95) checks the amount against maxFundingValue and the balance, builds an EIP-712 digest of recipient, amount and the recipient's nonce, recovers the signer with ECDSA.recover (line 90) and requires it to hold OPERATOR_ROLE (line 91), then sends the ETH. OPERATOR_ROLE's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin at the block), so the admin can grant or revoke operators with grantRole and revokeRole (AccessControl.sol, lines 122-139). At the block, 0x472afd5a5303ac2799475687e943bba72846bd6b holds the admin role (an EOA with nonce 21) and 0xd5d0a8df076cd5fc7317c39f2cdf133472b36e90 holds the operator role (an EOA with nonce 0, which only signs). The admin can also withdraw all ETH (lines 130-135). The faucet holds 0 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for operators with code: SignatureChecker is imported but giveMeMoney calls ECDSA.recover directly (line 90) and has no code-size branch.
- Ruled out: a direct-call payout path: no function lets an operator pay out by calling directly; setMaxFundingValue (operator) and withdrawAllETH (admin) are direct calls that do not depend on a signature.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover, which forwards all gas.
- Ruled out: other operators: holders beyond the two grants at deployment (block 23,118,092) cannot be listed without a wide log scan; the card speaks of operators in general.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
