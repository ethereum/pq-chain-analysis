---
id: contract-8b643b95-rotate-signer-before-migrating
format: 2
title: Stored signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; an admin can replace the signer with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b643b95094ad4d1a45298816e0cb19458fbbc4e'
  code: bytecode
  code_url: https://etherscan.io/address/0x8b643b95094ad4d1a45298816e0cb19458fbbc4e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 43
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x8b643b95094ad4d1a45298816e0cb19458fbbc4e'
  fn: signer()(address)
  args: []
  is: '0x03a56cc4ea5fa673159d340794312f515d53719c'
  says: the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x03a56cc4ea5fa673159d340794312f515d53719c'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: ecrec
  bytecode: '0x8b643b95094ad4d1a45298816e0cb19458fbbc4e'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) passing all remaining gas
  for:
  - what
- id: sigerr
  bytecode: '0x8b643b95094ad4d1a45298816e0cb19458fbbc4e'
  has: 45523a205369676e6174757265
  says: 'the code reverts with ''ER: Signature'' when the signature does not match'
  for:
  - what
- id: setsigner
  selector: '0x8b643b95094ad4d1a45298816e0cb19458fbbc4e'
  fn: setSigner(address)
  says: a setSigner function replaces the signer
  for:
  - action
  - justification
  - what
- id: admin
  call: '0x8b643b95094ad4d1a45298816e0cb19458fbbc4e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x64616aaa624bf94875c8a6e97780009ca64a441c'
  is: 'true'
  says: an account holds the admin role that setSigner requires
  for:
  - action
  - justification
  - what
- id: adminlive
  nonce: '0x64616aaa624bf94875c8a6e97780009ca64a441c'
  min: 1
  says: the admin account has sent transactions
  for:
  - notes
- id: no1271
  selector: '0x8b643b95094ad4d1a45298816e0cb19458fbbc4e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 entry in the code
  for:
  - notes
- id: tx
  tx: '0x43b2216b15f9458716164c427df31a55837213d3b061d3121d461c023c13ccca'
  to: '0x8b643b95094ad4d1a45298816e0cb19458fbbc4e'
  ok: true
  says: a signed call to this contract succeeded
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract that accepts a signed call only from one stored signer, which an admin can
    replace with setSigner (the admin account holds the role and has sent transactions). Re-rated from LOW to INFORMATIONAL
    PQ-17; a candidate on bytecode evidence. The refuter could not refute the card; one attempt (whether the project
    is closed through a helper contract) could not be checked, and it is now an open question on the card.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits (stored signer, setSigner by live admin, no ERC-1271); checks pass and I confirmed slot 3 = signer, signer nonce 0, and the cited tx called 0x6297d050 and succeeded, so the recovery matched the signer. INFORMATIONAL and the action are right."
  claims: "69df4fa65e1f92645eec3eb75af7a3d20819808ee80de8e1c65c69d79e692e50"
related: []
---

## What happens

This unverified contract accepts a signed call when the signature recovers to one stored signer key. If that key's account moves to real code, its signatures stop counting until an admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [A signed call](https://etherscan.io/tx/0x43b2216b15f9458716164c427df31a55837213d3b061d3121d461c023c13ccca) to this contract that succeeded, its signature recovering the stored signer.

## Reviewer notes

### Mechanism

Selector 0x6297d050 (unresolved name) checks a pause flag, then recovers a signature through the ecrecover precompile with all remaining gas and reverts with 'ER: Signature' unless it matches the address in slot 3, returned by signer(). setSigner(address) (0x6c19e783) writes slot 3 and requires DEFAULT_ADMIN_ROLE; hasRole(0x0, 0x64616aaa...) is true and that account has sent 29 transactions. The signer 0x03a56cc4... has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount to the precompile: the call passes GAS (bytecode PUSH1 0x01 GAS STATICCALL).
- Ruled out: an ERC-1271 path: no isValidSignature selector (0x1626ba7e) in the code.
- Ruled out: a proxy: the tool read none; the contract is not upgradeable.

### Questions

- Which project runs this contract, and who holds the signer key 0x03a56cc4ea5fa673159d340794312f515d53719c?
- Is the contract still used? No call in the 90 days to the block; the last known recovery is at block 19,404,481.
- Does the helper contract at 0xe21d4ea444bfef07b8197be5125ea1893356f57e (it decides whether the project is closed) still let the signed call run? A read of it reverted with empty data and its functions could not be named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
