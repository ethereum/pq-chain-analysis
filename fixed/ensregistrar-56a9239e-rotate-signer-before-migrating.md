---
id: ensregistrar-56a9239e-rotate-signer-before-migrating
format: 2
title: ENSRegistrar claims stop if an authorised operator takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims need an authorised operator's ECDSA signature; the replacement functions require the zone's
  ENS owner as caller.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  name: ENSRegistrar
  code: verified
  code_url: https://etherscan.io/address/0x56a9239e3584118813b23467f06b49ac7388fa30#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the operator key before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  file: contracts/registrar/ENS.sol
  says: the contract is named ENSRegistrar
  has: contract ENSRegistrar {
  line: 7
  for:
  - name
- id: recover
  source: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  file: contracts/registrar/ENS.sol
  says: claim recovers the signer with ECDSA
  has: address operator = message.toEthSignedMessageHash().recover(signature);
  line: 77
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  file: contracts/registrar/ENS.sol
  says: the recovered address must be an authorised operator of the zone
  has: require(isOperatorFor(operator, zone), "unauthorized");
  line: 79
  for:
  - evidence-1
  - justification
  - what
- id: subnode
  source: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  file: contracts/registrar/ENS.sol
  says: a valid claim sets the subname owner in ENS
  has: ens.setSubnodeOwner(domains[zone], _label, to);
  line: 82
  for:
  - what
- id: auth
  source: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  file: contracts/registrar/ENS.sol
  says: authorizeOperator adds an operator
  has: function authorizeOperator(
  lines:
  - 32
  - 39
  for:
  - action
  - justification
- id: authguard
  source: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  file: contracts/registrar/ENS.sol
  says: the caller must be the ENS owner of the zone
  has: require(msg.sender == ens.owner(domains[zone]), "unauthorized");
  line: 36
  for:
  - justification
- id: revoke
  source: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  file: contracts/registrar/ENS.sol
  says: revokeOperator removes an operator
  has: function revokeOperator(
  lines:
  - 41
  - 48
  for:
  - action
  - justification
- id: log
  logs: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  topic: '0x8fad51f1df5429c24f50afa9d3e4926ae04843701cd22f8b99140fb0744b3ba1'
  topics:
  - '0x000000000000000000000000fe9305dfb76629c5464e92bc82f69e7c05b8e59f'
  - '0xae952e20a9ba218b538ede3bbb09afd295ef950474948726cb9b3b50ff029800'
  from: 14067363
  to: 14067363
  count: 1
  says: AuthorizedOperator logged this operator for this zone in this block
  for:
  - what
- id: isop
  call: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  is: 'true'
  says: the operator is authorised for the zone at the block
  fn: isOperatorFor(address,bytes32)(bool)
  args:
  - '0xfe9305dfb76629c5464e92bc82f69e7c05b8e59f'
  - '0xae952e20a9ba218b538ede3bbb09afd295ef950474948726cb9b3b50ff029800'
  for:
  - what
- id: ocode
  code: '0xfe9305dfb76629c5464e92bc82f69e7c05b8e59f'
  is: empty
  says: the operator account holds no code
  for:
  - action
  - what
- id: onon
  nonce: '0xfe9305dfb76629c5464e92bc82f69e7c05b8e59f'
  is: 0
  says: the operator has sent no transaction
  for:
  - action
  - what
- id: dom
  call: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  is: '0xa34f9e755187199ec99b20a0674c651194bac4a4b6ab5d1354793cf2a07af30b'
  says: the zone is mapped to a domain
  fn: domains(bytes32)(bytes32)
  args:
  - '0xae952e20a9ba218b538ede3bbb09afd295ef950474948726cb9b3b50ff029800'
  for:
  - what
- id: ensaddr
  call: '0x56a9239e3584118813b23467f06b49ac7388fa30'
  is: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  says: the registrar uses this ENS registry
  fn: ens()(address)
  for:
  - notes
- id: ensowner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  is: '0xda021a2c1c2f99574d861ef8c6fa745851beb7f6'
  says: ENS names this account as the domain owner
  fn: owner(bytes32)(address)
  args:
  - '0xa34f9e755187199ec99b20a0674c651194bac4a4b6ab5d1354793cf2a07af30b'
  for:
  - what
- id: approved
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  is: 'false'
  says: that owner has not approved the registrar in ENS
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xda021a2c1c2f99574d861ef8c6fa745851beb7f6'
  - '0x56a9239e3584118813b23467f06b49ac7388fa30'
  for:
  - what
- id: owncode
  code: '0xda021a2c1c2f99574d861ef8c6fa745851beb7f6'
  is: contract
  says: the domain owner account holds code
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
- who: r-0x56a9239e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''only'' lacks a whole-function claim check; what-2: ''the operator'' is one operator
    read from one log block; say so; action: ENS owner is a contract; its reach to the setters goes to Questions
    (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate: claims need an operator the registrar authorizes; one operator
    is read at the block from a log; the first refuter''s objections (an unbacked ''only'', ''the operator'' for
    one operator read from one block, the ENS owner''s reach to the setter left in Questions) were handled by the
    author after that answer, so no new refuter was run.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers the signer with ECDSA (ENS.sol:77) and requires isOperatorFor (79); authorize/revokeOperator need the zone's ENS owner (36, 41-48); operator read: no code, nonce 0"
  claims: "061547b1b1e4b6f7dcb37243b1f8d983744594768c3bef0f18b74a1b509a048f"
related: []
---

## What happens

ENSRegistrar sets a subname's owner for a signature by an authorised operator, recovered with ECDSA. One operator read at the block (named in the log check) holds no code and has sent no transaction. ENS names another account as that zone's domain owner and has not approved the registrar.

## Evidence

- [claim](https://etherscan.io/address/0x56a9239e3584118813b23467f06b49ac7388fa30#code) recovers the signer with ECDSA and requires an authorised operator of the zone.

## Reviewer notes

### Mechanism

recover and guard: claim recovers the signer and requires isOperatorFor. auth, authguard, revoke: operators are replaced by calls guarded by the ENS owner of the zone's domain. log, isop, ocode, onon: the operator read. dom, ensowner, approved, owncode: the domain owner read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a path closed for good: authorizeOperator and revokeOperator (auth, revoke) need the caller to be the zone's ENS owner (authguard), which reads as an account holding code (owncode).

### Questions

- How the domain owner account (owncode: it holds code) reaches authorizeOperator and revokeOperator is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
