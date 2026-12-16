---
id: erc20escrowv2-ccb2718d-relayed-release
format: 2
title: A forged seller signature releases this escrow's tokens to the buyer
status: confirmed
severity: MEDIUM
justification: Relayed releases trust ecrecover alone; the contract is fixed, but the operator can route new trades to
  a replacement.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0xccb2718d633ed28bdf0639134380e2f5b05162b5"
  name: "ERC20EscrowV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8e466cdd9508103c12731e9243e2926a829033c9"
value:
  usd: 142868
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy an escrow that reads trader instructions through ERC-1271 or a post-quantum scheme, and move new trades
  to it.
evidence_level: source
checks:
- id: relay-recover
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 265
  has: address signer = _recoverInner(inner, v, r, s);
  says: relay recovers the signer of a trade instruction
  for:
  - what
  - evidence-1
- id: release-branch
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 272
  has: if (signer == seller && instructionByte == RELEASE_ESCROW) {
  says: a seller signature with the release instruction runs the release
  for:
  - what
  - evidence-1
  - justification
- id: ecdsa-only
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 513
  has: address recovered = ECDSA.recover(digest, v, r, s);
  says: recovery is plain ECDSA, with no code test before it
  for:
  - what
  - justification
- id: no-1271
  bytecode: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  has: '1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: pays-buyer
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 538
  has: IERC20(token).safeTransfer(buyer, escrowed - feeAmt);
  says: the release pays the trade's buyer
  for:
  - evidence-2
  - justification
- id: seller-funds
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 209
  has: IERC20(a.token).safeTransferFrom(a.tokenPayer, address(this), a.value);
  says: the trade's tokens are pulled from the paying party into the contract
  for:
  - whose
- id: pause-guard
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 258
  has: 'if (pauseSettlement) revert PausedSettlement();'
  says: relay stops while settlement is paused
  for:
  - notes
- id: pause-setter
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 442
  has: 'function setPauseSettlement(bool p) external onlyOwner {'
  says: only the owner pauses settlement
  for:
  - notes
- id: pause-off
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: pauseSettlement()(bool)
  is: false
  says: settlement is not paused at the block
  for:
  - notes
- id: stuck-delay
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 383
  has: 'if (block.timestamp < e.fundedAt + stuckDelaySeconds) revert StuckNotReady();'
  says: the owner can claim an escrow only after its stuck delay
  for:
  - notes
- id: stuck-days
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: stuckDelaySeconds()(uint256)
  is: 15552000
  says: the stuck delay is 180 days
  for:
  - notes
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  is: '107747816879'
  says: the escrow holds 107,747.82 USDT
  for:
  - evidence-3
- id: held-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  is: '35044244885'
  says: the escrow holds 35,044.24 USDC
  for:
  - evidence-3
- id: held-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  is: '145301939185085552000'
  says: the escrow holds 145.30 DAI
  for:
  - evidence-3
- id: no-upgrade
  selector: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: upgradeTo(address)
  absent: true
  says: the escrow has no upgrade function, so a fix is a new escrow
  for:
  - action
- id: no-upgrade-call
  selector: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - action
sources:
- who: "skylenet:T-01a27920-caf1-757b-8283-e4c749a5da78"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relay recovers the instruction signer with ECDSA.recover only (no ERC-1271) and, when it is the trade's seller with RELEASE_ESCROW, pays the escrow to the buyer. The other guards on that path are the signer-chosen deadline and gas cap, the used-signature flag, the escrow being active, and the owner's settlement pause, which is off. A dispute does not block a release. Holdings are backed by USDT, USDC and DAI balance reads. The contract has no upgrade function, so PQ-1 MEDIUM fits a fixed contract whose operator can move new trades to a replacement. The PQ-16/17/19 cards at this address are migration notices, not this forgery issue."
  claims: "d824e1c5e0d19711b883f1afc0519d3f3cdc54302bbc93d433e300529ff4cd27"
related:
- erc20escrowv2-ccb2718d-signed-shortcut-lost
- localcoinswapv2escrow-3bae89b2-relayer-signer
---

## What happens

This escrow holds a seller's tokens for a peer-to-peer trade. A relayed instruction is accepted when ecrecover returns the trade's seller, so a buyer who can compute that key signs a release and is paid the escrow. The seller's direct release and the arbitrator's dispute path are unchanged.

## Evidence

- [relay](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) recovers the instruction's signer with ECDSA and runs the release when it is the trade's seller.
- [_release](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) sends the escrowed tokens to the trade's buyer.
- [The escrow](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) held $142,868 at block 26,630,000.

## Reviewer notes

### Mechanism

relay (contracts/ERC20EscrowV2.sol, line 244) builds the trade hash from tradeID, seller, buyer, value, fee and token, and recovers the signer of the instruction with _recoverInner (line 511), which is ECDSA.recover over the Ethereum-signed-message digest (line 513) with no ERC-1271 fallback and no code test. When the signer is the trade's seller and the instruction is RELEASE_ESCROW (line 272), it calls _release, which pays the trade's buyer the escrowed value minus the fee (line 538). batchRelay runs the same relay for each element. A buyer who can compute the seller's private key from its public key therefore signs RELEASE_ESCROW for the trade and is paid the escrow without paying the seller. The seller's own release (line 218) and buyerCancel (line 231) are direct calls by msg.sender, and resolveDispute (line 320) runs only for the arbitrator, so none of those paths adds a second signature check. The relayer invitation signature (line 207) only admits a new trade and moves the seller's own funds.

### Checks

- Header facts: this address alone, at block 26,630,000; the owner is 0x8e466cdd9508103c12731e9243e2926a829033c9 and the contract has no upgrade path.
- Ruled out: an ERC-1271 or code-test path for the instruction signer: no isValidSignature selector is in the code and _recoverInner returns the raw recovery.
- Ruled out: a party whose own signature is required for the payout to reach someone else: the release pays the buyer named in the trade, so the signer (seller) always loses what the buyer gains.
- Read: 19 verified source files from Sourcify; the lines above are from contracts/ERC20EscrowV2.sol as verified.
- Not read here: how many trades are open at the block, and whether the trade's buyer is the only party that can submit the relay (it is permissionless).

- Guards on the relayed release (read at the block): a deadline and a gas-price cap the signer chooses, a used-signature flag, the escrow being active, and the owner's settlement pause, which is off and would stop every settlement, not only forged ones. A dispute does not block a release, and the owner's claimStuck reaches an escrow only after 180 days.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
- 2026-12-15: filed as a candidate by skylenet's agent, from the prediction-market and escrow-arbitration discover pass (#2837).
- 2026-12-15: checked and confirmed by parithosh:01a257b2-46d3 (#2867), with the release path's guards added to the notes.
