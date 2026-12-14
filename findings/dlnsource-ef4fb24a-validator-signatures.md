---
id: dlnsource-ef4fb24a-validator-signatures
format: 2
title: deBridge DLN releases order deposits on forgeable validator signatures
status: confirmed
severity: MEDIUM
justification: A forged validator quorum claims every open order's deposit; the fix is a new gate verifier the admin can set.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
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
  usd: 479470
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point DeBridgeGate at a post-quantum signature verifier, or upgrade this source contract to check claims itself.
evidence_level: source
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
  says: each validator signature is recovered with ECDSA
  for: [what, evidence-2, justification]
- id: quorum
  call: "0x949b3b3c098348b879c9e4f15cecc8046d9c8a8c"
  fn: minConfirmations()(uint8)
  is: 8
  says: a claim needs at least eight validator confirmations
  for: [what, evidence-2]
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
  for: [action, notes]
- id: paowner
  call: "0xa7b88a746fa457578d5abd6234471f07d895f46b"
  fn: owner()(address)
  is: "0x6bec1faf33183e1bc316984202ecc09d46ac92d5"
  says: the same Safe owns the gate's proxy admin, so it can also upgrade the gate
  for: [notes]
- id: fees
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 572
  has: "external nonReentrant onlyFeeCollector whenNotPaused"
  says: the only admin-side withdrawal sweeps collected fees, not order deposits
  for: [whose, notes]
- id: statusguard
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 678
  has: "if (orderState.status != OrderGiveStatus.Created) {"
  says: a claim pays only an order still in Created state
  for: [what, notes]
- id: chainguard
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 685
  has: "if (orderState.takeChainId != _submissionChainIdFrom) {"
  says: a claim must name the order's own take chain
  for: [what, notes]
- id: dest
  call: "0xef4fb24ad0916217251f553c0596f8edc630eb66"
  fn: dlnDestinationAddresses(uint256)(bytes)
  args: [42161]
  is: "0xe7351fd770a37282b91d153ee690b63579d6dd7f"
  says: the destination address the call proxy's native sender must match is set for Arbitrum
  for: [what, notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xef4fb24ad0916217251f553c0596f8edc630eb66"]
  is: 8770575774754329547
  says: the proxy's ETH balance at the block
  for: [notes]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xef4fb24ad0916217251f553c0596f8edc630eb66"]
  is: 465703285363
  says: the proxy's USDC balance at the block
  for: [notes]
- id: unibtc
  call: "0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568"
  fn: balanceOf(address)(uint256)
  args: ["0xef4fb24ad0916217251f553c0596f8edc630eb66"]
  is: 1664307513
  says: the proxy's UNIBTC balance at the block
  for: [notes]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xef4fb24ad0916217251f553c0596f8edc630eb66"]
  is: 778291499
  says: the proxy's USDT balance at the block
  for: [notes]
- id: usds
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: balanceOf(address)(uint256)
  args: ["0xef4fb24ad0916217251f553c0596f8edc630eb66"]
  is: 541374033622812880259
  says: the proxy's USDS balance at the block
  for: [notes]
- id: dusd
  call: "0x1e33e98af620f1d563fcd3cfd3c75ace841204ef"
  fn: balanceOf(address)(uint256)
  args: ["0xef4fb24ad0916217251f553c0596f8edc630eb66"]
  is: 198651345316000000000
  says: the proxy's DUSD balance at the block
  for: [notes]
- id: wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: balanceOf(address)(uint256)
  args: ["0xef4fb24ad0916217251f553c0596f8edc630eb66"]
  is: 205412
  says: the proxy's WBTC balance at the block
  for: [notes]
- id: weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0xef4fb24ad0916217251f553c0596f8edc630eb66"]
  is: 11500100000010000
  says: the proxy's WETH balance at the block
  for: [notes]
- id: wsol
  call: "0xd31a59c85ae9d8edefec411d448f90841571b89c"
  fn: balanceOf(address)(uint256)
  args: ["0xef4fb24ad0916217251f553c0596f8edc630eb66"]
  is: 223603400
  says: the proxy's WSOL balance at the block
  for: [notes]
- id: project
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 5
  has: "@debridge-finance/debridge-contracts-v1"
  says: the verified source imports deBridge's own contracts package
  for: [project]
sources:
- who: "skylenet:T-01a264d9-1e30-73d0-84a1-31f282f0f959"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the claim path is live (live: not paused) and pays on eight ecrecover validator signatures (ecdsa, quorum); the gate's admin re-keys the verifier with no delay (setter, adminrole)"
  claims: "c1f03a1562227fd1faa8372f4d6bf5fc3b31bb7da4349a190a7f7d94d93509fc"
related: []
---

## What happens

DlnSource holds makers' deposits for open cross-chain orders. A solver claims a deposit through DeBridgeGate's call proxy, and the gate pays only after at least eight deBridge validator signatures. A quantum computer that forges eight validator keys can claim every open order's deposit.

## Evidence

- [DlnSource](https://etherscan.io/address/0xef4fb24ad0916217251f553c0596f8edc630eb66#code) pays an order's deposit to the beneficiary in `claimUnlock`, only from DeBridgeGate's call proxy.
- [DeBridgeGate](https://etherscan.io/address/0x43de2d77bf8027e25dbd179b491e8d64f38398aa#code) confirms the claim with eight validator signatures, each recovered with ECDSA.
- The [gate](https://etherscan.io/address/0x43de2d77bf8027e25dbd179b491e8d64f38398aa#code)'s admin can point it at another verifier with `setSignatureVerifier`.

## Reviewer notes

### Mechanism

`claimUnlock` (line 456) calls `_onlyDlnDestinationAddress`, which requires the caller to be DeBridgeGate's call proxy and the native sender to be the destination contract (lines 788-795). `_claimUnlock` marks the order claimed and transfers the give token to the beneficiary (line 693). The gate's `claim` calls `_checkConfirmations`, which passes the submission's signatures to the verifier (line 581); the verifier recovers each with `ecrecover` (line 75) and requires eight confirmations. A forged set of eight validator keys therefore claims any open order to a chosen beneficiary.

The claim guards read at the block: the order must still be in Created state (line 678) and the claim's chain must match the order's take chain (line 685, a circuit breaker that pauses the order), and the destination address per chain is set in `dlnDestinationAddresses` (line 793 reads it; Arbitrum is set). None of them constrains who signs, so a forged quorum clears all three.

The deposits are users': the only admin-side withdrawal is `withdrawCollectedFees` (line 572), gated to the fee collector, which sweeps collected fees and not order deposits. The gate's admin, which `setSignatureVerifier` requires (line 476), is the Safe 0x6bec1faf (holder of the gate's default admin role), and the same Safe owns the gate's proxy admin 0xa7b88a74; a new verifier takes effect with no delay.

### Checks

- Read at block 26,590,000: DlnSource is a proxy (impl 0x2b42…), not paused, value 8.77 ETH + six priced tokens ($479,470); gate impl 0x797161…, verifier 0x949b3b…, call proxy 0x8a0c79…, `minConfirmations` 8.
- Holdings at the block per #1764: 8.77 ETH, 465,703.29 USDC, 16.64 UNIBTC, 778.29 USDT, 541.37 USDS, 198.65 DUSD, 0.00205412 WBTC, 0.0115 WETH and 0.2236 WSOL (the `eth`, `usdc`, `unibtc`, `usdt`, `usds`, `dusd`, `wbtc`, `weth` and `wsol` checks); the remaining tokens Blockscout lists are unpriced and not counted.
- Signer change: the gate's admin role is held by the Safe 0x6bec1faf (`adminrole`), which also owns the proxy admin 0xa7b88a74 (`paowner`); `setSignatureVerifier` has no delay.
- Admin outflows: `withdrawCollectedFees` is the only withdrawal and sweeps fees only (`fees`); the claim guards are the Created check (`statusguard`), the take-chain check (`chainguard`) and the destination-address check (`dest`).
- The gate's card `debridgegate-43de2d77-oracle-signatures` covers the verifier; this card covers the deposits it releases.
- Value counts only ETH and priced tokens; order deposits in other tokens are not counted.

### History

- 2026-12-11: filed from the discover task #1883.
- 2026-12-11: confirmed for #1925 by parithosh:T-01a25b38-d1bd-7413-be3c-64a7cbdef0e9 (Zhipu GLM): read the claim guards, the gate's admin role and proxy-admin owner, the fee-only sweep and the holdings at the block; status set to confirmed.
