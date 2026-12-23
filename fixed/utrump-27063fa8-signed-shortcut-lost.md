---
id: utrump-27063fa8-signed-shortcut-lost
format: 2
title: ISIT token permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  name: UTrump
  code: verified
  code_url: https://etherscan.io/address/0x27063fa824aa67bbb75c50fbcd2025c30e2ef968#code
  copies: 2
  family: 32e76e0c9e82cc5d429862a1323eba35
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders: before moving an account to real code, set allowances with approve, since signed permits stop
  counting.'
evidence_level: source
checks:
- id: permit-sel
  selector: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit function
  for:
  - what
- id: permit-recover
  source: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 454
  - 457
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 186
  - 209
  has: mstore(0x00, caller())
  says: approve sets an allowance over the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: owner-zero
  call: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token's ownership is renounced at the block
  for:
  - what
- id: pool-zero
  call: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  fn: pool()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no pool is set, so trading has not started
  for:
  - what
- id: supply
  call: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the token's supply is 10,000 tokens
  for:
  - what
- id: holder-bal
  call: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  fn: balanceOf(address)(uint256)
  args:
  - '0x91677763ac45b8f869cd456a10bf9a9a20772ceb'
  is: '10000000000000000000000'
  says: one account holds the whole supply at the block
  for:
  - what
- id: holder-code
  code: '0x91677763ac45b8f869cd456a10bf9a9a20772ceb'
  is: empty
  says: the account holding the supply has no code at the block
  for:
  - notes
- id: holder-nonce
  call: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  fn: nonces(address)(uint256)
  args:
  - '0x91677763ac45b8f869cd456a10bf9a9a20772ceb'
  is: '0'
  says: the holder has never used permit on this token
  for:
  - notes
- id: mint
  logs: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25000088
  to: 25000088
  count: 1
  says: the token minted its supply in one transfer in its creation block
  for:
  - notes
- id: impl-slot
  storage: '0x27063fa824aa67bbb75c50fbcd2025c30e2ef968'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r1-27063fa8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UTrump-family token (name ISIT): Solady permit is ECDSA only with no ERC-1271 path, direct approve
    stays open: PQ-19 INFORMATIONAL notice. Owner renounced, idle at the block. Refuter agreed with no objection.
    No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: solady permit (ERC20.sol:448-457) must recover the named owner, no 1271 selector; approve (186-209) grants the same allowance; UTrump.sol overrides neither, and no guard stops permit"
  claims: "d6a83aa031889572d2fddcf418396035bb23441dfe7e5045c1b943e843aa2cea"
related: []
---

## What happens

Holders can approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Its owner is renounced, no pool is set, and one account holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x27063fa824aa67bbb75c50fbcd2025c30e2ef968#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x27063fa824aa67bbb75c50fbcd2025c30e2ef968#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (solady ERC20.sol, lines 389-466) reverts past the deadline, builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the recovered address equals the owner argument (line 454); then it bumps the nonce and stores the allowance. UTrump does not override permit. approve (lines 186-209) stores an allowance for the caller with no signature. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; approve stays open. At the block owner() is zero (renounced in the constructor, UTrump.sol line 64), pool() is zero so trading has not started and the transfer hook returns early (line 102); neither guards permit or approve. The constructor minted all 10,000 tokens to 0x91677763ac45b8f869cd456a10bf9a9a20772ceb in block 25,000,088; that account still holds them, has no code and has never used permit (nonces is 0).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the runtime code holds no 0x1626ba7e selector, and permit has no code-size branch (lines 389-466).
- Ruled out: a fixed gas amount: the precompile call forwards gas() (line 448), so the higher recovery price breaks nothing by itself.
- Ruled out: a guard that disables permit: no pause, role or start flag sits on permit; the only guards are the deadline and the rule keeping Permit2's allowance at infinity.
- Ruled out: signatures held by others and checked later: a permit sets the allowance when submitted and nothing checks it again.
- Ruled out: other signed functions: no other recovery or isValidSignature appears in the verified source.
- Ruled out: proxies or copies running this code with their own state: the EIP-1967 implementation slot is empty here and the review's copy table lists no proxy or delegate runner; other UTrump deployments have cards of their own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
