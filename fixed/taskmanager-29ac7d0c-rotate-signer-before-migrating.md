---
id: taskmanager-29ac7d0c-rotate-signer-before-migrating
format: 2
title: Task escrow stops paying out if its platform signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the platform signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  name: TaskManager
  code: verified
  code_url: https://etherscan.io/address/0x29ac7d0c763c4903358872fd3326b3d0468104f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb59d48345d41d10c8684f0d30ade9dea86604bf5'
value:
  usd: 23
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the platform signer with changeSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  file: contracts/TaskManager.sol
  line: 459
  has: if (signatureSigner != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), signature))
    {
  says: the signature is recovered with OpenZeppelin ECDSA only and must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: ozver
  source: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v5.0.0) (utils/cryptography/ECDSA.sol)
  says: the ECDSA library is OpenZeppelin v5.0.0, which has no ERC-1271 path
  for:
  - notes
- id: sig-redeem
  source: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  file: contracts/TaskManager.sol
  line: 344
  has: _verifySignature(taskId, SignatureType.Redeem, signerSignature, signerWallet);
  says: redeemTask requires the platform signer's signature
  for:
  - evidence-1
  - what
- id: sig-refund
  source: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  file: contracts/TaskManager.sol
  line: 388
  has: _verifySignature(taskId, SignatureType.Refund, signerSignature, signerWallet);
  says: refundTask requires the platform signer's signature
  for:
  - evidence-1
  - what
- id: sig-dispute
  source: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  file: contracts/TaskManager.sol
  line: 427
  has: _verifySignature(taskId, SignatureType.Dispute, signerSignature, signerWallet);
  says: disputeTask requires the platform signer's signature
  for:
  - evidence-1
  - what
- id: escrow-in
  source: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  file: contracts/TaskManager.sol
  line: 274
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: createTask pulls the creator's reward into the contract
  for:
  - what
  - whose
- id: rotate
  source: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  file: contracts/TaskManager.sol
  line: 237
  has: function changeSigner(address newSigner) external checkAddressZero(newSigner) onlyOwner {
  says: the owner can call changeSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-set
  source: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  file: contracts/TaskManager.sol
  line: 243
  has: signerWallet = newSigner;
  says: changeSigner writes the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  fn: signerWallet()(address)
  is: '0xd4da0e67cb84c3c33c41615d2b172826978049b4'
  says: the stored platform signer at the block
  for:
  - what
- id: signer-code
  code: '0xd4da0e67cb84c3c33c41615d2b172826978049b4'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  fn: owner()(address)
  is: '0xb59d48345d41d10c8684f0d30ade9dea86604bf5'
  says: the owner that can call changeSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb59d48345d41d10c8684f0d30ade9dea86604bf5'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xb59d48345d41d10c8684f0d30ade9dea86604bf5'
  is: 4
  says: the owner has a nonce of 4
  for:
  - notes
- id: total
  call: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  fn: totalTasks()(uint256)
  is: 59
  says: 59 tasks have been created
  for:
  - evidence-2
- id: task2
  call: '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  fn: tasks(uint256)(string,string,uint256,address,address,bool,bool,bool,address,uint256,uint256)
  args:
  - 2
  is:
  - ddd
  - <p>dddd</p>
  - 940000000000000
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  - '0xDE12547b01F67a6a0ba05Ee9322d6b546E27D044'
  - false
  - false
  - false
  - '0x0000000000000000000000000000000000000000'
  - 10000000000000
  - 50000000000000
  says: 'task 2 is open: not refunded, redeemed or disputed, its ETH reward still escrowed for its creator'
  for:
  - evidence-2
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x29ac7d0c763c4903358872fd3326b3d0468104f9'
  is: 14067900
  says: the contract holds 14.0679 USDT of escrowed rewards
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29ac7d0c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TaskManager: redeem, refund and dispute pay escrowed rewards only on an OpenZeppelin ECDSA 5.0.0
    signature of the stored platform signer, no ERC-1271; the owner can replace it with changeSigner. LOW to INFORMATIONAL
    migration notice (PQ-17); live (59 tasks, task 2 open). Refuter agrees; verify_card accepted. Not judged here:
    the task creator''s own signature in redeemTask, a possible separate issue.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem, refund and dispute compare OZ 5.0 ECDSA recovery with signerWallet (ecdsa, sig-redeem, sig-refund, sig-dispute); the owner can changeSigner (rotate, rotate-set)"
  claims: "9bef2fcd831dc9a6c860ad6d7ecdf68fc469fba8dcc6e1424d31f82bb24cb9b2"
related: []
---

## What happens

This contract escrows task rewards and pays them out on redeem, refund or dispute only with an ECDSA signature of one stored platform signer. If that signer's account takes real code, all three payouts stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x29ac7d0c763c4903358872fd3326b3d0468104f9#code) recovers the platform signature with ECDSA and compares it with the stored signerWallet.
- changeSigner lets the [owner](https://etherscan.io/address/0xb59d48345d41d10c8684f0d30ade9dea86604bf5) replace the signer; at the block 59 tasks exist and some still hold their rewards.

## Reviewer notes

### Mechanism

redeemTask (lines 314-358), refundTask (363-401) and disputeTask (406-440) each call _verifySignature with signerWallet; redeemTask also checks the task creator's signature. _verifyMessage (454-462) uses OpenZeppelin ECDSA.recover (v5.0.0, ECDSA only, no ERC-1271, no code check) on the eth-signed hash of (msg.sender, taskId, type) and reverts unless it equals the expected address. changeSigner (237-244, onlyOwner) writes signerWallet. At block 26,438,999 signerWallet is 0xd4da...49b4, an account without code and a nonce of 0 (presumed live); owner is 0xb59d...4bf5, an account without code and a nonce of 4; pendingOwner is unset. No pause or other guard sits on the three payout paths beyond the task flags; task 2 (ETH) and others are open, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first path: _verifyMessage calls OpenZeppelin ECDSA.recover v5.0.0 only (line 459; ECDSA.sol header says v5.0.0).
- Ruled out: a direct path without the platform signature: redeemTask, refundTask and disputeTask all require it (lines 344, 388, 427); no other function moves escrowed rewards.
- Ruled out: a rated signature-rechecked finding for the platform signature: the signer can already redirect any open task's reward without migrating, by signing a Dispute for a caller of its choice (disputeTask pays msg.sender, lines 425-436), and the owner can void outstanding signatures with changeSigner; migrating adds nothing.
- Ruled out: a proxy or copies: the tool reads no proxy and the dossier lists no copies.
- Ruled out: a break with nobody migrating: ECDSA.recover uses the precompile through staticcall with all gas, no fixed gas amount; the dossier lists no replays.
- Ruled out: not judged here: redeemTask also recovers the task creator's own signature (line 343), a different key that a redeemer relies on; that is a separate root issue for the reader to consider.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
