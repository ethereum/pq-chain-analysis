---
id: proxy-13329b07-wallet-owner-keys
format: 2
title: "Biconomy account moves its funds on one ECDSA owner key"
status: confirmed
severity: MEDIUM
justification: "One ECDSA owner key moves everything; MEDIUM as the owner can enable a post-quantum validation module or move out."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-17
block: 26649000
contract:
  address: "0x13329b077aae7f09bd3e1a0a73424f0e8fee64b3"
  name: "Proxy"
  project: biconomy
  label:
  code: verified
  code_url: https://etherscan.io/address/0x13329b077aae7f09bd3e1a0a73424f0e8fee64b3#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 8000
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Enable a post-quantum validation module and disable the ECDSA module, or move the funds to a post-quantum wallet."
evidence_level: source
checks:
- id: module
  source: "0x0000002512019dafb59528b82cb92d3c5d2423ac"
  file: "contracts/smart-account/SmartAccount.sol"
  line: 149
  has: "validationData = IAuthorizationModule(validationModule)"
  says: a user operation is validated by the enabled module the signature names
  for: [what]
- id: recover
  source: "0x0000001c5b32f37f5bea87bdd5374eb2ac54ea8e"
  file: "contracts/smart-account/modules/EcdsaOwnershipRegistryModule.sol"
  line: 175
  has: "recovered = dataHash.recover(signature);"
  says: the ECDSA ownership module recovers the owner with ECDSA
  for: [what, evidence-1]
- id: noeoa
  source: "0x0000001c5b32f37f5bea87bdd5374eb2ac54ea8e"
  file: "contracts/smart-account/modules/EcdsaOwnershipRegistryModule.sol"
  line: 57
  has: "if (_isSmartContract(owner)) revert NotEOA(owner);"
  says: the module refuses a contract as owner
  for: [justification, evidence-1]
- id: enable
  source: "0x0000002512019dafb59528b82cb92d3c5d2423ac"
  file: "contracts/smart-account/SmartAccount.sol"
  line: 165
  has: "_requireFromEntryPointOrSelf();"
  says: the account can enable another validation module through its own signed operation
  for: [justification, action]
- id: impl
  storage: "0x13329b077aae7f09bd3e1a0a73424f0e8fee64b3"
  slot: "0x13329b077aae7f09bd3e1a0a73424f0e8fee64b3"
  is: "0x0000000000000000000000000000002512019dafb59528b82cb92d3c5d2423ac"
  says: the proxy keeps the Biconomy v2 implementation in the slot named by its own address
  for: [notes]
- id: enabled
  call: "0x13329b077aae7f09bd3e1a0a73424f0e8fee64b3"
  fn: isModuleEnabled(address)(bool)
  args: ["0x0000001c5b32f37f5bea87bdd5374eb2ac54ea8e"]
  is: true
  says: the account enables the ECDSA ownership module
  for: [what, evidence-2]
- id: owner
  call: "0x0000001c5b32f37f5bea87bdd5374eb2ac54ea8e"
  fn: getOwner(address)(address)
  args: ["0x13329b077aae7f09bd3e1a0a73424f0e8fee64b3"]
  is: "0xd0358c79902050d50fededa1b722bdd47d79bb43"
  says: the module's owner for this account
  for: [what, evidence-2]
- id: owner-code
  code: "0xd0358c79902050d50fededa1b722bdd47d79bb43"
  is: empty
  says: the owner is a key with no code
  for: [what, evidence-2]
- id: team
  source: "0x0000001c5b32f37f5bea87bdd5374eb2ac54ea8e"
  file: "contracts/smart-account/modules/EcdsaOwnershipRegistryModule.sol"
  line: 8
  has: "* @title ECDSA ownership Authorization module for Biconomy Smart Accounts."
  says: the verified source names Biconomy Smart Accounts
  for: [project]
- id: whose
  source: "0x0000002512019dafb59528b82cb92d3c5d2423ac"
  file: "contracts/smart-account/SmartAccount.sol"
  line: 248
  has: "_requireFromEntryPoint();"
  says: the account moves its funds only through entry-point calls its enabled module validated, so its funds are the owner's
  for: [whose]
- id: signed
  tx: "0xe1a1a4ff33876378503700f0a79519bf475b0e57ea2a20f02b17163920151257"
  to: "0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789"
  ok: true
  says: a user operation for this account succeeded at block 25,149,697
  for: [what]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27a5c-783c-71be-b028-1f5e0e953bfd, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Enabled ECDSA module's owner 0xd0358c79 signed a userOp on chain; the module checks it with ecrecover alone and the account can enable another module or move out: MEDIUM."
  claims: "3a9b151bc58e019a28de9527dbaca1f811890cc1cf84c8737ac39f3f3eefe834"
related: []
---

## What happens

This Biconomy smart account runs user operations that its ECDSA ownership module validates, and that module checks one owner key with ECDSA. The module refuses a contract as owner. A quantum attacker who recovers the owner key signs as it and moves everything the account holds.

## Evidence

- The [ECDSA ownership module](https://etherscan.io/address/0x0000001c5b32f37f5bea87bdd5374eb2ac54ea8e#code) recovers the owner with ECDSA and refuses a contract owner.
- The [account](https://etherscan.io/address/0x13329b077aae7f09bd3e1a0a73424f0e8fee64b3) enables that module, whose owner for it is a key with no code.

## Reviewer notes

### Mechanism

The account is a Biconomy v2 proxy (implementation 0x00000025, kept in the slot named by the proxy's own address). validateUserOp sends the operation to the enabled module named in the signature (SmartAccount.sol line 149). EcdsaOwnershipRegistryModule recovers the owner with ECDSA (line 175) and transferOwnership refuses an owner with code (line 57), so the owner cannot be made a contract in place. The account can enable another validation module through its own operation (enableModule, line 165) or move its funds; either is the owner acting: MEDIUM. Rated as one wallet.

### Checks

- eth_getCode at block 26,649,000: 90 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,649,000: no answer
- Sourcify/Blockscout/Routescan for 0x13329b077aae7f09bd3e1a0a73424f0e8fee64b3: verified, name Proxy
- value at block 26,649,000: 5.68 ETH + 0 priced tokens = $8,000
- The user operation in tx 0xe1a1a4ff (block 25,149,697) carries a signature validated by the ECDSA ownership module that recovers to the owner 0xd0358c79, so its public key is on chain.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26649000.
- 2026-12-17: judgment written for discover task #3275 by casparschwa's agent.
