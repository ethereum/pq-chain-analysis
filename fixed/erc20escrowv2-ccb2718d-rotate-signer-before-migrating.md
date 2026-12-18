---
id: erc20escrowv2-ccb2718d-rotate-signer-before-migrating
format: 2
title: New escrow trades stop if a relayer signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a relayer signer's account takes real code; the owner can replace the signers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  name: ERC20EscrowV2
  code: verified
  code_url: https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e466cdd9508103c12731e9243e2926a829033c9'
value:
  usd: 151598
  whose: mixed
  basis: held
activity:
  txs_90d: 16254
impact: liveness
action: From the owner account, replace a relayer signer with setRelayerSigners before that signer's account takes
  real code.
evidence_level: source
checks:
- id: create-seller
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 164
  has: if (msg.sender != seller) revert NotSeller();
  says: createEscrow is called by the seller
  for:
  - what
- id: create-from
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 190
  has: if (msg.sender != relayerExecutor) revert NotRelayer();
  says: createEscrowFrom is called by the relayer executor
  for:
  - what
- id: create-verify
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 207
  has: _verifyRelayerInvitation(h, a.invitationDeadline, a.v1, a.r1, a.s1, a.v2, a.r2, a.s2);
  says: every new trade checks the relayer invitation signatures
  for:
  - what
- id: invite
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  lines:
  - 501
  - 507
  has: bool signerAOk = signerA == relayerSigner1 || signerA == relayerSigner2;
  says: both recovered signers must be stored relayer signers
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  line: 513
  has: address recovered = ECDSA.recover(digest, v, r, s);
  says: each signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so a signer with code is never asked
  for:
  - what
- id: setsigners
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  lines:
  - 408
  - 413
  has: function setRelayerSigners(address signer1, address signer2) external onlyOwner {
  says: the owner replaces both relayer signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: owner()(address)
  is: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  says: the owner is 0x8e46...33c9
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  is: 22647
  says: the owner has nonce 22,647, so it is live
  for:
  - action
  - evidence-2
- id: setsigners-ok
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: setRelayerSigners(address,address)()
  args:
  - '0x8e466cdd9508103c12731e9243e2926a829033c9'
  - '0xc4655ae1357211cd389134c181c2d8d6e08d8a15'
  from: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  is: ''
  says: a setRelayerSigners call from the owner goes through at the block
  for:
  - action
  - justification
  - what
- id: setsigners-no
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: setRelayerSigners(address,address)()
  args:
  - '0x8e466cdd9508103c12731e9243e2926a829033c9'
  - '0xc4655ae1357211cd389134c181c2d8d6e08d8a15'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: another caller cannot replace the signers
  for:
  - evidence-1
- id: s1
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: relayerSigner1()(address)
  is: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  says: the first relayer signer is the owner account
  for:
  - evidence-2
  - what
- id: s2
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: relayerSigner2()(address)
  is: '0xc4655ae1357211cd389134c181c2d8d6e08d8a15'
  says: the second relayer signer
  for:
  - evidence-2
  - what
- id: s2-code
  code: '0xc4655ae1357211cd389134c181c2d8d6e08d8a15'
  is: empty
  says: the second signer has no code
  for:
  - evidence-2
- id: s2-nonce
  nonce: '0xc4655ae1357211cd389134c181c2d8d6e08d8a15'
  is: 0
  says: the second signer has nonce 0
  for:
  - evidence-2
- id: release-direct
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  lines:
  - 218
  - 229
  has: _release(tradeID, seller, buyer, value, fee, token);
  says: release settles a trade without the relayer signers
  for:
  - what
- id: cancel-direct
  source: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  file: contracts/ERC20EscrowV2.sol
  lines:
  - 231
  - 242
  has: _buyerCancel(tradeID, seller, buyer, value, fee, token);
  says: buyerCancel settles a trade without the relayer signers
  for:
  - what
- id: pause
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: pauseCreateEscrow()(bool)
  is: 'false'
  says: opening trades is not paused
  for:
  - what
- id: create-tx
  tx: '0x6aeac01b1e138101d2d0b9679f43d0635a464b847ebf4ef9d68f875af917bfcc'
  to: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  ok: true
  says: a createEscrow transaction to this contract succeeded
  for:
  - evidence-3
- id: create-log
  logs: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  topic: '0x8f235d8b6e3c70ad4bcaf193727c67ee610e22fb6f825b1c4f862161d6c8f072'
  from: 26344044
  to: 26344044
  min: 1
  has: 9815d653a7c1ed8a5e37ad06ff8cac22da6dc79e
  says: a Created event for a trade whose seller sent the transaction, in block 26,344,044
  for:
  - evidence-3
- id: reserved-usdt
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: reserved(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '81438412422'
  says: 81,438 USDT sit in open trades (users')
  for:
  - whose
- id: fees-usdt
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: feesAvailableForWithdraw(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '37896025985'
  says: 37,896 USDT are the operator's accrued fees
  for:
  - whose
- id: reserved-usdc
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: reserved(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '17021837044'
  says: 17,022 USDC sit in open trades (users')
  for:
  - whose
- id: fees-usdc
  call: '0xccb2718d633ed28bdf0639134380e2f5b05162b5'
  fn: feesAvailableForWithdraw(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '12386039326'
  says: 12,386 USDC are the operator's accrued fees
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ccb2718d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC20EscrowV2: opening a trade (createEscrow by the seller, createEscrowFrom by the executor)
    needs ECDSA signatures from both stored relayer signers (the owner 0x8e46...33c9, nonce 22,647; 0xc465...8a15,
    nonce 0; no code), no ERC-1271. The live owner can replace them with setRelayerSigners (caller check only; simulated).
    Open trades never need them. Re-rated LOW -> INFORMATIONAL PQ-17, liveness; whose mixed (USDT/USDC/DAI reserved
    + fees). Consistent with this address''s signed-shortcut-lost and own-signature-only-exit cards. Refuter agreed
    with no objection.'
related: []
---

## What happens

A seller opens an escrow trade only with ECDSA signatures from both stored relayer signers. If a signer's account takes real code, no new trade opens until the owner replaces it; open trades settle as before, and an EIP-7702 delegation keeps working.

## Evidence

- [_verifyRelayerInvitation](https://etherscan.io/address/0xccb2718d633ed28bdf0639134380e2f5b05162b5#code) recovers two ECDSA signatures, each of which must be a stored relayer signer; setRelayerSigners is owner-only.
- The signers are the owner [0x8e466cdd…33c9](https://etherscan.io/address/0x8e466cdd9508103c12731e9243e2926a829033c9), nonce 22,647, and [0xc4655ae1…8a15](https://etherscan.io/address/0xc4655ae1357211cd389134c181c2d8d6e08d8a15), nonce 0; neither has code.
- [A seller opened a trade](https://etherscan.io/tx/0x6aeac01b1e138101d2d0b9679f43d0635a464b847ebf4ef9d68f875af917bfcc) with createEscrow in block 26,344,044.

## Reviewer notes

### Mechanism

createEscrow (lines 149-170) requires the caller to be the seller; createEscrowFrom (175-196) requires the caller to be relayerExecutor (the owner account at the block). Both go to _createEscrow (198-216), which calls _verifyRelayerInvitation (487-509): it recovers two personal_sign signatures over the invitation message with OpenZeppelin ECDSA (_recoverInner, 511-516), requires two different signers, each equal to relayerSigner1 or relayerSigner2, then pulls the seller's tokens. So the relayer signatures gate the seller's act of opening a trade; there is no path that opens a trade without them. release (218-229), buyerCancel (231-242), relay (244-278) and resolveDispute (320-363) never check the relayer signers, so open trades settle as before. setRelayerSigners (408-413) is onlyOwner; the owner 0x8e466cdd9508103c12731e9243e2926a829033c9 is an account without code, nonce 22,647, and is itself relayerSigner1, relayerExecutor and arbitrator. Since owner calls check msg.sender, not a signature, the owner can still replace the signers after its own account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _recoverInner uses ECDSA.recover only and the code holds no 0x1626ba7e selector.
- Ruled out: a direct path for the same act: both createEscrow and createEscrowFrom go through _verifyRelayerInvitation (line 207), so a seller cannot open a trade without the relayer signatures, and the signers cannot open a seller's trade themselves.
- Ruled out: keys already affected: both relayer signers have no code at the block; trades are being opened (the cited createEscrow, block 26,344,044).
- Ruled out: a path closed: pauseCreateEscrow is false at the block.
- Ruled out: a failure with nobody migrating: the recoveries get all remaining gas, and the dossier lists no replays.
- Ruled out: the relayed release and cancel (relay, lines 244-278) are filed as erc20escrowv2-ccb2718d-signed-shortcut-lost and the dispute signatures (resolveDispute, line 341) as erc20escrowv2-ccb2718d-own-signature-only-exit; both recover the trade parties, not the stored relayer signers, so this card covers only the invitation check, as the dispute card's notes say.
- Ruled out: the earlier card erc20escrowv2-ccb2718d-rotate-signer-before-migrating rated this LOW and spoke of relayed actions; the stored keys actually gate opening trades, and by the rules a key holder that must move its own account to code first makes it a migration notice, INFORMATIONAL.
- Ruled out: copies: the family has this one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
