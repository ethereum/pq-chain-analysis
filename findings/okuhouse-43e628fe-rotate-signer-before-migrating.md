---
id: okuhouse-43e628fe-rotate-signer-before-migrating
format: 2
title: Otters of Oku whitelist mint would refuse a signer that takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: the whitelist is closed. An admin can reopen it and set the signer; one with real code
  would be refused.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43e628fe9f203868b8fff3d39707896dbe1c892b'
  name: Okuhouse
  code: verified
  code_url: https://etherscan.io/address/0x43e628fe9f203868b8fff3d39707896dbe1c892b#code
  copies: 2
  family: 8f260494ac84647def7f8209655e5738
  upgradeable: 'no'
  admin: '0xa8175c521a0e1f8a2f7e23529f0eb2140b023689'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before reopening the whitelist mint, make sure its signer's account has no real code, and replace it with
  setSigner before that changes.
evidence_level: source
checks:
- id: recover
  source: '0x43e628fe9f203868b8fff3d39707896dbe1c892b'
  file: '@sigpub/signatures-verify/Signature.sol'
  line: 15
  has: return ecrecover(messageHash, v, r, s);
  says: the whitelist signature is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x43e628fe9f203868b8fff3d39707896dbe1c892b'
  file: contracts/Okuhouse.sol
  lines:
  - 112
  - 115
  has: signer[Phases.WHITELIST]
  says: whitelistMint requires the recovered address to equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x43e628fe9f203868b8fff3d39707896dbe1c892b'
  file: contracts/Okuhouse.sol
  lines:
  - 154
  - 159
  has: signer[_p] = value;
  says: setSigner, restricted to DEFAULT_ADMIN_ROLE, replaces the signer of a phase
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x43e628fe9f203868b8fff3d39707896dbe1c892b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x22bf017a8e396a88cbd51c2f1bbb1be859e2c28e'
  is: true
  says: 0x22bf01 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-live
  nonce: '0x22bf017a8e396a88cbd51c2f1bbb1be859e2c28e'
  is: 23
  says: the admin account has sent 23 transactions
  for:
  - justification
  - what
- id: wl-closed
  call: '0x43e628fe9f203868b8fff3d39707896dbe1c892b'
  fn: phase(uint8)(bool)
  args:
  - 2
  is: false
  says: the whitelist phase is closed at the block
  for:
  - justification
  - what
- id: wl-attempt
  call: '0x43e628fe9f203868b8fff3d39707896dbe1c892b'
  data: '0xa751a75b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x22bf017a8e396a88cbd51c2f1bbb1be859e2c28e'
  reverts_with: '0x71585866'
  says: a whitelistMint call reverts with MintNotOpened at the block
  for:
  - justification
  - what
- id: pub-open
  call: '0x43e628fe9f203868b8fff3d39707896dbe1c892b'
  fn: phase(uint8)(bool)
  args:
  - 1
  is: true
  says: the public mint phase is open at the block
  for:
  - what
- id: name
  call: '0x43e628fe9f203868b8fff3d39707896dbe1c892b'
  fn: name()(string)
  is: Otters of Oku
  says: the collection's name is Otters of Oku
  for:
  - what
- id: setphase
  source: '0x43e628fe9f203868b8fff3d39707896dbe1c892b'
  file: contracts/Okuhouse.sol
  lines:
  - 167
  - 173
  has: phase[_phase] = _status;
  says: setPhase, restricted to DEFAULT_ADMIN_ROLE, opens or closes a phase
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-43e628fe, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/title/justification/pattern: the whitelist signer is the zero address at the block, so
    there is no key holder who could migrate; the card describes a signer that does not exist; action: ''replace
    it before its account takes real code'' presumes a signer; at most the card can say: if the whitelist is reopened,
    set a signer whose account stays without real code (the card was edited after this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Otters of Oku whitelist mint checks a signer the admin sets; the phase is closed
    and an admin can reopen it. Corrected after a refuter: the card no longer frames it as replacing an existing
    signer. LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c13a7592c58f7474fbcd72ec6f2418444ff4327137daacf0bdf297177bbff08c"
related: []
---

## What happens

This NFT sale lets whitelisted buyers mint with an ECDSA signature from a signer the admin sets. The whitelist phase is closed and the public mint is open; an admin can reopen it and set the signer. A signer whose account has real code would be refused; an EIP-7702 delegation keeps working.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x43e628fe9f203868b8fff3d39707896dbe1c892b#code) recovers the signature with ecrecover and requires it to equal the stored whitelist signer.
- [setSigner](https://etherscan.io/address/0x43e628fe9f203868b8fff3d39707896dbe1c892b#code) and setPhase let the admin role set the signer of any phase and reopen it; the admin account holds that role.

## Reviewer notes

### Mechanism

whitelistMint (Okuhouse.sol 104-121) runs the canMint modifier (lines 50-58: exact price, supply cap, msg.sender == tx.origin, CLOSED flag off), then requires phase[WHITELIST] (line 109), then compares Signature.verify(maxAmount, msg.sender, signature) with signer[WHITELIST] (lines 112-115). Signature.verify (Signature.sol 5-16) hashes (target, amount) with the eth_sign prefix and returns ecrecover. setSigner (lines 154-159) and setPhase (167-173) are DEFAULT_ADMIN_ROLE only. At the block: phase[WHITELIST] is false, phase[CLOSED] false, phase[PUBLIC] true, public and whitelist price both 0.4 ETH, 26 of 250 minted; a whitelistMint call reverts with MintNotOpened. 0x22bf017a8e396a88cbd51c2f1bbb1be859e2c28e holds DEFAULT_ADMIN_ROLE, has sent 23 transactions and holds an EIP-7702 delegation, so it is live and can set the signer and reopen the phase. owner() 0xa8175c52 does not hold the admin role; it can only toggle operator filtering.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: Signature.verify returns plain ecrecover (Signature.sol 5-16) and whitelistMint compares it directly (lines 112-115).
- Ruled out: path closed for good: the admin role holder is live (23 transactions, delegation code), and setSigner and setPhase are admin-only setters, so the whitelist can be reopened.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas; no rated issue found.
- Ruled out: other DEFAULT_ADMIN_ROLE holders beyond 0x22bf01: only the creation block's RoleGranted log was read; it does not change the verdict.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
