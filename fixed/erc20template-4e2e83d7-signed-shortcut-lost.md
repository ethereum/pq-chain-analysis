---
id: erc20template-4e2e83d7-signed-shortcut-lost
format: 2
title: Ocean datatoken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e2e83d75a04ce241ad67cc72a28ccbff3234828'
  name: ERC20Template
  project: ocean-protocol
  code: verified
  code_url: https://etherscan.io/address/0x973e69303259b0c2543a38665122b773d28405fb#code
  proxy_of: '0x973e69303259b0c2543a38665122b773d28405fb'
  copies: 3
  family: 1f15b0c806b795a0d0fbd137d0820c09
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell datatoken holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x973e69303259b0c2543a38665122b773d28405fb'
  file: contracts/templates/ERC20Template.sol
  lines:
  - 942
  - 946
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: permit sets the allowance only when the ECDSA signer is the owner named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x973e69303259b0c2543a38665122b773d28405fb'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: datatoken
  source: '0x973e69303259b0c2543a38665122b773d28405fb'
  file: contracts/templates/ERC20Template.sol
  lines:
  - 21
  - 25
  has: deploy new Datatokens.
  says: the template is the code the factory clones for new datatokens
  for:
  - what
- id: team
  source: '0x973e69303259b0c2543a38665122b773d28405fb'
  file: contracts/templates/ERC20Template.sol
  line: 2
  has: Ocean Protocol contributors
  says: the verified source names Ocean Protocol as its authors
  for:
  - project
  - what
- id: init
  call: '0x4e2e83d75a04ce241ad67cc72a28ccbff3234828'
  fn: isInitialized()(bool)
  is: true
  says: the datatoken at this address is initialized, so permit is live
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ocean ERC20Template clone: permit is ECDSA only, beside approve for the caller; initialized.
    Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter was unsure: it found
    two other signed paths here (the provider-fee signature of startOrder and reuseOrder, and orderExecuted). The
    reader keeps this card to its root issue; those paths are separate issues, listed as leads for their own review,
    and do not change this card.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit sets an allowance only when the ECDSA signer equals the owner (recover); approve stays direct (approve); the clone is initialized (init); team from the source line (team)"
  claims: "fff22009f4076c99fe623ebce03fd0ec37f7a6ccdf508f916dade7c74779bfa6"
related: []
---

## What happens

This initialized Ocean datatoken lets a holder approve a spender by signing a permit, which it checks only with ECDSA against the holder named in the call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still sets the allowance.

## Evidence

- [permit](https://etherscan.io/address/0x973e69303259b0c2543a38665122b773d28405fb#code) sets an allowance only when the ECDSA signer equals the owner named in the call.
- [approve](https://etherscan.io/address/0x973e69303259b0c2543a38665122b773d28405fb#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of ERC20Template. permit (ERC20Template.sol, lines 916-948) requires deadline >= block.number (line 925), builds the EIP-712 digest with nonces[owner]++, recovers it with ecrecover and requires a non-zero recovered address equal to owner (lines 942-946), then calls _approve. There is no ERC-1271 branch on this path. approve (OpenZeppelin ERC20.sol, lines 136-140) sets the caller's allowance directly, so the same act stays open to a holder with real code. The domain separator is set in _initialize, so permit is live once the clone is initialized.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a rated issue: no fixed gas is given to the recovery (plain ecrecover calls), and permit is used in the same call that checks it.
- Ruled out: a pause, cap or window on permit: the only guard besides the signature is the deadline, compared with the block number (line 925).
- Ruled out: the provider-fee check in startOrder and reuseOrder (lines 453-470) recovers a provider's fee quote and compares it with the provider address named in the call; it is a separate notice for providers, not folded in here.
- Ruled out: orderExecuted (lines 1084-1116) recovers provider and consumer signatures but only emits an event; nothing moves on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
