---
id: erc20impl-b499bd96-signed-shortcut-lost
format: 2
title: R315 holders whose accounts take real code can no longer sign a sweep
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed sweep is lost: holders keep direct transfers, and accounts already swept stay sweepable.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb499bd96f6a4ffad35fda0c22c1c132034b5bc2c'
  name: ERC20Impl
  code: verified
  code_url: https://etherscan.io/address/0xb499bd96f6a4ffad35fda0c22c1c132034b5bc2c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move a holder's balance by sweep or direct transfer before that holder's account moves to real code.
evidence_level: source
checks:
- id: ecr
  source: '0xb499bd96f6a4ffad35fda0c22c1c132034b5bc2c'
  file: ERC20Impl.sol
  line: 1250
  has: address from = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32",sweepMsg)), _vs[i],
    _rs[i], _ss[i]);
  says: enableSweep recovers each signer of the fixed sweep message with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: moves
  source: '0xb499bd96f6a4ffad35fda0c22c1c132034b5bc2c'
  file: ERC20Impl.sol
  lines:
  - 1253
  - 1262
  has: erc20Store.setBalance(from, 0);
  says: for a recovered address, the sweep marks it swept and moves its whole balance
  for:
  - action
  - evidence-1
  - what
- id: onlysweeper
  source: '0xb499bd96f6a4ffad35fda0c22c1c132034b5bc2c'
  file: ERC20Impl.sol
  line: 1241
  has: address _to) public onlySweeper {
  says: only the sweeper may call enableSweep
  for:
  - evidence-1
  - what
- id: replay
  source: '0xb499bd96f6a4ffad35fda0c22c1c132034b5bc2c'
  file: ERC20Impl.sol
  lines:
  - 1287
  - 1296
  has: if (sweptSet[from]) {
  says: replaySweep moves the balance of an already swept address without a new signature
  for:
  - justification
- id: direct
  source: '0xb499bd96f6a4ffad35fda0c22c1c132034b5bc2c'
  file: ERC20Impl.sol
  lines:
  - 705
  - 709
  has: return erc20Impl.transferWithSender(msg.sender, _to, _value);
  says: the proxy's transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: proxyimpl
  call: '0xd81e0d7bb6fa00257b908cb5e53da02fd3a10e29'
  fn: erc20Impl()(address)
  is: '0xb499bd96f6a4ffad35fda0c22c1c132034b5bc2c'
  says: the token proxy uses this address as its logic at the block
  for:
  - evidence-2
  - justification
  - what
- id: storeimpl
  call: '0x797a5629fd2a9a1df1675192840a8b1cbb675eff'
  fn: erc20Impl()(address)
  is: '0xb499bd96f6a4ffad35fda0c22c1c132034b5bc2c'
  says: the token's balance store accepts this address as its logic
  for:
  - evidence-2
- id: symbol
  call: '0xd81e0d7bb6fa00257b908cb5e53da02fd3a10e29'
  fn: symbol()(string)
  is: R315
  says: the token's symbol is R315
  for:
  - what
- id: nounlock
  selector: '0xb499bd96f6a4ffad35fda0c22c1c132034b5bc2c'
  fn: completeUnlock(bytes32,uint8,bytes32,bytes32,uint8,bytes32,bytes32)
  absent: true
  says: this address has no completeUnlock function, the Custodian's signer-set check
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-b499bd96, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The live logic of the R315 token (ERC20Impl). The old fixed-signer reading came from the Custodian''s
    completeUnlock, a separate contract absent from this code, so the earlier removal of the fixed-signer claim
    stands; but enableSweep recovers each holder''s ECDSA signature of a sweep message and moves that holder''s
    balance, with no ERC-1271 path. Moved to signed-shortcut-lost, INFORMATIONAL PQ-19: a holder whose account takes
    real code loses the signed sweep and keeps direct transfers; replaySweep still moves already-swept accounts.
    Refuter agreed.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enableSweep recovers holder sigs via ecrecover (ERC20Impl.sol:1250), onlySweeper; proxy transfer (705-709) moves own tokens unsigned; proxy and store name this impl"
  claims: "6e30f9e7bc6ee7bb63a8779a020e0ec71c3abd965c1e8fdffb7b698ee643ef0d"
related: []
---

## What happens

This is the live logic of the R315 token. Its sweeper moves a holder's whole balance when it relays the holder's ECDSA signature of a sweep message. A holder whose account takes real code can no longer sign a sweep; an EIP-7702 delegation keeps working. A direct transfer still works.

## Evidence

- [enableSweep](https://etherscan.io/address/0xb499bd96f6a4ffad35fda0c22c1c132034b5bc2c#code) recovers each holder's signature of the sweep message and moves that holder's balance; only the sweeper calls it.
- [The R315 token](https://etherscan.io/address/0xd81e0d7bb6fa00257b908cb5e53da02fd3a10e29) uses this contract as its logic, and its transfer moves a holder's tokens without a signature.

## Reviewer notes

### Mechanism

enableSweep (lines 1241-1269), callable only by the sweeper (onlySweeper, lines 980-982; sweeper is an account without code at the block), recovers each signature over the prefixed sweepMsg with ecrecover (line 1250). For a recovered non-zero address it sets sweptSet[from] and moves the whole balance in the store to _to (lines 1253-1262). replaySweep (lines 1287-1310) moves the balance of any address already in sweptSet with no new signature. The token proxy 0xd81e0d7b... names this contract as erc20Impl, and so does the store 0x797a5629...; the proxy's transfer (lines 705-709) calls transferWithSender, which moves msg.sender's own balance with no signature (lines 1362-1381). Under EIP-8151 a holder whose account has real code no longer recovers, so its sweep signature does not count; its direct transfer is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old fixed-signer reading: completeUnlock and its signer set belong to the Custodian contract in the same source file, a separate deployment; the completeUnlock selector 0x3b3d5b88 is absent from this address's code (check nounlock). ERC20Impl compares the recovered address with no stored or fixed key.
- Ruled out: an ERC-1271 path for holders with code: enableSweep has none (lines 1241-1269).
- Ruled out: a gas amount fixed in code: the recovery is Solidity's ecrecover builtin at line 1250, not a call with a set gas amount.
- Ruled out: an unused implementation: the proxy and the store both name this address as their erc20Impl at the block (checks proxyimpl, storeimpl).
- Ruled out: a rated finding for another party: the sweeper holds no signature it has acted on irreversibly; a sweep moves the balance in the same call that checks the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
