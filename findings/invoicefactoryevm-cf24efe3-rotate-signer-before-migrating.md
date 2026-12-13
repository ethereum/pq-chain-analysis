---
id: invoicefactoryevm-cf24efe3-rotate-signer-before-migrating
format: 2
title: Invoice factory validator key must be rotated before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the validator moves to real code; the admin can then grant the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf24efe3bad6bae085c7402c29859023c3a7844a'
  name: InvoiceFactoryEVM
  code: verified
  code_url: https://etherscan.io/address/0x108e373c4c20dd3a06368c779c0689afe86d9588#code
  proxy_of: '0x108e373c4c20dd3a06368c779c0689afe86d9588'
  copies: 2
  family: 397c9128525179481bcb75203adcc59b
  upgradeable: 'yes'
  admin: '0xeda28fab7624f2995a7c87e7a71289da8c26ec7d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 51
impact: liveness
action: Grant VALIDATOR_ROLE to a new key and revoke the old one before moving the validator's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x108e373c4c20dd3a06368c779c0689afe86d9588'
  file: project/contracts/EVM/InvoiceFactoryEVM.sol
  line: 7
  has: contract InvoiceFactoryEVM is InvoiceFactory {
  says: the code behind the proxy is InvoiceFactoryEVM
  for:
  - name
- id: ecdsa
  source: '0x108e373c4c20dd3a06368c779c0689afe86d9588'
  file: project/contracts/base/InvoiceFactory.sol
  lines:
  - 220
  - 221
  has: address signerAddress = ECDSA.recoverCalldata(hash, signatures[i]);
  says: each signature is recovered with ECDSA and the recovered address must hold VALIDATOR_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x108e373c4c20dd3a06368c779c0689afe86d9588'
  file: project/contracts/base/InvoiceFactory.sol
  line: 237
  has: if (signersLength < minSignatures) {
  says: fewer than minSignatures distinct validators reverts
  for:
  - evidence-1
  - what
- id: deploy
  source: '0x108e373c4c20dd3a06368c779c0689afe86d9588'
  file: project/contracts/base/InvoiceFactory.sol
  line: 135
  has: _checkValidatorSignatures(
  says: deployAndProcess checks the validator signatures
  for:
  - what
- id: withdraw
  source: '0x108e373c4c20dd3a06368c779c0689afe86d9588'
  file: project/contracts/base/InvoiceFactory.sol
  lines:
  - 155
  - 161
  has: IInvoice(instance).withdraw(tokenToWithdraw, valueToWithdraw);
  says: withdrawFromInvoice checks the validator signatures and then withdraws from the invoice
  for:
  - what
- id: minsig
  call: '0xcf24efe3bad6bae085c7402c29859023c3a7844a'
  fn: minSignatures()(uint256)
  is: 1
  says: one validator signature is required
  for:
  - evidence-1
  - what
- id: paused
  call: '0xcf24efe3bad6bae085c7402c29859023c3a7844a'
  fn: paused()(bool)
  is: false
  says: the factory is not paused
  for:
  - what
- id: role
  call: '0xcf24efe3bad6bae085c7402c29859023c3a7844a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0xf891217cd8d05f251c332c16cd7f683e10643bf3'
  is: true
  says: the recovered signer holds VALIDATOR_ROLE
  for:
  - evidence-2
  - what
- id: signercode
  code: '0xf891217cd8d05f251c332c16cd7f683e10643bf3'
  is: empty
  says: the validator account has no code
  for:
  - what
- id: roleadmin
  call: '0xcf24efe3bad6bae085c7402c29859023c3a7844a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers VALIDATOR_ROLE
  for:
  - action
  - justification
  - what
- id: admin
  call: '0xcf24efe3bad6bae085c7402c29859023c3a7844a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9fe6d5ff630c2bd4fd550a05ead83463472f1c08'
  is: true
  says: 0x9fe6d5ff holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: adminlive
  nonce: '0x9fe6d5ff630c2bd4fd550a05ead83463472f1c08'
  min: 1
  says: the admin account has sent transactions
  for:
  - what
- id: grant
  source: '0x108e373c4c20dd3a06368c779c0689afe86d9588'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/access/AccessControlUpgradeable.sol
  line: 141
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant VALIDATOR_ROLE to a new key
  for:
  - action
  - justification
  - what
- id: usetx
  tx: '0x775bcbde0d4984522f4b22954f7d11ca239ecf358d54c2245182c1f196971bf2'
  to: '0xcf24efe3bad6bae085c7402c29859023c3a7844a'
  ok: true
  says: a deployAndProcess call to the factory succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf24efe3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: InvoiceFactory proxy: one ECDSA validator signature creates or withdraws invoices; the live admin
    controls the validator role. PQ-17 INFORMATIONAL, live and unpaused. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source: invoices need one ECDSA validator signature, no 1271; the live admin controls the validator role; unpaused, live path. PQ-17 INFORMATIONAL."
  claims: "cd98ba54f6abb6250f8920c88c395b58d67a79351cc133fe94ebf1d3d952a78a"
related: []
---

## What happens

The factory creates invoices and releases withdrawals from them when one validator signs with ECDSA; it is in use and not paused. If the validator's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The admin can grant the role to a new key.

## Evidence

- [_checkValidatorSignatures](https://etherscan.io/address/0x108e373c4c20dd3a06368c779c0689afe86d9588#code) recovers each signature with ECDSA and counts holders of VALIDATOR_ROLE; one is required.
- [A real invoice deployment](https://etherscan.io/tx/0x775bcbde0d4984522f4b22954f7d11ca239ecf358d54c2245182c1f196971bf2) passed with the validator's signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to InvoiceFactoryEVM. deployAndProcess (InvoiceFactory.sol line 135) and withdrawFromInvoice (line 155) hash the order and call _checkValidatorSignatures (lines 213-240), which recovers each signature with ECDSA.recoverCalldata (line 220), keeps distinct recovered addresses that hold VALIDATOR_ROLE (line 221) and reverts unless minSignatures of them sign (line 237). At the block minSignatures is 1, the contract is not paused, and 0xf891217cd8d05f251c332c16cd7f683e10643bf3 holds VALIDATOR_ROLE; it has no code and has never sent a transaction. The role's admin is DEFAULT_ADMIN_ROLE, which 0x9fe6d5ff630c2bd4fd550a05ead83463472f1c08 holds; that account carries an EIP-7702 delegation and is also the owner of the ProxyAdmin. It can grantRole/revokeRole (AccessControlUpgradeable lines 141, 156) to rotate the validator.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: _checkValidatorSignatures has none (lines 213-240).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all available gas.
- Ruled out: a direct path without signatures: deployAndProcess and withdrawFromInvoice both require the validator signatures; only a proxy upgrade by the ProxyAdmin owner could change that.
- Ruled out: other holders of VALIDATOR_ROLE or DEFAULT_ADMIN_ROLE are not listed: that needs the role events, which were not read; the named holders were read with hasRole.
- Ruled out: the second address running this code was not examined; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
