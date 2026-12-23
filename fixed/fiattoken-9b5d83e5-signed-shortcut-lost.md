---
id: fiattoken-9b5d83e5-signed-shortcut-lost
format: 2
title: Token holders moving to real code lose signed permits and transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop, for holders who move to real code; direct approve and transfer stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b5d83e5c26e87633cb4dd51b94a27f2a4804674'
  name: FiatToken
  code: verified
  code_url: https://etherscan.io/address/0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907#code
  proxy_of: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  copies: 2
  family: 3faf161476d553e31dff7159c5fe1434
  upgradeable: 'yes'
  admin: '0xfac592e1cd63a9423a2e769764335bb2f59e9b0a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permits and signed transfers stop once their account takes real code; approve and transfer
  still work.
evidence_level: source
checks:
- id: permit-rec
  source: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  file: contracts/EIP2612.sol
  line: 81
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit sets an allowance only when ECDSA recovers the token owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa-rec
  source: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  file: contracts/EIP3009.sol
  line: 112
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: transferWithAuthorization moves tokens only when ECDSA recovers the payer
  for:
  - evidence-1
  - justification
  - what
- id: rwa-rec
  source: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  file: contracts/EIP3009.sol
  line: 158
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: receiveWithAuthorization moves tokens only when ECDSA recovers the payer
  for:
  - what
- id: ecrec
  source: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  file: contracts/util/ECRecover.sol
  line: 70
  has: address signer = ecrecover(digest, v, r, s);
  says: the recovery is the ecrecover precompile, whose empty answer is rejected on the next line
  for:
  - what
- id: approve
  source: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  file: contracts/base/BaseFiatToken.sol
  line: 237
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  file: contracts/base/BaseFiatToken.sol
  line: 303
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-guards
  source: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  file: contracts/FiatToken.sol
  line: 203
  has: ) external whenNotPaused notBlacklisted(owner) notBlacklisted(msg.sender) notBlacklisted(spender) {
  says: permit runs only while the token is not paused and no party is blacklisted
  for:
  - what
- id: pause-fn
  source: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  file: contracts/FiatToken.sol
  line: 260
  has: function pause() external onlyOwner {
  says: only the owner can pause
  for:
  - evidence-3
- id: unpause-fn
  source: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  file: contracts/FiatToken.sol
  line: 263
  has: function unpause() external onlyOwner {
  says: only the owner can unpause
  for:
  - evidence-3
- id: upgrade-fn
  source: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  file: contracts/FiatToken.sol
  line: 267
  has: function _authorizeUpgrade(address) internal override onlyOwner {
  says: only the owner can upgrade the proxy
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  has: 1626ba7e
  absent: true
  says: the implementation's code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form some compilers emit
  for:
  - evidence-1
  - what
- id: paused
  call: '0x9b5d83e5c26e87633cb4dd51b94a27f2a4804674'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block, so the signed path is live
  for:
  - evidence-3
  - what
- id: owner
  call: '0x9b5d83e5c26e87633cb4dd51b94a27f2a4804674'
  fn: owner()(address)
  args: []
  is: '0xfac592e1cd63a9423a2e769764335bb2f59e9b0a'
  says: the owner who can pause, unpause and upgrade
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xfac592e1cd63a9423a2e769764335bb2f59e9b0a'
  is: empty
  says: the owner is a key account with no code, so it can act
  for:
  - notes
- id: init-here
  call: '0x9b5d83e5c26e87633cb4dd51b94a27f2a4804674'
  fn: isBlacklisted(address)(bool)
  args:
  - '0x9b5d83e5c26e87633cb4dd51b94a27f2a4804674'
  is: true
  says: the initializer ran at this proxy (it blacklists the token's own address)
  for:
  - notes
- id: supply
  call: '0x9b5d83e5c26e87633cb4dd51b94a27f2a4804674'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no tokens exist at the block, so no holder has a balance to move yet
  for:
  - evidence-3
  - what
- id: blacklister
  call: '0x9b5d83e5c26e87633cb4dd51b94a27f2a4804674'
  fn: blacklister()(address)
  args: []
  is: '0xfac592e1cd63a9423a2e769764335bb2f59e9b0a'
  says: the owner's key is also the blacklister, which sets the per-account guard
  for:
  - notes
- id: mint-owner
  source: '0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907'
  file: contracts/base/BaseFiatToken.sol
  line: 119
  has: 'require(minters[msg.sender] || msg.sender == owner(), "FiatToken: caller is not a minter or owner");'
  says: mint is open to the owner and to configured minters
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9b5d83e5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Token holders moving to real code lose
    signed permits and transfers. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and EIP-3009 require ECDSA recovery (EIP2612.sol:81, EIP3009.sol:112,158), no 1271 selector; approve/transfer are direct twins; not paused, supply 0, owner can mint"
  claims: "5d5d323ca49336b86b4d7ccf6207bd3a4d6bcf398cc34b2cd076b160b0a36953"
related: []
---

## What happens

This upgradeable token checks permits and signed transfers with ECDSA only. A holder whose account takes real code loses them; an EIP-7702 delegation keeps working, and approve and transfer still work by direct call. It is not paused, but no tokens exist yet; its owner can mint.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907#code) accept a signature only when ECDSA recovers the holder; no ERC-1271 call.
- [approve and transfer](https://etherscan.io/address/0xe59ffacc37f5d7bacdd136bdb975b7d15bf43907#code) act for the caller directly, with no signature.
- The [token](https://etherscan.io/address/0x9b5d83e5c26e87633cb4dd51b94a27f2a4804674#code) is not paused and has no supply; its owner can mint, pause, unpause and upgrade it.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to a UUPS FiatToken. permit (FiatToken.sol 195-205) calls _permit (EIP2612.sol 61-86), which requires EIP712.recover(...) == owner and then sets the allowance. transferWithAuthorization and receiveWithAuthorization (FiatToken.sol 104-164) call EIP3009.sol, which requires the recovered address to equal from (lines 112, 158) and then moves from's balance; cancelAuthorization (line 189) requires the authorizer. ECRecover.recover (line 70) calls the precompile and rejects address zero, so a holder with real code gets a revert. The signed entries carry whenNotPaused and notBlacklisted guards on owner/from, caller and spender/to; cancelAuthorization only whenNotPaused. Direct twins: approve (BaseFiatToken.sol 228-239) and transfer (294-305), same pause and blacklist guards. pause, unpause and the upgrade authorisation are onlyOwner (FiatToken.sol 260-268); the blacklist is set by the blacklister (Blacklistable.sol 90-102). At the block: not paused, totalSupply 0, owner and blacklister are the same key account with no code; the initializer ran at the proxy (its own address is blacklisted).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: none in the source, and neither the selector 0x1626ba7e nor its shifted form 0x0b135d3f is in the implementation's code.
- Ruled out: a locked balance: transfer by direct call moves the holder's own tokens, so nothing is locked.
- Ruled out: cancelAuthorization has no direct twin, but after migration an unused authorization no longer verifies, so there is nothing left to cancel.
- Ruled out: the implementation's own address: its constructors call _disableInitializers (BaseFiatToken.sol 42), so nobody can initialize it there; this proxy is the address in use.
- Ruled out: a closed path: supply is 0 at the block, but the owner can mint (BaseFiatToken.sol 119, 130), so the path is live, with nothing to move yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
