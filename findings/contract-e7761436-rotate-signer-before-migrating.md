---
id: contract-e7761436-rotate-signer-before-migrating
format: 2
title: Claim signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signer's own account takes real code; the admin key can then install a fresh
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7761436b3ce4a690cec3555f845e3dc52050291'
  code: bytecode
  code_url: https://etherscan.io/address/0xe7761436b3ce4a690cec3555f845e3dc52050291#code
  proxy_of: '0x38974455f07c67bd959942d1e17b971d76392599'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4f644a0f2ce372a3ec70a06e9494b0c6ae4bb138'
value:
  usd: 8
  whose: users
  basis: held
activity: {}
impact: liveness
action: Install a fresh signer key with setSigner from the admin key before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xe7761436b3ce4a690cec3555f845e3dc52050291'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000038974455f07c67bd959942d1e17b971d76392599'
  says: the proxy's implementation slot names the 7,818-byte implementation that runs at this address
  for:
  - notes
- id: signer-getter
  call: '0xe7761436b3ce4a690cec3555f845e3dc52050291'
  fn: signerAddress()(address)
  is: '0xe2c2b79a1de331f86f96deaef62f1131910aa63f'
  says: the contract's own getter returns the stored signer key
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0xe7761436b3ce4a690cec3555f845e3dc52050291'
  slot: '0x03'
  is: '0x000000000000000000000000e2c2b79a1de331f86f96deaef62f1131910aa63f'
  says: the trusted signer address is stored in slot 3
  for:
  - evidence-2
- id: personal-hash
  bytecode: '0x38974455f07c67bd959942d1e17b971d76392599'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes vouchers with the EIP-191 personal-message prefix before recovering
  for:
  - evidence-1
  - what
- id: claim-window
  bytecode: '0x38974455f07c67bd959942d1e17b971d76392599'
  has: 4578706972656420436c61696d2054696d65
  says: claim functions guarded by an expiry check ('Expired Claim Time') exist in the code
  for:
  - evidence-1
  - what
  - whose
- id: no-1271
  bytecode: '0x38974455f07c67bd959942d1e17b971d76392599'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the runtime code, so a signer with code gets no second
    chance
  for:
  - evidence-1
  - what
- id: no-1271-oz56
  bytecode: '0x38974455f07c67bd959942d1e17b971d76392599'
  has: 630b135d3f600181
  absent: true
  says: no OpenZeppelin-5.6-style compiled ERC-1271 selector compare exists either
  for:
  - notes
- id: setsigner-guard
  call: '0xe7761436b3ce4a690cec3555f845e3dc52050291'
  fn: setSigner(address,address)
  args:
  - '0xe2c2b79a1de331f86f96deaef62f1131910aa63f'
  - '0xe2c2b79a1de331f86f96deaef62f1131910aa63f'
  from: '0xc8fb19be4335638f3d83f545d531ec5695dd4a85'
  reverts_with: must have admin role
  says: setSigner is guarded by the admin role; a non-holder cannot replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-count
  call: '0xe7761436b3ce4a690cec3555f845e3dc52050291'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the default admin role has exactly one member
  for:
  - notes
- id: role-member
  call: '0xe7761436b3ce4a690cec3555f845e3dc52050291'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xe44004e21a71f1258223c0b8b3159358479e3d19'
  says: the sole admin-role member is an EOA that can rotate the signer key
  for:
  - action
  - justification
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe7761436b3ce4a690cec3555f845e3dc52050291'
  is: 4459799588571147
  says: the proxy holds about 0.0045 ETH that the claim path releases
  for:
  - what
  - whose
- id: signer-nonce
  nonce: '0xe2c2b79a1de331f86f96deaef62f1131910aa63f'
  is: 0
  says: the signer account has never sent a transaction, so its key is presumed live
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e7761436, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETH-claim proxy over an unverified implementation: two voucher-claim paths recover ECDSA signatures
    and require the recovered address to equal a stored signer (a live key account that never transacted), which
    the sole default-admin (which also owns the ProxyAdmin) can replace with setSigner in both slots. INFORMATIONAL
    PQ-17 notice, not LOW: if that signer account takes real code, claims stop for all users until the key is replaced.
    Bytecode evidence with behavioral probes (a forged signature verifies for the right signer and fails otherwise)
    and one open question (who holds the signer and admin keys) keep it a candidate. Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: both claim paths recover with the precompile and compare against the stored signer with no ERC-1271 fallback, setSigner is admin-gated with a live admin, and the refuter's forged-signature probe confirms the verifier's behavior"
  claims: "b1aeeabd61765fa1e3a90aefb68ae2ab5819a8145cd4d105717f7867fbaa1780"
related: []
---

## What happens

Users release this contract's ETH with vouchers signed by one stored signer key; it holds about 0.0045 ETH for those claims. When that signer's account takes real code, both claim paths stop until the admin key installs a fresh signer; an EIP-7702 delegation keeps working.

## Evidence

- [Implementation code](https://etherscan.io/address/0x38974455f07c67bd959942d1e17b971d76392599) verifies personal-message ECDSA signatures with no ERC-1271 fallback.
- [The proxy](https://etherscan.io/address/0xe7761436b3ce4a690cec3555f845e3dc52050291) stores the signer in slot 3 and lets only the default admin role replace it with setSigner.

## Reviewer notes

### Mechanism

The proxy (a TransparentUpgradeableProxy; its EIP-1967 slot names unverified implementation 0x38974455f07c67bd959942d1e17b971d76392599, 7,818 bytes) holds about 0.0045 ETH. The implementation has exactly one ecrecover call: two claim functions build a voucher message in memory (the caller's address and a per-claim index/deadline), hash it with the EIP-191 personal-message prefix, recover the signer from a 65-byte signature, and require the recovered address to equal the stored signer. The signer sits in slot 3 (mirrored at bits 16+ of slot 2, whose low bytes hold flags); signerAddress() returns it. After the signature check the claim path checks a used-claims bitmap, an expiry ('Expired Claim Time'), an enabled flag in slot 7 (zero, so claims are open at the block), and pays ETH to the caller. setSigner(address,address) writes a new signer into both slots and requires the caller to hold the default admin role (bytes32(0)); any other address reverts with 'must have admin role'. That role has one member, 0xe44004e21a71f1258223c0b8b3159358479e3d19, an EOA (nonce 28) that also owns the ProxyAdmin, so the same key can upgrade the implementation. The signer 0xe2c2b79a1de331f86f96deaef62f1131910aa63f is an EOA that has never sent a transaction (nonce 0), so its key is presumed live. Under EIP-8151, once that account takes real code, ecrecover returns nothing and both claims revert for every user until setSigner installs a fresh EOA signer; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 route for a signer with code: the runtime code has no isValidSignature selector 0x1626ba7e and no OpenZeppelin-5.6-style compiled selector compare, so the signature check fails outright once the signer takes real code.
- Ruled out: EIP-8151 still recovers accounts that hold an EIP-7702 delegation, so only real code on the signer's account triggers this; the card says real code.
- Ruled out: A second, rated issue beside this notice: none found. No replay is listed for this address and no sender-gas path was measured; the claims verify one signature each.
- Ruled out: The implementation address itself was settled separately as not in use (its own storage empty and no ETH); this card describes the proxy alone, the address users call.

### Questions

- Who holds the signer key and who holds the admin key is not shown on chain; the team contact for outreach needs the project's own records.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
