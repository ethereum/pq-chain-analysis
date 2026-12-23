---
id: tychorouter-1f8db310-entry-by-own-signature-only
format: 2
title: TychoRouter fee clients whose accounts take real code lose signed client fees
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a fee client moves its account to real code; its vault balance stays withdrawable.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  name: TychoRouter
  code: verified
  code_url: https://etherscan.io/address/0x1f8db310f32d48b6180ff902ec60c586128cef47#code
  copies: 1
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell fee clients to name a fee receiver without real code before moving their fee account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  file: src/TychoRouter.sol
  line: 1177
  has: if (ECDSA.recover(digest, p.clientSignature) != p.clientFeeReceiver) {
  says: the client signature is recovered with ECDSA and must equal the fee receiver named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp-arg
  source: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  file: src/TychoRouter.sol
  lines:
  - 1154
  - 1159
  has: if (p.clientFeeReceiver == address(0)) {
  says: a swap with no fee receiver, fee or top-up skips the client signature
  for:
  - justification
- id: struct
  source: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  file: src/TychoRouter.sol
  lines:
  - 83
  - 89
  has: bytes clientSignature; // 65-byte EIP-712 ECDSA sig by clientFeeReceiver
  says: each call names its fee receiver and carries that receiver's ECDSA signature
  for:
  - action
  - what
- id: typehash
  source: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  file: src/TychoRouter.sol
  lines:
  - 108
  - 111
  has: '"ClientFee(uint16 clientFeeBps,address clientFeeReceiver,"'
  says: the signed terms are the fee, the receiver, the top-up cap and a deadline
  for:
  - action
- id: verify
  source: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  file: src/TychoRouter.sol
  line: 191
  has: _verifyClientSignature(clientFeeParams);
  says: splitSwap checks the client signature before swapping
  for:
  - what
- id: contrib
  source: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  file: src/TychoRouter.sol
  line: 1108
  has: _debitVault(client, tokenOut, requiredContribution);
  says: a shortfall is paid from the client's vault balance
  for:
  - what
- id: oz-ecrecover
  source: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover with no fixed gas amount
  for:
  - what
- id: no1271
  bytecode: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the router's code
  for:
  - evidence-1
  - what
- id: no1271l
  bytecode: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the router's code
  for:
  - evidence-1
  - what
- id: paused
  call: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  fn: paused()(bool)
  is: 'true'
  says: the router is paused at the block
  for:
  - evidence-2
  - what
- id: pause-log
  logs: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  topic: '0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258'
  from: 25989610
  to: 25989610
  count: 1
  says: the router logged Paused in block 25,989,610 (16 September 2026)
  for:
  - evidence-2
  - what
- id: unpause-fn
  source: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  file: src/TychoRouter.sol
  line: 975
  has: function unpause() external onlyRole(UNPAUSER_ROLE) {
  says: an UNPAUSER_ROLE holder can lift the pause
  for:
  - evidence-2
  - what
- id: unpauser
  call: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x427da25fe773164f88948d3e215c94b6554e2ed5e5f203a821c9f2f6131cf75a'
  - '0x0e27d232a79dd76fbcb17830f45374c6d45bc1cf'
  is: 'true'
  says: 0x0e27d232a79dd76fbcb17830f45374c6d45bc1cf holds UNPAUSER_ROLE
  for:
  - evidence-2
  - what
- id: safe-th
  call: '0x0e27d232a79dd76fbcb17830f45374c6d45bc1cf'
  fn: getThreshold()(uint256)
  is: '2'
  says: the unpauser is a Safe with threshold 2
  for:
  - evidence-2
- id: safe-ver
  call: '0x0e27d232a79dd76fbcb17830f45374c6d45bc1cf'
  fn: VERSION()(string)
  is: 1.4.1
  says: the unpauser runs Safe 1.4.1
  for:
  - evidence-2
- id: unpause-ok
  call: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  data: '0x3f4ba83a'
  from: '0x0e27d232a79dd76fbcb17830f45374c6d45bc1cf'
  is: 0x
  says: unpause sent by the Safe succeeds at the block
  for:
  - evidence-2
  - what
- id: withdraw-fn
  source: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  file: src/Vault.sol
  line: 146
  has: function withdraw(address token, uint256 amount) external nonReentrant {
  says: withdraw needs no signature and has no pause check
  for:
  - evidence-3
  - justification
- id: withdraw-bal
  source: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  file: src/Vault.sol
  line: 152
  has: uint256 balance = balanceOf(msg.sender, id);
  says: withdraw pays out the caller's own vault balance
  for:
  - evidence-3
  - justification
- id: withdraw-pay
  source: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  file: src/Vault.sol
  line: 163
  has: Address.sendValue(payable(msg.sender), amount);
  says: ETH is paid to the caller with no fixed gas amount
  for:
  - evidence-3
- id: feecalc
  call: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  fn: getFeeCalculator()(address)
  is: '0x24ad1d4a2666a99ef46ada68999a89e324cd914c'
  says: the router's fee calculator is 0x24ad1d4a...914c
  for:
  - whose
- id: fee-recv
  call: '0x24ad1d4a2666a99ef46ada68999a89e324cd914c'
  fn: getRouterFeeReceiver()(address)
  is: '0xa5503d92ee16a78e602996ad362674dc49034a14'
  says: the fee calculator names 0xa5503d92...4a14 as the router fee receiver
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  is: '0'
  says: the router holds no ETH
  for:
  - whose
- id: ldo-held
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  is: '1886156029076113415'
  says: the router holds 1.886 LDO, its top token
  for:
  - whose
- id: ldo-vault
  call: '0x1f8db310f32d48b6180ff902ec60c586128cef47'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa5503d92ee16a78e602996ad362674dc49034a14'
  - '517220899813467779269814626887482092428391815986'
  is: '1886156075093758886'
  says: the router fee receiver's vault LDO balance covers all the LDO held
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f8db310, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the fee receiver does not sign the swap; the digest (TychoRouter.sol 1166-1175, typehash
    0x81ee1240...5412 in the code) covers only the fee, receiver, top-up cap and deadline, reusable for any swap
    until the deadline. Replace ''only when the named fee receiver signs the swap with ECDSA'' with ''only when
    the named fee receiver has signed the fee terms with ECDSA''. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TychoRouter (second deployment): the client fee receiver named in a call must ECDSA-sign the fee
    terms (fee, receiver, top-up cap, deadline) to be admitted to client fees; withdraw frees vault balances, so
    not PQ-16; paused since 2026-09-16, Safe can unpause. entry-by-own-signature-only INFORMATIONAL PQ-21, liveness,
    whose operator (was signed-shortcut-lost), as for tychorouter-da892c98. Refuter''s what-1 wording fix applied
    by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

The router, paused since 16 September 2026 and reopenable by its unpauser Safe, takes a client fee or slippage top-up only when the named fee receiver has signed the fee terms with ECDSA. If that receiver's account takes real code, such swaps revert; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyClientSignature](https://etherscan.io/address/0x1f8db310f32d48b6180ff902ec60c586128cef47#code) recovers the client signature with ECDSA and requires the named fee receiver; no ERC-1271.
- [unpause](https://etherscan.io/address/0x1f8db310f32d48b6180ff902ec60c586128cef47#code): paused since block 25,989,610; its role holder, a Safe 1.4.1 with threshold 2, can lift the pause.
- [withdraw](https://etherscan.io/address/0x1f8db310f32d48b6180ff902ec60c586128cef47#code) pays a caller its own vault balance with no signature or pause check, so earned fees stay free.

## Reviewer notes

### Mechanism

Every swap entry (splitSwap, sequentialSwap, singleSwap and their vault and Permit2 forms, all whenNotPaused) first calls _verifyClientSignature (lines 1153-1180). With no fee receiver it returns without a signature, and it then refuses a fee or top-up (1154-1159). Otherwise it checks the deadline, hashes the fee terms (EIP-712, typehash 108-111: fee, receiver, top-up cap, deadline) and requires ECDSA.recover of clientSignature to equal clientFeeReceiver (1177), using Solidity ecrecover with all but 1/64 of the gas. The signature lets the router credit the client's fee and debit up to maxClientContribution from the client's vault to cover slippage (_debitVault, 1108). Under EIP-8151 a fee receiver whose account has real code no longer recovers, so every swap naming it reverts; the swapper can still swap with no client fee. The router was deployed at block 24,735,864 and paused at block 25,989,610 (16 September 2026) by 0x2a7822de...8b3e; the UNPAUSER_ROLE Safe 0x0e27d232...c1cf can reopen it, and an eth_call of unpause from that Safe succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signed shortcut (the row's old root issue): no direct call gives a client its fee or top-up; the signature is required whenever a fee receiver is named, even when the receiver sends the swap itself (1153-1180).
- Ruled out: the Permit2 swaps: Permit2 checks the swapper's signature itself, so this router adds no recovery there.
- Ruled out: a stored signer: the recovered address is compared with the fee receiver named in each call, not a stored key.
- Ruled out: a fixed gas budget: OpenZeppelin ECDSA.recover uses Solidity ecrecover with all but 1/64 of the gas; the dossier lists no replays and no recoveries in the trace window.
- Ruled out: PQ-16 (own-signature-only exit): withdraw (Vault.sol 146-167) frees a client's vault balance by direct call with no signature and no pause check, so nothing is locked; the fee receiver's own signature only admits it to client fees, which is PQ-21, as on the filed card tychorouter-da892c98-entry-by-own-signature-only (the same mechanism on the sibling router 0xda892c98...5736).
- Ruled out: a closed path: the pause is not for good; the unpauser Safe's unpause call succeeds at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
