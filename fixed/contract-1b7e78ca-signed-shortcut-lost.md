---
id: contract-1b7e78ca-signed-shortcut-lost
format: 2
title: Matrona holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only gasless permit approvals stop for a holder that moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  code: bytecode
  code_url: https://etherscan.io/address/0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf#code
  copies: 2
  family: 2fac413775120975e924fbae3762abc8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  data: '0xd505accf000000000000000000000000e932ab02724874d0ce6bedad6ac584129251dbf6000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cd14588242509d5d50ea41bcb5f808f6f8d5ddedac781abd77ab148c7a53783de231978428036798ef488f77f82d1f1816933e95d7364777700b0841e3b34ada2'
  is: 0x
  says: permit succeeds for a permit that the key of 0xe932ab02724874d0ce6bedad6ac584129251dbf6 signed for its own
    address
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cd14588242509d5d50ea41bcb5f808f6f8d5ddedac781abd77ab148c7a53783de231978428036798ef488f77f82d1f1816933e95d7364777700b0841e3b34ada2'
  reverts_with: '0x4b800e460000000000000000000000001635460b54a7dd2f8da4dab0447ea83fb2eaf7fb000000000000000000000000000000000000000000000000000000000000dead'
  says: permit compares the recovered address with the owner and reverts with ERC2612InvalidSigner when they differ
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  has: 855afa158015610ab4
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - what
- id: no-1271
  selector: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x369A0e33E4877817E9036F53d1dA10115D95FD4A'
  is: true
  says: a holder can set an allowance by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: 1,000 MATRONA are in circulation, held by the token's holders
  for:
  - notes
- id: pool-bal
  call: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: '830002182935228805976'
  says: about 830 MATRONA sit in the Uniswap v4 PoolManager, as pool liquidity
  for:
  - notes
- id: no-owner
  selector: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  fn: owner()
  absent: true
  says: the token has no owner function
  for:
  - notes
- id: no-mint
  selector: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  fn: mint(address,uint256)
  absent: true
  says: the token has no mint function; its supply is fixed
  for:
  - notes
- id: name
  call: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  fn: name()(string)
  is: Matrona
  says: the token's on-chain name is Matrona
  for:
  - what
- id: symbol
  call: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  fn: symbol()(string)
  is: MATRONA
  says: the token's symbol is MATRONA
  for:
  - what
- id: holder-bal
  call: '0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x369A0e33E4877817E9036F53d1dA10115D95FD4A'
  is: '167074124987889558243'
  says: about 167 MATRONA sit with the account 0x369a0e33e4877817e9036f53d1da10115d95fd4a
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b7e78ca, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: 0x369a…fd4a, holding 167 of the 1,000, is the creator (it sent the creation transaction
    and got about 991 at launch); the pool''s 830 back a launcher-seeded position whose owner is unread, so whose
    should be mixed or a question, not users (the card was edited after this answer)'
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Matrona (MATRONA), unverified: OpenZeppelin v5 ERC20Permit, ECDSA only, with no ERC-1271 path, no
    owner and no pause; approve still works directly. Candidate INFORMATIONAL PQ-19 from bytecode, live. Refuter
    objection resolved: whose users was wrong (the creator holds 167 of 1,000 and the pool position owner is unread),
    so whose is now an open question.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad calls at the block show a live ECDSA permit checked against the owner, isValidSignature is absent, and approve from a holder returns true"
  claims: "b08a4efe897e49429ae9262f85ea7574aefe02431951c61cabcf58536ce60b4d"
related: []
---

## What happens

The Matrona (MATRONA) token lets a holder grant an allowance with a permit signature that it checks with ECDSA against the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- The [token's code](https://etherscan.io/address/0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf#code) accepts a permit signed by the holder and reverts with ERC2612InvalidSigner when the signer is another address.
- The [same code](https://etherscan.io/address/0x1b7e78ca7a49fd227ef7e3f2928db815fb8e59cf#code) has a direct approve and no ERC-1271 call for holders with code.

## Reviewer notes

### Mechanism

Unverified bytecode (solc 0.8.30) with OpenZeppelin v5 ERC20Permit selectors (permit, nonces, DOMAIN_SEPARATOR, eip712Domain), the Permit typehash and OpenZeppelin's custom errors. permit checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer through the ecrecover precompile with all remaining gas (GAS STATICCALL at 0xaa4) and reverts with ERC2612InvalidSigner(recovered, owner) when they differ; there is no isValidSignature path. A permit signed by a throwaway key for its own address succeeds in a call at the block; the same signature with another owner reverts with that error. approve called by a holder sets the allowance with no signature. The code has no owner, mint or admin function; the fixed supply of 1,000 MATRONA sits with holders, about 830 in the Uniswap v4 PoolManager and about 167 with the account 0x369a0e33e4877817e9036f53d1da10115d95fd4a.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS then STATICCALL).
- Ruled out: the direct path being missing: approve called from a holder's own address returns true at the block.
- Ruled out: an operator who could move holders' tokens: no owner() or mint(address,uint256) selector in the code.
- Ruled out: copies: the dossier lists no other address in use with this code; the family's other address is not this card's.

### Questions

- Whose MATRONA is at stake? The creator 0x369a…fd4a still holds about 167 of the 1,000, and about 830 sit in the Uniswap v4 PoolManager as liquidity whose position owner has not been read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
