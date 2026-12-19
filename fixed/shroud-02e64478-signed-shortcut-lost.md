---
id: shroud-02e64478-signed-shortcut-lost
format: 2
title: SHROUD holders with real-code accounts lose permit, keep direct approve
status: candidate
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder whose account takes real code loses the signed approval and keeps the
  direct one.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  name: Shroud
  project: shroud
  code: bytecode
  code_url: https://etherscan.io/address/0x02e64478b32bc2a075d598e8981dbd89f76bb6e9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell holders that once an account takes real code, permit stops for it; the holder can still approve directly
  from that account.
evidence_level: bytecode
checks:
- id: name
  call: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  fn: name()(string)
  is: Shroud
  says: the token's name, read from the chain
  for:
  - name
  - what
- id: symbol
  call: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  fn: symbol()(string)
  is: SHROUD
  says: the token's symbol, read from the chain
  for:
  - what
- id: url
  call: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  data: '0x0c55699c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001c68747470733a2f2f782e636f6d2f5368726f75645f5072697661637900000000'
  says: a metadata function returns the project's own page, x.com/Shroud_Privacy
  for:
  - project
- id: typehash
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit builds the EIP-2612 digest over the named owner, spender, value, nonce and deadline
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x60015afa'
  says: the recovery is a static call to the signature-recovery precompile with all remaining gas forwarded (PUSH1
    0x01, GAS, STATICCALL)
  for:
  - justification
  - what
- id: invalidsigner
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x6325c00723'
  says: the invalid-signer error compiled in its pre-shifted shape; the live call below returns its unshifted selector
  for:
  - evidence-1
  - what
- id: livecheck
  call: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c98bbd9b2e2f07c72e3a300be567f45cec21cf260b7a6ecc9a7c007e68508cbc8645f183c0a45ba11c247a344b1d1243360d77bd6112f57f80772df3f8023a65a'
  reverts_with: '0x4b800e46'
  says: a live permit call whose signature recovers another key reverts with the invalid-signer error naming the
    recovered address and the owner
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd4059b5d135c750dcdac845921606eb47f640be34a3c791ee9f2a3527972e5f74d92afd71b981943e4247c6bd63260a0d24c3b7b0cbab24053c8987d21e0b881'
  is: 0x
  says: a live permit whose signature recovers the owner named in the call succeeds at the block, from a caller
    that is not the owner
  for:
  - what
- id: approve
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x6024359033610e1056'
  says: the direct approve entry loads from calldata with CALLER and jumps into the same approval code permit enters
  for:
  - action
  - justification
  - what
- id: shared
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x6103249350610e1056'
  says: after the owner check passes, permit jumps into the same approval code the direct approve enters
  for:
  - notes
- id: erc1271
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x1626ba7e'
  absent: true
  says: 'the ERC-1271 selector appears in the code in neither compiled shape: this plain constant, and the pre-shifted
    form below'
  for:
  - notes
- id: erc1271-oz56
  bytecode: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  has: '0x630b135d3f6001e1'
  absent: true
  says: the selector's pre-shifted compiled shape (PUSH4 0x0b135d3f, PUSH1 0xe1, then a shift) is absent too
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  is: '0'
  says: the contract holds no ETH at the block, backing the header's value line
  for:
  - notes
- id: shroud-zero
  call: '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x02e64478b32bc2a075d598e8981dbd89f76bb6e9'
  is: '0'
  says: the token contract holds none of itself at the block, backing the header's value line
  for:
  - notes
- id: delegation
  ref: https://github.com/skylenet/pq-chain-analysis/blob/050d5f5c2854d40da2f3f51a61ff33d8404732f2/studies/eip-8151-impact/README.md
  says: 'the study''s own description of the change: the precompile still answers an account whose code is a 7702
    delegation'
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02e64478-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SHROUD (unverified 4,031-byte runtime, bytecode evidence, so the card files as candidate): the
    EIP-2612 permit recovers the signer with a single all-gas ecrecover and requires it to equal the holder named
    in the call, so a holder whose account takes real code loses permit while the direct approve (the same allowance
    write, no gate) keeps working — PQ-19, INFORMATIONAL (the row was LOW): the migration-notice shape, nothing
    locked. The mechanics are backed by runtime-bytecode patterns (the typehash, the pre-shifted ERC2612InvalidSigner
    selector 0x6325c00723, the single 60015afa precompile call) plus an executed mismatch revert returning 0x4b800e46;
    the refuter''s own executed permit for the named owner succeeded at the block, so the signed path is open and
    the comparison is not against the caller. Project shroud and the name rest on chain reads only (name(), symbol(),
    and a metadata call returning the project''s X profile); no verified source or explorer label exists. Refuter
    agreed with no objections (its own disassembly: one all-gas staticcall, the recovered-address compare, no ERC-1271,
    no EXTCODESIZE branch, no delegatecall); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is settled by re-run checks: a live permit reverts 0x4b800e46 for a wrong signer, succeeds for the named owner from another caller, and shares approve's allowance code, the PQ-19 shape."
  claims: "2f1cb6d878b060d1ac1524163b4d03a159ddfd7629449ca4f19769dd3642d2e5"
related: []
---

## What happens

The SHROUD token lets a holder approve a spender by permit signature instead of a transaction. Permit recovers the signer and reverts unless it is the holder named in the call. A holder whose account takes real code loses permit and keeps the direct approve; an EIP-7702 delegation still permits.

## Evidence

- [The token's code](https://etherscan.io/address/0x02e64478b32bc2a075d598e8981dbd89f76bb6e9#code) recovers the signer in permit and reverts with an invalid-signer error when it differs from the holder named in the call.
- [What the change does](https://github.com/skylenet/pq-chain-analysis/blob/050d5f5c2854d40da2f3f51a61ff33d8404732f2/studies/eip-8151-impact/README.md): the signature-recovery precompile stops answering an account holding real code; a 7702 delegation still gets an answer.

## Reviewer notes

### Mechanism

Permit (selector 0xd505accf) checks the deadline against the block timestamp, then increments the nonce stored for the owner named in the call and builds the EIP-712 digest over the permit typehash 0x6e71edae...6126c9 with that owner, the spender, the value, the nonce and the deadline. It recovers the signer through the runtime code's only static call, to the signature-recovery precompile, with all remaining gas forwarded (bytes 60015afa: PUSH1 0x01, GAS, STATICCALL). The recovered address is compared with the owner argument; a difference reverts with the invalid-signer error (0x4b800e46, compiled pre-shifted as PUSH4 0x25c00723 before the left shift), and a match jumps into the same allowance-writing code that the direct approve entry reaches with the caller as owner. Under the change, an account holding real code gets no answer from the precompile, so permit reverts for that holder; the account itself can still call approve. An EIP-7702 delegation keeps its answer. The direct approve path has no pause or role gate before the allowance write. Calldata that lost a hex digit misaligns the arguments and reverts with no data at a uint8 check on v, before the deadline check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders whose accounts have code: the selector appears in the 4,031 bytes in neither compiled shape, the plain constant nor the pre-shifted form the current compiler emits (PUSH4 0x0b135d3f, PUSH1 0xe1, then a left shift) (checks erc1271, erc1271-oz56).
- Ruled out: A second signed path: the 4,031 bytes hold one static call, the recovery inside permit, and no delegatecall; approve and transfer reach the shared allowance code without it (disassembly).
- Ruled out: A fixed gas amount on the recovery: the precompile call forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL), so recoveries do not starve under the change's higher cost.
- Ruled out: The comparison being with the caller rather than the named owner: a permit signed for the owner named in the call by a different caller succeeded at the block (check permit-ok).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
