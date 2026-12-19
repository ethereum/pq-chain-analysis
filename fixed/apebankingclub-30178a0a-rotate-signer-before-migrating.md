---
id: apebankingclub-30178a0a-rotate-signer-before-migrating
format: 2
title: 'ApeBankingClub: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The signed presale ended. A live administrator can start a new window before rotating the validator."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  name: ApeBankingClub
  code: verified
  code_url: https://etherscan.io/address/0x30178a0a600830b26c5734779c0a2967cfd392b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x46df11d3648cb49bf4076459453f3fa5694fc316'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  file: contracts/ApeBankingClub.sol
  line: 688
  has: return hasRole(VALIDATOR_ROLE, hash.recover(sig));
  says: isValidated recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5abee4f82021a1d3a762d876ce78b2af67187eeb'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  file: contracts/ApeBankingClub.sol
  line: 794
  has: presaleConfig_.startTime.add(presaleConfig_.duration)
  says: Presale enforces its end time
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  file: contracts/ApeBankingClub.sol
  line: 384
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: A default administrator may change the window
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  file: contracts/ApeBankingClub.sol
  line: 389
  has: presaleConfig = PresaleConfig
  says: The setter replaces the presale configuration
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  fn: presaleConfig()(uint256,uint256,uint256,uint256)
  is:
  - 100000000000000000
  - 68400
  - 20
  - 1640264400
  says: Stored price, duration, wallet limit and start time
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  fn: getRemainingTokens()(uint256)
  is: 9253
  says: Positive inventory remains
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x46df11d3648cb49bf4076459453f3fa5694fc316'
  is: true
  says: The owner is a default administrator
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  call: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0x46df11d3648cb49bf4076459453f3fa5694fc316'
  is: true
  says: The owner also holds the validator role
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-8
  call: '0x30178a0a600830b26c5734779c0a2967cfd392b8'
  fn: owner()(address)
  is: '0x46df11d3648cb49bf4076459453f3fa5694fc316'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The stored start plus duration precedes the block. The owner holds the admin and validator roles, and positive sale inventory remains."
  claims: "ccec228e64fb5cd743b8c25ed2e263d8d80ad59fa46a2c55f45c53934a13e9f1"
related: []
---

## What happens

ApeBankingClub rejects signed presale mints because its presale window ended. An administrator can set a new window and grant a replacement validator the signing role. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- The [presale](https://etherscan.io/address/0x30178a0a600830b26c5734779c0a2967cfd392b8#code) rejects mints after its start time plus its duration. The administrator can change both.
- [grantRole](https://etherscan.io/address/0x30178a0a600830b26c5734779c0a2967cfd392b8#code) changes who may sign.
- The address recovered in its latest signature check on record is [0x5abe…7eeb](https://etherscan.io/address/0x5abee4f82021a1d3a762d876ce78b2af67187eeb), an account without code.

## Reviewer notes

### Mechanism

isValidated (contracts/ApeBankingClub.sol, line 683) recovers a signer on line 688 and tests it on line 688 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Presale ended at timestamp 1640332800. The collection has 9,253 unreserved places left; the owner holds both admin and validator roles.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
