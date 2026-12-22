---
id: gkton-c75c2ec6-signed-shortcut-lost
format: 2
title: gKTON permit and signed delegation stop when an account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct calls remain, so nothing locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  name: gKTON
  code: verified
  code_url: https://etherscan.io/address/0xc75c2ec60bf276b8c0a5af129114e344bbd93f14#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve and delegate directly once the account takes real code; permit and signed delegation stop then.
evidence_level: bytecode
checks:
- id: name
  call: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: name()(string)
  is: Governance KTON
  says: the token names itself Governance KTON
  for:
  - name
  - what
- id: symbol
  call: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: symbol()(string)
  is: gKTON
  says: the token's symbol is gKTON
  for:
  - name
- id: underlying
  call: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: underlying()(address)
  is: '0x9f284e1337a815fe77d2ff4ae46544645b20c5ff'
  says: the token's underlying is KTON at 0x9f284e1337a815fe77d2ff4ae46544645b20c5ff
  for:
  - what
- id: supply
  call: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: totalSupply()(uint256)
  is: 0
  says: no gKTON exists at the block
  for:
  - justification
  - what
- id: kton-balance
  call: '0x9f284e1337a815fe77d2ff4ae46544645b20c5ff'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  is: 0
  says: the token holds no KTON at the block
  for:
  - justification
  - what
- id: permit-sel
  selector: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the ERC-2612 permit entry point
  for:
  - what
- id: delegatebysig-sel
  selector: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the signed delegation entry point
  for:
  - what
- id: approve-sel
  selector: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: approve(address,uint256)
  says: the direct approval path exists beside permit
  for:
  - notes
- id: delegate-sel
  selector: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: delegate(address)
  says: the direct delegation path exists beside delegateBySig
  for:
  - notes
- id: permit-typehash
  bytecode: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the runtime code hashes the standard ERC-2612 permit struct
  for:
  - evidence-1
  - what
- id: delegation-typehash
  bytecode: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  has: '0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf'
  says: the runtime code hashes the standard delegation struct with delegatee, nonce and expiry
  for:
  - what
- id: invalid-signer-err
  bytecode: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  has: '0x4b800e46'
  says: the runtime code carries the invalid-signer error that names the recovered signer and the owner
  for:
  - evidence-1
- id: erc1271-absent
  bytecode: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  has: '0x1626ba7e'
  absent: true
  says: no ERC-1271 isValidSignature selector appears in the runtime code
  for:
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 1099511627776
  - 28
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x1a5161493c80c6d2f73616abbfb1fae47118b5031c4672224febfb3b9ccb29dc'
  says: a valid permit signature from a codeless key succeeds today
  is: null
  for:
  - evidence-2
  - justification
- id: permit-mismatch
  call: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 1099511627776
  - 27
  - '0xf9308a019258c31049344f85f89d5229b531c845836f99b08601f113bce036f9'
  - '0x74c5c413a4c6abe06c860c98cbab34cd523a4a3994438821cb61cc859754642a'
  reverts_with: '0x4b800e46'
  says: a signature that recovers a different address reverts naming that signer and the owner named in the call
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: the direct approval works without a signature
  for:
  - action
  - justification
  - what
- id: delegate-ok
  call: '0xc75c2ec60bf276b8c0a5af129114e344bbd93f14'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: the direct delegation works without a signature
  is: null
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c75c2ec6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the stated name ''gKTON'' is the token''s symbol; the chain''s name() at the block is
    ''Governance KTON'' (the card''s own check says the token names itself Governance KTON) - state the name from
    the chain and keep gKTON as the symbol (the card was edited after this answer)'
- who: reader-102, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: refuter''s only objection (name) resolved: contract.name holds an identifier only (build.py
    NAME regex), the chain''s name() ''Governance KTON'' does not fit it, so the card keeps the chain-read symbol
    ''gKTON'' backed by its symbol check. Author and refuter agree on the mechanism: permit and delegateBySig use
    one plain ecrecover with no ERC-1271 path, direct approve/delegate survive, nothing held at block.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the two signed paths share one ecrecover with no ERC-1271 selector in the runtime, the mismatch revert names signer and owner, direct approve and delegate succeed, and the card states dormancy and its unexecuted fork-engine step as open questions rather than claims."
  claims: "d6bb911cd2deab1c81c6a6ef9171455fe15a67ce24ac4acc82dbb06724e95400"
related: []
---

## What happens

gKTON, a governance token wrapping KTON, had no supply at the block; a holder can approve by a gasless permit or move its votes by a signed delegation. A holder whose account takes real code loses both signed paths; approve and delegate still work, and nothing holds value, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0xc75c2ec60bf276b8c0a5af129114e344bbd93f14#code) reverts naming the recovered signer and the owner when they differ, and carries the standard permit hash.
- No [ERC-1271 selector](https://etherscan.io/address/0xc75c2ec60bf276b8c0a5af129114e344bbd93f14#code) appears in the runtime, and a valid signature from a codeless key is accepted.

## Reviewer notes

### Mechanism

Unverified runtime, read as bytecode (11,334 bytes). permit(owner, spender, value, deadline, v, r, s) reverts past the deadline, hashes the standard ERC-2612 permit struct with the owner's stored nonce and the stored domain separator, recovers with one ecrecover staticcall that forwards all remaining gas, and reverts with an invalid-signer error naming the recovered address and the owner when they differ; on a match it sets spender's allowance. delegateBySig(delegatee, nonce, expiry, v, r, s) does the same with the standard delegation struct, spends the recovered signatory's nonce and moves the signatory's votes to the delegatee. A wrong-but-recoverable signature reverts naming signer and owner (eth_call at the block), and a valid signature from a codeless key succeeds. The change makes the precompile answer nothing for an account with real code; with no ERC-1271 fallback in the runtime, both signed paths then revert for such an account. The precompile-replacement simulation could not be executed here (the gateway's node ignores an eth_call state override), so that consequence rests on the code and the study's change, not on an executed mock. The same acts stay open without a signature: approve and transferFrom set the allowance from the caller, delegate moves the caller's own votes. depositFor and withdrawTo wrap and unwrap KTON and reject the token itself as recipient. No owner, pause or minter function exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path beside ECDSA: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears in the runtime.
- Ruled out: No fixed gas on the recovery: the ecrecover staticcall is preceded by a GAS push (all remaining gas), so the fixed-gas issue does not apply.
- Ruled out: No real transaction shows the effect: the dossier lists no replay and no traced transactions for this address, so the change's consequence is reasoned from the code, not executed.
- Ruled out: The one call in the 90 days before the block (block 26,339,472) was not traced, so no sentence rests on it.
- Ruled out: Not a proxy and not upgradeable: the runtime shows no delegatecall and the dossier reads no proxy; no admin can change the code.
- Ruled out: depositFor and withdrawTo reject the token itself as recipient (eth_call probes revert with an address-carrying error).

### Questions

- Which team runs this token: the code and the chain name no project, and the single call in the 90 days before the block does not show who uses it.
- What the one transaction in the 90-day window (block 26,339,472) did: whether permit or delegateBySig were ever used is unknown.
- Whether permit or delegateBySig from an account with real code reverts under the change, run on the study's fork engine: no replay of this address is in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
