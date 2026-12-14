---
id: contract-0d14e6d1-signed-shortcut-lost
format: 2
title: NoihoMonero holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2'
  name: "NoihoMonero"
  code: verified
  code_url: https://etherscan.io/address/0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2#code
  copies: 2
  family: 3988db80167554d2bdd210745013ef76
  upgradeable: 'no'
  admin: '0x20809f68d9e0d8d0046cd45df44abde0c87fa3b0'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2'
  fn: name()(string)
  is: NoihoMonero
  says: the token names itself NoihoMonero
  for:
  - what
- id: permit-sel
  selector: '0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - what
- id: permit-signer
  call: '0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2'
  data: '0xd505accf00000000000000000000000020809f68d9e0d8d0046cd45df44abde0c87fa3b000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ce7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da'
  reverts_with: '0x4b800e46000000000000000000000000d6eea3ae03d39a97f38c9a086730e6c73d2115bd00000000000000000000000020809f68d9e0d8d0046cd45df44abde0c87fa3b0'
  says: permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
- id: approve-call
  call: '0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x20809f68d9e0d8d0046cd45df44abde0c87fa3b0'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2'
  fn: owner()(address)
  is: '0x20809f68d9e0d8d0046cd45df44abde0c87fa3b0'
  says: the contract's owner
  for:
  - what
  - whose
- id: supply
  call: '0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: the token's supply on this chain
  for:
  - what
  - whose
- id: owner-balance
  call: '0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20809f68d9e0d8d0046cd45df44abde0c87fa3b0'
  is: '1000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d14e6d1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-19, candidate on unverified code. Refuter agreed; afterwards the action
    was reworded to tell holders, so it speaks to the team.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by simulated calls and reads: a permit signed by another key reverts with ERC2612InvalidSigner naming the recovered signer and the owner, a direct approve succeeds, no ERC-1271 selector is present, name() is NoihoMonero, and the owner holds the whole supply of 1e18. It stays a candidate on unverified code."
  claims: "256345042950761648f6fd7f563ed691f648c98ebeaf94a0e8b89d543d42c9ee"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ECDSA-only revert naming the recovered signer, the absent ERC-1271 selector and the direct approve are all checked at the block"
  claims: "6f200e56c16f0d1747cf94ebd3bd1e7bed000758ff152d1b9f1c2eac00118acb"
related: []
---

## What happens

The NoihoMonero token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At this date the contract's owner holds the whole supply.

## Evidence

- A [permit](https://etherscan.io/address/0x0d14e6d1b102c18ae470b5b1614c19afd2ebe3a2#code) signed by another key reverts naming the recovered signer and the owner; approve from the owner succeeds with no signature.

## Reviewer notes

### Mechanism

The code (15,001 bytes) was read from bytecode; it has the ERC-20 selectors, permit (0xd505accf), nonces, DOMAIN_SEPARATOR and eip712Domain, plus LayerZero OFT functions; endpoint() is 0x1a44076050125825900e736c501f859c50fe728c and token() is the address itself. permit checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with the ecrecover precompile and reverts with ERC2612InvalidSigner(signer, owner) unless it equals owner. A permit call at the block with a signature by private key 1 reverts with 0x4b800e46 carrying the recovered address 0xd6ee...15bd and the owner. The code holds no ERC-1271 selector, so a holder with real code has no signed path. approve from the owner returns true without a signature. owner() is 0x20809f68...3b0, which holds the entire supply of 1e18 base units (12 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e does not occur in the runtime code.
- Ruled out: a fixed gas amount: every STATICCALL in the disassembly takes its gas from the GAS opcode, the recovery included.
- Ruled out: a rated issue: the code has one ecrecover, inside permit; nothing is locked when permit stops for one holder.
- Ruled out: a project slug: nothing read names the team, so no project is set.
- Ruled out: one more address runs this code; its state is its own and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
