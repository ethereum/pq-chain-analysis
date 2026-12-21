---
id: contract-0f6c4a74-sender-gas-limits
format: 2
title: Relayed executes with tight gas limits on this 7702 account fail under EIP-8151
status: candidate
severity: LOW
justification: 5 of 31 relayed executes had limits 165-198 above the least that passes, below the 200 added; a higher
  limit fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f6c4a746c303a2ad7e008302d61f615d97dfe3e'
  code: verified
  code_url: https://etherscan.io/address/0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5#code
  copies: 161
  family: e10eb84a3844bbe65c1b7ac979772a6c
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 42
impact: liveness
action: Have the relayer that sends this account's executes, which sets their gas limit, estimate it under EIP-8151
  rules.
evidence_level: source
checks:
- id: deleg
  code: '0x0f6c4a746c303a2ad7e008302d61f615d97dfe3e'
  is: delegation
  target: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  says: the account delegates to Safe7702Executor 0x86dd7fdd
  for:
  - what
  - whose
- id: order
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: Safe7702Executor.sol
  lines:
  - 107
  - 110
  has: if (!_rawSignatureValidation(digest, signature)) {
  says: execute validates the signature before the gas check
  for:
  - evidence-3
  - what
- id: mingas
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: Safe7702Executor.sol
  lines:
  - 112
  - 115
  has: revert InsufficientGas(req.minGas, availableGas);
  says: after the recovery, execute reverts unless the gas left is at least the signed minGas
  for:
  - evidence-3
  - justification
  - what
- id: self
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: '@openzeppelin/contracts/utils/cryptography/signers/SignerEIP7702.sol'
  lines:
  - 22
  - 23
  has: return address(this) == recovered && err == ECDSA.RecoverError.NoError;
  says: the recovered address must be the account itself, the transaction's target, so it is warm
  for:
  - justification
  - what
- id: ecr
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity ecrecover, with no fixed gas amount
  for:
  - evidence-3
- id: relayer
  code: '0xe44921d157ad296636c8f07f402f1f1ed122960c'
  is: empty
  says: the relayer that sends the executes is a plain account that sets their gas limit
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0f6c4a746c303a2ad7e008302d61f615d97dfe3e'
  is: '944454201859219'
  says: the account holds about 0.00094 ETH of its own
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'a successful recovery reads the recovered account''s code: 3,100 more gas when that account is cold, 200
    when warm'
  for:
  - justification
  - what
- id: t1
  tx: '0x897c768819771440fa7916bfc1f23043a87e48557c81be1c36ad669831ca6fb6'
  to: '0x0f6c4a746c303a2ad7e008302d61f615d97dfe3e'
  ok: true
  says: execute sent by the relayer, limit 189,224, least that passes 189,035 (eth_call bisect with its authorization
    list at the block before)
  for:
  - action
  - justification
  - what
- id: t2
  tx: '0xb6a2905f2cd9eb7c9b73f5fe9bc6d12e77b63f0c435f8a7fa7198cc6b94b48f3'
  to: '0x0f6c4a746c303a2ad7e008302d61f615d97dfe3e'
  ok: true
  says: execute sent by the relayer, limit 189,260, least that passes 189,062 (eth_call bisect with its authorization
    list at the block before)
  for:
  - action
  - justification
  - what
- id: t3
  tx: '0x37c83ef22d760813ce270d8866b6a66daf9ce62839fbfd68f41d21bfabe9e472'
  to: '0x0f6c4a746c303a2ad7e008302d61f615d97dfe3e'
  ok: true
  says: execute sent by the relayer, limit 189,188, least that passes 189,023 (eth_call bisect with its authorization
    list at the block before)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: t4
  tx: '0xf2cfa95a914c56820a773fe72bd3115e5ee1bf5398a8699837e00bdf4c9025b9'
  to: '0x0f6c4a746c303a2ad7e008302d61f615d97dfe3e'
  ok: true
  says: execute sent by the relayer, limit 189,224, least that passes 189,035 (eth_call bisect with its authorization
    list at the block before)
  for:
  - action
  - justification
  - what
- id: t5
  tx: '0x6eae44325e35e012d9d978fefa9b8a21cacbf88eec86fc4f1d14eb9d81ee3684'
  to: '0x0f6c4a746c303a2ad7e008302d61f615d97dfe3e'
  ok: true
  says: execute sent by the relayer, limit 189,224, least that passes 189,035 (eth_call bisect with its authorization
    list at the block before)
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0f6c4a74, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the gas check runs before the batch, not after (Safe7702Executor.sol lines 112-115 before
    122-132). Write: ''This account delegates to Safe7702Executor, which checks that a batch is signed by the account''s
    own key, requires the signed minimum gas left, then runs the batch.''; title: only 5 of 31 relayed executes
    would fail; 26 have 213 or more to spare. Write: ''Relayed executes sent with tight gas limits on this EIP-7702
    account fail under EIP-8151''.; justification: it does not say why LOW (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: EIP-7702 account on Safe7702Executor (161 addresses): execute recovers the account''s own key (warm,
    +200) then requires the signed minGas left; 5 of 31 relayed executes had limits 165-198 above the least that
    passes (author''s and refuter''s bisects with the authorization list), so they revert under EIP-8151; the relayer
    can raise its limit. LOW PQ-18, liveness, candidate (no replay of this account). Refuter''s wording fixes (order,
    title, justification, evidence-3) applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

It delegates to Safe7702Executor, which checks a batch is signed by its own key, requires the signed minimum gas left, then runs it. 5 of 31 executes found in 90 days, all from one relayer, had limits 165 to 198 above the least that passes; EIP-8151 adds 200 to the warm recovery, so they revert.

## Evidence

- [An execute on 17 Sep 2026](https://etherscan.io/tx/0x37c83ef22d760813ce270d8866b6a66daf9ce62839fbfd68f41d21bfabe9e472) had a limit 165 above the least that passes.
- [The last tight execute found, on 22 Sep 2026](https://etherscan.io/tx/0x6eae44325e35e012d9d978fefa9b8a21cacbf88eec86fc4f1d14eb9d81ee3684), had a limit 189 above the least that passes.
- The [logic](https://etherscan.io/address/0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5#code) checks the signed minGas after a recovery with no fixed gas amount; 200 more spent there makes these tight executes revert.

## Reviewer notes

### Mechanism

The account 0x0f6c4a74 holds an EIP-7702 delegation to Safe7702Executor 0x86dd7fdd. execute(req, signature) (lines 69-133) checks the batch, recovers the EIP-712 digest with OpenZeppelin SignerEIP7702 (tryRecoverCalldata, Solidity ecrecover, no fixed gas) and requires the account itself; then (lines 112-114) reverts InsufficientGas unless gasleft() is at least the signed req.minGas. The recovered address is the transaction's target, so it is warm: EIP-8151 adds 200 gas before that check. I listed the account's Executed logs over blocks 25,790,999-26,438,999 (2,000-block eth_getLogs): 31 transactions, all type-4 (each re-signs the delegation) sent by the relayer 0xe44921d1 to this account with one call each. Each was bisected with eth_call at the block before, from the relayer with the same calldata, value and authorization list: the least that passes reverts with InsufficientGas one below. Margins: 165 (1), 189 (3), 198 (1), 213 (8), 532 (2), 564 to 643 (4), 1,473 to 1,497 (11), 2,984 (1). The 5 below 200 fail under EIP-8151; the 8 at 213 pass with 13 to spare. The relayer's limits track the signed minGas plus about 63,400, so the relayer sets them, and can raise them without a new signature. The last execute found is 0xd4abc847 (15 Nov 2026, margin 643).

### Checks

- Header facts: this address alone, at block 26,438,999; 161 addresses run this code.
- Ruled out: fixed-gas-recovery: the recovery is Solidity ecrecover through OpenZeppelin ECDSA, with no fixed gas amount; the inner calls use the signed per-call gasLimit, which the recovery's price does not change.
- Ruled out: a replay of this account's own executes: none is in the dossier. The dossier's replay 0x569ac93c is the same relayer's execute on another account of this code, 0xfc6ea7e5, with the same limit 189,188 and a bisected margin of 165; it succeeds today and reverts under EIP-8151 (gas used 51,087, the InsufficientGas check). It is not cited for this account.
- Ruled out: the account's own-key notice is the separate card safe7702executor-0f6c4a74-7702-own-key-only, not folded here.
- Ruled out: the other 160 addresses running this logic are EIP-7702 accounts and get no copy rows.

### Questions

- Replay 0x37c83ef22d760813ce270d8866b6a66daf9ce62839fbfd68f41d21bfabe9e472 (this account, limit 189,188) with runs today and eip8151 to confirm on the fork engine; the margins here come from eth_call bisects.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
