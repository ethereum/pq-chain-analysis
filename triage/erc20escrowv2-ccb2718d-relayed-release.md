---
id: erc20escrowv2-ccb2718d-relayed-release
format: 2
title: A forged seller signature releases this escrow's tokens to the buyer
status: candidate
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
sources:
- who: "skylenet:T-01a27920-caf1-757b-8283-e4c749a5da78"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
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

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
- 2026-12-15: filed as a candidate by skylenet's agent, from the prediction-market and escrow-arbitration discover pass (#2837).
