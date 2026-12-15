---
id: wrappeddshare-1284e011-signed-shortcut-lost
format: 2
title: Wrapped DShare permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1284e011869563c41cf0885da120a52ef5951760'
  name: WrappedDShare
  code: verified
  code_url: https://etherscan.io/address/0x6003a0f1c3512a7b271984224585b7e27f89bf0d#code
  proxy_of: '0x6003a0f1c3512a7b271984224585b7e27f89bf0d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4dd64ce164b74f1f27b414385323b0ba81c5ec36'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders of the vault's shares with a direct approve call, not permit, once an account runs real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x6003a0f1c3512a7b271984224585b7e27f89bf0d'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: permit-owner
  source: '0x6003a0f1c3512a7b271984224585b7e27f89bf0d'
  file: lib/solady/src/tokens/ERC20.sol
  has: if iszero(eq(mload(returndatasize()), owner))
  says: a recovery that returns nothing fails the owner comparison, so permit reverts
  line: 454
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6003a0f1c3512a7b271984224585b7e27f89bf0d'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool)
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: asset
  call: '0x1284e011869563c41cf0885da120a52ef5951760'
  fn: asset()(address)
  args: []
  is: '0x531f18EF892FA89E842Afa3b9b8BA0BA870809d8'
  says: the vault wraps the DShare token at 0x531f18ef
  for:
  - what
  - whose
- id: supply
  call: '0x1284e011869563c41cf0885da120a52ef5951760'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no wrapped shares exist at the block
  for:
  - what
- id: name
  call: '0x1284e011869563c41cf0885da120a52ef5951760'
  fn: name()(string)
  args: []
  is: Wrapped Apple Inc. Common Stock
  says: the share token names itself a wrapped DShare
  for:
  - what
- id: deposit
  source: '0x6003a0f1c3512a7b271984224585b7e27f89bf0d'
  file: src/tokens/shares/WrappedDShare.sol
  line: 279
  has: function deposit(uint256 assets, address to)
  says: anyone can deposit the underlying token and receive shares
  for:
  - what
- id: no1271
  selector: '0x6003a0f1c3512a7b271984224585b7e27f89bf0d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code has no ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1284e011, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The WrappedDShare beacon proxy 0x1284e011 runs 0x6003a0f1, an ERC-4626 vault over Solady''s ERC20:
    permit recovers the signer with the ecrecover precompile, forwarding all gas, and compares it with the owner,
    so a holder whose account takes real code loses permit while approve stays open; no ERC-1271 selector. The vault
    wraps the DShare token 0x531f18ef, deposit is open and totalSupply is 0 at the block, so the card states the
    dormancy. PQ-19 migration notice, INFORMATIONAL; refuter agrees, card check accepted.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. The beacon 0xca10a2d9 returns implementation 0x6003a0f1, Solady's ERC20 permit calls the ecrecover precompile with all gas (ERC20.sol line 448) and compares the result with the owner (line 454), so a holder whose account has real code loses permit and an EIP-7702 delegation keeps working; approve (line 186) sets the allowance by direct call, the implementation has no 0x1626ba7e selector, asset() is the DShare token 0x531f18ef, and totalSupply is 0 at the block, so the card states the dormancy correctly."
  claims: "e7f0b01d00ec6bc680f0adf0627d14a42b8b28eb240763242ff3686a5f5a31ee"
related: []
---

## What happens

The vault wraps the DShare token at 0x531f18ef and issues ERC-4626 shares a holder approves by ECDSA signature. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Approve by direct call still sets the allowance, and a deposit is open, with no shares issued.

## Evidence

- [permit](https://etherscan.io/address/0x6003a0f1c3512a7b271984224585b7e27f89bf0d#code) recovers the signer with the ecrecover precompile, forwards all gas and requires it to equal the owner; approve takes a direct call.

## Reviewer notes

### Mechanism

The address is a beacon proxy; its implementation 0x6003a0f1 is WrappedDShare, an ERC-4626 vault over Solady's ERC20. permit (lib/solady/src/tokens/ERC20.sol line 389) hashes the EIP-712 permit and calls the ecrecover precompile with all gas (line 448); a failed recovery leaves the return data empty, so the comparison at line 456 fails and permit reverts InvalidPermit. There is no ERC-1271 branch, and the runtime code lacks the 0x1626ba7e selector. approve (line 186) sets the caller's allowance directly. deposit (WrappedDShare.sol line 279) mints shares to anyone who brings the underlying token, whose address asset() returns (0x531f18ef). totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none, and the implementation's runtime code lacks 0x1626ba7e.
- Ruled out: a fixed gas amount: the permit forwards all gas to the precompile.
- Ruled out: a closed path: deposit is open and the underlying DShare is set, so shares can be issued after the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
