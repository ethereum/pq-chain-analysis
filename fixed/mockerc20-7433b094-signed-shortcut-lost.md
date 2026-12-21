---
id: mockerc20-7433b094-signed-shortcut-lost
format: 2
title: MockERC20 permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost after a holder moves to real code; approve by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7433b09464d1518217ba798b44ce45cbb955234b'
  name: MockERC20
  code: verified
  code_url: https://etherscan.io/address/0x7433b09464d1518217ba798b44ce45cbb955234b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: approve spenders with a direct approve call, not permit, once your account takes real code.'
evidence_level: source
checks:
- id: recover
  source: '0x7433b09464d1518217ba798b44ce45cbb955234b'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer through the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x7433b09464d1518217ba798b44ce45cbb955234b'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner; an empty return also fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x7433b09464d1518217ba798b44ce45cbb955234b'
  file: node_modules/solady/src/tokens/ERC20.sol
  line: 463
  has: sstore(keccak256(0x2c, 0x34), value)
  says: a valid permit stores the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0x7433b09464d1518217ba798b44ce45cbb955234b'
  file: node_modules/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 207
  has: mstore(0x00, caller())
  says: approve sets the allowance of the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x7433b09464d1518217ba798b44ce45cbb955234b'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271
  for:
  - notes
- id: name
  call: '0x7433b09464d1518217ba798b44ce45cbb955234b'
  fn: name()(string)
  is: MockERC20
  says: the token calls itself MockERC20
  for:
  - what
- id: supply
  call: '0x7433b09464d1518217ba798b44ce45cbb955234b'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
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
- who: r-7433b094, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MockERC20: permit accepts only the holder''s ECDSA signature (no ERC-1271, all gas); approve
    stays open. Supply 0 but mint is public, so holders can exist: dormant, not closed. LOW to INFORMATIONAL PQ-19.
    Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "69a58007a970d1ff1fde79cfecd317da45bf1dc0745c7ded9a4cdc09705b5cf3"
related: []
---

## What happens

MockERC20 lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x7433b09464d1518217ba798b44ce45cbb955234b#code) recovers the signer with ecrecover and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x7433b09464d1518217ba798b44ce45cbb955234b#code) sets the allowance of the caller, with no signature.

## Reviewer notes

### Mechanism

permit (solady ERC20.sol, lines 389-467) reverts after the deadline (line 415), builds the EIP-712 digest with the owner's nonce, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (line 454); it then stores the allowance (line 463). Under EIP-8151 the precompile returns nothing for an owner with real code, so mload(0) holds the digest and the comparison fails. approve (lines 186-207) writes the allowance for caller() with no signature, so the same act stays open by a direct call. Gas is gas(), not a constant, so nothing breaks with nobody migrating. totalSupply is 0 at block 26,438,999, so no holder has a balance to approve today; the address has no owner() and no proxy slots (tool facts).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the runtime code has no 0x1626ba7e and permit has no code-size branch (lines 389-467).
- Ruled out: a fixed gas amount: the recovery forwards gas() (line 448).
- Ruled out: a signature another party holds and acts on later: permit sets the allowance at once; nothing rechecks it later.
- Ruled out: an implementation behind proxies: the tool reads no proxy here and the dossier lists no copies or dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
