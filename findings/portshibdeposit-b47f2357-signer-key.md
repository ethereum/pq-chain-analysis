---
id: portshibdeposit-b47f2357-signer-key
format: 2
title: "SHIBDAO bridge pays withdrawals on one role key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key takes all the SHIBDAO; the admin can revoke the role and move the tokens."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  name: "PortShibDeposit"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb47f2357fd469c2f4293eebe25732722f8c82acb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum permit and move the tokens to it."
evidence_level: source
checks:
- id: "token"
  call: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  fn: "TOKEN()(address)"
  is: "0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8"
  says: "the contract's immutable token is 0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8"
  for: [what, notes]
- id: "symbol"
  call: "0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8"
  fn: "symbol()(string)"
  is: "SHIBDAO"
  says: "the token's symbol is SHIBDAO"
  for: [evidence-2, what, notes]
- id: "bridge-role"
  source: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  file: "contracts/bridge/PortShibDeposit.sol"
  line: 26
  has: "bytes32 public constant BRIDGE_ROLE = keccak256(\"BRIDGE_ROLE\");"
  says: "BRIDGE_ROLE is the keccak256 of the name BRIDGE_ROLE"
  for: [evidence-1, what, notes]
- id: "deposit"
  source: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  file: "contracts/bridge/PortShibDeposit.sol"
  lines: [43, 53]
  has: "bool success = TOKEN.transferFrom(msg.sender, address(this), amount);"
  says: "depositTokens pulls the token from the caller into the contract"
  for: [what, whose, notes]
- id: "recover"
  source: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  file: "contracts/bridge/PortShibDeposit.sol"
  line: 68
  has: "address signer = ECDSA.recover(digest, v, r, s);"
  says: "withdrawTokens recovers the permit signer with ECDSA from the EIP-712 digest"
  for: [evidence-1, what, justification, action, notes]
- id: "role"
  source: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  file: "contracts/bridge/PortShibDeposit.sol"
  lines: [74, 77]
  has: "hasRole(BRIDGE_ROLE, signer)"
  says: "withdrawTokens requires the recovered signer to hold BRIDGE_ROLE"
  for: [evidence-1, what, justification, action, notes]
- id: "ecrecover"
  source: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 152
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "ECDSA.tryRecover calls the ecrecover precompile"
  for: [what, notes]
- id: "zero"
  source: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [153, 154]
  has: "if (signer == address(0)) {"
  says: "a recovery that returns address(0) is treated as an invalid signature"
  for: [what, notes]
- id: "revert"
  source: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [26, 27]
  has: "revert(\"ECDSA: invalid signature\");"
  says: "ECDSA.recover reverts with invalid signature"
  for: [what, notes]
- id: "role-admin"
  call: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "BRIDGE_ROLE's admin is DEFAULT_ADMIN_ROLE"
  for: [evidence-2, what, notes]
- id: "admin-held"
  call: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xd4960267891f83f53979ce5a439849efa81b7549"]
  is: true
  says: "the account 0xd4960267891f83f53979ce5a439849efa81b7549 holds DEFAULT_ADMIN_ROLE at the block"
  for: [evidence-2, what, notes]
- id: "signer-role"
  call: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f", "0x63e7ab94ea068edd7c359fd3b4273425cf60214f"]
  is: true
  says: "the account 0x63e7ab94ea068edd7c359fd3b4273425cf60214f holds BRIDGE_ROLE at the block"
  for: [what, notes]
- id: "held"
  call: "0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb47f2357fd469c2f4293eebe25732722f8c82acb"]
  is: 134974829437658924697359391
  says: "the contract holds 134,974,829.437658924697359391 SHIBDAO at the block"
  for: [evidence-2, whose, notes]
- id: "revoke"
  call: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  data: "0xd547741f52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f00000000000000000000000063e7ab94ea068edd7c359fd3b4273425cf60214f"
  from: "0xd4960267891f83f53979ce5a439849efa81b7549"
  is: "0x"
  says: "the admin can revoke the bridge role"
  for: [evidence-2, justification, action, notes]
- id: "revoke-other"
  call: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  data: "0xd547741f52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f00000000000000000000000063e7ab94ea068edd7c359fd3b4273425cf60214f"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
- id: "payout"
  source: "0xb47f2357fd469c2f4293eebe25732722f8c82acb"
  file: "contracts/bridge/PortShibDeposit.sol"
  lines: [85, 86]
  has: "bool success = TOKEN.transfer(to, amount);"
  says: "withdrawTokens pays the token out to the address named in the permit"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: sHIBDAO bridge pays withdrawals on one role key's forgeable signature."
  claims: "9c576efea3b9cdeb8fa279ffc0be9451ddc7c6823560414f26a82dad7800a890"
related:
- portshibdeposit-b47f2357-rotate-signer-before-migrating
---

## What happens

This bridge holds 134.97 million SHIBDAO that users deposited and pays a withdrawal on a permit that an account with its bridge role signed with ECDSA. A quantum attacker who derives that key can sign permits for all of it to any address.

## Evidence

- [The verified source](https://etherscan.io/address/0xb47f2357fd469c2f4293eebe25732722f8c82acb#code) recovers each withdrawal permit with ECDSA and requires the signer to hold the bridge role.
- The contract holds 134,974,829.437658924697359391 [SHIBDAO](https://etherscan.io/address/0xB197a6Fdd8AB825332eDEbA1AB5C4D1Bf97fb9A8#code); 0xd496… holds DEFAULT_ADMIN_ROLE and can grant or revoke the bridge role.

## Reviewer notes

### Mechanism

withdrawTokens (PortShibDeposit.sol 55-89) hashes WithdrawPermit(nonce, to, amount, deadline) with EIP-712, recovers the signer with ECDSA (68), requires an unused nonce, BRIDGE_ROLE and the deadline, and pays `to`. grantRole, revokeRole and clearBalance (91-99), which sends the balance to the caller, need the default admin role. Not a proxy. The signed path is live: a signer holds BRIDGE_ROLE and withdrawTokens pays the address named in the permit. Rated MEDIUM (exposure rubric, step 3): a new contract; the admin can move the tokens.

### Checks

- eth_getCode at block 26,700,000: 4,793 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xb47f2357fd469c2f4293eebe25732722f8c82acb: verified, name PortShibDeposit
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: replaying a permit: its nonce is marked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
