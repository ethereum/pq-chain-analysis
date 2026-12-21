---
id: contract-bf96be33-rotate-signer-before-migrating
format: 2
title: Order zone refuses orders if its signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: The zone rejects its signer's signatures if that account takes real code; the owner can replace the
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  code: bytecode
  code_url: https://etherscan.io/address/0xbf96be334c5ee1f30c313686cd157116a2badfc7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x037a76534da0cc67738613f1aa6c585cd7ab02a8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Whoever holds the zone signer key has the owner replace it with setZoneSigner before that account takes
  real code.
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  has: 6020604060805f60015afa
  says: the recovery is a STATICCALL to address 1 (ecrecover) that forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: eq
  bytecode: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  has: 5b5f8373ffffffffffffffffffffffffffffffffffffffff166109ef8484610a0e565b73ffffffffffffffffffffffffffffffffffffffff161494935050505056
  says: a helper returns whether the recovered address equals the address it is given
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  has: 6001546105089073ffffffffffffffffffffffffffffffffffffffff1682846109cd565b61053e576040517fc1af77e900000000000000000000000000000000000000000000000000000000815260040160405180910390fd
  says: the stored signer in slot 1 is compared with the recovery and a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: after
  bytecode: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  has: 6001546105089073ffffffffffffffffffffffffffffffffffffffff1682846109cd565b61053e576040517fc1af77e900000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b5f8181526002602090815260409182902080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00166001179055610586918801908801610ae5565b73ffffffffffffffffffffffffffffffffffffffff166105ac6060880160408901610ae5565b73ffffffffffffffffffffffffffffffffffffffff16875f01357fe0cdd972551d3e71476c74b5752f62fcae3d6e47b1723e60461404aad6513672866040516105f791815260200190565b60405180910390a4507f01e4d72a0000000000000000000000000000000000000000000000000000000095945050505050
  says: only after the signer comparison passes does the hook mark the digest used, emit the event with topic 0xe0cdd972…
    and return its selector
  for:
  - evidence-2
- id: callerlock
  bytecode: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  has: 5b336e19496ff77d166523cb20d77ab55e7f81146102e357
  says: the hook runs for one fixed caller address, 0x…19496ff77d166523cb20d77ab55e7f
  for:
  - what
- id: active
  bytecode: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  has: 5b6001545f9074010000000000000000000000000000000000000000900460ff161561027c576040517fa9b6e14900000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b
  says: the hook reverts when the flag above the signer in slot 1 is set
  for:
  - what
- id: slot1
  storage: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  slot: 1
  is: '0x0000000000000000000000000000009b1f2ca316176fc2517da58ced8051e5b9'
  says: slot 1 holds the signer and the flag above it is 0
  for:
  - what
- id: signer
  call: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  fn: zoneSigner()(address)
  is: '0x0000009b1F2cA316176fc2517dA58ced8051E5B9'
  says: the stored zone signer at the block
  for:
  - justification
  - what
- id: signercode
  code: '0x0000009b1f2ca316176fc2517da58ced8051e5b9'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0x0000009b1f2ca316176fc2517da58ced8051e5b9'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - what
- id: setsel
  selector: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  fn: setZoneSigner(address)
  says: the contract has a setZoneSigner function
  for:
  - action
  - justification
- id: ownset
  bytecode: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  has: 5b5f5473ffffffffffffffffffffffffffffffffffffffff16331461090a576040517f81788b8700000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b73ffffffffffffffffffffffffffffffffffffffff8116610957
  says: the setter's entry requires caller == owner (slot 0) and a non-zero new address
  for:
  - action
  - justification
- id: write
  bytecode: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  has: 5b6001805473ffffffffffffffffffffffffffffffffffffffff8381167fffffffffffffffffffffffff000000000000000000000000000000000000000083168117909355
  says: the setter writes the new address into the signer's place in slot 1
  for:
  - action
  - justification
- id: owner
  call: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  fn: owner()(address)
  is: '0x037a76534DA0cc67738613F1aA6c585cD7aB02A8'
  says: the owner at the block
  for:
  - action
  - justification
- id: safever
  call: '0x037a76534da0cc67738613f1aa6c585cd7ab02a8'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1 multisig
  for:
  - action
  - justification
- id: safethr
  call: '0x037a76534da0cc67738613f1aa6c585cd7ab02a8'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 signatures
  for:
  - action
  - justification
- id: safeown
  call: '0x037a76534da0cc67738613f1aa6c585cd7ab02a8'
  fn: getOwners()(address[])
  is:
  - '0xeE3e7315F6ABF40eDEC259BaDB9d8a8c6c4c7EBB'
  - '0x93E1Bc60b3d735F61474B5822967842a226DDDbf'
  - '0x1Ba7595EF9Ca7bdc944b1d6668B52659AF8a41DC'
  says: the Safe has three owners
  for:
  - action
- id: tx
  tx: '0x3fa55876738c8b7c503aa4fc3bf736fee031b06f58369e4b2190e1adffdab6dc'
  to: '0x000000000019496FF77d166523CB20d77Ab55E7F'
  ok: true
  says: a succeeded transaction to the fixed caller address
  for:
  - evidence-2
- id: logs
  logs: '0xbf96be334c5ee1f30c313686cd157116a2badfc7'
  topic: '0xe0cdd972551d3e71476c74b5752f62fcae3d6e47b1723e60461404aad6513672'
  from: 25844721
  to: 25844721
  count: 1
  says: the contract emitted its post-signature-check event in that transaction's block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bf96be33, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Order zone refuses orders if its signer account takes real code. An exchange asks this contract to
    approve each order; it accepts one that comes with an ECDSA signature by the stored signer. If the signer''s
    account takes real code, EIP-8151 makes that signature fail and the order is refused; an EIP-7702 delegation
    keeps working. Whoever holds the zone signer key has the owner replace it with setZoneSigner before that account
    takes INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

An exchange asks this contract to approve each order; it accepts one that comes with an ECDSA signature by the stored signer. If the signer's account takes real code, EIP-8151 makes that signature fail and the order is refused; an EIP-7702 delegation keeps working.

## Evidence

- [Its bytecode](https://etherscan.io/address/0xbf96be334c5ee1f30c313686cd157116a2badfc7#code) calls ecrecover and refuses the order unless the result is the stored signer.
- [A real transaction](https://etherscan.io/tx/0x3fa55876738c8b7c503aa4fc3bf736fee031b06f58369e4b2190e1adffdab6dc) went through it; the contract logged the event it emits after a passed signature check.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode (3,376 bytes, 10 selectors). authorizeOrder (0x01e4d72a) requires the caller to be one fixed address (immutable 0x…19496ff77d166523cb20d77ab55e7f, also returned by 0xeb1dad62; the real transaction is addressed to it), reverts if the flag in slot 1 above the signer is set, then ABI-decodes extra data, requires a 65-byte signature, rejects an expired time, hashes the order data, rejects a digest already used (slot 2), and recovers with a STATICCALL to address 1 forwarding all gas. The result (0 when the call returns nothing) is compared with the stored zone signer (slot 1, low 20 bytes); a mismatch reverts. On success it marks the digest used and emits an event. setZoneSigner (0x8937d6fd) writes the signer and requires caller == owner (slot 0) and a non-zero address; setOwner (0x13af4035) is owner-only. The owner is a Safe 1.4.1 proxy with threshold 2 of 3 owners. The signer is an address with no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code never asks the signer's account; it only calls the ecrecover precompile (all gas forwarded, so no fixed-gas fault).
- Ruled out: A second path: validateOrder (0x17b1f942) only checks the caller and has no signature check, so an exchange that called only it would need none; the real transaction logged the signature-path event, so this exchange uses authorizeOrder.
- Ruled out: Key state: the signer is set (non-zero) and has no code; the zone's flag in slot 1 is 0, so it is not switched off at the block.
- Ruled out: Setter: setZoneSigner is owner-only and the owner is a live 2-of-3 Safe (two owners have sent transactions; one has nonce 0, presumed live).
- Ruled out: Value: the zone holds no ETH and no priced tokens; nothing is locked in it.

### Questions

- Who holds the zone signer key 0x0000009b1f2ca316176fc2517da58ced8051e5b9? No check shows it; the code is unverified, so a second reading of the bytecode is needed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
