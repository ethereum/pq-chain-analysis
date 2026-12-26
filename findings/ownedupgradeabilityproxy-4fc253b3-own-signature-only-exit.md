---
id: ownedupgradeabilityproxy-4fc253b3-own-signature-only-exit
format: 2
title: Bridge claims fail for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a user's account takes real code; the owner sends the call and earns nothing, and the user can't vouch."
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  name: OwnedUpgradeabilityProxy
  code: verified
  code_url: https://etherscan.io/address/0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438#code
  proxy_of: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5547801eb38e7546b132251b118f76457c51ac4e'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Tell users to finish bridge transfers before moving their accounts to real code, and upgrade the bridge
  to accept ERC-1271 signatures.
evidence_level: source
checks:
- id: impl
  call: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  fn: implementation()(address)
  args: []
  is: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  says: implementation() returns the verified Bridge 0x2d9f3e1d at the block
  for:
  - proxy_of
  - what
- id: delegate
  source: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  file: contracts/upgradability/OwnedUpgradeabilityProxy.sol
  line: 176
  has: let result := delegatecall(gas(), _impl, ptr, calldatasize(), 0, 0)
  says: the proxy delegates every call to its implementation
  for:
  - what
- id: proxy-owner
  call: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  fn: proxyOwner()(address)
  args: []
  is: '0x5547801eb38e7546b132251b118f76457c51ac4e'
  says: proxyOwner() returns 0x5547801e at the block
  for:
  - action
  - admin
  - upgradeable
- id: proxy-owner-live
  nonce: '0x5547801eb38e7546b132251b118f76457c51ac4e'
  is: 34
  says: the proxy owner account has sent 34 transactions, a live key
  for:
  - action
- id: upgrade-src
  source: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  file: contracts/upgradability/OwnedUpgradeabilityProxy.sol
  line: 95
  has: function upgradeTo(address newImplementation) public onlyProxyOwner {
  says: the proxy owner can upgrade the implementation with upgradeTo
  for:
  - action
  - upgradeable
- id: trigger-owner
  source: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  file: contracts/Bridge.sol
  line: 171
  has: ) external override nonReentrant onlyOwner {
  says: trigger has the onlyOwner modifier
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  file: contracts/libraries/Ownable.sol
  line: 24
  has: 'require(msg.sender == owner, "Ownable: caller is not the owner");'
  says: only the account equal to owner passes the onlyOwner check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  fn: owner()(address)
  args: []
  is: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  says: owner() returns 0x99834733 at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: 3667
  says: the owner account has sent 3,667 transactions, a live key
  for:
  - evidence-2
- id: not-owner
  call: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  fn: trigger(address,address,address,uint256,uint256,uint32,uint8,bool,bool,string,string,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  - '1'
  - '1'
  - '2'
  - '18'
  - true
  - false
  - SYM
  - Name
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: a stranger's call to trigger reverts at the owner check
  for:
  - evidence-2
  - what
- id: sig-check
  call: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  fn: trigger(address,address,address,uint256,uint256,uint32,uint8,bool,bool,string,string,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  - '1'
  - '1'
  - '2'
  - '18'
  - true
  - false
  - SYM
  - Name
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  reverts_with: INVALID Signature!
  says: trigger from the owner reverts INVALID Signature! when the signature recovers no named user
  for:
  - evidence-1
- id: verify-msg
  source: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  file: contracts/Bridge.sol
  line: 288
  has: abi.encodePacked(user, sourceChainType, chainType, amount, to)
  says: the signed message binds the user, the chain types, the amount and the recipient
  for:
  - evidence-1
- id: verify-recover
  source: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  file: contracts/Bridge.sol
  line: 293
  has: UtilityHelper.recoverSigner(message, signature) == user,
  says: trigger requires the signature to recover the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  file: contracts/libraries/UtilityHelper.sol
  line: 22
  has: return ecrecover(message, v, r, s);
  says: the signature is recovered with the ecrecover precompile only
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the implementation code
  for:
  - action
  - evidence-1
- id: payout-mint
  source: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  file: contracts/Bridge.sol
  line: 204
  has: IToken(triggerToken).mint(_to, transferAmount);
  says: trigger mints the bridged tokens to the recipient _to
  for:
  - evidence-1
  - what
- id: payout-transfer
  source: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  file: contracts/Bridge.sol
  line: 212
  has: IToken(triggerToken).safeTransfer(_to, transferAmount);
  says: trigger transfers wrapped tokens to the recipient _to
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: unique-id
  call: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  fn: uniqueID()(uint256)
  args: []
  is: '8'
  says: eight deposits have been recorded, so the proxy is initialized and in use
  for:
  - notes
- id: chain-type
  call: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  fn: currentChainType()(uint8)
  args: []
  is: '1'
  says: the bridge runs as chain type 1 at the block
  for:
  - notes
- id: maintenance
  call: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  fn: maintenance()(bool)
  args: []
  is: false
  says: the proxy is not in maintenance at the block
  for:
  - notes
- id: deposit
  source: '0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438'
  file: contracts/Bridge.sol
  line: 122
  has: token.safeTransferFrom(msg.sender, address(this), _amount);
  says: deposit pulls the token from the caller into the bridge; it pays nothing out
  for:
  - notes
- id: fee-zero
  call: '0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831'
  fn: feeValues()(uint128)
  is: 0
  says: the platform fee is 0 at the block, so trigger pays the owner no fee
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4fc253b3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: OwnedUpgradeabilityProxy 0x4fc253b3 delegates to the verified Bridge 0x2d9f3e1d (custom implementation
    slot; implementation() checked). trigger is onlyOwner and recovers the named user''s ECDSA signature over user,
    chains, amount and recipient before minting or releasing bridged tokens to _to. PQ-16 migration notice, INFORMATIONAL,
    impact funds-locked, unfixed: no-vouch under the lead''s 2026-12-21 15:00 interim (#209): the user whose signature
    is required is the one who loses, the owner sends trigger and cannot make the user''s account vouch, and there
    is no ERC-1271 path. Header facts stated with checks: proxy_of 0x2d9f3e1d, admin proxyOwner 0x5547801e, upgradeable
    yes; owner 0x99834733 is live; uniqueID 8 and maintenance false. Refuter agreed with no objection; no reader
    correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trigger is onlyOwner and requires ecrecover == user; the owner sends it, so a migrated user cannot vouch; proxy implementation, owner, upgrade and liveness checks re-ran."
  claims: "78a34e5bff279b69ab8cfc91d113dfb7112f71e2c78b263ce713368bae114d68"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trigger is onlyOwner and requires ecrecover == user; the owner sends it, so a migrated user cannot vouch; proxy implementation, owner, upgrade and liveness checks re-ran."
  claims: "78a34e5bff279b69ab8cfc91d113dfb7112f71e2c78b263ce713368bae114d68"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trigger is onlyOwner and needs the signature of the user; feeValues is 0 at the block and the call pays the owner nothing, so the sender is a set party with no loss: no-vouch"
  claims: "0dc0523d5f4611cf61b332726cd58e53f1e620b5b04ed4c32ce8feba8f0bbec2"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "0dc0523d5f4611cf61b332726cd58e53f1e620b5b04ed4c32ce8feba8f0bbec2"
related: []
---

## What happens

This proxy runs a burn bridge: trigger mints or releases bridged tokens after recovering the named user's ECDSA signature. Only the owner can call trigger, and it earns nothing (the platform fee is 0), so a user whose account has real code cannot vouch and its bridged tokens stay locked.

## Evidence

- [trigger](https://etherscan.io/address/0x2d9f3e1d9ff9d558a0070b1388bd3b41f2dd2438#code) is onlyOwner, requires a signature over the user, chains, amount and recipient that recovers the named user, then mints or releases the tokens; it has no ERC-1271 path.
- [owner()](https://etherscan.io/address/0x4fc253b3d25a0be792b7e338aa01ddf6ac17d831#code) returns 0x99834733c91aae2f5bb0725105c9e843cb297a27, a live account; a stranger's call to trigger reverts at the owner check.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The proxy 0x4fc253b3 delegates (OwnedUpgradeabilityProxy.sol 176) to implementation() 0x2d9f3e1d at the block, the verified Bridge. proxyOwner() is 0x5547801e and upgradeTo is onlyProxyOwner (line 95). Bridge.trigger (Bridge.sol 158-267) is onlyOwner (171; Ownable.sol 24): owner() is 0x99834733 at the block. trigger calls verifySignature (172-179), which hashes user, sourceChainType, currentChainType, amount and to (288), recovers the signer with UtilityHelper.recoverSigner (293; UtilityHelper.sol 22 ecrecover) and requires the recovered address to equal user (293). It then mints or transfers the bridged tokens to _to (204, 212, 220). Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so trigger reverts INVALID Signature! when the user's account has real code. The owner sends trigger, not the user, and the owner is a set party that earns nothing: feeValues() is 0 at the block (check fee-zero), so trigger pays no platform fee to the receiver. The owner loses nothing if the check fails, so the user cannot count on a vouch and no-vouch stays under the owner's sender ruling. No ERC-1271 path exists. The proxy is in use: uniqueID 8, currentChainType 1, owner set, maintenance false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the implementation code (no-1271, no-1271-legacy), and verifySignature recovers with ecrecover only.
- Ruled out: A direct path for the user: trigger is onlyOwner and requires the user's signature; deposit only takes tokens in and emits an event, it releases nothing (deposit).
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that mints or releases the tokens, and the signer is the party who loses, not another party.
- Ruled out: Fixed gas (PQ-14): UtilityHelper.recoverSigner calls ecrecover with all gas; no gas amount is fixed.
- Ruled out: Unused implementation: the row's address is the proxy, in use (owner set, uniqueID 8, currentChainType 1, not in maintenance), delegating to the verified Bridge 0x2d9f3e1d.
- Ruled out: A closed path: owner 0x99834733 has sent 3,667 transactions and is live; the proxy is not in maintenance; trigger has no pause.
- Ruled out: A sender-gas-limit failure or replay: the dossier lists no transactions or replays of this address.
- Ruled out: Covered by the amended text: the signer is the one who loses and the owner sends trigger, so the signer cannot vouch; unfixed no-vouch (the owner's sender rule, 2026-12-23).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the owner sends trigger and earns nothing; stays no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

