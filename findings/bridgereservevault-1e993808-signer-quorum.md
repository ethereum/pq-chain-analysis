---
id: bridgereservevault-1e993808-signer-quorum
format: 2
title: Reserve vault pays vouchers on two stored signers' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forged signer keys pay the pool out to any address; the fix is a new vault the owner moves users to.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x1e993808a6c21647b477bf58f3569a6acd3b084e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1e993808a6c21647b477bf58f3569a6acd3b084e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf7761357f9ad72ac90e31613af89ddd1a6027cf3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a new vault that checks post-quantum signatures and move users to it before unpausing this one.
evidence_level: bytecode
checks:
- id: recover
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: BridgeVault.sol
  line: 320
  has: address a = ecrecover(digest, v, r, s);
  says: _verifyThreshold recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: release-gate
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: BridgeVault.sol
  line: 167
  has: external notPaused nonReentrant
  says: release reverts on the pause flag before _verifyThreshold (the signature check) ever runs
  for:
  - what
- id: paused-true
  call: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  fn: paused()(bool)
  is: true
  says: The pause flag is on at the block
  for:
  - action
  - what
  - notes
- id: no-locked-native
  call: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  fn: lockedOf(address)(uint256)
  args:
  - '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  is: 0
  says: lockedOf[NATIVE] is 0, so a native release would also fail EXCEEDS_LOCKED once unpaused
  for:
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  is: 0
  says: The vault holds 0 ETH at the block
  for:
  - notes
- id: setpaused-source
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: BridgeVault.sol
  lines:
  - 251
  - 257
  has: function setPaused(bool p) external {
  says: setPaused lets the owner set the flag either way; a non-owner guard may only set it true
  for:
  - what
  - notes
- id: lock-open
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: BridgeVault.sol
  line: 134
  has: function lockNative(address to) external payable notPaused nonReentrant returns (uint256 n) {
  says: lockNative has no owner gate; once unpaused, any caller can refill lockedOf[NATIVE]
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  fn: owner()(address)
  is: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  says: The owner who can call setPaused(false) and addSigner is 0xf7761357f9ad72ac90e31613af89ddd1a6027cf3
  for:
  - notes
- id: setter
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: BridgeVault.sol
  line: 228
  has: function addSigner
  says: addSigner changes who may sign
  for:
  - justification
  - notes
- id: thr
  call: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  fn: threshold()(uint256)
  is: 2
  says: the signature check needs two signers
  for:
  - what
  - evidence-1
  - justification
- id: in-list
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: BridgeVault.sol
  line: 324
  has: if (isSigner[a]) count++;
  says: only addresses on the stored signer list count toward the threshold
  for:
  - what
  - evidence-1
- id: pool-not-per-user
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: BridgeVault.sol
  line: 185
  has: require(lockedOf[token] >= amount, "EXCEEDS_LOCKED");
  says: the release check is against the whole token pool, not the recipient's own lock
  for:
  - what
  - evidence-2
- id: window
  call: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  fn: releaseWindow()(uint256)
  is: 0
  says: no release cap window is set, so no cap bounds a voucher
  for:
  - notes
- id: no-proxy
  storage: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the vault is not a proxy
  for:
  - justification
  - action
- id: no-upgrade
  selector: '0x1e993808a6c21647b477bf58f3569a6acd3b084e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - action
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000001e993808a6c21647b477bf58f3569a6acd3b084e000000000000000000000000000000000000000000000000000000000000041d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000010de0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x56d8ccc57a3a501ae9d8306c36bdb968b09c83ba65a5eaf80d0b06499ff59e4a"
  says: "this contract's code, its 2 immutable words zeroed, hashes to this"
  for: [evidence-1, evidence-2, evidence-3, justification, notes, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000004cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c000000000000000000000000000000000000000000000000000000000000041d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000010de0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x56d8ccc57a3a501ae9d8306c36bdb968b09c83ba65a5eaf80d0b06499ff59e4a"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [evidence-1, evidence-2, evidence-3, justification, notes, what, whose]
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyThreshold needs two ordered stored signers via ecrecover; release pays from the pool; paused now, owner can unpause; no proxy slot or upgrade function"
  claims: "0be5fbfd0b6e1f5e22176c4327470976bc1b17edbae786a9c1b128b26210bb73"
- who: "skylenet:T-01a26350-4ead-768b-b064-36c83e0a898a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and node agree: release pays the pool on two stored signers' ecrecover signatures; the vault is paused, empty and immutable, so the fix is a new deployment."
  claims: "446c96963e4c8a11929306bffd76841cf74a1345221d901a1f1e7a06e844b200"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "94a5360fb0334cffa48b780a5538e7241094e65aa4b455babbf52f4c61dc1d12"
related: []
---

## What happens

The vault is paused and empty. Once unpaused, anyone can lock native tokens into it. Anyone may submit a voucher naming any recipient; release pays it from the token pool when two of the stored signers' ECDSA signatures pass the check. Forging both keys drains whatever the pool holds.

## Evidence

- [_verifyThreshold](https://etherscan.io/address/0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c#code) recovers each signature with ecrecover and needs two addresses on the stored signer list.
- [release](https://etherscan.io/address/0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c#code) is open to anyone and pays the voucher's recipient from the pool-level locked balance.
- [lockNative](https://etherscan.io/address/0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c#code) takes anyone's native tokens into the pool the releases pay from.

## Reviewer notes

### Mechanism

release (BridgeVault.sol 166-195) is open to any caller and pays the voucher's to. _verifyThreshold (307-327) recovers each 65-byte signature with ecrecover (320), counts only addresses with isSigner true (324) and needs threshold, two (326). The funds check is pool-level: lockedOf[token] >= amount (185), then it pays to (188-193). releaseWindow is 0, so the release-cap branch (175-184) never binds. lockNative (134) takes anyone's native tokens into the pool. The vault is paused at block 26,600,000 (paused() true), lockedOf[NATIVE] is 0 and it holds 0 ETH. setPaused (251-257) and addSigner (228) are onlyOwner (0xf7761357). The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3): the fix is a new deployment users move to.

### Checks

- eth_getCode at block 26,600,000: 11,055 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xf7761357f9ad72ac90e31613af89ddd1a6027cf3
- Etherscan shows source for 0x1e993808a6c21647b477bf58f3569a6acd3b084e only as a Similar Match of 0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c (BridgeReserveVault), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- paused() true, lockedOf[NATIVE] 0 and value $0 at block 26,600,000; tokens locked after an unpause are exposed the same way.
- releaseWindow is 0, so no release cap bounds a forged voucher.
- addSigner and setPaused install other ECDSA keys or flip the pause; neither ends the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1576 against verified source; backed immutability with checks and tied the lock and action to theirs.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
