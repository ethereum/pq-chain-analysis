---
id: bridgeassist-a1dc364e-signer-key
format: 2
title: "Bridge releases 100 million PARAS on one relayer's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key takes all the PARAS; the admin can revoke the relayer by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  name: "BridgeAssist"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa1dc364e4ec65337734afa3c851b60b83719176d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum relayer signature and move the tokens to it."
evidence_level: source
checks:
- id: "recover"
  source: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  file: "contracts/BridgeAssist.sol"
  line: 293
  has: "return ECDSA.recover(ECDSA.toEthSignedMessageHash(data_), signature_);"
  says: "_verify recovers the signature with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "role"
  source: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  file: "contracts/BridgeAssist.sol"
  line: 142
  has: "hasRole(RELAYER_ROLE, _verify(hashedData, signature_))"
  says: "fulfill requires the recovered account to hold RELAYER_ROLE"
  for: [evidence-1, what, justification, action, notes]
- id: "pays"
  source: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  file: "contracts/BridgeAssist.sol"
  line: 151
  has: "_dispenseTokens(toUser, transaction_.amount - currentFee);"
  says: "fulfill dispenses tokens in the same call that checks the signature"
  for: [what, notes]
- id: "stored"
  source: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  file: "@openzeppelin/contracts/access/AccessControl.sol"
  line: 55
  has: "mapping(bytes32 => RoleData) private _roles;"
  says: "the role membership is kept in contract storage"
  for: [what, notes]
- id: "grant"
  source: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  file: "@openzeppelin/contracts/access/AccessControl.sol"
  line: 144
  has: "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {"
  says: "grantRole grants a role, callable by the role's admin role"
  for: [evidence-2, what, notes]
- id: "revoke"
  source: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  file: "@openzeppelin/contracts/access/AccessControl.sol"
  line: 159
  has: "function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {"
  says: "revokeRole removes a role, callable by the role's admin role"
  for: [evidence-2, what, notes]
- id: "ecdsa"
  source: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 152
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "ECDSA.tryRecover calls the ecrecover builtin with no gas limit"
  for: [what, notes]
- id: "revert0"
  source: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 153
  has: "if (signer == address(0)) {"
  says: "a failed recovery is treated as an invalid signature"
  for: [what, notes]
- id: "adminrole"
  call: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "DEFAULT_ADMIN_ROLE is the admin role of RELAYER_ROLE"
  for: [evidence-2, what, notes]
- id: "feewallet"
  call: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  fn: "feeWallet()(address)"
  is: "0x0Ed2F2a8c95b856a3e4ce305f0776d9e82c46b45"
  says: "the feeWallet getter returns 0x0Ed2F2a8c95b856a3e4ce305f0776d9e82c46b45"
  for: [evidence-2, what, notes]
- id: "feeadmin"
  call: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x0Ed2F2a8c95b856a3e4ce305f0776d9e82c46b45"]
  is: true
  says: "feeWallet holds DEFAULT_ADMIN_ROLE at the block"
  for: [evidence-2, what, notes]
- id: "token"
  call: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  fn: "token()(address)"
  is: "0x0060F7C79dA842F4072209A61bBdC9b25Bb323a3"
  says: "the token is 0x0060F7C79dA842F4072209A61bBdC9b25Bb323a3"
  for: [what, notes]
- id: "symbol"
  call: "0x0060f7c79da842f4072209a61bbdc9b25bb323a3"
  fn: "symbol()(string)"
  is: "PARAS"
  says: "the token is PARAS"
  for: [what, notes]
- id: "balance"
  call: "0x0060f7c79da842f4072209a61bbdc9b25bb323a3"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa1dc364e4ec65337734afa3c851b60b83719176d"]
  is: 100000000000000000000000000
  says: "the contract holds 100,000,000 PARAS at the block"
  for: [what, notes]
- id: "grant-role"
  call: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  data: "0x2f2ff15de2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc40000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0ed2f2a8c95b856a3e4ce305f0776d9e82c46b45"
  is: "0x"
  says: "the admin can grant the relayer role"
  for: [evidence-2, justification, action, notes]
- id: "grant-role-other"
  call: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  data: "0x2f2ff15de2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc40000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
- id: "paused"
  call: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for: [what, notes]
- id: "paused-guard"
  source: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  file: "contracts/BridgeAssist.sol"
  line: 127
  has: ") external whenNotPaused {"
  says: "fulfill carries whenNotPaused"
  for: [what, notes]
- id: "fulfilled"
  source: "0xa1dc364e4ec65337734afa3c851b60b83719176d"
  file: "contracts/BridgeAssist.sol"
  line: 140
  has: "require(!fulfilled[hashedData], 'Signature already fulfilled');"
  says: "a signed transfer is fulfilled once"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge releases 100 million PARAS on one relayer's forgeable signature."
  claims: "7cfbd2a8f0517efe387358cebfb1d3482f88c8043dc2a8ec28a0d1406295226c"
related:
- bridgeassist-a1dc364e-rotate-signer-before-migrating
---

## What happens

This bridge holds 100 million PARAS and releases them for a transfer that an account with its relayer role signed with ECDSA. A quantum attacker who derives that key can sign transfers of all of them to any address.

## Evidence

- [fulfill](https://etherscan.io/address/0xa1dc364e4ec65337734afa3c851b60b83719176d#code) recovers the signature with ECDSA and requires an account with the relayer role.
- The [admin](https://etherscan.io/address/0x0ed2f2a8c95b856a3e4ce305f0776d9e82c46b45) can grant and revoke that role; its holders still sign with ECDSA.

## Reviewer notes

### Mechanism

fulfill (BridgeAssist.sol 124-162) checks the chains, refuses a used hash, recovers the signer of the eth-signed transaction hash with ECDSA (293), requires RELAYER_ROLE (142) and dispenses the tokens. grantRole and revokeRole need the default admin role. Not a proxy. No transfer has run on this chain yet. The signed path is live: the contract is not paused, a relayer holds the role, and fulfill pays from its PARAS. Rated MEDIUM (exposure rubric, step 3): a new contract; the admin can hold the role and release the tokens.

### Checks

- eth_getCode at block 26,700,000: 12,450 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xa1dc364e4ec65337734afa3c851b60b83719176d: verified, name BridgeAssist
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: replaying a transfer: its hash is marked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; pause and fulfilled guard read.
