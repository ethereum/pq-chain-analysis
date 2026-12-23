---
id: oraclevault-11eaa7a4-signed-shortcut-lost
format: 2
title: Vault users lose signed approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migration to real code stops signed approvals; approve and setOperator remain available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11eaa7a46afe1023f47040691071e174125366c8'
  name: OracleVault
  code: verified
  code_url: https://etherscan.io/address/0x11eaa7a46afe1023f47040691071e174125366c8#code
  copies: 2
  family: 82be518a5757660a4ad90c02da7c38bd
  upgradeable: 'no'
  admin: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to prepare direct approve and setOperator calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x11eaa7a46afe1023f47040691071e174125366c8'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 160
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit validates the deadline and owner signature before setting share allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x11eaa7a46afe1023f47040691071e174125366c8'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve directly sets the caller's share allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: authorize
  source: '0x11eaa7a46afe1023f47040691071e174125366c8'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  lines:
  - 145
  - 214
  has: recoveredAddress != address(0) && recoveredAddress == controller,
  says: authorizeOperator checks deadline, nonce and controller recovery before setting operator approval
  for:
  - evidence-2
  - justification
  - what
- id: operator
  source: '0x11eaa7a46afe1023f47040691071e174125366c8'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  lines:
  - 115
  - 126
  has: isOperator[msg.sender][operator] = approved;
  says: setOperator directly changes the caller's operator approval
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x11eaa7a46afe1023f47040691071e174125366c8'
  fn: paused()(bool)
  is: true
  says: The deposit pause is active at the block
  for:
  - what
- id: deposit
  source: '0x11eaa7a46afe1023f47040691071e174125366c8'
  file: src/vaults/multisig/phase1/BaseControlledAsyncRedeem.sol
  lines:
  - 45
  - 69
  has: ) public override whenNotPaused returns (uint256 shares)
  says: Deposits require the vault not to be paused
  for:
  - what
- id: unpause
  source: '0x11eaa7a46afe1023f47040691071e174125366c8'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  lines:
  - 78
  - 100
  has: function unpause() external override onlyRoleOrOwner(PAUSER_ROLE)
  says: The owner or an account with PAUSER_ROLE can unpause deposits
  for:
  - what
- id: owner
  call: '0x11eaa7a46afe1023f47040691071e174125366c8'
  fn: owner()(address)
  is: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
  says: The configured owner controls the unpause path
  for:
  - what
- id: share
  call: '0x11eaa7a46afe1023f47040691071e174125366c8'
  fn: share()(address)
  is: '0x11eaa7a46afe1023f47040691071e174125366c8'
  says: The vault's share token is this address
  for:
  - notes
- id: supply
  call: '0x11eaa7a46afe1023f47040691071e174125366c8'
  fn: totalSupply()(uint256)
  is: 100000000000000
  says: Shares exist at this vault address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-11eaa7a4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OracleVault accepts signed share and operator approvals beside direct approve and setOperator.
    Deposits are not active at the block and unpause can lift the pause, but approval paths have no pause guard.
    INFORMATIONAL PQ-19 applies to users migrating to real code. The reader accepted the author and refuter checks
    unchanged.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signed permissions require user recovery and have direct equivalents; complete approval bodies omit the deposit pause, whose pinned state and unpause setter are checked."
  claims: "cc4cbcf6723042b46cf981e4eafff3e554bd6251fab110c7a2f16783b4499955"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signed permissions require user recovery and have direct equivalents; complete approval bodies omit the deposit pause, whose pinned state and unpause setter are checked."
  claims: "cc4cbcf6723042b46cf981e4eafff3e554bd6251fab110c7a2f16783b4499955"
related: []
---

## What happens

OracleVault accepts signed share and operator approvals. Users moving to real code lose these shortcuts, not approve or setOperator; EIP-7702 delegation keeps working. Deposits are not active at the block; unpause can lift the pause.

## Evidence

- [permit](https://etherscan.io/address/0x11eaa7a46afe1023f47040691071e174125366c8#code) recovers the share owner; approve sets the same allowance directly.
- [authorizeOperator](https://etherscan.io/address/0x11eaa7a46afe1023f47040691071e174125366c8#code) recovers the controller; setOperator provides direct approval.

## Reviewer notes

### Mechanism

Inherited ERC20.permit checks its deadline, hashes the owner nonce and approval, requires recovery of the named owner and writes allowance. BaseERC7540.authorizeOperator checks distinct controller/operator, deadline, unused authorization nonce and low s; it recovers the controller and writes isOperator. Neither path has a pause, balance, allocation, supply or external-contract guard. Neither calls ERC-1271. approve and setOperator write the corresponding permission directly without recovery or a pause check. The inherited methods are not overridden. Deposits are paused, but the permission paths remain available. The constructor configures this standalone vault; share() returns this address and totalSupply is 100000000000000 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 fallback: neither signed path has one.
- Ruled out: Permanent closure: deposit pause does not gate permit, authorizeOperator, approve or setOperator; unpause is controlled by the owner or PAUSER_ROLE.
- Ruled out: Stored signer rotation and signature-only exit: users are the named signers and both permissions have direct equivalents.
- Ruled out: No replay is supplied by the dossier; this is source evidence, not an executed EIP-8151 simulation.
- Ruled out: No assertion is made about all assets held or current deposit capacity beyond the pause. Priced holdings are not a complete asset inventory.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
