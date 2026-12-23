---
id: world-59ec606d-entry-by-own-signature-only
format: 2
title: Duel enrollment stalls if a player's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The relayer sends duelEnroll and checks both players' ECDSA signatures; a player with real code cannot
  vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59ec606dfae238544ef6349d2036443806dad044'
  name: World
  code: verified
  code_url: https://etherscan.io/address/0x59ec606dfae238544ef6349d2036443806dad044#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell players to enroll before moving accounts to code, or accept ERC-1271 signatures in duelEnroll.
evidence_level: source
checks:
- id: fallback
  source: '0x59ec606dfae238544ef6349d2036443806dad044'
  file: src/World.sol
  line: 415
  has: (ResourceId systemId, bytes4 systemFunctionSelector) = FunctionSelectors._get(msg.sig);
  says: the World fallback looks up the system by function selector
  for:
  - evidence-2
  - what
- id: fallback-call
  source: '0x59ec606dfae238544ef6349d2036443806dad044'
  file: src/World.sol
  line: 423
  has: bytes memory returnData = SystemCall.callWithHooksOrRevert(msg.sender, systemId, callData, msg.value);
  says: the World fallback calls the registered system
  for:
  - evidence-2
  - what
- id: fnsel
  call: '0x59ec606dfae238544ef6349d2036443806dad044'
  fn: getRecord(bytes32,bytes32[])(bytes)
  args:
  - '0x7462776f726c6400000000000000000046756e6374696f6e53656c6563746f72'
  - - '0x579b0fec00000000000000000000000000000000000000000000000000000000'
  is: '0x737900000000000000000000000000004475656c456e726f6c6c53797374656d579b0fec'
  says: the FunctionSelectors record maps selector 0x579b0fec to DuelEnrollSystem
  for:
  - evidence-2
  - what
- id: sys
  call: '0x59ec606dfae238544ef6349d2036443806dad044'
  fn: getRecord(bytes32,bytes32[])(bytes)
  args:
  - '0x7462776f726c6400000000000000000053797374656d73000000000000000000'
  - - '0x737900000000000000000000000000004475656c456e726f6c6c53797374656d'
  is: '0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef01'
  says: the Systems record names 0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef as DuelEnrollSystem
  for:
  - evidence-2
  - what
- id: role
  call: '0x59ec606dfae238544ef6349d2036443806dad044'
  fn: getRecord(bytes32,bytes32[])(bytes)
  args:
  - '0x7462617070000000000000000000000041757468526f6c657300000000000000'
  - - '0x000000000000000000000000098a873bafad8758662e2cf62361462bb33c383e'
  is: '0x000000000000000000000000000000000000000000000000000000000000000c'
  says: 0x098a873bafad8758662e2cf62361462bb33c383e holds RELAYER and REVEALER roles
  for:
  - what
- id: duel
  source: '0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef'
  file: src/namespaces/root/DuelEnrollSystem.sol
  line: 66
  has: LibAuthRoles.verifyRole(_msgSender(), Role.RELAYER);
  says: duelEnroll requires the caller to hold the RELAYER role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: role-fn
  source: '0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef'
  file: src/namespaces/app/libraries/utils/LibAuthRoles.sol
  line: 30
  has: 'if (!hasRole(account, role)) revert("LibAuthRoles: account does not have role");'
  says: verifyRole reverts for an account without the role
  for:
  - action
  - evidence-1
  - what
- id: verify
  source: '0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef'
  file: src/namespaces/app/libraries/LibDuel.sol
  line: 115
  has: signer = ECDSA.recover(digest, sig);
  says: verifySignature recovers the player with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-zero
  source: '0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef'
  file: src/namespaces/app/libraries/LibDuel.sol
  line: 116
  has: if (signer == address(0)) revert InvalidSignature();
  says: a zero recovery reverts InvalidSignature
  for:
  - what
- id: owner-check
  source: '0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef'
  file: src/namespaces/app/libraries/LibDuel.sol
  line: 140
  has: Taruchi.verifyOwner(taruchiID, signer);
  says: verifyIntent requires the recovered signer to own the taruchi
  for:
  - action
  - evidence-1
  - justification
  - what
- id: settle
  source: '0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef'
  file: src/namespaces/app/libraries/LibWeth.sol
  line: 115
  has: bool ok = IWeth(getToken()).transferFrom(user, dest, gasUnits * price);
  says: duelEnroll pulls the gas fee in WETH from each recovered signer to the relayer
  for:
  - justification
- id: gate
  call: '0x59ec606dfae238544ef6349d2036443806dad044'
  fn: duelEnroll(uint64,uint8,uint64,uint256,uint256,bytes,bytes,bytes32)(uint256)
  args:
  - 0
  - 0
  - 0
  - 0
  - 0
  - 0x
  - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'LibAuthRoles: account does not have role'
  says: a call to duelEnroll from an account without RELAYER reverts
  for:
  - notes
- id: tx
  tx: '0x680ae6b72a563f6646ae827a7529baf15b6b4431408aafd3caf49bb1da7b7c81'
  to: '0x59ec606dfae238544ef6349d2036443806dad044'
  ok: true
  says: a real duelEnroll transaction to the World succeeded at block 25,726,970
  for:
  - notes
- id: no-1271
  bytecode: '0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef'
  has: 1626ba7e
  absent: true
  says: the system runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef'
  has: 20c13b0b
  absent: true
  says: the system runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-59ec606d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed third-party. The World 0x59ec606d routes selector
    0x579b0fec to DuelEnrollSystem 0x0573f2d2 (FunctionSelectors and Systems records at the block; fallback World.sol
    415/423). duelEnroll (DuelEnrollSystem.sol 66) requires the caller to hold RELAYER (0x098a873b holds roles 0x0c
    and sent a real duelEnroll tx 0x680ae6b7...), verifies both players with ECDSA.recover (LibDuel.sol 115-116)
    and Taruchi.verifyOwner (140), then pulls WETH from both signers to the relayer (LibWeth.sol 115). No ERC-1271
    selector. Author and refuter agree; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "bd6f1e8b65c5b48773e34b6dc03cacc2fbdee9b5b697111ec08791019c1128ea"
related: []
---

## What happens

The World routes duelEnroll to DuelEnrollSystem, which recovers both players' ECDSA signatures and checks each against the taruchi owner. Only a RELAYER account calls it, so a player whose account takes real code cannot vouch and the duel does not enroll; an EIP-7702 delegation still works.

## Evidence

- [duelEnroll](https://etherscan.io/address/0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef#code) requires the caller to hold RELAYER and verifies both players' EIP-712 signatures.
- [The World fallback](https://etherscan.io/address/0x59ec606dfae238544ef6349d2036443806dad044#code) routes selector 0x579b0fec to DuelEnrollSystem through the FunctionSelectors table.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The World fallback (World.sol 414-423) reads FunctionSelectors[msg.sig] and calls the system through SystemCall. At the block the record for 0x579b0fec is systemId sy:DuelEnrollSystem and selector 0x579b0fec, and the Systems table names 0x0573f2d2cd4cdb1a1003795a9dcd728b7e7cf1ef (publicAccess true). DuelEnrollSystem.duelEnroll (DuelEnrollSystem.sol 56-80) calls LibAuthRoles.verifyRole(_msgSender(), Role.RELAYER) (66; LibAuthRoles.sol 25-31); _verifyBothIntents (83-107) calls LibDuel.verifyIntent for both players; verifyIntent (LibDuel.sol 127-144) calls verifySignature (139), which uses ECDSA.recover (115) and reverts InvalidSignature on zero (116), then Taruchi.verifyOwner (140); _settle (131-143) pulls WETH from both signers to the relayer (LibWeth.sol 112-117). The relayer 0x098a873bafad8758662e2cf62361462bb33c383e holds RELAYER (roles 0x0c) and sent a real duelEnroll transaction (0x680ae6b7..., status 1). The players' accounts with real code cannot vouch; neither ERC-1271 selector is in the system code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so verifySignature reverts InvalidSignature and the duel does not enroll.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the system code (no-1271, no-1271-legacy).
- Ruled out: A direct path: duelEnroll is the only enrollment path and it is RELAYER-gated (gate, role-fn).
- Ruled out: Re-checked signature (PQ-15): the signatures are checked in the same call that enrolls the duel.
- Ruled out: Unused system: the World routes 0x579b0fec to it at the block (fnsel, sys) and a real transaction succeeded (tx).
- Ruled out: Fixed gas (PQ-14): Solady ECDSA.recover calls ecrecover with all gas.
- Ruled out: No relayer: 0x098a873b... holds RELAYER (role) and its duelEnroll transaction succeeded (tx).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
