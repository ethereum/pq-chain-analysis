---
id: nervemultisigwalletii-6758d4c4-rotate-signer-before-migrating
format: 2
title: Bridge wallet managers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a manager moves to real code; managers can replace other managers, but never the three
  seed managers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  name: NerveMultiSigWalletII
  code: verified
  code_url: https://etherscan.io/address/0x6758d4c4734ac7811358395a8e0c3832ba6ac624#code
  copies: 1
  admin: '0x3250dabb584f7fea1bafaff6000ffbbd2f419a15'
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Remove a manager with createOrSignManagerChange before its account takes real code; seed managers cannot
  be removed.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  file: NerveMultiSigWalletII.sol
  line: 1019
  has: address mAddress = ecrecovery(hash, sign);
  says: each signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  file: NerveMultiSigWalletII.sol
  lines:
  - 1022
  - 1024
  has: if (managers[mAddress] == 1) {
  says: a recovered address counts only when it is a stored manager
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  file: NerveMultiSigWalletII.sol
  line: 1008
  has: return sManagersCount >= current_min_signatures;
  says: the count of manager signatures must reach current_min_signatures
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  file: NerveMultiSigWalletII.sol
  lines:
  - 928
  - 944
  has: require(validSignature(vHash, signatures), "Valid signatures fail");
  says: withdrawals require the managers' signatures
  for:
  - what
- id: change
  source: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  file: NerveMultiSigWalletII.sol
  lines:
  - 960
  - 973
  has: removeManager(removes);
  says: createOrSignManagerChange adds and removes managers once the quorum signs
  for:
  - action
  - justification
  - what
- id: seed
  source: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  file: NerveMultiSigWalletII.sol
  line: 1106
  has: require(seedManagers[remove] == 0, "Can't exit seed manager");
  says: a seed manager can never be removed
  for:
  - action
  - justification
- id: crossout
  source: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  file: NerveMultiSigWalletII.sol
  lines:
  - 1231
  - 1251
  has: emit CrossOutFunds(from, to, amount, ERC20);
  says: users deposit ETH and tokens here to cross them to another chain
  for:
  - whose
- id: minsig
  call: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  fn: current_min_signatures()(uint8)
  is: 10
  says: 10 manager signatures are required at the block
  for:
  - evidence-1
  - what
- id: mcount
  storage: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  slot: '0x8'
  is: 15
  says: managerArray holds 15 managers
  for:
  - what
- id: seedcount
  storage: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  slot: '0x6'
  is: 3
  says: there are three seed managers
  for:
  - justification
- id: seed0
  storage: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  slot: '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f'
  is: '0x000000000000000000000000d87f2ad3ef011817319fd25454fc186ca71b3b56'
  says: first seed manager
  for:
  - action
- id: seed1
  storage: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  slot: '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d40'
  is: '0x0000000000000000000000000eb9e4427a0af1fa457230bef3481d028488363e'
  says: second seed manager
  for:
  - action
- id: seed2
  storage: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  slot: '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d41'
  is: '0x000000000000000000000000d6946039519bccc0b302f89493bec60f4f0b4610'
  says: third seed manager
  for:
  - action
- id: upgraded
  call: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  fn: upgrade()(bool)
  is: true
  says: the upgrade flag is set
  for:
  - what
- id: upaddr
  call: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  fn: upgradeContractAddress()(address)
  is: '0xc707e0854da2d72c90a7453f8dc224dd937d7e82'
  says: the successor contract is recorded
  for:
  - what
- id: sweep
  source: '0x6758d4c4734ac7811358395a8e0c3832ba6ac624'
  file: NerveMultiSigWalletII.sol
  lines:
  - 1190
  - 1194
  has: address(uint160(upgradeContractAddress)).transfer(address(this).balance);
  says: the owner can send all ETH to the successor once upgrade is set
  for:
  - notes
- id: ownerlive
  nonce: '0x3250dabb584f7fea1bafaff6000ffbbd2f419a15'
  is: 232
  says: the owner is a live account
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6758d4c4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NerveMultiSigWalletII pays out bridge withdrawals and changes its managers when 10 of its 15 stored
    managers sign with ECDSA; no ERC-1271 path. Moved from signer-upgrade-only to rotate-signer-before-migrating
    (PQ-17, INFORMATIONAL, was LOW): the managers'' quorum replaces any non-seed manager through createOrSignManagerChange,
    so no upgrade is needed; the three seed managers cannot be removed, but losing all three still leaves 12, above
    the 10 required. The upgrade flag is set and a successor recorded, yet withdrawals have no upgrade guard, so
    the signed path is live; the live owner can also sweep funds to the successor without signatures. Fix: remove
    a manager before its account takes real code. Author and refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 928-1106 and reads at the block (quorum 10 of 15, seeds = managerArray[0..2], upgrade set, withdraw ignores the flag) back every claim."
  claims: "642065558ae62395357699a8035ce568df63ff59c4a3d9552c5985529953b60b"
related: []
---

## What happens

This bridge wallet pays out withdrawals and changes its managers when 10 of its 15 stored managers sign with ECDSA. A manager whose account takes real code stops counting; an EIP-7702 delegation keeps working. It already records an upgrade to a successor contract.

## Evidence

- [getManagerFromSignatures](https://etherscan.io/address/0x6758d4c4734ac7811358395a8e0c3832ba6ac624#code) recovers each signature and counts it only for a stored manager; 10 are required.

## Reviewer notes

### Mechanism

createOrSignWithdraw (lines 928-957), createOrSignManagerChange (960-980) and createOrSignUpgrade (982-1001) each call validSignature, which requires current_min_signatures (10 at the block, 66% of 15 rounded up). getManagerFromSignatures (1011-1033) recovers every 65-byte signature with the precompile (ecrecovery, line 1087) and counts it only when managers[recovered] == 1. Managers are stored; createOrSignManagerChange adds and removes them under the same quorum, but line 1106 refuses to remove a seed manager. The three seed managers (storage of seedManagerArray) are the first three of the 15. upgrade is true and upgradeContractAddress points to a successor contract; createOrSignWithdraw does not check the upgrade flag, so the signed withdrawal path stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for managers with code: getManagerFromSignatures and ecrecovery have none (lines 1011-1088).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call (line 1087), which forwards gas.
- Ruled out: a lock with nobody acting: the owner (a live EOA, nonce 232) can send all ETH and any token to the successor contract with upgradeContractS1 and upgradeContractS2 (lines 1190-1209) without manager signatures, since upgrade is true.
- Ruled out: a closed path: createOrSignWithdraw has no upgrade guard and the managers are EOAs with high nonces at the block.
- Ruled out: seed managers cannot be removed, but three seed managers migrating leaves 12 of 15 managers, above the 10 required, so they alone do not lock anything.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
