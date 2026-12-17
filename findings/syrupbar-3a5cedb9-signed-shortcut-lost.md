---
id: syrupbar-3a5cedb9-signed-shortcut-lost
format: 2
title: SyrupBar delegation by signature stops for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses signed delegation; a direct delegate call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  name: SyrupBar
  code: verified
  code_url: https://etherscan.io/address/0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26c1e10ab3af352c8f5dd8b0d612df5cb9026899'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell SYRUP holders whose accounts take real code to delegate by calling delegate from the account, not by
  signature.
evidence_level: source
checks:
- id: sig
  source: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  file: contracts/SyrupBar.sol
  line: 141
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-delegate
  source: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  file: contracts/SyrupBar.sol
  lines:
  - 142
  - 145
  has: return _delegate(signatory, delegatee);
  says: a non-zero recovered signer with the right nonce and unexpired signature delegates its own votes
  for:
  - evidence-1
  - what
- id: direct
  source: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  file: contracts/SyrupBar.sol
  lines:
  - 92
  - 94
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its votes directly, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 100 million SYRUP exist at the block
  for:
  - what
- id: no-1271
  selector: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no-permit
  selector: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no EIP-2612 permit
  for:
  - notes
- id: owner
  call: '0x26c1e10ab3af352c8f5dd8b0d612df5cb9026899'
  fn: syrup()(address)
  is: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  says: the owner contract names this address as its syrup token
  for:
  - notes
- id: impl-slot
  storage: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
- id: cake-bal
  call: '0x7c689f247efb8550974527ad9cdf81bcda4a8e32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  is: '0'
  says: the address holds no FOMOEGG
  for:
  - notes
- id: no-upgradeto
  selector: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-upgradetoandcall
  selector: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - notes
- id: upgrade-reverts
  call: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  fn: upgradeTo(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts: true
  says: a call that tries upgradeTo reverts at the block
  for:
  - notes
- id: upgrade-call-reverts
  call: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  reverts: true
  says: a call that tries upgradeToAndCall reverts at the block
  for:
  - notes
- id: nonowner-mint
  call: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  fn: mint(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000bad'
  - '1'
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'mint from an address other than the owner reverts with ''Ownable: caller is not the owner'''
  for:
  - notes
- id: nonowner-burn
  call: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  fn: burn(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000bad'
  - '1'
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'burn from an address other than the owner reverts with ''Ownable: caller is not the owner'''
  for:
  - notes
- id: nonowner-safecake
  call: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  fn: safeCakeTransfer(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000bad'
  - '1'
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'safeCakeTransfer from an address other than the owner reverts with ''Ownable: caller is not the owner'''
  for:
  - notes
- id: owner-is
  call: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  fn: owner()(address)
  is: '0x26c1e10ab3af352c8f5dd8b0d612df5cb9026899'
  says: the owner is the farm contract 0x26c1e10a
  for:
  - notes
- id: fomoegg-recover
  source: '0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7'
  file: contracts/Fomoegg.sol
  line: 114
  has: address signatory = ecrecover(digest, v, r, s);
  says: the other ecrecover in the compiled sources is in the Fomoegg contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3a5cedb91, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled a third time after the second card check rejected an ''only X can'' sentence: the reader
    had it backed by calls from an address without the role that revert, or reworded; SyrupBar''s ruled-out line
    about a single ecrecover was corrected (Fomoegg.sol line 114 has another, in a separate contract). Finding,
    pattern and rating unchanged.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signatory with ecrecover and delegates its votes (SyrupBar.sol:141-145); delegate (lines 92-94) does the same for the caller; no guard closes the path"
  claims: "880b63c858fb747817577a0bf186b248ed93290d73578e320dcc06031322a546"
related: []
---

## What happens

SyrupBar lets a SYRUP holder delegate its votes with an ECDSA signature (delegateBySig) or by calling delegate directly. A holder whose account takes real code loses only the signed path; an EIP-7702 delegation keeps working. 100 million SYRUP exist at the block.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x3a5cedb94df5f15a25fa7c904d8f383dbf1622a7#code) recovers the signer with ecrecover and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (SyrupBar.sol, lines 105-146) builds an EIP-712 digest, recovers the signatory with ecrecover (line 141), rejects the zero address, checks and bumps the signatory's nonce and the expiry, then calls _delegate(signatory, delegatee). delegate (lines 92-94) calls _delegate(msg.sender, delegatee), the same act without a signature. Under EIP-8151 ecrecover returns nothing for a signer with real code, so delegateBySig reverts on the zero-address check for that holder while delegate stays open. The contract is not a proxy, its code has no upgradeTo or upgradeToAndCall, and calls trying either revert. Its owner is a contract whose syrup() returns this address (a MasterChef-style farm); mint, burn and safeCakeTransfer (which moves FOMOEGG) revert for a caller other than the owner, and none of them takes a signature. totalSupply is 1e26 (100 million SYRUP) at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and the source has none.
- Ruled out: a permit: the source has no permit function and the runtime code has no permit selector; delegateBySig is the one function that recovers a signature (SyrupBar.sol's ecrecover is at line 141; the other compiled ecrecover, Fomoegg.sol line 114, belongs to the separate Fomoegg contract).
- Ruled out: a gas limit fixed on the recovery: ecrecover is called from Solidity with all remaining gas (line 141).
- Ruled out: money moved by the signature: delegateBySig only changes the delegate record and vote checkpoints (lines 207-217); the address holds no ETH and no FOMOEGG at the block.
- Ruled out: the path closed for good: delegateBySig has no pause, flag or owner guard (lines 105-146), and SYRUP has a supply at the block.
- Ruled out: copies or proxies running this code: the study's scan lists no proxy, clone or other copy of this code family at the block, and the EIP-1967 implementation slot here is empty; the address is a token used on its own (owner contract names it as syrup).
- Ruled out: the Fomoegg contract imported by the source: it has its own delegateBySig but is a separate contract (cake() at this address), not this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
