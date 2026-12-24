---
id: executorv2-ba0826d8-7702-own-key-only
format: 2
title: Account's funds lock if it takes its ExecutorV2 logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba0826d815b3d9f5a28816144ca6b81bec92abff'
  name: ExecutorV2
  code: verified
  code_url: https://etherscan.io/address/0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93#code
  copies: 1398
  family: '0x4858cda4c484d8429a04b608d2a2f844b65ec40cac334b4cfb829bad869d5fc1'
value:
  usd: 755
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell ExecutorV2 users to keep the EIP-7702 delegation, or move to logic with another key, before taking
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0xba0826d815b3d9f5a28816144ca6b81bec92abff'
  is: delegation
  target: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  says: the account's code is an EIP-7702 delegation to the verified ExecutorV2 logic
  for:
  - evidence-2
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xba0826d815b3d9f5a28816144ca6b81bec92abff'
  is: 13
  says: 'the account has nonce 13: it is an EOA in use'
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba0826d815b3d9f5a28816144ca6b81bec92abff'
  is: '261568047481149818'
  says: the account holds 0.26 ETH
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba0826d815b3d9f5a28816144ca6b81bec92abff'
  is: '283390144'
  says: the account holds 283.39 USDC
  for:
  - evidence-2
- id: name
  source: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  file: src/ExecutorV2.sol
  line: 25
  has: contract ExecutorV2 is EIP712, Context, SanityChecks, Events, BundlerReceiver {
  says: the verified logic is ExecutorV2
  for:
  - action
  - name
  - what
- id: batch
  source: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  file: src/ExecutorV2.sol
  line: 74
  has: function batchExecute(Call[] calldata _calls) external payable onlySelf {
  says: batchExecute runs calls only when the caller passes onlySelf
  for:
  - evidence-1
  - what
- id: self
  source: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  file: src/utils/SanityChecks.sol
  lines:
  - 23
  - 27
  has: if (_caller != address(this)) {
  says: onlySelf reverts unless the caller is the account itself
  for:
  - evidence-1
  - what
- id: fallback
  source: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  file: src/ExecutorV2.sol
  line: 270
  has: fallback() external payable onlySelf {}
  says: the fallback is onlySelf and moves nothing
  for:
  - what
- id: relayed
  source: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  file: src/ExecutorV2.sol
  lines:
  - 87
  - 101
  has: _requireValidSigner(_signer);
  says: batchExecuteRelayed checks the recovered signer before it runs any call
  for:
  - evidence-1
  - what
- id: gates
  call: '0xba0826d815b3d9f5a28816144ca6b81bec92abff'
  fn: i_relayerGates()(address)
  is: '0x41f20fea2f11fbb761ee6f6de2c04dd188b6830c'
  says: relayers are approved by RelayerGates 0x41f20fea2f11fbb761ee6f6de2c04dd188b6830c
  for:
  - what
- id: recover
  source: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  file: src/ExecutorV2.sol
  line: 138
  has: return ECDSA.recover(_digest, _signature.v, _signature.r, _signature.s);
  says: the relayed batch's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  file: src/utils/SanityChecks.sol
  lines:
  - 17
  - 21
  has: if (_signer != address(this)) {
  says: the signature counts only if it recovers to the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ozrec
  source: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover and treats a zero result as an invalid signature
  for:
  - what
- id: no1271
  selector: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature function
  for:
  - what
- id: racct
  code: '0x544fcb1a14745f60a645359f6ec5802a42ce9760'
  is: delegation
  target: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  says: the replayed transaction's account also delegates to ExecutorV2
  for:
  - evidence-3
- id: rself
  replay: '0x67e3e578e44660f4a715eb59c41b9d7a89966f23cadcc959ca667cad7635cd77'
  run: eip8151_self_real_code
  ok: false
  says: a relayed batch reverts once the account holds this logic as real code
  for:
  - evidence-3
  - what
- id: r8151
  replay: '0x67e3e578e44660f4a715eb59c41b9d7a89966f23cadcc959ca667cad7635cd77'
  run: eip8151
  ok: true
  says: the same relayed batch succeeds under EIP-8151 with the delegation
  for:
  - evidence-3
- id: rich
  code: '0xdfbc0bee04dde84567d0a1e6c316bedc422a4c02'
  is: delegation
  target: '0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93'
  says: the family's richest account in the study's data delegates to ExecutorV2
  for:
  - notes
- id: richusdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdfbc0bee04dde84567d0a1e6c316bedc422a4c02'
  is: '49854313864'
  says: that richest account holds 49,854.31 USDC
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ba0826d8, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 delegation to verified ExecutorV2 0x6d15...2e93 (1,399 accounts; richest 0xdfbc...4c02).
    batchExecuteRelayed (approved relayers only) requires ECDSA.recover == address(this); batchExecute and fallback
    are self-only; no ERC-1271. As real code the account could neither sign nor send: INFORMATIONAL PQ-20, funds-locked
    (re-rated from LOW/liveness). A copy''s replay reverts with the logic as real code and passes with the delegation.
    Refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchExecuteRelayed requires the ECDSA signer == address(this) (SanityChecks.sol:17-21), batchExecute/fallback are onlySelf; replays succeed under EIP-8151 and fail with real code"
  claims: "240019269cdc18caeca4e9758fe739a8a95e85ab37b36c02bdd9b92abdbac290"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ExecutorV2.sol 74, 87-107, 270 and SanityChecks 17-27 gate batches on onlySelf or a signer equal to address(this); no 1271 (no1271); replays rself fail and r8151 succeed"
  claims: "0c17988ea35846aa1c4f1ca7fb73f1ef680a00d07f75cc423ea4bc753526db4b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ExecutorV2.sol 74, 87-107, 270 and SanityChecks 17-27 gate batches on onlySelf or a signer equal to address(this); no 1271 (no1271); replays rself fail and r8151 succeed"
  claims: "74a996bf3667e9024507eccd69c29a7713254989267348fc89ffb3b664957898"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 137 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "a0cb83af32b6ad56a88912d289607e237d008b66ec30d838aef9afa98be88433"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 1,398, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "9cfe748fc45d91858fe582b98fd368d81435a904d7cefda97e04edb2fae94c5e"
related: []
---

## What happens

This account runs ExecutorV2 logic through an EIP-7702 delegation, which keeps working. It runs batches only for itself, or for an approved relayer with a signature that recovers to the account. As real code, it could not send (EIP-3607) or sign here, so this logic could no longer move its funds.

## Evidence

- The [verified logic](https://etherscan.io/address/0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93#code) runs relayed batches only when ECDSA recovers the account's own address; batchExecute accepts only the account.
- The [account](https://etherscan.io/address/0xba0826d815b3d9f5a28816144ca6b81bec92abff) delegates to this logic, has nonce 13 and holds 0.26 ETH and 283.39 USDC.
- With this logic as real code at another account, [a relayed batch](https://etherscan.io/tx/0x67e3e578e44660f4a715eb59c41b9d7a89966f23cadcc959ca667cad7635cd77) reverts; with the delegation under EIP-8151 it succeeds.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 13) whose code is the EIP-7702 indicator to ExecutorV2 0x6d154b2eccaf6c9d2ae0d07897d4cf522ecb2e93 (verified). batchExecute (line 74) and the fallback (line 270) are onlySelf: the caller must be the account itself (SanityChecks lines 23-27). batchExecuteRelayed (lines 87-107) is onlyRelayer (the RelayerGates contract 0x41f20fea2f11fbb761ee6f6de2c04dd188b6830c decides), recovers an EIP-712 signature with ECDSA.recover (line 138; OpenZeppelin reverts when ecrecover returns zero, lines 190-192 and 202-204) and requires the signer to be address(this) (SanityChecks lines 17-21) before any call runs; only then does it execute the calls and pay the relayer fee. receive only accepts ETH. Neither ERC-1271 selector is in the code. As a delegation all of this keeps working under EIP-8151. As real code, the account could not send (EIP-3607), so onlySelf is unreachable, and its signatures would no longer recover, so the relayed route reverts: the family replay 0x67e3e578e44660f4a715eb59c41b9d7a89966f23cadcc959ca667cad7635cd77 (account 0x544fcb1a14745f60a645359f6ec5802a42ce9760, same logic) reverts with the logic as real code at the account, and succeeds under EIP-8151 with the delegation. The signer check precedes every inner call in batchExecuteRelayed, so the revert is this logic's own check.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,398 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: the code has neither isValidSignature selector, and _requireValidSigner compares the recovered address only with address(this) (SanityChecks lines 17-21).
- Ruled out: a direct path after migrating: batchExecute and the fallback need the account itself as caller, which an account with real code cannot send (EIP-3607).
- Ruled out: breaks-by-itself: ECDSA.recover forwards all gas to the precompile, and the family replay 0x67e3e578e44660f4a715eb59c41b9d7a89966f23cadcc959ca667cad7635cd77 succeeds under EIP-8151 with the delegation.
- Ruled out: unused-implementation: this row is a live account (nonce 13, 0.26 ETH, 283.39 USDC); per the reader's rulings the accounts delegating to this logic share this card. The richest in the study's data, 0xdfbc0bee04dde84567d0a1e6c316bedc422a4c02, also delegates to it and holds 49,854.31 USDC.
- Ruled out: the bulk card executorv2-ba0826d8-7702-own-key-only rated this LOW with impact liveness; the rulings make it a migration notice, funds-locked. Its mechanism (recovered signer compared with the account's own address) agrees with the code.
- Ruled out: the LimitOrderSettler card (limitordersettler-d06dfc33-entry-by-own-signature-only) covers a different contract that recovers the order's user, some of whom delegate to this logic; it is not this check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again, rewritten.
- 2026-12-24: copies 1,399 -> 1,398, all at the block; keyed by the delegate (#3670).
