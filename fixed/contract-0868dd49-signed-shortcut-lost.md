---
id: contract-0868dd49-signed-shortcut-lost
format: 2
title: FABRIC holders whose accounts take real code lose permit; approve stays
status: candidate
severity: INFORMATIONAL
justification: Only a signed shortcut is lost when a holder moves to real code; approve gives the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  code: bytecode
  code_url: https://etherscan.io/address/0x0868dd4934efce9b7116405d90fb2aaf9aff7874#code
  copies: 2
  family: 44802628a551d51daf64829dee61e13f
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly from a holder account that moves to real code; permit accepts only an ECDSA signature.
evidence_level: bytecode
checks:
- id: typehash
  bytecode: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the standard EIP-2612 Permit typehash
  for:
  - what
- id: ecdsa-call
  bytecode: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  has: 52869160809060015afa156104fe57
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-permit
  bytecode: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  has: 4641425249433a20626164207065726d6974
  says: 'permit reverts with FABRIC: bad permit when the recovered address is not the owner'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  bytecode: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  has: 335f5284526001600160a01b03835f20921691825f52845280835f205582519081527f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925
  says: approve writes the caller's allowance and emits Approval with no other check
  for:
  - action
  - justification
  - what
- id: no-owner
  selector: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - what
- id: no-pause
  selector: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: supply
  call: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1,000,000,000 tokens of 18 decimals
  for:
  - evidence-2
  - what
  - whose
- id: deployer-balance
  call: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc36287ad04dd7145bcb7f77a76eb49290200526d'
  is: '1000000000000000000000000000'
  says: the deployer holds the whole supply
  for:
  - evidence-2
  - what
  - whose
- id: deployer-nonce
  call: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  fn: nonces(address)(uint256)
  args:
  - '0xc36287ad04dd7145bcb7f77a76eb49290200526d'
  is: '0'
  says: the deployer has never used permit
  for:
  - what
- id: mint
  logs: '0x0868dd4934efce9b7116405d90fb2aaf9aff7874'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26312614
  to: 26312614
  has: c36287ad04dd7145bcb7f77a76eb49290200526d
  says: the mint at block 26,312,614 sent the supply to the deployer
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0868dd49, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FABRIC (unverified): permit accepts only ECDSA recovering the owner, no ERC-1271; approve sets
    the same allowance. Live, unused (deployer holds the supply). Migration notice: INFORMATIONAL (PQ-19), from
    LOW. Refuter agreed. Candidate: bytecode only.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "310452f6a8150ff3962dcd4099fdf3d00fa8c89c4340694b5d7564a2bccaf327"
related: []
---

## What happens

FABRIC's permit sets an allowance only if an ECDSA signature recovers the owner. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works. Permit has no pause switch but is unused: the deployer holds every token, permit nonce 0.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x0868dd4934efce9b7116405d90fb2aaf9aff7874#code) recovers the permit signer with ECDSA, reverts "FABRIC: bad permit" on a mismatch, and has no ERC-1271 call.
- The [mint transaction](https://etherscan.io/tx/0xeeb6185bc73f248d1123f36ec688c2b354872adedc271250c18259eb2e0956b4) gave the whole supply of 1,000,000,000 FABRIC to the deployer, which still holds it.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. permit (0xd505accf, from offset 0x31c) checks the deadline against block.timestamp, increments nonces[owner], hashes the standard Permit typehash under the domain separator with 0x1901, and calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x458). It then requires the recovered address to be nonzero and equal to the owner, else it reverts with "FABRIC: bad permit"; on success it writes the allowance and emits Approval. There is no ERC-1271 call and no code-size branch. approve (0x095ea7b3, offset 0xad0) writes allowance[msg.sender][spender] with no other check. Transfers ask an external registry (0xbe66a5fd...3f80) whether the sender is held; that does not touch permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: the isValidSignature selector 0x1626ba7e is absent from the code.
- Ruled out: A fixed gas amount for the recovery: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks under the change with nobody migrating.
- Ruled out: A pause or owner switch on permit: owner() and paused() selectors are absent and permit's path checks only the deadline, nonce and signature.
- Ruled out: Use of permit: the only Transfer the address has emitted in blocks 26,311,000 to 26,438,999 (read in 2,000-block windows) is the mint at block 26,312,614; the deployer's permit nonce is 0. Another account could have called permit without tokens, which the nonce of the deployer does not rule out.
- Ruled out: Copies: the study counts one more address with this code; it is not named in the dossier and was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
