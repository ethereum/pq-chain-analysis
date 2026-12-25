---
id: decimalbridge-df889684-signer-key
format: 2
title: "Decimal bridge mints tokens on one validator key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged validator key mints without limit; the admin can revoke the role by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  name: "DecimalBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdf889684a4775c765c80ae40b426578d9d6ca037#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum validator signature and give it the mint role."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  file: "contracts/DecimalBridge.sol"
  line: 294
  has: "address signer = Misc.recover(hashedMsg, _v, _r, _s);"
  says: "redeem recovers the signer of the eth_sign hash with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "nonzero"
  source: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  file: "contracts/lib/Misc.sol"
  lines: [18, 19]
  has: "require(signer != address(0), \"ECDSA: invalid signature\");"
  says: "a recovery that returns nothing reverts"
  for: [what, notes]
- id: "rolecheck"
  source: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  file: "contracts/DecimalBridge.sol"
  lines: [295, 298]
  has: "hasRole(VALIDATOR_ROLE, signer)"
  says: "the recovered signer must hold the validator role"
  for: [evidence-1, what, justification, action, notes]
- id: "mint"
  source: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  file: "contracts/DecimalBridge.sol"
  line: 302
  has: "DERC20(tokenAddress).mint(recipient, amount);"
  says: "a valid redeem mints the bridged token to the recipient"
  for: [what, notes]
- id: "grant"
  source: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  file: "@openzeppelin/contracts/access/AccessControl.sol"
  line: 163
  has: "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))"
  says: "a holder of a role's admin role can grant that role"
  for: [evidence-3, what, notes]
- id: "roleadmin"
  call: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926"]
  is: "0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775"
  says: "ADMIN_ROLE administers VALIDATOR_ROLE"
  for: [evidence-3, what, notes]
- id: "admin-role"
  call: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x44bce2a788d3f5b3c25b551219a6cb56e6948c63"]
  is: true
  says: "0x44bc…8c63 holds ADMIN_ROLE"
  for: [evidence-3, what, notes]
- id: "admin-nonce"
  nonce: "0x44bce2a788d3f5b3c25b551219a6cb56e6948c63"
  is: 33
  says: "the admin has sent 33 transactions"
  for: [evidence-3, notes]
- id: "v-role"
  call: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", "0xd6ed66f787a15b9ed18d2cdbba56d149349b9bb8"]
  is: true
  says: "0xd6ed…9bb8 holds VALIDATOR_ROLE"
  for: [evidence-2, notes]
- id: "redeem-tx"
  tx: "0xc9a0d2ef3cf860672d8e04ec970bff18f72da9e2ca1d70f0ea0c77012042824c"
  to: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  ok: true
  says: "a redeem call to the bridge succeeded"
  for: [evidence-2, notes]
- id: "redeem-rec"
  call: "0x0000000000000000000000000000000000000001"
  data: "0x48219c1929f9e3134be6d5854892fa4124134f327c4ed522dac983c9232fd395000000000000000000000000000000000000000000000000000000000000001c3db570db7d42da8005d6cab384d2be822fa26be6fc150b077dae16b83daf1eb16a6e6fc21ee3ca93fbb4282cdcbd94354678b5def2434cf9d62bde8038264fae"
  is: "0x000000000000000000000000d6ed66f787a15b9ed18d2cdbba56d149349b9bb8"
  says: "the signature in that redeem, over its eth_sign message hash, recovers 0xd6ed…9bb8"
  for: [evidence-2, notes]
- id: "swap-state"
  call: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  fn: "getSwapState(bytes32)(uint8)"
  args: ["0x6332b879a4e987095a27232130431dec6f08b41bca469dc295046481c5701cc9"]
  is: 2
  says: "the swap message of that redeem is marked redeemed"
  for: [evidence-2, notes]
- id: "revoke"
  call: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  data: "0xd547741f21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926000000000000000000000000d6ed66f787a15b9ed18d2cdbba56d149349b9bb8"
  from: "0x44bce2a788d3f5b3c25b551219a6cb56e6948c63"
  is: "0x"
  says: "the admin can revoke the validator role"
  for: [evidence-3, justification, action, notes]
- id: "revoke-other"
  call: "0xdf889684a4775c765c80ae40b426578d9d6ca037"
  data: "0xd547741f21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926000000000000000000000000d6ed66f787a15b9ed18d2cdbba56d149349b9bb8"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-3, justification, action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: decimal bridge mints tokens on one validator key's forgeable signature."
  claims: "b52a7ef90dba3fc4e91ff9510ebeeb063bccc4387932600e73ec590ef2b093e8"
related:
- decimalbridge-df889684-rotate-signer-before-migrating
---

## What happens

This bridge mints bridged tokens to a redeemer when an account with its validator role signed the transfer with ECDSA. A quantum attacker who derives that key can mint any amount of those tokens to itself and dilute every holder.

## Evidence

- [redeem](https://etherscan.io/address/0xdf889684a4775c765c80ae40b426578d9d6ca037#code) recovers the signature with ecrecover and requires the signer to hold the validator role.
- A [real redeem](https://etherscan.io/tx/0xc9a0d2ef3cf860672d8e04ec970bff18f72da9e2ca1d70f0ea0c77012042824c) was signed by 0xd6ed…9bb8, an account without code that still holds the validator role.
- The [admin](https://etherscan.io/address/0x44bce2a788d3f5b3c25b551219a6cb56e6948c63), an account without code that has sent transactions, holds the role that grants and revokes validators.

## Reviewer notes

### Mechanism

redeem (DecimalBridge.sol 250-305) builds the message from nonce, amount, symbol, recipient and chains, requires an unused swap, recovers the eth-signed hash with ecrecover (294) and requires VALIDATOR_ROLE of the signer; then it mints. ADMIN_ROLE grants and revokes that role. Not a proxy. The last redeem was in 2024. The signed path is live: a validator holds VALIDATOR_ROLE, redeem has no pause, and the admin can revoke the role. Rated MEDIUM (exposure rubric, step 3): a new bridge; the admin can stop the mints meanwhile.

### Checks

- eth_getCode at block 26,700,000: 18,774 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xdf889684a4775c765c80ae40b426578d9d6ca037: verified, name DecimalBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: replaying a redeem: its swap is marked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
