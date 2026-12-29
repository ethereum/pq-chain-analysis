---
id: securitytoken-a5d27218-eas-credential-attester
format: 2
title: Fund share transfers trust credentials from forgeable attester keys
status: candidate
severity: LOW
justification: A forged attester key issues any investor a credential; one Safe admin decides who the attesters
  are.
category: quantum-exposure
pattern: PQ-4
study: null
as_of: 2026-12-15
block: 26639000
contract:
  address: '0xa5d272188311fe07cdcd3d87d9ad27d8c2d6c44c'
  name: SecurityToken
  project: libre
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xa5d272188311fe07cdcd3d87d9ad27d8c2d6c44c#code
  proxy_of: '0x83fd2337eda0855b64e7194e2f46203927eb3360'
  copies: 12
  family: '0x3bed7ce42402f96cd20471e8b92f7de55b4c2ef16716e1870c05eb4dd6a503ad'
  upgradeable: 'yes'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Plan to issue investor credentials from post-quantum keys; rotating attester keys does not remove this exposure.
evidence_level: source
checks:
- id: credential-gate
  source: '0x83fd2337eda0855b64e7194e2f46203927eb3360'
  file: src/tokens/SecurityToken.sol
  line: 214
  has: investorRegistry.checkCredentialInstrument(fromInvestorId, instrumentId);
  says: the investor's credential is checked here
  for:
  - what
  - evidence-1
- id: credential-gate-to
  source: '0x83fd2337eda0855b64e7194e2f46203927eb3360'
  file: src/tokens/SecurityToken.sol
  line: 218
  has: investorRegistry.checkCredentialInstrument(toInvestorId, instrumentId);
  says: and the recipient's credential too
  for:
  - what
  - evidence-1
- id: team
  source: '0x83fd2337eda0855b64e7194e2f46203927eb3360'
  file: src/tokens/SecurityToken.sol
  line: 23
  has: '* @author Libre'
  says: the source names Libre
  for:
  - project
- id: attester-admin
  call: '0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the attester role is administered by the default admin role
  for:
  - justification
  - action
- id: admin-safe
  call: '0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x12db2ded7abc007bfe5caaa7fbaae478cee88802'
  is: 'true'
  says: one Safe holds the default admin role, which grants and revokes attesters
  for:
  - justification
  - action
- id: admin-is-contract
  code: '0x12db2ded7abc007bfe5caaa7fbaae478cee88802'
  is: contract
  says: that admin is a contract (a Safe proxy)
  for:
  - justification
  - action
- id: attester-1
  call: '0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9'
  - '0x12db2ded7abc007bfe5caaa7fbaae478cee88802'
  is: 'true'
  says: this account holds the attester role at the block
  for:
  - justification
  - action
- id: attester-2
  call: '0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9'
  - '0xf500f75505b87f8ac3062363d1bc0234a95a368c'
  is: 'true'
  says: this account holds the attester role at the block
  for:
  - justification
  - action
- id: attester-3
  call: '0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9'
  - '0x70cae3e5fad214de819713e2e9151a8a36cd314c'
  is: 'true'
  says: this account holds the attester role at the block
  for:
  - justification
  - action
- id: registered-only
  source: '0x83fd2337eda0855b64e7194e2f46203927eb3360'
  file: src/tokens/SecurityToken.sol
  lines:
  - 212
  - 213
  has: if (fromInvestorId != bytes32(0))
  says: the credential is checked only for a sender the registry has registered
  for:
  - what
- id: own-transfer
  source: '0x83fd2337eda0855b64e7194e2f46203927eb3360'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 123
  - 126
  has: address owner = _msgSender();
  says: a transfer moves the caller's own balance
  for:
  - what
- id: allowance
  source: '0x83fd2337eda0855b64e7194e2f46203927eb3360'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 168
  - 170
  has: _spendAllowance(from, spender, amount);
  says: transferFrom moves within an allowance the holder gave
  for:
  - what
- id: admin-threshold
  call: "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"
  fn: getThreshold()(uint256)
  is: 3
  says: "the admin Safe needs this many of its owners"
  for: [justification, action, notes]
- id: admin-owners
  call: "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"
  fn: getOwners()(address[])
  is: ["0xaca8c1fab10dd19b79b2a539db5fe6b7dd3e821a", "0xb9f3dadf91a4fb970070e990a2fdc03b97ff527b", "0xe7211b0fb5081890d13bcf846e4c728fad673649", "0xabd51c3bb98f01606c82f82b8880cbd6dfb25738", "0x92e281281926d39cdd767392dd6e12ce32c06472", "0xb391b4e3aa9a1be7f8a9247d4ca0bfb57ed05a49"]
  says: "the Safe's 6 owners"
  for: [notes]
- id: admin-can-revoke
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  data: "0xd547741fca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9000000000000000000000000f500f75505b87f8ac3062363d1bc0234a95a368c"
  from: "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"
  is: "0x"
  says: "the Safe can take the attester role from a key"
  for: [justification, action]
- id: others-cannot-revoke
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  data: "0xd547741fca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9000000000000000000000000f500f75505b87f8ac3062363d1bc0234a95a368c"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account is refused"
  for: [justification, notes]
- id: investor-registry
  storage: "0xa5d272188311fe07cdcd3d87d9ad27d8c2d6c44c"
  slot: "0xba87b858132d361f83ce7ce248c2c6a188f778e5b31fc4001078eeb4f2e05b01"
  is: "0x00000000000000000000000007ee3436a5413076de15bcba3e76a840dff4344a"
  says: "this contract asks the investor registry 0x07ee3436 for credentials"
  for: [what, evidence-1, notes]
- id: registry-roles
  storage: "0x07ee3436a5413076de15bcba3e76a840dff4344a"
  slot: "0x5a84e274199d81bb7497e94f6b60cc9eba947b73ccf3412997ff6bcdecf19d00"
  is: "0x00000000000000000000000050c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  says: "that registry reads its roles from the role registry 0x50c30e31"
  for: [justification, action, notes]
- id: registry-code
  storage: "0x07ee3436a5413076de15bcba3e76a840dff4344a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000008934ed8ff36dcebaca47df544e9142fbc812db8c"
  says: "that registry runs the code at 0x8934ed8f"
  for: [justification, notes]
- id: registry-gate
  source: "0x8934ed8ff36dcebaca47df544e9142fbc812db8c"
  file: "src/registries/InvestorRegistry.sol"
  line: 157
  has: "if (!_roleRegistry().hasRole(ATTESTER_ROLE, msg.sender)) {"
  says: "only an account with the attester role in that role registry sets a credential"
  for: [what, justification, notes]
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related:
- securitytoken-42975aae-eas-credential-attester
---

## What happens

This fund share token checks, on every transfer, the credentials of the sender and recipient that the investor registry has registered. A forged attester key credentials any investor id, but that only passes the gate: a transfer still needs the holder's own signature or an allowance.

## Evidence

- [_update](https://etherscan.io/address/0xa5d272188311fe07cdcd3d87d9ad27d8c2d6c44c#code) checks both investors' credentials before any share transfer.

## Reviewer notes

### Mechanism

The same code family as 0x42975aae7a124257e7fda7f5e8382f51449b784a (code hash 0xa1a8030de3c0467d5f4579cba572d6ca8b1fb9f891e986ce065c5fc2ef900264), whose reviewed card (securitytoken-42975aae-eas-credential-attester) gives the path through the code and the judgment.

### Checks

- This contract's storage names the investor registry 0x07ee3436, whose own storage names the role registry 0x50c30e31, so the roles read here decide who credentials this contract's investors.
- Every other check of that card was asked here at block 26,639,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check supply and what rests on it (notes), because it gives FAIL: 250000000000000000000000.

### History

- 2026-12-16: Written by script from the reviewed card of the same code (securitytoken-42975aae-eas-credential-attester), by tools/copies.py; no reader has read this address.
- 2026-12-29: the admin Safe's threshold and owners read, and its call that takes an attester's role run, and this contract tied to that role registry, at block 26,639,000.
