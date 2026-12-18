---
id: vault-6ab085f4-signed-shortcut-lost
format: 2
title: Kaname USDC2 vault share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb#code
  proxy_of: '0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb'
  copies: 4
  family: e2c6fef501eeb924cd7b87eb285e6369
  upgradeable: 'no'
  admin: '0x9348927981c77290e31cffae362e603cbe441fa9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to switch from permit to direct approve before moving their accounts to real code.
evidence_level: source
checks:
- id: inherit
  source: '0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb'
  file: src/Vault.sol
  line: 34
  has: contract Vault is ERC20, ReentrancyGuard, OwnableRoles {
  says: the Vault inherits the ERC20 share token that carries permit and approve
  for:
  - what
- id: permit-sel
  selector: '0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's runtime code contains the permit function
  for:
  - what
- id: approve-sel
  selector: '0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb'
  fn: approve(address,uint256)
  says: the implementation's runtime code contains a direct approve function
  for:
  - action
  - what
- id: no-1271
  selector: '0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
  - what
- id: no-1271-legacy
  selector: '0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-3
  - what
- id: permit
  source: '0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 469
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit builds the digest, calls ecrecover with all gas and stores the allowance
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer through the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 209
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit2
  source: '0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb'
  file: src/Vault.sol
  lines:
  - 213
  - 216
  has: return false;
  says: the Vault disables Solady's automatic Permit2 infinite allowance
  for:
  - notes
- id: clone
  bytecode: '0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3'
  has: 363d3d373d3d3d363d737f8ba4c6660ebb491441faa1a2fda8d9b51a5edb5af43d82803e903d91602b57fd5bf3
  says: the runtime code is an EIP-1167 clone delegating to the verified Vault
  for:
  - evidence-2
- id: name
  call: '0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3'
  fn: name()(string)
  is: KANAME USDC2
  says: the clone reports its own configured share name at the block
  for:
  - evidence-2
- id: asset
  call: '0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the clone is configured with USDC as its asset at the block
  for:
  - notes
- id: supply
  call: '0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3'
  fn: totalSupply()(uint256)
  is: 0
  says: the vault reports zero shares outstanding at the block
  for:
  - evidence-2
  - what
- id: assets
  call: '0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3'
  fn: totalAssets()(uint256)
  is: 0
  says: the vault reports zero assets at the block
  for:
  - what
- id: shutdown
  call: '0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3'
  fn: isShutdown()(bool)
  is: false
  says: the vault is not shut down at the block
  for:
  - notes
- id: direct
  call: '0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: a direct approve call succeeds at the block with no signature
  for:
  - action
  - justification
  - what
- id: permit-eoa
  call: '0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b66aafc079ade6a0d0880afe0633ab88dde3bba7619d8bd36720db5c83b06121a6db2d0836872dfa8539c5a2922e92bb4ebee85f456ac03cbfc81468cb1afa979'
  from: '0x0000000000000000000000000000000000000003'
  is: ''
  says: a valid EOA permit call succeeds at the block
  for:
  - justification
  - what
- id: permit-wrong
  call: '0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b66aafc079ade6a0d0880afe0633ab88dde3bba7619d8bd36720db5c83b06121a6db2d0836872dfa8539c5a2922e92bb4ebee85f456ac03cbfc81468cb1afa979'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: '0xddafbaef'
  says: permit reverts when the signature recovers a different address than the named holder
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
- who: r-6ab085f4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0x6ab085f4 is a 45-byte EIP-1167 clone of the verified Kaname USDC2 Vault implementation 0x7f8ba4c6:
    it inherits Solady ERC20, whose permit forwards all gas to ecrecover and reverts InvalidPermit unless the recovered
    address equals the named owner, with no ERC-1271 path, beside direct approve that stores the caller''s own allowance.
    A holder whose account takes real code loses permit only; approve stays and an EIP-7702 delegation keeps permit.
    The clone is initialized (name KANAME USDC2, asset USDC), not shut down, with totalSupply and totalAssets 0
    at the block. Migration notice PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EIP-1167 clone of the Vault impl: Solady permit forwards all gas to ecrecover and reverts unless it equals owner, no ERC-1271, beside direct approve; supply 0 at the block."
  claims: "f3b170681b1bee60b63cb8d18a3d26589da5e987fcc2636ab17f3b771656cd46"
related: []
---

## What happens

The vault's shares accept EIP-2612 permit: a holder approves a spender by signature. Under EIP-8151, a holder whose account takes real code loses permit; an EIP-7702 delegation still works. Direct approve sets the same allowance; nothing is locked. At the block its share supply and assets are zero.

## Evidence

- [Permit](https://etherscan.io/address/0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb#code) recovers the holder through ecrecover and writes the allowance; approve does the same without a signature.
- The [vault](https://etherscan.io/address/0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3#code) is a clone of that implementation and reports zero share supply at the block.
- [The code](https://etherscan.io/address/0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb#code) has no ERC-1271 fallback, so a holder with real code has no signed alternative.

## Reviewer notes

### Mechanism

The row address 0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3 is a 45-byte EIP-1167 clone that delegates to the verified Vault implementation 0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb. Vault inherits Solady ERC20 (Vault.sol line 34) and overrides neither permit nor approve; its related override disables Solady's Permit2 branch (Vault.sol lines 213-216). permit (lib/solady/src/tokens/ERC20.sol lines 389-469) checks the deadline, builds the EIP-712 digest from the share name KANAME USDC2, chain id, the clone's address, holder, spender, value, nonce and deadline, and calls precompile 1 with all gas (line 448). It reverts InvalidPermit unless the returned address equals the named holder (lines 454-456), then increments the nonce and stores the allowance (lines 459-463). It never calls ERC-1271. approve (lines 186-209) stores the caller's own allowance directly. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. At the block the clone is configured (name KANAME USDC2, asset USDC, owner 0x9348927981c77290e31cffae362e603cbe441fa9), not shut down, with totalSupply and totalAssets zero; a direct approve eth_call and a valid EOA permit eth_call succeed at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 fallback: the implementation's runtime code has no isValidSignature selector (0x1626ba7e or 0x20c13b0b), and permit only compares the recovered address with the named holder.
- Ruled out: Fixed recovery gas: permit forwards gas() to the precompile, not a constant budget; the dossier lists no replay showing a sender-gas failure.
- Ruled out: Unused implementation: this row is the 45-byte clone, which reports name KANAME USDC2 and asset USDC at the block.
- Ruled out: Closed path: permit and approve read no shutdown flag, deposit limit, cap or balance; isShutdown() is false and a direct approve call succeeds at the block.
- Ruled out: Rechecked later: permit sets the allowance in the same call that uses it; the contract stores no signature for a later check.
- Ruled out: Other copies: 3 other addresses run the same code; each is its own row.
- Ruled out: Wrong code: the clone target matches the verified Vault source, and the permit and approve selectors are in its runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
