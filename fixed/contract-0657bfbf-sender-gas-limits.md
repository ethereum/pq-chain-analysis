---
id: contract-0657bfbf-sender-gas-limits
format: 2
title: Multisig payouts sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: The sender of execute sets its gas limit; a real payout with 316 gas to spare runs out of gas under
  EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  code: decompiled
  code_url: code/0x0fc51758d4e5290b69e0a1a322bea1d1fe3396f6fe4c382fab3aefd9e47c4f4d.sol
  copies: 11
  family: 57cab33ff3ab173b982556f15eae59f1
  upgradeable: 'no'
value:
  usd: 11035
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Have the account that sends execute re-estimate its gas limits after EIP-8151 activates, or pad them; the
  limit is not in what owners sign.
evidence_level: bytecode
checks:
- id: exec-sel
  selector: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
  says: the wallet has the multisig execute function
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  has: 3ee892349ae4bbe61dce18f95115b5dc02daf49204cc602458cd4c1f540d56d7
  says: owners sign destination, value, data, nonce, executor and gasLimit, not the transaction's gas
  for:
  - action
- id: executor
  bytecode: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168873ffffffffffffffffffffffffffffffffffffffff16148061038c5750600073ffffffffffffffffffffffffffffffffffffffff168873ffffffffffffffffffffffffffffffffffffffff16145b151561039757600080fd5b
  says: execute requires msg.sender to be the signed executor, or a zero executor
  for:
  - action
- id: rec-gas
  bytecode: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  has: 206040516020810390808403906000865af1
  says: 'each recovery is a CALL to address 1 given GAS: no fixed gas amount'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  bytecode: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  has: 73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1611801561075f5750600260008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff165b15
  says: each recovered address must exceed the previous one and be an owner
  for:
  - evidence-1
  - what
- id: thr
  call: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - what
- id: o1-code
  code: '0x543b7f10784203ffea4e706447bb8d9f5e0e2652'
  is: empty
  says: an owner recovered in the payout has no code
  for:
  - what
- id: o3-code
  code: '0xcd6ef883b613055edc4667f2e36a7dcce2289f5e'
  is: empty
  says: a second owner recovered in the payout has no code
  for:
  - what
- id: o4-code
  code: '0xe86c336dfe5c511911f4215cdbfcb7abe2810331'
  is: empty
  says: a third owner recovered in the payout has no code
  for:
  - what
- id: tx
  tx: '0xdd7eba5528438c7d6cf2ef3b68a5f320a66b8b1d1fc937ef97a7f09ada6d014e'
  to: '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  ok: true
  says: a real execute to this wallet, limit 69,695, gasUsed 67,144, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0x2d0d0f225dff4737913788802237c23b7f9a95a7'
  is: empty
  says: 'the sender has no code: it sets its own gas limit'
  for:
  - action
  - evidence-2
  - justification
- id: r-today
  replay: '0xdd7eba5528438c7d6cf2ef3b68a5f320a66b8b1d1fc937ef97a7f09ada6d014e'
  run: today
  ok: true
  says: the payout succeeds replayed as sent, 67,144 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xdd7eba5528438c7d6cf2ef3b68a5f320a66b8b1d1fc937ef97a7f09ada6d014e'
  run: eip8151
  ok: false
  says: under EIP-8151 the same payout runs out of gas at its limit of 69,695
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e'
  is: '1815014546624795094'
  says: the wallet holds about 1.82 ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0657bfbf, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified SimpleMultiSig-style wallet (11 addresses): execute recovers each owner signature through
    the precompile with no fixed gas. Payout 0xdd7eba55 (3 cold owners, +9,300; limit 69,695; smallest passing 69,379
    by author''s and refuter''s eth_call; 316 spare) fails under EIP-8151 alone. The transaction gas limit is not
    signed, and the named executor (the sender) can resend the same signatures with more gas. Still open (threshold
    3). LOW PQ-18, liveness, whose not established, candidate (no more-gas run). Refuter agreed with no objection.'
related: []
---

## What happens

This wallet pays out through execute when three owners sign; each signature is recovered with ecrecover, and the code fixes no gas amount for the recovery. Under EIP-8151 a real payout sent with 316 gas to spare runs out of gas; it succeeds today.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x0657bfbf55a72c3ec8f677ef83de443ac9eb097e#code) recovers each owner signature by a call to the ecrecover precompile given all remaining gas less 1/64.
- [A real payout](https://etherscan.io/tx/0xdd7eba5528438c7d6cf2ef3b68a5f320a66b8b1d1fc937ef97a7f09ada6d014e) succeeds replayed today and runs out of gas replayed under EIP-8151 at its sender's limit of 69,695.

## Reviewer notes

### Mechanism

Unverified code with the SimpleMultiSig layout. execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256) requires the executor argument to be msg.sender or zero, hashes an EIP-712 MultiSigTransaction (destination, value, data, nonce, executor, gasLimit; the typehash is in the code), recovers threshold signatures (3 at the block) by a CALL to address 1 given GAS, so the code fixes no gas amount, requires each recovered address to exceed the previous one and be an owner, increments the nonce and calls the destination with the signed gasLimit. Owners are only read from storage, so each recovered address is cold: EIP-8151 adds 3,100 gas to each, 9,300 for three. Transaction 0xdd7eba55 (block 26,433,005) is the named executor 0x2d0d0f225dff4737913788802237c23b7f9a95a7 calling execute directly to pay 0.24 ETH with signed gasLimit 21,000; its own gas limit is 69,695, gasUsed 67,144. Reader's bisect with eth_call at block 26,433,004: 69,379 is the smallest passing limit (316 spare); the eip8151 replay runs out of gas. Not re-runnable. The transaction's own gas limit is not part of the signed message, so the executor can resend the same signed payout with a higher limit.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: a gas amount fixed in the code: the only GAS-before-CALL in the code is the recovery to address 1 (bytes 6000865af1); the payout's inner call uses the signed gasLimit, 21,000 here, which does not depend on the recovery's price.
- Ruled out: a bundled signature from another contract: 0xdd7eba55 is the executor's direct call of execute; the three recoveries are this wallet's own check, and the payout is a call with no data.
- Ruled out: the owners' migration notice is the separate filed card contract-0657bfbf-wallets-fixed-signers, not folded here.
- Ruled out: the family's other replay, 0xa8c6ce68c7e57a1061decdd21431ffd69c3b834100f16d00360bce8f23a2ebea, is on another address running this code, 0x9883fb926fb8122f1438eda03d86b95f4f679f35; it also fails under EIP-8151 alone and is not cited here.
- Ruled out: a claim about every payout: only the replayed payout's margin is measured; limits padded by more than 3,100 per signature, and estimates made after activation, pass.
- Ruled out: the filed format-1 card says the transaction passes with more gas: no more-gas run is in this dossier, so this card stays a candidate.

### Questions

- Replay 0xdd7eba5528438c7d6cf2ef3b68a5f320a66b8b1d1fc937ef97a7f09ada6d014e with run eip8151_more_gas: the dossier has only today, eip8151, eip8151_signer_code and eip8151_signer_delegated, so the gas this payout needs under EIP-8151 is not measured.
- Whose money the wallet holds (the 1.82 ETH and its tokens) is not established from the chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
