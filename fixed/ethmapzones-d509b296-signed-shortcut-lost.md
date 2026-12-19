---
id: ethmapzones-d509b296-signed-shortcut-lost
format: 2
title: ETHMap Zones holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for holders who move to real code; direct calls stay open and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  name: ETHMapZones
  code: verified
  code_url: https://etherscan.io/address/0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e388444731c38189c0685f6d98605107ff59282'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders who move their accounts to real code to call the contract directly; relayed calls need their
  ECDSA signature.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  line: 70
  has: return signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
  says: the relayed call counts only if the ECDSA signature recovers the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  line: 48
  has: address(this).call(abi.encodePacked(functionSignature, userAddress))
  says: the signed calldata runs as any function of the contract, with the user's address appended
  for:
  - evidence-1
  - what
- id: guards
  source: '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 40
  - 43
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: the relayed path checks the signature and a per-user nonce, no flag or window
  for:
  - what
- id: sender
  source: '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  file: contracts/OpenSeaWhitelistERC721.sol
  line: 41
  has: return ContextMixin.msgSender();
  says: every function takes its user from ContextMixin.msgSender
  for:
  - what
- id: direct
  source: '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  file: contracts/meta-transactions/ContextMixin.sol
  lines:
  - 14
  - 16
  has: sender = payable(msg.sender);
  says: a direct call acts for the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unwrap
  source: '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  file: contracts/ETHMapZones.sol
  lines:
  - 77
  - 81
  has: map.transferZone(zoneId, _msgSender());
  says: unwrapZone burns the NFT and returns the zone to its holder
  for:
  - evidence-2
  - justification
  - what
- id: no-pause
  selector: '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  fn: paused()
  absent: true
  says: the contract has no pause flag
  for:
  - what
- id: no-1271
  selector: '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: supply
  call: '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  fn: totalSupply()(uint256)
  is: '63'
  says: 63 zone NFTs exist at the block
  for:
  - what
- id: zone-held
  call: '0xb6bbf89c3dbba20cb4d5cabaa4a386acbbab455e'
  fn: getZone(uint256)(uint256,address,uint256)
  args:
  - '164'
  is:
  - '164'
  - '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  - '0'
  says: zone 164, the first NFT, is held by this contract in the ETHMap contract
  for:
  - what
- id: old-zones
  call: '0x7372d7fb769470ff57019404cbf6bc6515e39090'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  is: '0'
  says: the contract holds none of the old contract's NFTs, the only token it ever received
  for:
  - notes
- id: owner
  call: '0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0'
  fn: owner()(address)
  is: '0x7e388444731c38189c0685f6d98605107ff59282'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x7e388444731c38189c0685f6d98605107ff59282'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d509b296, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ETHMap Zones: the relayed call checks only an ECDSA recovery of the named user, no ERC-1271; a holder
    whose account takes real code loses it and keeps every direct call, including unwrapZone. INFORMATIONAL PQ-19;
    live (only a per-user nonce guards it, no pause). It holds 63 wrapped zones in the map contract, unpriced. Refuter
    agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction accepts only ecrecover == userAddress (NativeMetaTransaction.sol:70), no pause or 1271; _msgSender falls back to msg.sender (ContextMixin.sol:14-16), so direct calls remain"
  claims: "7ccce21838bd01cb669ab5cf416b3eaf54b07cb6f1a992eeda8475fe6bedcc96"
related: []
---

## What happens

ETHMap Zones holds ETHMap zones and issues 63 NFTs for them; a relayer can run any of its functions for a holder who signs with ECDSA. This path is live, with no pause. Holders whose accounts take real code lose it but can still call directly; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0#code) runs a call as the named user only if ecrecover returns that user; it never asks ERC-1271.
- Called directly, [unwrapZone](https://etherscan.io/address/0xd509b296183f45d50d49499e7bf6bf0b1a2ba6d0#code) and the other functions act for the caller, so a holder unwraps a zone without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 27-51) builds an EIP-712 hash of the user's nonce, address and calldata, requires ecrecover(hash, v, r, s) == userAddress (line 70), bumps the nonce and calls the contract itself with the user's address appended (line 48). _msgSender (OpenSeaWhitelistERC721.sol line 41, ContextMixin.sol lines 6-17) reads that appended address when msg.sender is the contract, else msg.sender. Every action (unwrapZone, wrapZone, prepareToWrapZone, migrate, transfers, approvals) uses _msgSender, so each is also open by a direct call. The only guard on the relayed path is the per-user nonce; there is no pause or switch. unwrapZone (ETHMapZones.sol lines 77-81) burns the NFT and hands the zone back in the map to the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: verify() compares only the ecrecover result, and the ERC-1271 selector is absent from the code.
- Ruled out: a rated issue: ecrecover is called through Solidity with all gas, and the dossier lists no replay that fails under EIP-8151 alone; nobody else holds a signature that the contract checks later.
- Ruled out: tokens held: Etherscan lists no ERC-20 or ERC-1155 transfers to the address, and its only NFT inflow (old ZONES at 0x7372…9090, taken in by migrate) is burned there: its balance at the block is 0. The zones themselves are held as entries in the ETHMap contract, unpriced.
- Ruled out: an owner path over wrapped zones: claimUnpreparedZone (owner only, owner 0x7e38…9282, an account with no code) mints only for zones held with no NFT and not prepared; it does not touch wrapped zones.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
