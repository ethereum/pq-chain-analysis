---
id: unorderedforwarder-294fe22b-signed-shortcut-lost
format: 2
title: Relayed calls stop working for signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls are lost; a signer can still send the call itself, and nothing here is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  name: UnorderedForwarder
  code: verified
  code_url: https://etherscan.io/address/0x294fe22bcf44ff08a730c7791ae0e9f473c13876#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell signers to send their calls directly, not through this forwarder, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  file: src/common/UnorderedForwarder.sol
  line: 71
  has: require(mtxHash.recover(signature) == mtx.from, "FWD_INVALID_SIGNATURE");
  says: verify requires the ECDSA signer to be the meta-transaction's from address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: forward
  source: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  file: src/common/UnorderedForwarder.sol
  line: 118
  has: 'mtx.to.call{ value: mtx.value }(abi.encodePacked(mtx.data, mtx.from))'
  says: _execute calls the target with the signer's address appended to the data
  for:
  - action
  - evidence-2
  - justification
  - what
- id: live-ok
  call: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  data: '0xb0565b2700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b28000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c4608ce9746e96a7dc8aefba0d2b0e5ea006a1dd7277178ac908b43d787377935ab3b465e347c04a0f156838ea0ef39ea81a1fe1494f76acf00300caf1e1bbe91c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xf7207d1f132e579433d550b5a683cf6b0d540983b21c8221ec931bf95f93318c'
  says: a meta-transaction signed by its from address passes verify at the block, so the signed path is open
  for:
  - what
- id: live-bad
  call: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  data: '0xb0565b2700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000294fe22bcf44ff08a730c7791ae0e9f473c13876000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b28000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c4608ce9746e96a7dc8aefba0d2b0e5ea006a1dd7277178ac908b43d787377935ab3b465e347c04a0f156838ea0ef39ea81a1fe1494f76acf00300caf1e1bbe91c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: FWD_INVALID_SIGNATURE
  says: the same signature with another from address is refused with FWD_INVALID_SIGNATURE
  for:
  - evidence-1
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  is: 0
  says: the forwarder holds no ETH at the block
  for:
  - justification
- id: no-proxy
  storage: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgradeto
  selector: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-upgradetoandcall
  selector: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - notes
- id: upgrade-reverts
  call: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  fn: upgradeTo(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts: true
  says: a call that tries upgradeTo reverts at the block
  for:
  - notes
- id: upgrade-call-reverts
  call: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  reverts: true
  says: a call that tries upgradeToAndCall reverts at the block
  for:
  - notes
- id: no-owner
  selector: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: owner-reverts
  call: '0x294fe22bcf44ff08a730c7791ae0e9f473c13876'
  fn: owner()(address)
  reverts: true
  says: a call to owner() reverts at the block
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
- who: r-294fe22b1, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: verify requires the recovered signer to equal mtx.from (UnorderedForwarder.sol:71), shown live at the block by a passing signed call and a refused one; _execute appends mtx.from (line 118)"
  claims: "6c8f51d5db4c92f0736dc03b861243a0d0f9c8768a75329ef66f6b3b2d2b9dfe"
related: []
---

## What happens

This forwarder relays a call to any contract on behalf of the address that signed it, after checking the ECDSA signature. Once a signer's account takes real code, its signature no longer recovers and the relay refuses it; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x294fe22bcf44ff08a730c7791ae0e9f473c13876#code) requires the recovered signer to equal the sender named in the call, and refuses the same signature for another sender.
- [_execute](https://etherscan.io/address/0x294fe22bcf44ff08a730c7791ae0e9f473c13876#code) calls the target with the signer's address appended, so the target treats the signer as the caller.

## Reviewer notes

### Mechanism

execute and batchExecute (lines 79-105) call _execute (lines 107-134), which checks the gas price and the forwarder's ETH, then verify (lines 50-77): the EIP-712 hash of the meta-transaction must not be expired, its ECDSA signature must recover to mtx.from, and it must not have run before. _execute then calls mtx.to with mtx.data followed by mtx.from, the ERC-2771 convention. ECDSA.recover (OpenZeppelin, line 157) calls the precompile with all remaining gas, so no gas amount is fixed. Under EIP-8151 a signer whose account has real code recovers nothing and verify reverts with FWD_INVALID_SIGNATURE. The address is not a proxy; its code has no owner, upgradeTo or upgradeToAndCall function, and calls trying each revert.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or msg.sender == from path: verify (lines 50-77) has none, so the loss is complete inside this forwarder; the direct path is the signer's own call to the target.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 157).
- Ruled out: a proxy or copies: the EIP-1967 slot is empty and the review's copy and runner tables list no other address running this code.
- Ruled out: funds at stake: the forwarder holds 0 ETH at the block.
- Ruled out: a dead path: a call to verify at the block with a fresh signed meta-transaction returns its hash, so the signed path is open.
- Ruled out: who relays through this forwarder and which targets trust it as their ERC-2771 forwarder is not established; the card does not name a team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
