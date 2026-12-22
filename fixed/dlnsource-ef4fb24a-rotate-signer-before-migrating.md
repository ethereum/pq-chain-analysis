---
id: dlnsource-ef4fb24a-rotate-signer-before-migrating
format: 2
title: deBridge DLN solver payouts stop if five of 12 validators take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayers submit validator signatures; validators with code cannot vouch, and the gate admin can replace the verifier.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xef4fb24ad0916217251f553c0596f8edc630eb66"
  name: "DlnSource"
  project: debridge
  label:
  code: verified
  code_url: https://etherscan.io/address/0xef4fb24ad0916217251f553c0596f8edc630eb66#code
  proxy_of: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa7b88a746fa457578d5abd6234471f07d895f46b"
value:
  usd: 439961
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the gate admin replace the verifier or rotate the validators before any validator account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: solvers send the claims and cannot make a validator vouch, but the gate's admin, a Safe, replaces the verifier (DeBridgeGate.sol 476) or a validator (OraclesManager.sol 78, 107) by a direct call with no signature of the validators; claims then pay again. Read by #4320."
related: []
checks:
- id: claim
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 456
  has: "function claimUnlock(bytes32 _orderId, address _beneficiary)"
  says: a solver claims an order's deposit with claimUnlock
  for: [what, evidence-1]
- id: callproxy
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 788
  has: "ICallProxy callProxy = ICallProxy(deBridgeGate.callProxy());"
  says: a claim must come through DeBridgeGate's call proxy
  for: [what, evidence-1, justification]
- id: pay
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 693
  has: "_safeTransferEthOrToken(giveTokenAddress, _beneficiary, amountToPay);"
  says: a claim transfers the order's deposit to the beneficiary
  for: [what, evidence-1, justification, whose]
- id: gate
  source: "0x797161bcc625155d2302251404ccb93c2632658e"
  file: contracts/transfers/DeBridgeGate.sol
  line: 581
  has: "ISignatureVerifier(signatureVerifier).submit("
  says: the gate confirms a claim with the submission's validator signatures
  for: [what, evidence-2]
- id: ecdsa
  source: "0xfe7de3c1e1bd252c67667b56347cabfc6df08df4"
  file: contracts/transfers/SignatureVerifier.sol
  line: 75
  has: "address oracle = ecrecover(_submissionId.getUnsignedMsg(), v, r, s);"
  says: each validator signature is recovered with ecrecover
  for: [what, evidence-2, justification]
- id: quorum
  call: "0x949b3b3c098348b879c9e4f15cecc8046d9c8a8c"
  fn: minConfirmations()(uint8)
  is: 8
  says: a claim needs at least eight validator confirmations
  for: [what, evidence-2]
- id: twelve
  call: "0x949b3b3c098348b879c9e4f15cecc8046d9c8a8c"
  fn: oracleAddresses(uint256)(address)
  args: ["11"]
  is: "0xebec9bc53f9c65f69db8591b9f240bbcdb563c54"
  says: the verifier lists a twelfth validator
  for: [what, notes]
- id: notthirteen
  call: "0x949b3b3c098348b879c9e4f15cecc8046d9c8a8c"
  fn: oracleAddresses(uint256)(address)
  args: ["12"]
  reverts: true
  says: the verifier lists no thirteenth validator, so there are 12
  for: [what, notes]
- id: norequired
  call: "0x949b3b3c098348b879c9e4f15cecc8046d9c8a8c"
  fn: requiredOraclesCount()(uint8)
  is: 0
  says: no single validator is required, so any eight of the 12 can confirm
  for: [what, notes]
- id: live
  call: "0xef4fb24ad0916217251f553c0596f8edc630eb66"
  fn: paused()(bool)
  is: false
  says: the source contract is not paused, so the claim path is live
  for: [what]
- id: gateaddr
  call: "0xef4fb24ad0916217251f553c0596f8edc630eb66"
  fn: deBridgeGate()(address)
  is: "0x43de2d77bf8027e25dbd179b491e8d64f38398aa"
  says: the source contract's gate is DeBridgeGate
  for: [what, evidence-2]
- id: callproxyaddr
  call: "0x43de2d77bf8027e25dbd179b491e8d64f38398aa"
  fn: callProxy()(address)
  is: "0x8a0c79f5532f3b2a16ad1e4282a5daf81928a824"
  says: the gate's call proxy is 0x8a0c79f5, the only caller claimUnlock accepts
  for: [what, evidence-1]
- id: verifier
  call: "0x43de2d77bf8027e25dbd179b491e8d64f38398aa"
  fn: signatureVerifier()(address)
  is: "0x949b3b3c098348b879c9e4f15cecc8046d9c8a8c"
  says: the gate's signature verifier is 0x949b3b3c
  for: [what, evidence-2]
- id: setter
  source: "0x797161bcc625155d2302251404ccb93c2632658e"
  file: contracts/transfers/DeBridgeGate.sol
  line: 476
  has: "function setSignatureVerifier(address _verifier) external onlyAdmin {"
  says: the gate's admin can point it at another verifier
  for: [action, justification, evidence-3]
- id: adminrole
  call: "0x43de2d77bf8027e25dbd179b491e8d64f38398aa"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x6bec1faf33183e1bc316984202ecc09d46ac92d5"]
  is: true
  says: the gate's admin role, which setSignatureVerifier requires, is held by the Safe 0x6bec1faf
  for: [action, evidence-3]
- id: verifieradmin
  call: "0x949b3b3c098348b879c9e4f15cecc8046d9c8a8c"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x6bec1faf33183e1bc316984202ecc09d46ac92d5"]
  is: true
  says: the same Safe holds the verifier's admin role, which updateOracle requires
  for: [action, justification, evidence-3]
- id: oracles
  source: "0xfe7de3c1e1bd252c67667b56347cabfc6df08df4"
  file: contracts/transfers/OraclesManager.sol
  line: 107
  has: "function updateOracle("
  says: the verifier's admin can update or add validators
  for: [action, justification]
- id: fees
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  lines: [570, 572]
  has: "function withdrawCollectedFees("
  says: the only admin-side withdrawal sweeps collected fees to the fee collector, not order deposits
  for: [whose, notes]
- id: project
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 5
  has: "@debridge-finance/debridge-contracts-v1"
  says: the verified source imports deBridge's own contracts package
  for: [project]
- id: paowner
  call: "0xa7b88a746fa457578d5abd6234471f07d895f46b"
  fn: owner()(address)
  is: "0x6bec1faf33183e1bc316984202ecc09d46ac92d5"
  says: the same Safe owns the gate's proxy admin, so it can also upgrade the gate
  for: [notes]
---

## What happens

DlnSource holds makers' deposits for open cross-chain orders. A solver claims a deposit through DeBridgeGate's call proxy, which needs ECDSA signatures from eight of 12 validators. If five of their accounts take real code, claims stop until the gate admin replaces the verifier or its validators.

## Evidence

- [DlnSource](https://etherscan.io/address/0xef4fb24ad0916217251f553c0596f8edc630eb66#code) pays an order's deposit to the beneficiary in `claimUnlock`, only from DeBridgeGate's call proxy.
- [DeBridgeGate](https://etherscan.io/address/0x43de2d77bf8027e25dbd179b491e8d64f38398aa#code) confirms the claim with eight validator signatures, each recovered with ECDSA.
- The [gate admin](https://etherscan.io/address/0x6bec1faf33183e1bc316984202ecc09d46ac92d5) can point the gate at another verifier with `setSignatureVerifier` or update the verifier's oracles.

## Reviewer notes

### Mechanism

`claimUnlock` (line 456) calls `_onlyDlnDestinationAddress`, which requires the caller to be DeBridgeGate's call proxy and the native sender to be the destination contract (lines 788-795). `_claimUnlock` marks the order claimed and transfers the give token to the beneficiary (line 693). The gate's `claim` calls `_checkConfirmations`, which passes the submission's signatures to the verifier (line 581); the verifier recovers each with `ecrecover` (line 75) and requires eight confirmations (`minConfirmations`). Under EIP-8151 an account with real code recovers no address, so a validator that takes real code stops counting; the verifier lists 12 validators and requires none in particular, so once five have migrated, fewer than eight remain, claims cannot be confirmed and a solver that delivered on the destination chain is not repaid until the set is replaced.

The gate's admin can point it at another verifier (line 476, onlyAdmin), and the verifier's admin can update or add oracles (OraclesManager line 107, onlyAdmin); both roles are held by the Safe 0x6bec1faf. The deposits are users': the only admin-side withdrawal is `withdrawCollectedFees` (line 572), gated to the fee collector, which sweeps collected fees and not order deposits.

### Checks

- Read at block 26,680,000: DlnSource is a proxy (impl 0x2b42…), not paused, value 10.45 ETH + seven priced tokens = $439,961; verifier 0x949b3b…, call proxy 0x8a0c79…, `minConfirmations` 8.
- Signer change: the gate's admin role and the verifier's admin role are held by the Safe 0x6bec1faf (`adminrole`, `verifieradmin`), which also owns the gate's proxy admin 0xa7b88a74; `setSignatureVerifier` and `updateOracle` have no delay.
- Admin outflows: `withdrawCollectedFees` is the only withdrawal and sweeps fees only (`fees`).
- Value counts only ETH and priced tokens; order deposits in other tokens are not counted.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-21: #4320 (second reader): the verifier lists 12 validators, so five migrations stop claims, not eight; covered, moved to fixed/.
