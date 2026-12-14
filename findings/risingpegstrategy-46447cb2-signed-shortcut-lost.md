---
id: risingpegstrategy-46447cb2-signed-shortcut-lost
format: 2
title: Strategy share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46447cb2c4050f5a298bf981282186cf530435bf'
  name: RisingPegStrategy
  code: verified
  code_url: https://etherscan.io/address/0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50#code
  proxy_of: '0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd1671a8a6b59873148db723ea3d3766324fd1bfa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to call approve instead of signing a permit.
evidence_level: source
checks:
- id: name
  call: '0x46447cb2c4050f5a298bf981282186cf530435bf'
  fn: name()(string)
  is: Stable Pair Strategy
  says: the proxy answers with the share token's name
  for:
  - what
- id: supply
  call: '0x46447cb2c4050f5a298bf981282186cf530435bf'
  fn: totalSupply()(uint256)
  is: '577438216437760020733'
  says: 577.4 shares (18 decimals) are outstanding at the block
  for:
  - what
- id: permit
  source: '0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: ecdsa
  source: '0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 202
  has: mstore(0x00, caller())
  says: approve sets the allowance of the caller without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-46447cb2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (beacon proxy running 0x41243249): RisingPegStrategy share permit is ECDSA-only, direct
    approve open; INFORMATIONAL notice. The refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "7c35909fde9d2db77beca24491bda303766144ba7ad85925e8771c05d05d1020"
related: []
---

## What happens

This proxy is the Stable Pair Strategy share token, with 577.4 shares outstanding at the block. Holders can approve a spender with a permit signature checked by ECDSA alone, or by calling approve. Permit stops working for a holder whose account takes real code; an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50#code) recovers the signer with ecrecover and requires it to equal the owner; approve takes the caller instead.

## Reviewer notes

### Mechanism

The address is a beacon proxy of beacon 0xf5dd062ee13d76acbb5fdc1a43679d4e10834cdc, whose implementation() is 0x41243249c8c5bf1301cf0c75047c2c2ced4c9d50 (RisingPegStrategy, which extends StablePairStrategy and Solady ERC20). Solady ERC20.permit (lines 389-466) checks the deadline (line 415), builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the recovered address equals owner (line 454); there is no ERC-1271 branch. approve (line 186) sets the allowance of caller() with no signature. Shares are minted by the router-only deposit and initialDeposit and burned by the router-only withdraw from the router's own balance; holders transfer and approve them like any ERC20. totalSupply at the block is 577,438,216,437,760,020,733 (18 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the ecrecover call forwards gas() (line 448), so nothing breaks with nobody migrating.
- Ruled out: a holder still has a signed route: _givePermit2InfiniteAllowance is left at Solady's default true (line 667), so Permit2 0x000000000022d473030f116ddee9f6b43ac78ba3 has an unlimited allowance (allowance of the router to Permit2 reads type(uint256).max), and Permit2 asks a signer with code through ERC-1271; only the EIP-2612 permit of this token is lost.
- Ruled out: an unused implementation: this proxy is initialized and its shares are outstanding (totalSupply above zero); the owner 0xd1671a8a6b59873148db723ea3d3766324fd1bfa, also the beacon's owner, has code.
- Ruled out: the last use of permit was not read: Approval logs do not tell permit from approve, and no window was scanned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
