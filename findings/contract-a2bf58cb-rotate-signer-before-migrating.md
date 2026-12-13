---
id: contract-a2bf58cb-rotate-signer-before-migrating
format: 2
title: Bridge executors' signatures only replace their own set; rotate first
status: candidate
severity: INFORMATIONAL
justification: The set guards only its own replacement; funds rely on it only if the admin upgrades to code that
  uses it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  code: bytecode
  code_url: https://etherscan.io/address/0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80#code
  proxy_of: '0xc3afc413734431f3bd3d162904a9da4c4288c03f'
  copies: 4
  family: 76555dff16a30fc8421c083148c0f820
  upgradeable: 'yes'
value:
  usd: 2202
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an executor's key with updateExecutors before that executor moves its account to real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c3afc413734431f3bd3d162904a9da4c4288c03f'
  says: the proxy runs implementation 0xc3afc413734431f3bd3d162904a9da4c4288c03f
  for:
  - notes
- id: ecrec
  bytecode: '0xc3afc413734431f3bd3d162904a9da4c4288c03f'
  has: 82805260015afa15610f2357600051610f1e92610f19916001600160a01b031614612207
  says: the code calls ecrecover with all gas and compares the recovered address with the expected executor
  for:
  - evidence-1
  - what
- id: channel
  bytecode: '0xc3afc413734431f3bd3d162904a9da4c4288c03f'
  has: 4d65726c696e206d4254432042726964676
  says: the code carries the text "Merlin mBTC Bridge"
  for:
  - notes
- id: sel-update
  selector: '0xc3afc413734431f3bd3d162904a9da4c4288c03f'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)
  says: the code has updateExecutors, which replaces the executor set
  for:
  - action
  - justification
  - what
- id: no-exec-lock
  selector: '0xc3afc413734431f3bd3d162904a9da4c4288c03f'
  fn: executeLock(bytes32,bytes32[],bytes32[],address[],uint256)
  absent: true
  says: no signed lock execution in the deployed code
  for:
  - justification
  - what
- id: no-exec-unlock
  selector: '0xc3afc413734431f3bd3d162904a9da4c4288c03f'
  fn: executeUnlock(bytes32,bytes32[],bytes32[],address[],uint256)
  absent: true
  says: no signed unlock in the deployed code
  for:
  - justification
  - what
- id: no-exec-mint
  selector: '0xc3afc413734431f3bd3d162904a9da4c4288c03f'
  fn: executeMint(bytes32,bytes32[],bytes32[],address[],uint256)
  absent: true
  says: no signed mint in the deployed code
  for:
  - justification
  - what
- id: no-exec-burn
  selector: '0xc3afc413734431f3bd3d162904a9da4c4288c03f'
  fn: executeBurn(bytes32,bytes32[],bytes32[],address[],uint256)
  absent: true
  says: no signed burn in the deployed code
  for:
  - justification
  - what
- id: executors
  call: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  fn: executorsForIndex(uint256)(address[])
  args:
  - 0
  is:
  - '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  - '0x9e498dd03c5e984c105e83221aa911dec4844db5'
  - '0x32369c32113d6a85d4b71faa40ddd048187dce79'
  - '0xcd6d31668524598755b81a2cee068ae2ea6979b9'
  says: executor set 0 holds four addresses
  for:
  - action
  - evidence-2
  - what
- id: threshold
  call: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  fn: exeThresholdForIndex(uint256)(uint256)
  args:
  - 0
  is: 3
  says: three executors must sign
  for:
  - evidence-2
  - what
- id: no-next
  call: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  fn: exeActiveSinceForIndex(uint256)(uint256)
  args:
  - 1
  reverts: true
  says: 'no second executor set exists: set 0 was never replaced'
  for:
  - evidence-2
- id: junk-sig
  call: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  data: '0x9c20c97c00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006affb287000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000014eb4ac6dd1473b258d088e6ef214b2bcdc53c0000000000000000000000000000000000000000000000000000000000000003111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000322222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000014eb4ac6dd1473b258d088e6ef214b2bcdc53c0000000000000000000000009e498dd03c5e984c105e83221aa911dec4844db500000000000000000000000032369c32113d6a85d4b71faa40ddd048187dce79'
  reverts_with: Invalid signature
  says: an update naming three real executors with signatures they did not make is refused
  for:
  - action
  - evidence-1
  - what
- id: too-few
  call: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  data: '0x9c20c97c00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006affb2870000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000014eb4ac6dd1473b258d088e6ef214b2bcdc53c00000000000000000000000000000000000000000000000000000000000000021111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000014eb4ac6dd1473b258d088e6ef214b2bcdc53c0000000000000000000000009e498dd03c5e984c105e83221aa911dec4844db5'
  reverts_with: Does not meet threshold
  says: two executors alone cannot replace the set
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  is: 1220200000000000000
  says: the proxy holds 1.2202 ETH
  for:
  - what
- id: withdraw-ok
  call: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x666d6b8a44d226150ca9058beebafe0e3ac065a2'
  is: 0x
  says: the proposer withdraws ETH with a plain call and no signature
  for:
  - what
- id: withdraw-gate
  call: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  reverts_with: Require a proposer
  says: withdraw is refused to anyone who is not a proposer
  for:
  - what
- id: proposer
  call: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  fn: proposerOfIndex(uint256)(address)
  args:
  - 0
  is: '0x666d6b8a44d226150ca9058beebafe0e3ac065a2'
  says: the proposer at the block
  for:
  - notes
- id: admin
  call: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  fn: getAdmin()(address)
  is: '0x62426f5ae00d82fb0e2d90a0c024ca83382740ff'
  says: the admin at the block
  for:
  - justification
  - what
- id: admin-owners
  call: '0x62426f5ae00d82fb0e2d90a0c024ca83382740ff'
  fn: getOwners()(address[])
  is:
  - '0x9e498dd03c5e984c105e83221aa911dec4844db5'
  - '0x32369c32113d6a85d4b71faa40ddd048187dce79'
  - '0xcd6d31668524598755b81a2cee068ae2ea6979b9'
  - '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  says: the admin Safe's owners are the four executors
  for:
  - notes
- id: upgrade-admin
  call: '0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80'
  from: '0x62426f5ae00d82fb0e2d90a0c024ca83382740ff'
  is: 0x
  says: the admin can upgrade the proxy
  data: '0x4f1ef286000000000000000000000000c3afc413734431f3bd3d162904a9da4c4288c03f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a2bf58cb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: the running implementation has no signed lock, unlock, mint or burn, so the executor
    set guards only its own replacement; the card must say the bridge is dormant and the notice matters only if
    the admin upgrades back to bridge code; path-closed: not closed for good (admin Safe 3 of 4 can upgrade), so
    it stays a notice, but one that states the dormancy, which this card omits (the card was edited after this answer)'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bridge proxy (unverified code): three of four stored executor keys sign with ECDSA, but in the
    code that runs only to replace their own set (no signed lock, unlock, mint or burn). INFORMATIONAL PQ-17 notice:
    rotate first; the admin Safe (same four keys, 3 of 4) can upgrade. Refuter objected that the card implied bridge
    funds rely on the set: reader corrected the title and text with the absent-selector checks. The dormancy point
    was overruled: the card claims no activity and the admin can upgrade.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover bytecode, junk-sig and too-few calls, executor set and threshold reads, absent execute selectors and the proposer-only withdraw calls back every claim"
  claims: "c053631ed4e8503c412a9b014debcac04ab463c19478cc40e551a0025bc90356"
related: []
---

## What happens

Three of four stored executor keys sign with ECDSA, but only to replace their own set: this code has no signed lock, unlock, mint or burn. If two move to real code, only an admin upgrade replaces the set; an EIP-7702 delegation keeps working. Its 1.22 ETH leaves by the proposer's unsigned withdraw.

## Evidence

- [The code](https://etherscan.io/address/0xc3afc413734431f3bd3d162904a9da4c4288c03f#code) recovers each executor's signature with ECDSA and reverts with "Invalid signature" when it is not that executor.
- [The proxy](https://etherscan.io/address/0xa2bf58cbaeffc76f8433b7b8492010ac8a51ef80) stores four executors with a threshold of three, set once and never replaced.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified implementation 0xc3afc413… (8,937 bytes, channel string "Merlin mBTC Bridge"). Its one call to the ecrecover precompile (all gas) sits in the multi-signature check behind updateExecutors (0x9c20c97c): it requires at least the threshold of executors from the stored set at exeIndex, recovers each signature over an "Ethereum Signed Message" text "Sign to update executors to:" and requires the result to equal the named executor, else "Invalid signature". At the block, set 0 holds four executor EOAs with threshold 3 and no later set exists. Unlike the verified source bundled with the proxy, this code has no executeLock, executeUnlock, executeMint or executeBurn: the executor set gates only its own replacement. withdraw(uint256) sends ETH to the caller when it is a proposer (0x666d6b8a…, an EOA with an EIP-7702 delegation), with no signature. upgradeToAndCall is admin-only; the admin is a Safe 1.3.0 whose owners are the same four executors, threshold 3.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for executors with code: the code has one recovery and compares its result directly with the executor (bytes 82805260015afa…1416 at offset 0xef4).
- Ruled out: a fixed gas amount: the precompile call forwards GAS (60015afa).
- Ruled out: the verified AtomicLockContract and AtomicMintContract sources bundled with the proxy: their executeLock, executeUnlock, executeMint and executeBurn selectors are absent from the code that runs, so the card describes the deployed code only.
- Ruled out: a signed path that releases funds: withdraw is gated on the proposer and takes no signature; the 1,602 recoveries up to block 22,766,381 recovered the four executors, from earlier code.
- Ruled out: a rescue without the executors: the admin Safe can upgrade the proxy (an eth_call of upgradeToAndCall from it succeeds), but its owners are the same four keys.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
