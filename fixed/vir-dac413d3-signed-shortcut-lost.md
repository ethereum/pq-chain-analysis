---
id: vir-dac413d3-signed-shortcut-lost
format: 2
title: VIR holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed approval; approve still works
  and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdac413d3948c3c4c751e4b86d9a820d4f7177ae8'
  name: VIR
  code: verified
  code_url: https://etherscan.io/address/0x97f1725e5548f40020485756b7fe7cbd746298cc#code
  proxy_of: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve directly, not by permit, before their accounts take real code; permit accepts only
  ECDSA signatures.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0xdac413d3948c3c4c751e4b86d9a820d4f7177ae8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  says: the proxy's implementation slot names the VIR code at 0x97f1725e
  for:
  - notes
- id: proxy-code
  code: '0xdac413d3948c3c4c751e4b86d9a820d4f7177ae8'
  is: contract
  bytes: 163
  says: this address holds a small proxy, not the token code itself
  for:
  - notes
- id: permit-fn
  selector: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-accepted
  call: '0xdac413d3948c3c4c751e4b86d9a820d4f7177ae8'
  data: '0xd505accf000000000000000000000000e8289ecff35e7d73015817daa0377c2f5ec88bf1000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c49f1db48d19aa15c6846a66b0d3fa4cd8b7ea60a4c4cf6d98513da5634af9c3b2d2eb924ee42a3995d3763695ccb03ed57c35c6f6e06935cafbf646ff45e121c'
  is: 0x
  says: a permit signed by a fresh account is accepted at the block, so the signed path runs
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: revert ERC2612InvalidSigner(signer, owner);
  says: a signer other than the holder named in the call reverts, so the holder's own signature is required
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, whose answer EIP-8151 changes
  for:
  - what
- id: permit-guards
  source: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  file: contracts/VIR.sol
  lines:
  - 263
  - 266
  has: whenAccountNotFrozen(owner) whenAccountNotFrozen(spender) whenAccountNotFrozen(_msgSender()) whenNotPaused
  says: 'guard: permit stops while the token is paused or the owner, spender or caller is frozen'
  for:
  - what
- id: not-paused
  call: '0xdac413d3948c3c4c751e4b86d9a820d4f7177ae8'
  fn: paused()(bool)
  is: false
  says: 'guard: the pause is off at the block, so permit runs'
  for:
  - what
- id: pause-setter
  source: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  file: contracts/VIR.sol
  line: 177
  has: function pause() public virtual onlyRole(PAUSER_ROLE) {
  says: a pauser-role holder can pause permit and approve later
  for:
  - notes
- id: freeze-setter
  source: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  file: contracts/VIR.sol
  line: 199
  has: function freezeAccounts(address[] calldata targetAccounts) public virtual onlyRole(PAUSER_ROLE) {
  says: 'guard: a pauser-role holder freezes accounts, one named account at a time'
  for:
  - what
- id: approve-override
  source: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  file: contracts/VIR.sol
  lines:
  - 230
  - 240
  has: return super.approve(spender, value);
  says: approve is the same direct act, with the same pause and freeze checks
  for:
  - notes
- id: approve-body
  source: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: upgrade-guard
  source: '0x97f1725e5548f40020485756b7fe7cbd746298cc'
  file: contracts/VIR.sol
  line: 274
  has: function _authorizeUpgrade(address) internal virtual override onlyRole(UPGRADER_ROLE) {}
  says: an upgrader-role holder can replace the code
  for:
  - notes
- id: supply
  call: '0xdac413d3948c3c4c751e4b86d9a820d4f7177ae8'
  fn: totalSupply()(uint256)
  is: '21300000000'
  says: the token has a supply at this address, so it is in use
  for:
  - notes
- id: zero-balance
  call: '0xdac413d3948c3c4c751e4b86d9a820d4f7177ae8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: none of the supply is burned at the zero address
  for:
  - notes
- id: symbol
  call: '0xdac413d3948c3c4c751e4b86d9a820d4f7177ae8'
  fn: symbol()(string)
  is: VIR
  says: the token's symbol is VIR
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-dac413d3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VIR proxy 0xdac413d3 runs implementation 0x97f1725e (EIP-1967 slot read at the block): permit
    (ERC20PermitUpgradeable lines 47-70) recovers the signer with ECDSA and requires it to be the holder named in
    the call, then sets that holder''s allowance; approve (VIR.sol 230-240, ERC20Upgradeable 143-146) sets the caller''s
    own allowance with no signature, under the same pause and per-account freeze checks. Neither ERC-1271 selector
    is in the 10,514 bytes, so a holder whose account takes real code loses permit; paused() is false and a fresh
    permit is accepted at the block, so the path is live. PQ-19 migration notice, INFORMATIONAL rather than the
    study''s LOW: only the signed route stops, by the holder''s own move, and approve keeps working; a PAUSER_ROLE
    holder can pause both paths later (named in the card). The refuter re-read the proxy slot, the permit body,
    the approve body and the selectors, signed a permit at the block and agreed with no objection. This row is the
    proxy added when the implementation''s own row was removed as never set up there; it is the copy in use. Card
    checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the holder named in the call while approve sets the caller's allowance, and no ERC-1271 path exists; the proxy's slot names that code and permit is accepted at the block."
  claims: "7edc1cb92e72bcd6b4e2384db61ec8c667072512036d00c50ce4a70593b64b8d"
related: []
---

## What happens

The VIR token lets a holder approve a spender by an ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The token is not paused at the block, so both paths run; freezing is per account.

## Evidence

- [permit](https://etherscan.io/address/0x97f1725e5548f40020485756b7fe7cbd746298cc#code) recovers the signer with ECDSA and requires it to equal the holder named in the call; nothing asks the holder's account.
- [approve](https://etherscan.io/address/0x97f1725e5548f40020485756b7fe7cbd746298cc#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

VIR (contracts/VIR.sol) is an upgradeable ERC-20 that the EIP-1967 proxy at this address runs. VIR.permit (lines 259-269) applies the freeze and pause modifiers and calls ERC20PermitUpgradeable.permit (lines 47-70): it checks the deadline, consumes the holder's nonce, recovers the signer with ECDSA.recover (line 64) and reverts unless the recovered address is the owner named in the call (65-67), then sets that owner's allowance (69). ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 190) and treats a zero answer as an invalid signature; under EIP-8151 the precompile returns nothing for an owner whose account has real code, so the permit reverts. approve (VIR.sol 230-240) sets the caller's own allowance (ERC20Upgradeable.sol 143-146) with the same pause and freeze checks and no signature. The signed path is live at the block: paused() is false, and the freeze checks read a per-account mapping that a pauser-role holder sets. No ERC-1271 path exists in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has no branch that asks the holder's account, and neither isValidSignature selector is in the code.
- Ruled out: another signed function: permit is the only function outside the ECDSA library that recovers a signature; the token has no delegateBySig and no ERC-3009 transfer.
- Ruled out: a breakage with nobody migrating: the recovery goes through the library with all gas forwarded, and the dossier lists no replay of this code, so nothing shows a failure with nobody migrating.
- Ruled out: a closed path: paused() is false at the block, and a pauser-role holder can pause later, which would shut approve too; nothing else gates permit globally.
- Ruled out: an unused address: this card is the proxy that runs the implementation's code, its token answers name VIR and has a supply; the implementation's own address is not this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
