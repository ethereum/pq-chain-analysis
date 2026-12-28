---
id: contract-a03446f6-rotate-signer-before-migrating
format: 2
title: Gas paymaster's signing keys must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A listed signer that takes real code stops counting; the manager role must replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  code: bytecode
  code_url: https://etherscan.io/address/0xa03446f68faba25e6894fe9a9386ba829b779236#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas and reads the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function selector to ask a signer that has code
  for:
  - what
- id: signer-set
  call: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  fn: signers(address)(bool)
  args:
  - '0xb1e54d793e6bd63574ed5232af9080625eebf3d8'
  is: true
  says: the address that signed the latest sponsored operation is a listed signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  slot: '0xc82ab02e39b552f62f1e9ea25762b944773df651dc5a83aea6a48fd506e84fbe'
  is: 1
  says: the signers mapping entry for that address is stored at slot 1 and is set
  for:
  - evidence-1
- id: validate-ok
  call: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  data: '0x52b7512c000000000000000000000000000000000000000000000000000000000000006005d431eb7da8fdbb9b56bd9817e612a9b063dbe80715225abcf5a40f1132604600000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000040c36c6262f78a4d02f1139cf0bbbdedf66039440473fd21f9134f46f314e617e8cf61c87489f2d1695e1de0000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000076d6500000000000000000000000000018754000000000000000000000000000000000000000000000000000000000000cc01000000000000000000000000040e1c7d0000000000000000000000000b7ace0e00000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000000784be0ddfebca9a5a4a617dee4dece99e7c862dcebd8fd8f44000000000000000000000000d5551d63d635364908bdabf9978fc03f911dc1ca00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c4b61d27f6000000000000000000000000560520e672770dfd01bce9df9dbb9f68ae0ac97700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002480b15d9e00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a03446f68faba25e6894fe9a9386ba829b77923600000000000000000000000000008a8e0000000000000000000000000000000101000000000000000000000000425c2538fd72ee60720ba1daf59b79d16ea710dd306ae169d75dd5d65e17645152301af3f002f81f4e7517ea88e0634e63155bea91882749c32f665b094087ed1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004175b7fe457df97bd532dcc598313a8bdfc7b576b8f46d8088a40098ff83edb01e601f8e2a654717d45f2a10b61e6000a553ac482e440d17520f6b1518bad3e0101b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: asked by EntryPoint with the real operation of the latest sponsored transaction, the paymaster returns validationData
    0 (signature accepted)
  for:
  - evidence-2
  - what
- id: validate-bad
  call: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  data: '0x52b7512c000000000000000000000000000000000000000000000000000000000000006005d431eb7da8fdbb9b56bd9817e612a9b063dbe80715225abcf5a40f1132604600000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000040c36c6262f78a4d02f1139cf0bbbdedf66039440473fd21f9134f46f314e617e8cf61c87489f2d1695e1de0000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000076d6500000000000000000000000000018754000000000000000000000000000000000000000000000000000000000000cc01000000000000000000000000040e1c7d0000000000000000000000000b7ace0e00000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000000784be0ddfebca9a5a4a617dee4dece99e7c862dcebd8fd8f44000000000000000000000000d5551d63d635364908bdabf9978fc03f911dc1ca00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c4b61d27f6000000000000000000000000560520e672770dfd01bce9df9dbb9f68ae0ac97700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002480b15d9e00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a03446f68faba25e6894fe9a9386ba829b77923600000000000000000000000000008a8e0000000000000000000000000000000101000000000000000000000000425c2538fd72ee60720ba1daf59b79d16ea710dd306ae169d70dd5d65e17645152301af3f002f81f4e7517ea88e0634e63155bea91882749c32f665b094087ed1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004175b7fe457df97bd532dcc598313a8bdfc7b576b8f46d8088a40098ff83edb01e601f8e2a654717d45f2a10b61e6000a553ac482e440d17520f6b1518bad3e0101b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the same operation with one byte of the paymaster signature changed returns validationData 1 (signature
    rejected)
  for:
  - what
- id: manager-gate
  call: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  fn: addSigner(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xe2517d3f0000000000000000000000001111111111111111111111111111111111111111241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  says: 'a stranger calling addSigner is refused: the call needs the manager role'
  for:
  - justification
  - what
- id: add-sel
  selector: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  fn: addSigner(address)
  says: the code has addSigner
  for:
  - what
- id: remove-sel
  selector: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  fn: removeSigner(address)
  says: the code has removeSigner
  for:
  - what
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa03446f68faba25e6894fe9a9386ba829b779236'
  is: 9934755689169064
  says: the paymaster has a gas deposit at EntryPoint 0.7 (0.0099 ETH), the operator's money that sponsorship spends
  for:
  - notes
- id: tx
  tx: '0x2f6aae3be861996d50269194bc5230966502020b72f3790acbb8039887a20752'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the transaction went through EntryPoint 0.7 and succeeded
  for:
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: manager-holds-role
  call: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x39c8757bfac1fe1638fe8ff6dcacf9f1d5e1773a'
  is: true
  says: the live EOA 0x39c8757b holds MANAGER_ROLE at the block
  for:
  - notes
- id: manager-add-signer
  call: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x39c8757bfac1fe1638fe8ff6dcacf9f1d5e1773a'
  is: []
  says: the manager can add a new signer with a direct call
  for:
  - notes
- id: manager-remove-signer
  call: '0xa03446f68faba25e6894fe9a9386ba829b779236'
  fn: removeSigner(address)()
  args:
  - '0xb1e54d793e6bd63574ed5232af9080625eebf3d8'
  from: '0x39c8757bfac1fe1638fe8ff6dcacf9f1d5e1773a'
  is: []
  says: the manager can remove the listed signer with a direct call
  for:
  - notes
- id: manager-live
  nonce: '0x39c8757bfac1fe1638fe8ff6dcacf9f1d5e1773a'
  min: 1
  says: the manager key has sent a transaction, so it is live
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
- who: r-a03446f6, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: should not be empty; say the manager (a live EOA) adds a new signer key and removes the
    old one before the signer moves to real code (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gas paymaster''s signing keys must be replaced before moving to real code. This ERC-4337 paymaster
    sponsors a user operation when a listed signer signs it with ECDSA. A listed signer whose account takes real
    code stops counting; an EIP-7702 delegation keeps working. Adding or removing a signer needs the manager role.
    INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections kept as the reader''s
    notes, none a failing part: action: should not be empty; say the manager (a live EOA) adds a new signer key
    and removes the old one before the signer moves to real code. Reader (overnight rule): whose set to null (no
    check shows whose money it is).'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "58971c35a41815d06a87f2f100e138b44e68219122e6c4a36ff93db7c29ee6d1"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Live manager 0x39c8757b (19 txs) holds MANAGER_ROLE (manager-holds-role ok) and adds or removes signers by direct role-gated calls, stranger refused; unfixed correctly removed."
  claims: "a5784e1b0b850c15b4413580fc41c1b807fd2d3da0827716b0f185faf353f59f"
related: []
---

## What happens

This ERC-4337 paymaster sponsors a user operation when a listed signer signs it with ECDSA. A listed signer whose account takes real code stops counting; the check runs in the bundler's transaction, so no vouch can be set. Adding or removing a signer needs the manager role.

## Evidence

- [The paymaster's code](https://etherscan.io/address/0xa03446f68faba25e6894fe9a9386ba829b779236#code) is not verified; its bytecode recovers the signature with ecrecover and reads a signer list.
- [A sponsored user operation](https://etherscan.io/tx/0x2f6aae3be861996d50269194bc5230966502020b72f3790acbb8039887a20752) went through EntryPoint 0.7 in October 2026; its validation here still passes.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (callable only by EntryPoint 0.7, which the call from any other address refuses) recovers the signer of the paymaster data with ecrecover (OZ-style tryRecover, STATICCALL with all remaining gas, bytecode offset 0x22ee) and looks the address up in the signers mapping (storage slot 1). A real user operation from the dossier's latest transaction returns validationData 0; the same operation with one byte of its signature changed returns 1 (signature failure); with signers[S] set to 0 by a state override the real operation also returns 1 (my own test, not a re-runnable check). addSigner and removeSigner revert for a stranger with AccessControlUnauthorizedAccount(MANAGER_ROLE). The only listed signer I read, 0xb1e54d79...03d8, is an EOA with nonce 0. No ERC-1271 selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for a signer with code: isValidSignature(bytes32,bytes) is absent from the code, and the single STATICCALL to address 1 is the signature check.
- Ruled out: fixed gas to the precompile: the recovery call forwards all remaining gas (GAS opcode), so no PQ-14 finding.
- Ruled out: direct path without a signature: users can send ordinary transactions or pay their own gas; the paymaster only sponsors.
- Ruled out: unused implementation / copy: the address has no proxy slots, holds its own signer list, and was called through EntryPoint in block 26,176,057.
- Ruled out: a replay under EIP-8151: none is in the dossier, so no break is claimed beyond a signer taking real code.

### Questions

- Who holds MANAGER_ROLE (0x241ecf16...1b08) and DEFAULT_ADMIN_ROLE here, and are they live? Needs the contract's role-grant and role-revoke logs from deployment to block 26,438,999. If nobody holds the manager role, no function can replace a signer and the root issue is signer-upgrade-only or fixed-signer.
- Which other signers are listed, and who holds the key 0xb1e54d793e6bd63574ed5232af9080625eebf3d8? Needs the signer-list event logs. Without it the action is left empty.
- The code is not verified. Is there a verified source of the same release (it would let the signer check be cited by line)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: sorted under the #5704 ruling (AGENTS.md 2026-12-23, ruling 1): the live manager (RoleGranted at deploy block 25,245,422) adds or removes a signer by direct calls behind a role check, so covered; unfixed removed.
