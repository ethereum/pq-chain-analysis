---
id: ethstrategy-5a70325b-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and delegate still work by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  name: EthStrategy
  code: verified
  code_url: https://etherscan.io/address/0x5a70325b6d8a3470353711672fac9d280214db6f#code
  copies: 3
  family: c45fef2c55fc9c4780cae66709b68a88
  upgradeable: 'no'
  admin: '0x4adab48b2ffcc7addcef346fe56af3812813001c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: permit-rec
  source: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - what
- id: permit-cmp
  source: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the named owner
  for:
  - evidence-1
  - justification
  - what
- id: del-rec
  source: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 184
  has: signer := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: delegateBySig recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: del-cmp
  source: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  file: lib/solady/src/tokens/ERC20Votes.sol
  lines:
  - 190
  - 198
  has: if ((nonces(signer) ^ nonce) | expiry != 0) {
  says: delegateBySig reverts when the recovery returns nothing and delegates only the recovered signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: approve-twin
  source: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 202
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-twin
  source: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 141
  has: _delegate(msg.sender, delegatee);
  says: delegate sets the caller's own delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-hook
  source: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  file: src/EthStrategy.sol
  line: 36
  has: if (from != address(0) && isTransferPaused) {
  says: every transfer except a mint reverts while transfers are paused
  for:
  - what
- id: transferfrom-hook
  source: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  file: lib/solady/src/tokens/ERC20.sol
  line: 258
  has: _beforeTokenTransfer(from, to, amount);
  says: transferFrom, which spends an allowance, runs the pause hook
  for:
  - what
- id: setpause
  source: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  file: src/EthStrategy.sol
  line: 41
  has: function setIsTransferPaused(bool _isTransferPaused) public onlyOwnerOrRoles(PAUSER_ROLE) {
  says: the owner or a holder of the pauser role sets the pause
  for:
  - what
- id: no1271
  bytecode: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  has: 0b135d3f
  absent: true
  says: the runtime code has no ERC-1271 selector in its shifted form
  for:
  - evidence-1
  - what
- id: paused
  call: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  fn: isTransferPaused()(bool)
  is: true
  says: transfers are paused at the block
  for:
  - what
- id: owner
  call: '0x5a70325b6d8a3470353711672fac9d280214db6f'
  fn: owner()(address)
  is: '0x4adab48b2ffcc7addcef346fe56af3812813001c'
  says: the owner who can lift the pause or grant the pauser role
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
- who: r-5a70325b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): EthStrategy''s permit and delegateBySig
    recover the holder with ECDSA only; approve and delegate stay open. Both signed paths are live; transfers are
    paused at the block, so an allowance cannot be spent until the owner or a pauser lifts it. The refuter agreed;
    the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20.sol:448,454) and delegateBySig (ERC20Votes.sol:184,190) need ecrecover to return the holder; approve (186) and delegate (141) do the same acts directly; no 1271 selector; pause read true"
  claims: "ce1a3ec5d87f622ecdf6e69fc542469b2e278363fbe1fda1a097a27a4e302f4c"
related: []
---

## What happens

This token lets a holder approve or delegate votes by an ECDSA signature or by a direct call. A holder whose account takes real code loses only the signed paths; an EIP-7702 delegation keeps working. Transfers are paused: an allowance cannot be spent until the owner or a pauser lifts it.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x5a70325b6d8a3470353711672fac9d280214db6f#code) recover the signer with ecrecover and require it to be the holder; no ERC-1271 check.
- [approve and delegate](https://etherscan.io/address/0x5a70325b6d8a3470353711672fac9d280214db6f#code) do the same acts by a direct call from the holder's own account.

## Reviewer notes

### Mechanism

permit (Solady ERC20, lines 389-469) checks the deadline, builds the EIP-712 digest with the holder's nonce, calls the ecrecover precompile with all gas (line 448) and reverts unless the result equals the named owner (line 454); it then bumps the nonce and stores the allowance. It never calls _beforeTokenTransfer, so the transfer pause does not stop it. delegateBySig (Solady ERC20Votes, lines 145-199) recovers the signer (line 184), requires a matching nonce and a non-empty recovery (line 190) and delegates the signer's votes (line 198). Under EIP-8151 a holder with real code recovers nothing and both revert. approve (ERC20 line 186) and delegate (ERC20Votes line 140) do the same acts for msg.sender. EthStrategy's _beforeTokenTransfer (line 36) reverts any non-mint transfer while isTransferPaused is set; setIsTransferPaused (line 41) is open to the owner or a holder of PAUSER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a fixed gas amount: both recoveries forward gas() to the precompile (ERC20 line 448, ERC20Votes line 184).
- Ruled out: a proxy or an implementation used elsewhere: the owner is set in the constructor (EthStrategy line 16) and the contract has no initializer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
