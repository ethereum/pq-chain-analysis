---
id: contract-583e8f25-signed-shortcut-lost
format: 2
title: Token holders lose the permit shortcut when their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder with real code can still approve directly; only the gasless permit route
  stops.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  code: bytecode
  code_url: https://etherscan.io/address/0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe30809fb9e8f5ff817f7763fd31634ec5087a0a4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 109
impact: liveness
action: Tell holders whose accounts take real code to approve directly; gasless permits stop for them.
evidence_level: bytecode
checks:
- id: code
  code: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  is: contract
  bytes: 5229
  says: the address runs 5,229 bytes of unverified code at the block
  for:
  - notes
- id: permit-selector
  selector: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit entry point is in the dispatch table
  for:
  - evidence-1
  - what
- id: approve-selector
  selector: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  fn: approve(address,uint256)
  says: a direct approve entry point stands beside the signed one
  for:
  - evidence-3
- id: recovery-gas
  bytecode: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  has: 60015afa
  says: the only recovery is called with all gas (push 0x01, GAS, STATICCALL)
  for:
  - evidence-1
  - what
- id: domain-separator
  bytecode: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  has: 6f3f07fb05ddab7e473ba5344e508525ec83e027dc944bc8529ba8c78b008bca
  says: the domain separator is a literal in the code, not a setting anyone can change
  for:
  - notes
- id: permit-typehash
  call: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit type hash is the standard EIP-2612 one
  for:
  - notes
- id: domain-call
  call: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x6f3f07fb05ddab7e473ba5344e508525ec83e027dc944bc8529ba8c78b008bca'
  says: the contract reports the domain separator the permit is built on
  for:
  - notes
- id: permit-live
  call: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  data: '0xd505accf0000000000000000000000003087586903a49ede4f089468098bb46a5b548399000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c3901e0c5008aede1ea37868a106775903da7d19c7e8478fd7c2b0ac572684a4c4f2c71a7a9793cf8b2228dab231597a9a02cd2f8bdb3dd3cf6e17a3d0ace33f1'
  is: 0x
  says: a permit signed for a fresh account is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-owner
  call: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000c0ff000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c3901e0c5008aede1ea37868a106775903da7d19c7e8478fd7c2b0ac572684a4c4f2c71a7a9793cf8b2228dab231597a9a02cd2f8bdb3dd3cf6e17a3d0ace33f1'
  reverts_with: 'MorphoVault: invalid signature'
  says: the recovered address must equal the owner in the call, or the permit reverts
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: permit-deadline
  call: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  data: '0xd505accf0000000000000000000000003087586903a49ede4f089468098bb46a5b548399000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000000000001bd04983870cf64c2577a15958e9d902f60b6fd9bb0d1d327930791bee4b1278ac3a9818ae6c35868863468d47341d8d0a51f0966704eedc6cdc20d597152ff115'
  reverts_with: 'MorphoVault: expired'
  says: a permit past its deadline is refused, so the deadline is the time gate
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x3087586903a49ede4f089468098bb46a5b548399'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same account can still approve by a direct call at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000000000'
  says: the token has a total supply of 1e33 base units (1,000,000,000,000,000 with 18 decimals)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-583e8f25, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: supply (a check''s says, not a card sentence): it says the token has 1,000,000 with 18 decimals,
    but totalSupply() is 1e33 = 1,000,000,000,000,000 tokens at 18 decimals (the card was edited after this answer)'
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token (5,229 bytes) whose permit (selector 0xd505accf) is its only recovery, given
    GAS, requiring the recovered address to equal the owner argument and reverting ''MorphoVault: invalid signature''
    otherwise; no ERC-1271 call exists, and a direct approve stays open. A holder loses only the gasless route,
    and only by moving its own account to real code: re-rated LOW to INFORMATIONAL (migration notice, PQ-19), a
    candidate on bytecode evidence. Path live at the block (a fresh signature is accepted, an expired one and a
    wrong owner refused). Refuter agreed; I corrected the one check whose says text gave the supply wrong (1e33
    base units, not 1,000,000) and re-submitted; the card is checked with verify_card.py (accept) after that change.'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: 0xd505accf is permit, its only STATICCALL is to 0x01 with GAS, the result must equal the owner argument; fresh signature accepted and wrong-owner/expired refused at the block; approve returns true"
  claims: "fd49e055463d9727aa25ded576fee3030538beac8346a65d00ab3c57cea8f033"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every shown claim is settled by checks re-run at the block: permit (0xd505accf) recovers with an all-gas STATICCALL to the ecrecover precompile and requires the recovered address to equal the owner argument (permit-owner reverts 'MorphoVault: invalid signature'), the deadline is the only window (permit-deadline), a fresh signature is accepted so the path is live (permit-live), and the direct approve returns true (approve-direct), which is what the card says remains."
  claims: "fd49e055463d9727aa25ded576fee3030538beac8346a65d00ab3c57cea8f033"
related: []
---

## What happens

Holders approve a spender by signature; the token recovers the signer and requires it to be the owner. An account that takes real code loses that path, since the recovery returns nothing, but can still approve directly. It is live at the block: a fresh signature is accepted, an expired one refused.

## Evidence

- [Code page](https://etherscan.io/address/0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5#code): selector 0xd505accf gives the recovery all gas and reverts with MorphoVault: invalid signature unless the recovered address is the owner named in the call.
- [Code page](https://etherscan.io/address/0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5#code): a permit signed for a fresh account is accepted at block 26,438,999, while the same signature under another owner's name reverts.
- [Code page](https://etherscan.io/address/0x583e8f25ed9e05eeb482d975884daf8cfb85d0f5#code): approve from that same account returns true at the block, so the direct path stays open.

## Reviewer notes

### Mechanism

Dispatch entry 0x20b for selector 0xd505accf. It checks block.timestamp <= deadline (0x245-0x248) and reverts MorphoVault: expired; reads nonces[owner] (mapping slot 1, 0x25b-0x263); builds the EIP-2612 digest from the literal domain separator 0x6f3f07fb05ddab7e473ba5344e508525ec83e027dc944bc8529ba8c78b008bca and the literal Permit typehash 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9; STATICCALLs 0x01 with GAS (0x34e-0x351, 0x80 return size); masks the returned word to an address and compares it with the owner argument (0x357-0x35d); a mismatch reverts MorphoVault: invalid signature (0x399). It then increments the nonce and jumps to 0x1350, which stores allowance[owner][spender] (mapping slot 3) and logs Approval. approve (0x095ea7b3, 0xd8a) takes the spender from calldata and calls the same 0x1350 with msg.sender as owner. The constant domain separator equals the EIP-712 domain of name Morpho Vault, version 1, chain 1 and this address (computed off chain). The only STATICCALL in the code is this recovery. The token's total supply is 1,000,000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount for the recovery: the code's only STATICCALL is preceded by GAS at 0x350, so all gas is forwarded and the recovery is not capped.
- Ruled out: A second signed entry: the dispatch table holds 30 selectors and the only call to the precompile 0x01 is inside permit.
- Ruled out: An ERC-1271 fallback: permit compares the recovered address with the owner argument and never calls the owner's code.
- Ruled out: That the act needs the signature: approve from the same test account (0x3087586903a49ede4f089468098bb46a5b548399, no code, nonce 0 at the block) returns true at the block.
- Ruled out: A replay of a real transaction: the dossier holds none for this code, so the card rests on the code and the calls above.
- Ruled out: Copies: one address runs this code, so this card is about this address alone.

### Questions

- Has any transaction ever called permit at this address? Only event logs answer that; the card judges the path live from the code and the calls, not from its use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
