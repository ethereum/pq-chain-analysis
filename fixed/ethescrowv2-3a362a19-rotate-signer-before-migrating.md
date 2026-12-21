---
id: ethescrowv2-3a362a19-rotate-signer-before-migrating
format: 2
title: New ETH escrow trades stop if a relayer signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a relayer signer's account takes real code; the owner can replace the signers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  name: ETHEscrowV2
  code: verified
  code_url: https://etherscan.io/address/0x3a362a1966ff5aab35298e1565bda2c9fb124e41#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e466cdd9508103c12731e9243e2926a829033c9'
value:
  usd: 46205
  whose: mixed
  basis: held
activity:
  txs_90d: 25230
impact: liveness
action: From the owner account, replace a relayer signer with setRelayerSigners before that signer's account takes
  real code.
evidence_level: executed
checks:
- id: create-seller
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  line: 160
  has: if (msg.sender != seller) revert NotSeller();
  says: createEscrow is called by the seller
  for:
  - what
- id: create-verify
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  line: 179
  has: _verifyRelayerInvitation(h, a.invitationDeadline, a.v1, a.r1, a.s1, a.v2, a.r2, a.s2);
  says: every new trade checks the relayer invitation signatures
  for:
  - what
- id: invite
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  lines:
  - 463
  - 469
  has: bool signerAOk = signerA == relayerSigner1 || signerA == relayerSigner2;
  says: two signatures are recovered and both must be stored relayer signers
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  line: 475
  has: address recovered = ECDSA.recover(digest, v, r, s);
  says: each signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so a signer with code is never asked
  for:
  - what
- id: pause
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: pauseCreateEscrow()(bool)
  is: 'false'
  says: opening trades is not paused at the block
  for:
  - what
- id: setsigners
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  lines:
  - 370
  - 375
  has: function setRelayerSigners(address signer1, address signer2) external onlyOwner {
  says: the owner replaces both relayer signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: owner()(address)
  is: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  says: the owner is 0x8e466cdd9508103c12731e9243e2926a829033c9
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
- id: owner-nonce
  nonce: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  is: 22647
  says: the owner has nonce 22,647, so it is live
  for:
  - action
  - evidence-2
- id: setsigners-ok
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  data: '0x900de7060000000000000000000000008e466cdd9508103c12731e9243e2926a829033c9000000000000000000000000c4655ae1357211cd389134c181c2d8d6e08d8a15'
  from: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  is: 0x
  says: a setRelayerSigners call from the owner goes through at the block
  for:
  - action
  - justification
  - what
- id: setsigners-no
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  data: '0x900de7060000000000000000000000008e466cdd9508103c12731e9243e2926a829033c9000000000000000000000000c4655ae1357211cd389134c181c2d8d6e08d8a15'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: another caller cannot replace the signers
  for:
  - evidence-1
- id: s1
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: relayerSigner1()(address)
  is: '0x8e466cdd9508103c12731e9243e2926a829033c9'
  says: the first relayer signer is the owner account
  for:
  - evidence-2
- id: s2
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: relayerSigner2()(address)
  is: '0xc4655ae1357211cd389134c181c2d8d6e08d8a15'
  says: the second relayer signer
  for:
  - evidence-2
- id: s2-code
  code: '0xc4655ae1357211cd389134c181c2d8d6e08d8a15'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: s2-nonce
  nonce: '0xc4655ae1357211cd389134c181c2d8d6e08d8a15'
  is: 0
  says: the second signer has nonce 0
  for:
  - evidence-2
- id: release-direct
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  lines:
  - 195
  - 197
  has: _release(tradeID, seller, buyer, value, fee);
  says: release settles a trade without the relayer signers
  for:
  - what
- id: cancel-direct
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  lines:
  - 207
  - 209
  has: _buyerCancel(tradeID, seller, buyer, value, fee);
  says: buyerCancel settles a trade without the relayer signers
  for:
  - what
- id: send-release
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  line: 499
  has: Address.sendValue(buyer, escrowed - feeAmt);
  says: a released trade pays the buyer with Address.sendValue, not a 2,300-gas transfer
  for:
  - notes
- id: send-cancel
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  line: 518
  has: Address.sendValue(seller, escrowed);
  says: a cancelled trade pays the seller with Address.sendValue
  for:
  - notes
- id: tx
  tx: '0xae0b878975c13343be933cd79a70dd2634505a6fad79d5ebdb2852834a033891'
  to: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  ok: true
  says: a real createEscrow transaction to this escrow succeeded
  for:
  - evidence-3
- id: r-today
  replay: '0xae0b878975c13343be933cd79a70dd2634505a6fad79d5ebdb2852834a033891'
  run: today
  ok: true
  says: the createEscrow replay succeeds under today's rules
  for:
  - evidence-3
- id: r-8151
  replay: '0xae0b878975c13343be933cd79a70dd2634505a6fad79d5ebdb2852834a033891'
  run: eip8151
  ok: true
  says: it still succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-3
- id: r-code
  replay: '0xae0b878975c13343be933cd79a70dd2634505a6fad79d5ebdb2852834a033891'
  run: eip8151_signer_code
  ok: false
  says: it reverts once relayer signer 0x8e46...33c9 has real code
  for:
  - evidence-3
  - what
- id: r-deleg
  replay: '0xae0b878975c13343be933cd79a70dd2634505a6fad79d5ebdb2852834a033891'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds when that signer holds an EIP-7702 delegation
  for:
  - what
- id: reserved
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: reserved()(uint256)
  is: '12933625820000000000'
  says: 12.93 ETH sit in open trades (users')
  for:
  - whose
- id: fees
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: feesAvailableForWithdraw()(uint256)
  is: '12671170460000000000'
  says: 12.67 ETH are the operator's accrued fees
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  is: '25604796280000000000'
  says: the escrow holds 25.60 ETH, open trades plus fees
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
- who: r-3a362a19, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETHEscrowV2: createEscrow (the seller''s only way to open a trade) needs ECDSA signatures from
    both stored relayer signers (owner 0x8e46...33c9 and a second key; no code), no ERC-1271; a migrated signer''s
    signature reverts the call. The owner can setRelayerSigners (caller check only; simulated). Open trades settle
    without these signers; ETH exits use sendValue. 25.60 ETH = 12.93 in trades + 12.67 fees (mixed). Replay passes
    under EIP-8151, fails with code at the signer, passes with a delegation. Re-rated LOW -> INFORMATIONAL PQ-17,
    liveness; consistent with the erc20escrowv2-ccb2718d cards. Refuter agreed with no objection.'
related: []
---

## What happens

A seller opens an ETH escrow trade only with ECDSA signatures from both stored relayer signers. If a signer's account takes real code, no new trade opens until the owner replaces it; open trades settle as before, and an EIP-7702 delegation keeps working.

## Evidence

- [_verifyRelayerInvitation](https://etherscan.io/address/0x3a362a1966ff5aab35298e1565bda2c9fb124e41#code) recovers two ECDSA signatures, each of which must be a stored relayer signer; setRelayerSigners is owner-only.
- The signers are the owner [0x8e466cdd9508103c12731e9243e2926a829033c9](https://etherscan.io/address/0x8e466cdd9508103c12731e9243e2926a829033c9), nonce 22,647, and 0xc4655ae1357211cd389134c181c2d8d6e08d8a15, nonce 0.
- [A real createEscrow](https://etherscan.io/tx/0xae0b878975c13343be933cd79a70dd2634505a6fad79d5ebdb2852834a033891) still succeeds under EIP-8151 but reverts once relayer signer 0x8e466cdd9508103c12731e9243e2926a829033c9 has real code.

## Reviewer notes

### Mechanism

createEscrow (lines 146-164) requires the caller to be the seller and goes to _createEscrow (166-186), which calls _verifyRelayerInvitation (449-471): it recovers two personal_sign signatures over the invitation message with OpenZeppelin ECDSA (_recoverInner, 473-478), requires two different signers, each equal to relayerSigner1 or relayerSigner2, before the escrow is recorded. There is no other path that opens a trade. release (188-198), buyerCancel (200-210), relay/batchRelay (212-283) and resolveDispute (285-327) never check the relayer signers, so open trades settle as before. setRelayerSigners (370-375) is onlyOwner; the owner 0x8e466cdd9508103c12731e9243e2926a829033c9 (no code, nonce 22,647) is also relayerSigner1 and the arbitrator; a simulated call from it goes through at the block. The replay of createEscrow 0xae0b8789… (sent by the seller named in the call, gas limit 400,000) succeeds today (170,284 gas) and under EIP-8151 (176,484), reverts with code at 0x8e466cdd9508103c12731e9243e2926a829033c9 and succeeds with a delegation there; in that transaction only the invitation check recovers that address. ETH leaves through Address.sendValue (lines 319-323, 332, 352, 360, 499, 518), not a 2,300-gas transfer. The balance, 25.6048 ETH, is reserved (12.9336 ETH in open trades, users') plus accrued fees (12.6712 ETH, the operator's).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _recoverInner uses ECDSA.recover only and the runtime code holds no 0x1626ba7e selector.
- Ruled out: a direct path for the same act: createEscrow always runs _verifyRelayerInvitation, so a seller cannot open a trade without both relayer signatures, and the signers cannot open a seller's trade themselves (caller must be the seller); so not a signed shortcut.
- Ruled out: a failure with nobody migrating: the replay passes under EIP-8151 alone (176,484 of 400,000 gas); the recovery gets the gas the call forwards, no fixed amount.
- Ruled out: funds-locked: open trades never need the relayer signers, and every ETH exit uses Address.sendValue, not a 2,300-gas transfer.
- Ruled out: keys already affected or path closed: neither relayer signer has code at the block and pauseCreateEscrow is false.
- Ruled out: the relayed release/cancel and the dispute signature recover the trade parties, not the stored signers; they are filed as ethescrowv2-3a362a19-signed-shortcut-lost and ethescrowv2-3a362a19-own-signature-only-exit. This card matches the filed erc20escrowv2-ccb2718d-rotate-signer-before-migrating card for the same operator's ERC-20 escrow.
- Ruled out: the earlier card rated this LOW and spoke of relayed settlement; the stored keys gate opening trades, and a key holder that must move its own account to code first makes it a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
