---
id: collateralregistry-33fa7a04-attestor-signatures
format: 2
title: Slabss collateral registry gates loans with a forgeable ECDSA committee
status: confirmed
severity: MEDIUM
justification: Unopened at the block; once armed, forged ECDSA quorums fabricate the custody facts behind the loans it secures.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x33fa7a04993d321be07d26f7f9911ff37832adcf"
  name: "CollateralRegistry"
  project: slabss
  label:
  code: verified
  code_url: https://etherscan.io/address/0x33fa7a04993d321be07d26f7f9911ff37832adcf#code
  proxy_of: "0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x10483923daf059f7e9fd1412e850e253e5d5d591"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the attestation checks to a post-quantum scheme before arming the committee with setAttestors.
evidence_level: source
checks:
- id: manager
  call: "0x33fa7a04993d321be07d26f7f9911ff37832adcf"
  fn: manager()(address)
  is: "0x9020e2ed39facd50e849a2697fc0683665854e93"
  says: the manager that drives the collateral lifecycle is LoanManager 0x9020e2ed
  for: [what, evidence-2]
- id: version
  call: "0x33fa7a04993d321be07d26f7f9911ff37832adcf"
  fn: attestorVersion()(uint64)
  is: 0
  says: no attestor set has ever been armed
  for: [evidence-3, justification]
- id: threshold
  call: "0x33fa7a04993d321be07d26f7f9911ff37832adcf"
  fn: threshold()(uint8)
  is: 0
  says: the active threshold is 0
  for: [evidence-3, justification]
- id: encumbrances
  call: "0x33fa7a04993d321be07d26f7f9911ff37832adcf"
  fn: activeEncumbrances()(uint256)
  is: 0
  says: no loan encumbers a collateral record
  for: [evidence-3, justification]
- id: reserve-gate
  source: "0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d"
  file: src/CollateralRegistry.sol
  line: 391
  has: "if (threshold == 0) revert InvalidConfiguration();"
  says: reserve reverts while no committee is armed, so no loan can open
  for: [evidence-3, justification]
- id: recover
  source: "0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d"
  file: src/CollateralRegistry.sol
  lines: [706, 707]
  has: "address signer = ECDSA.recover(digest, signatures[i]); if (!versionAttestor[version][signer]) revert InvalidEvidence();"
  says: each committee signature is recovered with ECDSA and must be a member of the pinned version set
  for: [what, evidence-1]
- id: gate
  source: "0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d"
  file: src/CollateralRegistry.sol
  line: 694
  has: "_checkSignatures(_records[id].attestorSetVersion, digest, signatures);"
  says: every lock, return and liquidation statement passes the committee check before it takes effect
  for: [what, evidence-1]
- id: loss-gate
  source: "0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d"
  file: src/CollateralRegistry.sol
  line: 587
  has: "_checkSignatures(_records[id].attestorSetVersion, digest, signatures);"
  says: loss and sale-cancellation statements pass the same committee check
  for: [what]
- id: fund-lock
  source: "0x8250aa0b5052581429f0fa41fa02b106ee208a1e"
  file: src/LoanManager.sol
  line: 344
  has: "collateral.lock(item.terms.collateralId, loanId, custodyEvidence);"
  says: funding a loan locks its collateral with the custody evidence before the payout
  for: [what, evidence-2]
- id: reserve-loan
  source: "0x8250aa0b5052581429f0fa41fa02b106ee208a1e"
  file: src/LoanManager.sol
  line: 331
  has: "collateral.reserve(terms.collateralId, loanId, terms.borrower);"
  says: each loan is reserved against a collateral record of this registry
  for: [what, evidence-2]
- id: return-clear
  source: "0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d"
  file: src/CollateralRegistry.sol
  line: 468
  has: "_clear(r, State.Available);"
  says: a RETURN statement clears the loan encumbrance on a remote collateral record
  for: [what]
- id: liquidate-dispose
  source: "0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d"
  file: src/CollateralRegistry.sol
  line: 614
  has: "_clear(r, State.Disposed);"
  says: a LIQUIDATE statement marks the remote collateral record disposed
  for: [what]
- id: principal
  source: "0x8250aa0b5052581429f0fa41fa02b106ee208a1e"
  file: src/LoanManager.sol
  line: 332
  has: "ICreditVault(vault).reserveLoan(loanId, terms.principal);"
  says: the principal a loan pays out is reserved from the credit vault
  for: [whose]
- id: vault
  call: "0x9020e2ed39facd50e849a2697fc0683665854e93"
  fn: vault()(address)
  is: "0xe0e61bbb256c619a81b433d5e7c2967ea3feae14"
  says: the credit vault behind the loans is 0xe0e61bbb
  for: [whose]
- id: usdc
  call: "0xe0e61bbb256c619a81b433d5e7c2967ea3feae14"
  fn: asset()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: the vault lends USDC
  for: [whose]
- id: arm
  source: "0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d"
  file: src/CollateralRegistry.sol
  lines: [211, 212]
  has: "function setAttestors(address[] calldata signers, uint8 required) external onlyOwner { if (attestorVersion != 0) revert InvalidConfiguration();"
  says: the owner arms the first committee in one call, and only the first
  for: [justification, action]
- id: sweep-erc20
  selector: "0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d"
  fn: transfer(address,uint256)
  absent: true
  says: the registry's code has no ERC-20 transfer, so it can hold no tokens it moves out
  for: [notes]
- id: held-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x33fa7a04993d321be07d26f7f9911ff37832adcf"]
  is: 0
  says: the registry holds no USDC at the block
  for: [notes]
- id: vault-empty
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xe0e61bbb256c619a81b433d5e7c2967ea3feae14"]
  is: 0
  says: the vault that would pay principals holds no USDC at the block, so nothing is releasable yet
  for: [notes, justification]
- id: timelock-source
  source: "0x916b63010e58ede9cbfcd078c46012bbdcef2376"
  file: src/CreditUpgradeTimelock.sol
  line: 10
  has: "contract CreditUpgradeTimelock is TimelockController"
  says: the upgrade authority is a TimelockController the team deployed
  for: [action]
- id: owner-eoa
  code: "0x10483923daf059f7e9fd1412e850e253e5d5d591"
  is: empty
  says: the owner that can arm the committee is an account without code
  for: [justification]
- id: upgrade
  source: "0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d"
  file: src/CollateralRegistry.sol
  line: 719
  has: "if (msg.sender != upgradeAuthority) revert InvalidUpgradeAuthority();"
  says: only the upgrade authority can change the attestation verification
  for: [action]
- id: upgradeauthority
  call: "0x33fa7a04993d321be07d26f7f9911ff37832adcf"
  fn: upgradeAuthority()(address)
  is: "0x916b63010e58ede9cbfcd078c46012bbdcef2376"
  says: upgrades pass through 0x916b6301, the timelock the team set
  for: [action]
- id: project
  source: "0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d"
  file: src/CollateralRegistry.sol
  line: 180
  has: '__EIP712_init("SlabssCollateralRegistry", "1");'
  says: the verified source names the system Slabss
  for: [project]
- id: tl-order
  call: "0x916b63010e58ede9cbfcd078c46012bbdcef2376"
  data: "0x01d5062a000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000002a3000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x10483923daf059f7e9fd1412e850e253e5d5d591"
  is: "0x"
  at: 26738500
  says: "0x10483923 can schedule a call in the timelock"
  for: [notes]
- id: tl-run
  call: "0x916b63010e58ede9cbfcd078c46012bbdcef2376"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x10483923daf059f7e9fd1412e850e253e5d5d591"]
  is: true
  at: 26738500
  says: "the same account may run it once the wait is over"
  for: [notes]
- id: tl-key
  code: "0x10483923daf059f7e9fd1412e850e253e5d5d591"
  is: empty
  at: 26738500
  says: "that account is a plain key"
  for: [notes]
sources:
- who: "skylenet:T-01a264d9-1e30-73d0-84a1-31f282f0f959"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every signed path reads as the card says in verified source: an ECDSA quorum over the pinned set guards each statement; nothing is armed and nothing is held at the block."
  claims: "f353ef611cbe1070eac1eb4f0c93e54319c9dd217c60ea46a15a3af33e39dc1b"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every signed path reads as the card says in verified source: an ECDSA quorum over the pinned set guards each statement; nothing is armed and nothing is held at the block."
  claims: "9d9345887b86a28abfa26c0d94bdbc87222c1850bc4997dc894a7ac1e201bc92"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One plain key with proposer and executor roles (tl-order, tl-run, tl-key) starts an upgrade through the timelock; the notes name it; text unchanged and true; MEDIUM stands; diff is the added lines."
  claims: "ef2c2e8822ecf7162424dd0712e8944bb940028eb87590751a9ec80cb1a06caf"
related: []
---

## What happens

The registry checks loan collateral custody with a committee of ECDSA keys. No committee is armed at the block, so no loan can open. Once the owner arms one, forged quorum keys fabricate lock, return, liquidation or loss statements and free or dispose the collateral a live loan rests on.

## Evidence

- Every committee signature is [recovered with ECDSA](https://etherscan.io/address/0xec0ad2d35053876e16465cfb0b1b82d9e4902f3d#code) and must match that version's member set.
- [Funding a loan](https://etherscan.io/address/0x8250aa0b5052581429f0fa41fa02b106ee208a1e#code) locks its collateral with the custody evidence before the vault pays out.
- At the block [no committee is armed](https://etherscan.io/address/0x33fa7a04993d321be07d26f7f9911ff37832adcf#code): attestor version 0, threshold 0, nothing encumbered.

## Reviewer notes

### Mechanism

The system: LoanManager (proxy 0x9020e2ed, implementation 0x8250aa0b) holds loans whose principal is reserved from a credit vault (0xe0e61bbb, asset USDC). Each loan pins one collateral record in this registry: accept calls `collateral.reserve` (LoanManager.sol line 331) and fund calls `collateral.lock` with custody evidence (line 344), then the vault pays the principal out.

The registry verifies every committee statement the same way: the statement hashes with EIP-712, bound to the record's `collateralHash`, its pinned `attestorSetVersion` and its `actionNonce`, is marked consumed once, and goes to `_checkSignatures`, which recovers each signature with `ECDSA.recover` (line 706), requires the recovered address to be a member of that version's set (line 707) and at least `threshold` distinct signatures (line 701). The signed paths on remote collateral: `lock` (LOCK, line 416), `confirmReturn` (RETURN, clears the encumbrance, line 468), `settleLiquidation` (LIQUIDATE, Disposed, lines 613-614), and `cancelRemoteSale` and `recordLoss` (LOSS, LossRecorded, line 559) through `_verifySource` (line 587). A forged RETURN clears an encumbrance the manager has already authorized for release (a repayment, a cancellation or a recorded loss); a forged LOCK lets fund pay principal without real custody; a forged LIQUIDATE disposes the record the loan rests on.

The ERC-721 escrow path takes no attestor signatures: the manager escrows and disposes the NFT itself, so forged committee keys move nothing held here. The registry holds no priced tokens at the block.

Who sets the committee: `setAttestors` (lines 211-212) is `onlyOwner` and works only while `attestorVersion` is 0, so the first arming is one call from the owner, an account without code. Later rotations: the owner schedules a set (`scheduleAttestors`, two-day delay) and both the old and the pending quorum must sign to activate it (`activateAttestors`); an episode keeps its pinned set until a dual-quorum `handoverCustody`. The fix is not a setting: the verification is ECDSA in code, so it is a UUPS upgrade through the `upgradeAuthority` 0x916b6301 (CreditUpgradeTimelock). One key, 0x10483923, orders an upgrade there and runs it two days later (block 26,738,500).

### Checks

Read the verified source of the implementations 0xec0ad2d3 and 0x8250aa0b. State read at block 26,590,000. Ruled out: no other signature scheme on the committee path (no ERC-1271, no pairing); a recovered signer must be a member of the pinned set, so a later rotation does not free old episodes; evidence digests are consumed once and carry deadlines.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: read and filed from issue #1968, from reader-83's refuter lead on #1889.
- 2026-12-12: confirmed by the second reader (path, guards, holdings sweep).
- 2026-12-31: who can start the timelock, with checks (#209).
