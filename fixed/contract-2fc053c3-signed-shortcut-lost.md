---
id: contract-2fc053c3-signed-shortcut-lost
format: 2
title: QI Coin holders lose permit once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses the signed approval; the direct approval
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  code: bytecode
  code_url: https://etherscan.io/address/0x2fc053c34dea05c8116842bacfc3229981933fe5#code
  copies: 7
  family: a7081a5c113dbc7fae4d0c45e2826ac4
  upgradeable: 'no'
  admin: '0x75e01c83830a54e0a833ccd2846ee9c15e02bf87'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve on chain before their account takes real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: name
  call: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  fn: name()(string)
  is: QI Coin
  says: the token names itself QI Coin at this address
  for:
  - what
- id: sel-transfer
  selector: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  fn: transfer(address,uint256)
  says: the code has the ERC-20 transfer function
  for:
  - what
- id: sel-balanceof
  selector: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  fn: balanceOf(address)
  says: the code has the ERC-20 balanceOf function
  for:
  - what
- id: sel-permit
  selector: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - what
- id: sel-approve
  selector: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
- id: typehash
  bytecode: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the EIP-712 Permit typehash is in the code
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-valid
  call: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bb9d3718575e6b5dc5898582012f2ee6baf56613cfd8b75ccf4703802ecfc55ad04c313e5a423efcec9f5b4cc7302909032cf6d3665ef090e5ce21220e1f8ab13'
  is: 0x
  says: a permit signed by a fresh key over the contract's own domain separator is accepted
  for:
  - evidence-1
  - what
- id: permit-owner
  call: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001baafe1f0a52c71783265b4319f1aef6fc9c944f3b257f7418115f641e456be1781e6dc98513e7cab5b181f3aa9336dc7168d7a28d758f5def5bd5351d6e0c3d0c'
  reverts_with: '0x4b800e460000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000001111111111111111111111111111111111111111'
  says: the same signature naming another account reverts as an invalid signer, with the recovered address and the
    named account
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve from a plain account sets its own allowance and returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  fn: totalSupply()(uint256)
  is: 30000000000000000000000
  says: the token has a 30,000 supply at the block
  for:
  - what
- id: gas-all
  bytecode: '0x2fc053c34dea05c8116842bacfc3229981933fe5'
  has: '0x5afa'
  says: the code's only static call forwards all gas to the recovery
  for:
  - notes
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address when the recovered account has real code
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fc053c3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QI Coin''s ERC-2612 permit recovers the signer with ECDSA and requires it to equal the named
    account, and the 8,467 bytes hold neither ERC-1271 selector, so a holder whose account takes real code loses
    only the signed approval while approve stays open (it sets the caller''s own allowance and returns true). Re-rated
    LOW to INFORMATIONAL (migration notice, PQ-19). Live: not paused, a freshly signed permit is accepted at the
    block, and the token has a 30,000 supply. Unverified code, so the card is a candidate judged from bytecode.
    The header''s 7 copies are the study family''s size, not this code''s; the card says so. Refuter agreed; no
    corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode's permit recovers with ECDSA, has no ERC-1271 selector, accepts a fresh signature and rejects a wrong named account, while approve sets the caller's allowance directly."
  claims: "4fd47a3ec224b6141fe9b250822b4a90c46f7e38d66f31770712622a35fc8ec2"
related: []
---

## What happens

QI Coin is an ERC-20 token. A holder approves a spender by signing a permit or calling approve. Permit recovers the signer with ECDSA and needs it to be the named account. A holder whose account takes real code loses the permit; a direct approve still works, and an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0x2fc053c34dea05c8116842bacfc3229981933fe5#code) accepts a freshly signed permit for the account that signed it and refuses it when another account is named; the code has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x2fc053c34dea05c8116842bacfc3229981933fe5#code) sets the caller's own allowance with no signature and returns true.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) returns no address when the recovered account has real code.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) builds the EIP-712 digest from DOMAIN_SEPARATOR() and the Permit typehash, then calls the recovery precompile at 0x01 through the code's only static call, forwarding all gas. It reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address is not the owner argument, and with ERC2612ExpiredSignature for a past deadline; a valid signature returns without error. approve (selector 0x095ea7b3) sets msg.sender's allowance with no signature and returns true. Neither isValidSignature selector is in the code, so a contract account is never asked. The token is not paused and names itself QI Coin.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or other code-aware path for a holder with code: neither isValidSignature selector is in the runtime code, and a permit naming a different account reverts with the recovered address in ERC2612InvalidSigner.
- Ruled out: a fixed gas amount for the recovery: the code's only static call forwards all gas (GAS immediately before STATICCALL), so the recovery is not capped at 3,000.
- Ruled out: a closed or dormant signed path: paused() is false and a freshly signed permit succeeds at the block.
- Ruled out: a second signed function: the ABI read from the code has one signature-taking function, permit; approve and transferFrom act for msg.sender without a signature.
- Ruled out: another party holding a signature the contract checks later: permit is checked and used in the same call, so this is a notice, not a rated re-check.
- Ruled out: the header's seven copies: that count is the study family's size, and the study's code-family table maps seven different code hashes to that family, so the seven addresses do not share this code; this card is this address's alone.
- Ruled out: an unused token: totalSupply() is 30,000 at the block, so holders exist even though the header's 90-day read found no calls.
- Ruled out: a replay: the dossier holds no replay of a transaction of this contract, so nothing is claimed about a real transaction failing under the change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
