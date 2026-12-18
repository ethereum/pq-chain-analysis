---
id: wjuno-ac083fc4-signed-shortcut-lost
format: 2
title: Permit recovers the signer address and compares it with the owner
status: candidate
severity: INFORMATIONAL
justification: Permit recovers an ECDSA address, and the direct approve call is declared in the same code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  name: WJUNO
  code: verified
  code_url: https://etherscan.io/address/0xac083fc4b9569e398e4d40afc26f3cf23f599703#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc776881dad4fb6018552f6e1727473a07bf39a6b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  file: src/WJUNO.sol
  says: the contract declaration line
  has: contract WJUNO is ERC20, Ownable, IWJUNO {
  line: 11
  for:
  - name
- id: permit-head
  source: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  file: lib/solady/src/tokens/ERC20.sol
  says: the permit function header
  has: function permit(
  line: 389
  for:
  - notes
- id: permit-body
  source: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  file: lib/solady/src/tokens/ERC20.sol
  says: the permit body calls address 1 with the hash, v, r and s
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  lines:
  - 389
  - 469
  for:
  - what
- id: permit-note
  source: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  file: lib/solady/src/tokens/ERC20.sol
  says: the library's own note names the ecrecover precompile for permit
  has: The `permit` function uses the ecrecover precompile (0x1).
  line: 14
  for:
  - justification
  - what
- id: permit-compare
  source: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  file: lib/solady/src/tokens/ERC20.sol
  says: the returned address is compared with the owner argument, else the call reverts
  has: if iszero(eq(mload(returndatasize()), owner)) {
  line: 454
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  file: lib/solady/src/tokens/ERC20.sol
  says: permit reverts when the block timestamp is above the deadline
  has: if gt(timestamp(), deadline) {
  line: 415
  for:
  - notes
- id: permit-store
  source: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  file: lib/solady/src/tokens/ERC20.sol
  says: permit stores the value in the allowance slot of owner and spender
  has: sstore(keccak256(0x2c, 0x34), value)
  line: 463
  for:
  - notes
- id: approve-head
  source: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  file: lib/solady/src/tokens/ERC20.sol
  says: the approve function header
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  line: 186
  for:
  - evidence-1
  - justification
- id: approve-store
  source: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  file: lib/solady/src/tokens/ERC20.sol
  says: approve stores the amount in the allowance slot of the caller and spender
  has: sstore(keccak256(0x0c, 0x34), amount)
  line: 203
  for:
  - notes
- id: no-1271
  bytecode: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  absent: true
  says: the runtime code does not contain the ERC-1271 selector
  has: 1626ba7e
  for:
  - what
- id: supply
  call: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: nonce
  call: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  fn: nonces(address)(uint256)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: '0'
  says: the nonce of a throwaway owner key reads 0
  for:
  - notes
- id: permit-valid
  call: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  says: permit with a valid signature of a throwaway key returns
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c2e0f6adb07c4b6b0f5b3418f1b6658119f6e5b789126d798339b603ed8a81e4c17028b064753b1270c1a7eb2e3df608a4af57c9f54a933f7b4996c06715824ae'
  is: ''
  for:
  - what
- id: permit-changed
  call: '0xac083fc4b9569e398e4d40afc26f3cf23f599703'
  says: the same call with a changed value reverts with the invalid-permit error
  reverts_with: '0xddafbaef'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000003e9ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c2e0f6adb07c4b6b0f5b3418f1b6658119f6e5b789126d798339b603ed8a81e4c17028b064753b1270c1a7eb2e3df608a4af57c9f54a933f7b4996c06715824ae'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xac083fc4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers an ECDSA address, and the direct approve call is declared
    in the same code. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit calls address 1 (line 448) with the library note naming ecrecover, the owner comparison has its own check (454), approve has header and store checks, no-1271 is a bytecode absence, supply and permit valid/changed calls match. Unread parts (approve not overridden, a second signed function) are stated as open questions of a candidate."
  claims: "6d4c45057eb0b1c7de95a5bebd282fe7179b937c542b48b208f0d73efda01fd1"
related: []
---

## What happens

Its permit recovers the signer with the ecrecover precompile and compares the result with the owner argument. The runtime code does not contain the ERC-1271 selector. Total supply reads 0; a valid permit returns and one with a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0xac083fc4b9569e398e4d40afc26f3cf23f599703#code) recovers the signer and compares it with the owner argument; approve is declared beside it.

## Reviewer notes

### Mechanism

permit-body: the permit body calls address 1 with the hash and v, r, s; permit-compare: the returned address is compared with the owner argument; permit-store: the value goes into the allowance slot of owner and spender. approve-head and approve-store: the direct approve call stores the amount for its caller. no-1271: the ERC-1271 selector is absent from the runtime code. permit-deadline: permit reverts above the deadline; nonce, supply, permit-valid, permit-changed: nonce and supply read 0, a valid signature returns and a changed value reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: permit-valid and permit-changed differ in one argument (value 1000 vs 1001) and show that permit executes; the permit-note, no-1271 and permit-compare checks do not show how an account with real code is treated.

### Questions

- Whether the holder's direct approve call is not overridden here and whether permit is the only signed function were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
