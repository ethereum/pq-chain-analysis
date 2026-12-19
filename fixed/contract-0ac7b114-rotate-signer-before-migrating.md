---
id: contract-0ac7b114-rotate-signer-before-migrating
format: 2
title: Owner's signing key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures of an owner whose account takes real code stop validating; the owner can rotate the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  code: bytecode
  code_url: https://etherscan.io/address/0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf#code
  copies: 3
  family: 09a76b0a8fefa43f487484c5530ec58c
  upgradeable: 'no'
  admin: '0x9309cd182b375b60807477e73316f1798ee57def'
value:
  usd: 9781
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the owner key with transferOwnership before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: isvalid
  selector: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature function
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  has: '600060018787878760405160008152602001604052604051612473'
  says: the code calls the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  has: 611516565b73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806107a357506002800160149054906101000a900460ff1680156107a257506002800160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b5b156107b957631626ba7e60e01b
  says: the recovered address is compared with owner(), or with the manager if the flag is set, before the magic
    value is returned
  for:
  - evidence-1
  - justification
  - what
- id: ownerowner
  call: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  fn: owner()(address)
  is: '0x9309cd182b375b60807477e73316f1798ee57def'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x9309cd182b375b60807477e73316f1798ee57def'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
- id: config
  call: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  data: '0x79502c55'
  is: 000000000000000000000000c15fa047259da2a8299575cad95059ecc1437cbd000000000000000000000000b7686dde15bcd9a554786a19e1708175fdc15d7c000000000000000000000000c54a88431d8e136f4bb1b2dc37533a282e65dd110000000000000000000000000000000000000000000000000000000000000000
  says: the registry, operator, manager and the manager-signature flag (0) at the block
  for:
  - what
- id: allowflag
  call: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  data: '0x887268de0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9309cd182b375b60807477e73316f1798ee57def'
  is: ''
  says: the owner can set the manager-signature flag
  for:
  - what
- id: transferown
  call: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  data: '0xf2fde38b0000000000000000000000009309cd182b375b60807477e73316f1798ee57def'
  from: '0x9309cd182b375b60807477e73316f1798ee57def'
  is: ''
  says: the owner can call transferOwnership
  for:
  - action
  - evidence-2
  - justification
- id: transferother
  call: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  data: '0xf2fde38b0000000000000000000000009309cd182b375b60807477e73316f1798ee57def'
  from: '0xc54a88431d8e136f4bb1b2dc37533a282e65dd11'
  reverts_with: 'Ownable: caller is not the owner'
  says: the manager cannot call transferOwnership
  for:
  - action
  - evidence-2
- id: eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  is: '4623265985881002103'
  says: the vault holds 4.623 ETH at the block
  for:
  - what
- id: eth-early
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  at: 24000000
  is: '4623265985881002103'
  says: the same ETH balance to the wei at block 24,000,000, so no ETH has moved in or out since
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ac7b114, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/what-1..3: the card does not say the contract is dormant (0 calls in 90 days; ETH
    balance unchanged to the wei since block 24,000,000), with a re-runnable check (the same getEthBalance call
    at two blocks) (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified vault whose isValidSignature recovers with ECDSA and accepts the owner''s key (the manager''s
    key counts only if the owner switches that on, which is off): the owner has no direct fund path (withdrawETH
    and managerCall revert for it), so PQ-17; the owner rotates the key with transferOwnership. The refuter objected
    to the missing idleness: I added its ETH checks (same 4.623 ETH at block 24M and the block). The author could
    not prove absence of an ERC-1271 or direct path by bytecode checks (disassembly reading), so it is a candidate.
    whose unestablished. INFORMATIONAL PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show isValidSignature recovers via ecrecover and compares to owner (manager flag 0); owner codeless and only owner can transferOwnership; ETH balance unchanged"
  claims: "bb42568c1df068410167f279f917d3dd0559a69e91d586a9b31bce23e593b43f"
related: []
---

## What happens

It answers other protocols' signature checks: it recovers with ECDSA and accepts its owner's key. Its manager's key counts only if the owner switches that on, which it has not. An owner whose account takes real code stops counting; a 7702 delegation works. Its ETH is unchanged since block 24M.

## Evidence

- [Bytecode](https://etherscan.io/address/0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf#code): isValidSignature recovers with ecrecover and compares the result with the owner (and the manager if allowed).
- [The owner](https://etherscan.io/address/0x9309cd182b375b60807477e73316f1798ee57def) is an account with no code at the pinned block; only it can call transferOwnership.

## Reviewer notes

### Mechanism

The external function with selector 0x1626ba7e (isValidSignature) recovers an address with the ecrecover precompile (address 1, all gas forwarded, no ERC-1271 call; the code has no other call that could ask the owner) and returns the magic value when it equals owner() (slot 1), or when the flag in slot 4 is set and it equals the manager (slot 4, low 20 bytes). Slot 4 flag is 0 at the block, so only the owner counts. Owner-only functions (OpenZeppelin Ownable revert) replace the owner (transferOwnership), the manager, the flag, the operator (slot 3) and a registry address (slot 2). The operator, not the owner, withdraws ETH and tokens, with no signature; the manager calls a function that pays out after a registry check. The study's table shows no call to this address in the last 90 days (a lead, not a check). Decompiled and disassembled by hand; the code is unverified.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: fixed gas: ecrecover gets all remaining gas (GAS before STATICCALL), so no PQ-14 card.
- Ruled out: ERC-1271 for an owner with code: none; the compare is a plain address equality on the recovered value.
- Ruled out: PQ-19: no function takes the owner's signature for an act it can also do by a direct call; the signature is only an answer for other protocols.
- Ruled out: funds locked: the operator (an account with no code, nonce 39) moves ETH and tokens without any signature, so a stuck owner key locks no funds here.
- Ruled out: the manager path: switched off at the block (flag 0), and the manager (no code) can only be changed by the owner.
- Ruled out: two other addresses run the same code (family size 3): each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
