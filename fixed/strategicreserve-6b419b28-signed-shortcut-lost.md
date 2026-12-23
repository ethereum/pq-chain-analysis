---
id: strategicreserve-6b419b28-signed-shortcut-lost
format: 2
title: PUNKSR permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for holders who move to real code; a direct approve still sets the
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b419b281491473da2948b23fcb42f80e4ef2529'
  name: StrategicReserve
  project: strategic-reserve
  code: verified
  code_url: https://etherscan.io/address/0x1f1c8f187d632815b69fd9b9f56cd97efd7f2184#code
  proxy_of: '0x1f1c8f187d632815b69fd9b9f56cd97efd7f2184'
  copies: 1
  upgradeable: 'yes'
  admin: '0x97a294a099e8bcccf5adbdcf8050f186d67968e9'
value:
  usd: 486
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x6b419b281491473da2948b23fcb42f80e4ef2529'
  fn: name()(string)
  args: []
  is: V1 Punk Strategic Reserve
  says: the proxy is initialized as the V1 Punk Strategic Reserve token
  for:
  - what
- id: supply
  call: '0x6b419b281491473da2948b23fcb42f80e4ef2529'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the token has its full supply of 1e9 tokens minted
  for:
  - notes
- id: pool
  call: '0x6b419b281491473da2948b23fcb42f80e4ef2529'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: '340870409097344591310973961'
  says: the Uniswap v4 pool manager holds about 340.9M tokens, so the token trades
  for:
  - notes
- id: permit-recover
  source: '0x1f1c8f187d632815b69fd9b9f56cd97efd7f2184'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x1f1c8f187d632815b69fd9b9f56cd97efd7f2184'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1f1c8f187d632815b69fd9b9f56cd97efd7f2184'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer's code through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  source: '0x1f1c8f187d632815b69fd9b9f56cd97efd7f2184'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: mstore(0x00, caller())
  says: approve stores the allowance of the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x1f1c8f187d632815b69fd9b9f56cd97efd7f2184'
  file: src/StrategicReserve.sol
  line: 19
  has: Strategic Reserve (https://strategicreserve.fun/)
  says: the verified source names Strategic Reserve as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6b419b28, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StrategicReserve (PUNKSR) token proxy: Solady permit is ECDSA-only, no ERC-1271; approve stays
    direct. PQ-19, INFORMATIONAL (re-rated from LOW). Team from the source''s @author line. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (solady ERC20.sol:448,454) requires ecrecover == owner with no ERC-1271 (1626ba7e absent); approve (186-209) sets caller's allowance directly; StrategicReserve overrides neither"
  claims: "de14b8378a0efc800d13a35e59e48715b2819ee67e2f2fa2121a9c63ce751052"
related: []
---

## What happens

This address runs the V1 Punk Strategic Reserve token, whose permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x1f1c8f187d632815b69fd9b9f56cd97efd7f2184#code) recovers the signer with ecrecover and reverts unless it equals the holder; it never asks the holder's code.
- [approve](https://etherscan.io/address/0x1f1c8f187d632815b69fd9b9f56cd97efd7f2184#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is StrategicReserve, a Solady ERC20. permit (lib/solady ERC20, lines 389-469) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (line 454); under EIP-8151 a holder whose account has real code gets no address back, so the comparison fails and permit reverts. There is no ERC-1271 branch. approve (lines 186-209) stores the allowance for caller() with no signature, so the holder keeps the same act by a direct call. StrategicReserve overrides only name, symbol, _authorizeUpgrade and _afterTokenTransfer, not permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's bytecode has no isValidSignature selector (0x1626ba7e) and permit has no code-size branch.
- Ruled out: an unused address: the proxy is initialized (name() answers V1 Punk Strategic Reserve, totalSupply is 1e9 tokens, the Uniswap v4 pool manager holds about 340.9M of them).
- Ruled out: a break with nobody migrating: permit forwards all gas to the precompile, so the higher recovery price alone does not fail it.
- Ruled out: Permit2: the token gives Permit2 an infinite allowance; Permit2's own signature checks are another contract's and not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
