---
id: diveth-f3c45f36-signed-shortcut-lost
format: 2
title: divETH holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  name: divETH
  code: bytecode
  code_url: https://etherscan.io/address/0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x29ea4fbc4cd02cda44b867294ac3c4edf05f786d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: symbol()(string)
  is: divETH
  says: the token's symbol on chain is divETH
  for:
  - name
- id: name
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: name()(string)
  is: Diva Ether Token
  says: the token's name on chain is Diva Ether Token
  for:
  - notes
- id: decimals
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - notes
- id: sel-permit
  selector: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
- id: permit-ok
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  data: '0xd505accf000000000000000000000000de53fe15401ec36fdcfb2210711348c54bbdefe5000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cd409ec61c66ea0d3d879d165c6deec6032b47eab05954364b9affe64a62bea793fbb833670c2a8be78a52f2fc7843ecd0a66adf821c170b50cf4571bf23a0ce0'
  from: '0xde53fe15401ec36fdcfb2210711348c54bbdefe5'
  is: 0x
  says: a fresh key's permit signature at nonce 0 is accepted at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cd409ec61c66ea0d3d879d165c6deec6032b47eab05954364b9affe64a62bea793fbb833670c2a8be78a52f2fc7843ecd0a66adf821c170b50cf4571bf23a0ce0'
  reverts_with: '0xddafbaef'
  says: 'the same signature naming another holder reverts InvalidPermit: the signer must be the holder'
  for:
  - evidence-1
  - what
- id: nonce
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: nonces(address)(uint256)
  args:
  - '0xde53fe15401ec36fdcfb2210711348c54bbdefe5'
  is: 0
  says: the fresh signer's permit nonce is 0 at the block
  for:
  - evidence-1
- id: approve-ok
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1000
  from: '0xde53fe15401ec36fdcfb2210711348c54bbdefe5'
  is: true
  says: a direct approve call from a fresh account succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: gas-forward
  bytecode: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  has: 60208060805f60015afa
  says: the recovery is a staticcall to the precompile with all remaining gas
  for:
  - notes
- id: total-supply
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: totalSupply()(uint256)
  is: 1000
  says: the token's whole supply is 1000 base units
  for:
  - evidence-3
  - what
- id: bal-01
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: 1000
  says: address 0x1 holds all 1000 base units of the supply
  for:
  - evidence-3
  - what
- id: wl-on
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  data: '0x51fb012d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the whitelist flag read by deposits is set at the block
  for:
  - evidence-3
  - what
- id: deposit-revert
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: depositFor(address)
  args:
  - '0xde53fe15401ec36fdcfb2210711348c54bbdefe5'
  from: '0xde53fe15401ec36fdcfb2210711348c54bbdefe5'
  reverts_with: '0x42795477000000000000000000000000de53fe15401ec36fdcfb2210711348c54bbdefe5'
  says: a deposit from an account not whitelisted reverts DepositorNotWhitelisted
  for:
  - evidence-3
  - what
- id: paused
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  fn: owner()(address)
  is: '0x29ea4fbc4cd02cda44b867294ac3c4edf05f786d'
  says: the token's owner is this account
  for:
  - what
- id: safe-version
  call: '0x29ea4fbc4cd02cda44b867294ac3c4edf05f786d'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner answers as a Safe of version 1.4.1
  for:
  - what
- id: safe-threshold
  call: '0x29ea4fbc4cd02cda44b867294ac3c4edf05f786d'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two owner signatures
  for:
  - what
- id: wl-owner
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  data: '0x79586dd7000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000de53fe15401ec36fdcfb2210711348c54bbdefe5'
  from: '0x29ea4fbc4cd02cda44b867294ac3c4edf05f786d'
  is: 0x
  says: the owner can whitelist an account (setter 0x79586dd7)
  for:
  - what
- id: wl-fresh
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  data: '0x79586dd7000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000de53fe15401ec36fdcfb2210711348c54bbdefe5'
  from: '0xde53fe15401ec36fdcfb2210711348c54bbdefe5'
  reverts_with: '0x82b42900'
  says: the whitelist setter reverts Unauthorized for anyone but the owner
  for:
  - what
- id: wl-off-owner
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  data: '0xd6b0f484'
  from: '0x29ea4fbc4cd02cda44b867294ac3c4edf05f786d'
  is: 0x
  says: the owner can switch the whitelist off (0xd6b0f484)
  for:
  - what
- id: wl-off-fresh
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  data: '0xd6b0f484'
  from: '0xde53fe15401ec36fdcfb2210711348c54bbdefe5'
  reverts_with: '0x82b42900'
  says: switching the whitelist off reverts Unauthorized for others
  for:
  - what
- id: minter
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  data: '0xdaa1af73'
  is: '0x0000000000000000000000000715b070415c9982a13742b00273f24f70888392'
  says: the address fixed at deployment that may mint is this contract
  for:
  - what
- id: minter-code
  code: '0x0715b070415c9982a13742b00273f24f70888392'
  is: contract
  says: the address that may mint holds contract code
  for:
  - what
- id: mint-ok
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  data: '0x528c198a000000000000000000000000de53fe15401ec36fdcfb2210711348c54bbdefe500000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x0715b070415c9982a13742b00273f24f70888392'
  is: 0x
  says: a mint (0x528c198a) from that fixed address succeeds
  for:
  - what
- id: mint-fresh
  call: '0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e'
  data: '0x528c198a000000000000000000000000de53fe15401ec36fdcfb2210711348c54bbdefe500000000000000000000000000000000000000000000000000000000000003e8'
  from: '0xde53fe15401ec36fdcfb2210711348c54bbdefe5'
  reverts_with: '0x8febe2a80000000000000000000000000715b070415c9982a13742b00273f24f70888392'
  says: a mint from any other account reverts UnauthorizedAddress
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3c45f36, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant while the whitelist is on; the owner Safe or the fixed
    minter can reopen it; direct approve remains. PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok, permit-bad and approve-ok show ECDSA permit tied to the holder beside a direct approve; no-1271 rules out ERC-1271; dormant state read from supply, whitelist and owner checks"
  claims: "3b1474c8a43a2dea852928ed3f3cc29393d36110d25060e45d19271842272cbe"
related: []
---

## What happens

Holders approve by ECDSA-signed permit or by approve; an account with real code loses only permit. Permit is dormant: address 0x1 holds all 1000 base units, and deposits are whitelisted. Its owner, a two-signature Safe, can open deposits; a contract set at deployment can mint.

## Evidence

- [permit](https://etherscan.io/address/0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e#code) recovers the signer with ECDSA and requires it to be the named holder; a simulated permit from a fresh key succeeds.
- [approve](https://etherscan.io/address/0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e#code) sets the same allowance for the caller without a signature; a simulated call from a fresh account succeeds.
- [totalSupply](https://etherscan.io/address/0xf3c45f36f1b5f264dd0b72e0ac8d3a51d0c1c25e#code) is 1000 base units, all held by address 0x1; a deposit from an account that is not whitelisted reverts.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and from calls. permit (0xd505accf) checks the deadline, builds the EIP-712 digest over the domain (name Diva Ether Token, version 1, chain id, this address), recovers the signer by a staticcall to the ecrecover precompile that forwards all remaining gas, and requires the result to equal the owner argument, else it reverts InvalidPermit; it then bumps the nonce and writes the allowance. approve writes the same allowance for the caller. A fresh key's permit at nonce 0 succeeds at the block; the same signature naming another holder reverts. Under EIP-8151 an account with real code recovers nothing, so its permit reverts; an EIP-7702 delegation still recovers. The supply is 1000 base units held by address 0x1. depositFor reverts DepositorNotWhitelisted for an account not whitelisted, and the whitelist flag is set. The owner, a Safe 1.4.1 with threshold 2, can whitelist accounts (0x79586dd7) or switch the whitelist off (0xd6b0f484); both revert Unauthorized for others. The contract fixed at deployment can mint (0x528c198a); others get UnauthorizedAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: the precompile staticcall forwards all remaining gas.
- Ruled out: a path closed for good: the owner Safe can whitelist accounts or switch the whitelist off, and the fixed contract can mint, so holders can appear.
- Ruled out: the token is not paused at the block; approve from a fresh account succeeds, so the direct path stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
