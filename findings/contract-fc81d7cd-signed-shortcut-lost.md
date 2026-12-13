---
id: contract-fc81d7cd-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: An account with real code loses only the gasless permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc81d7cd189508fd712382ddebca0ea256443cab'
  code: bytecode
  code_url: https://etherscan.io/address/0xfc81d7cd189508fd712382ddebca0ea256443cab#code
  copies: 36
  family: 1c7b9631a26409f99f116c40a5777ab4
  upgradeable: 'no'
  admin: '0x6dd1e15a5fa16943e65b5eb29e2a974bdf239cf2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve spenders by a direct call instead of permit.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xfc81d7cd189508fd712382ddebca0ea256443cab'
  has: 60019060a0016020604051602081039080840390855afa1580156119f357
  says: the permit signer is recovered by the ecrecover precompile with all gas forwarded
  for:
  - evidence-1
  - justification
  - what
- id: owner-check
  bytecode: '0xfc81d7cd189508fd712382ddebca0ea256443cab'
  has: 611370565b9050896001600160a01b0316816001600160a01b031614610cd0576040516325c0072360e11b
  says: permit reverts with ERC2612InvalidSigner unless the recovered address equals the owner
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0xfc81d7cd189508fd712382ddebca0ea256443cab'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: no ERC-1271 signature check is in the runtime code
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xfc81d7cd189508fd712382ddebca0ea256443cab'
  data: '0xd505accf00000000000000000000000065f1f7a3a985ac0a6932459932bac77a0d29c96a000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b25aaeb1413692e3f7340e1120cb26cf55cb4e7527eac1139764f67cf70e68e627ccf3b690ee141ceee884ac6b2d9ea1ec9faf64e4a70549eda345f65c7535437'
  is: 0x
  says: a permit signed by a fresh key for nonce 0 is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-bad
  call: '0xfc81d7cd189508fd712382ddebca0ea256443cab'
  data: '0xd505accf0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b25aaeb1413692e3f7340e1120cb26cf55cb4e7527eac1139764f67cf70e68e627ccf3b690ee141ceee884ac6b2d9ea1ec9faf64e4a70549eda345f65c7535437'
  reverts_with: '0x4b800e46'
  says: the same signature with another owner reverts with ERC2612InvalidSigner
  for:
  - evidence-2
  - what
- id: approve-code
  call: '0xfc81d7cd189508fd712382ddebca0ea256443cab'
  from: '0xfc81d7cd189508fd712382ddebca0ea256443cab'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  is: true
  says: an account that has code can still approve a spender by a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0xfc81d7cd189508fd712382ddebca0ea256443cab'
  fn: totalSupply()(uint256)
  is: 33686808935000000000000
  says: the token has a non-zero supply at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fc81d7cd, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: permit recovers with ecrecover and reverts unless the owner,
    with no ERC-1271 path; a test permit is accepted at the block and a direct approve works. Re-rated from LOW
    to INFORMATIONAL (PQ-19), a migration notice; a candidate at bytecode level. The set-aside recipe declined it,
    as something called it in the 90 days. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and reverts unless owner, no ERC-1271 (ecrecover, owner-check, no-1271); live (permit-ok, permit-bad); direct approve works from an account with code (approve-code)"
  claims: "737b84fe021e23bc8f0c9c02baef79febc0bcecbca8ce304f092f0da1552b373"
related: []
---

## What happens

This token takes approvals by an ECDSA-signed permit or by a direct approve call. Permit is live: a valid signature is accepted, and the same one for another owner is refused. An account with real code loses permit but can still approve directly; an EIP-7702 delegation still recovers.

## Evidence

- The [code](https://etherscan.io/address/0xfc81d7cd189508fd712382ddebca0ea256443cab#code) recovers the permit signer with ecrecover, reverts unless it is the owner, and has no ERC-1271 check.
- A fresh permit signature is accepted at the block, and the same signature for another owner is refused: [the contract](https://etherscan.io/address/0xfc81d7cd189508fd712382ddebca0ea256443cab).
- A direct approve succeeds from an account that has code: [the contract](https://etherscan.io/address/0xfc81d7cd189508fd712382ddebca0ea256443cab).

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit(address,address,uint256,uint256,uint8,bytes32,bytes32) (entry 0xd505accf, body at 0x0bac) reverts with ERC2612ExpiredSignature when block.timestamp > deadline, hashes the standard Permit struct (owner, spender, value, nonces[owner]++ in slot 7, deadline) under the EIP-712 domain (cached separator 0xd1e4...fad9, which equals the domain of name 'Coinlander HK 0007R', version 1, chain 1, this address), recovers it with precompile 1 forwarding all gas (0x19e4, after the low-s check), and reverts with ERC2612InvalidSigner unless the recovered address equals owner (0x0ca0). It then calls the internal _approve at 0x0d2e (owner and spender non-zero, allowance in slot 1, Approval event). approve(address,uint256) (0x095ea7b3, body 0x0515) calls the same _approve with msg.sender. Neither path reads a pause or frozen flag. totalSupply is non-zero at the block, so tokens exist that holders can approve. The code's other STATICCALL goes to a fixed external contract (selector 0x28603738) outside permit, not to the signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither the isValidSignature selector nor its shifted form 0x0b135d3f is in the runtime code, and the only other STATICCALL targets a fixed address, not the owner.
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards GAS, so the higher recovery cost under the change does not break it.
- Ruled out: a pause, frozen flag or cap on permit: the only guards are the deadline, the owner's nonce and the signer match; _approve, shared with approve, reads no flag (disassembly), and a fresh signature is accepted at the block.
- Ruled out: another party holding a signature it already acted on: the permit is checked in the same call that uses it, so this is a notice, not a rated re-check.
- Ruled out: a second recovery path: the code has one call to precompile 1, reached only from permit.
- Ruled out: a replay: the dossier lists none for this code, so nothing here rests on one.
- Ruled out: the other 35 addresses that run this code: this card is this address's own, and every read is at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
