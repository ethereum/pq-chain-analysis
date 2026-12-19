---
id: teikhosbounty-aec7e8c2-sender-gas-limits
format: 2
title: TeikhosBounty authenticate calls sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Real calls had limits 353 above the least that passes, below the 3,100 EIP-8151 adds; a re-estimated
  limit fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaec7e8c221c3fd24e75c996e32289235fd899ebf'
  name: TeikhosBounty
  code: verified
  code_url: https://etherscan.io/address/0xaec7e8c221c3fd24e75c996e32289235fd899ebf#code
  copies: 2
  family: 8186a92db979ed98715be8a2f96b119c
  upgradeable: 'no'
value:
  usd: 1805
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Re-estimate authenticate gas limits under EIP-8151 (not by adding a margin) in the senders' wallets or scripts.
evidence_level: source
checks:
- id: tx1
  tx: '0xc309bf2c9ae6fe0ad4d494b5668b444d4f477ecb3bd33727b6d670643ec33260'
  to: '0xaec7e8c221c3fd24e75c996e32289235fd899ebf'
  ok: true
  says: a direct authenticate call with gas limit 31,815 (gasUsed 31,462) on 2026-11-11; it succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0xf668466268ee61bfdb21ab93b8630dcdd931daf8ddce6e837005c3b0d7fd424e'
  to: '0xaec7e8c221c3fd24e75c996e32289235fd899ebf'
  ok: true
  says: a second sender's authenticate call with the same input and gas limit 31,815 on 2026-11-04; it succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: send1-code
  code: '0xf6f43c5c1e4307b1ce878a0aef2f660f0522676d'
  is: empty
  says: the first sender is a plain account that sets its own gas limit
  for:
  - action
  - evidence-1
- id: send2-code
  code: '0x0d68452168721e8fdd8ce2c519b92311a8fccad0'
  is: empty
  says: the second sender is a plain account that sets its own gas limit
  for:
  - action
  - evidence-2
- id: auth-fn
  source: '0xaec7e8c221c3fd24e75c996e32289235fd899ebf'
  file: TeikhosBounty.sol
  lines:
  - 7
  - 31
  has: function authenticate(bytes _publicKey) returns (bool)
  says: 'authenticate, the whole function: it computes, compares and returns a bool; it writes no storage, sends
    no ETH and emits no event'
  for:
  - what
- id: recover
  source: '0xaec7e8c221c3fd24e75c996e32289235fd899ebf'
  file: TeikhosBounty.sol
  lines:
  - 29
  - 30
  has: if(ecrecover(msgHash, 27, r, s) == signer) return true;
  says: the key is checked by ecrecover against the address of the submitted key
  for:
  - evidence-3
  - justification
  - what
- id: fallback
  source: '0xaec7e8c221c3fd24e75c996e32289235fd899ebf'
  file: TeikhosBounty.sol
  lines:
  - 33
  - 35
  has: function() payable {}
  says: the only other code is an empty payable fallback
  for:
  - what
- id: auth-true
  call: '0xaec7e8c221c3fd24e75c996e32289235fd899ebf'
  data: '0xee0d605c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000040ec4eaed5f472a0d180a3845e57aa67cf59b66e104a1c129557cd185c8c2900e59d2b411ad100c9aa65332a771765b6b6a803dbe5f7794427e62b0091d76c89f1'
  from: '0xf6f43c5c1e4307b1ce878a0aef2f660f0522676d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the senders'' input authenticates: the call returns true'
  for:
  - evidence-1
  - what
- id: v27-recovers
  call: '0x0000000000000000000000000000000000000001'
  data: '0xfef00ba038a9bdc1982c3895818f0b098f8908541117f2f3ed2b4afd3f23f873000000000000000000000000000000000000000000000000000000000000001b7883ffe2324e58dd5db4ee74352f30e399c09ceba07bda2639a81e076b953409024f22b00e1a43470d8ab0d6525d47dbcfbc838fbca78fb7ab7dd57c65a338cb'
  is: '0x000000000000000000000000666732a370d7411b77bb4e304dadc68bd04d44d3'
  says: 'with the real input''s hash, r and s, v 27 already recovers the key''s address: the call makes one recovery'
  for:
  - justification
  - what
- id: signer-code
  code: '0x666732a370d7411b77bb4e304dadc68bd04d44d3'
  is: empty
  says: the recovered address has no code, so its recovery succeeds
  for:
  - what
- id: signer-nonce
  nonce: '0x666732a370d7411b77bb4e304dadc68bd04d44d3'
  is: 0
  says: the recovered address never sent a transaction; nothing else in the call touches it, so its recovery is
    cold
  for:
  - what
- id: gas-sub
  bytecode: '0xaec7e8c221c3fd24e75c996e32289235fd899ebf'
  has: 61646e5a03f1
  says: the precompile call passes GAS minus 25,710, not a fixed amount
  for:
  - action
  - evidence-3
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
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
- who: r-aec7e8c2-4, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: replace with ''authenticate passes the precompile GAS − 25,710. At the senders''
    limits that subtraction wraps and the precompile gets all but 1/64 of the remaining gas; at limits that leave
    25,710 to about 31,810 gas at the call under EIP-8151 (25,710 to 28,710 today) it gets too little and the call
    reverts.'' (bytecode 61646e5a03f1 then f1151561026857600080fd; read at the pinned block from 0xf6f4…676d: gas
    55,400 reverts, 45,000 and 100,000 pass); justification and action: ''senders ca (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: TeikhosBounty (2 addresses): authenticate changes no state; two plain senders sent it with limits
    353 above the least that passes (author''s and refuter''s bisects); the cold recovery adds 3,100, so their calls
    fail (status 0, fee paid). Under the new ruling a no-state call real senders rely on keeps a gas row. LOW PQ-18,
    liveness, candidate (no replay); the locked 1 ETH is not part of impact. Two refuters split on removal; the
    reader ruled to keep it; the refuter''s last objections (evidence-3 gas wrap, ''raise them'' wording) were applied
    by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

authenticate checks a submitted public key by recovering a signature with ecrecover and returns true on a match; it changes no state. Real calls set limits 353 above the least that passes; EIP-8151 adds up to 3,100 to the recovery, so they fail, costing the sender only the result and the fee.

## Evidence

- [A real call on 2026-11-11](https://etherscan.io/tx/0xc309bf2c9ae6fe0ad4d494b5668b444d4f477ecb3bd33727b6d670643ec33260) had gas limit 31,815 and returned true; the least that passes at the block before is 31,462.
- [Another call on 2026-11-04](https://etherscan.io/tx/0xf668466268ee61bfdb21ab93b8630dcdd931daf8ddce6e837005c3b0d7fd424e), from another sender, had the same input, limit and margin.
- [authenticate](https://etherscan.io/address/0xaec7e8c221c3fd24e75c996e32289235fd899ebf#code) gives ecrecover the remaining gas less 25,710; at the senders' limits that wraps and it gets all but 1/64.

## Reviewer notes

### Mechanism

authenticate (TeikhosBounty.sol lines 7-31) hashes the submitted 64-byte public key to an address, XORs it with two stored words to get r and s, and calls ecrecover with v 27 then 28 (lines 29-30), returning true on a match. It writes no storage, sends no ETH and emits no event; the only other code is an empty payable fallback (lines 33-35). Its only output is the return value, so a failed call costs the sender the true result and the fee, nothing else. The compiler's call to the precompile passes GAS minus 25,710 (bytes 61646e5a03f1), wrapping to all but 1/64 when less remains: no fixed gas amount. Calls 0xc309bf2c9ae6fe0ad4d494b5668b444d4f477ecb3bd33727b6d670643ec33260 (block 26,394,697, from 0xf6f43c5c1e4307b1ce878a0aef2f660f0522676d, no code) and 0xf668466268ee61bfdb21ab93b8630dcdd931daf8ddce6e837005c3b0d7fd424e (block 26,342,630, from 0x0d68452168721e8fdd8ce2c519b92311a8fccad0, no code) send the same input with limit 31,815; both succeeded using 31,462 and return true. Bisecting eth_call at the block before each, from the same sender with the same calldata and value 0, the least limit that passes is 31,462 for both: 353 below the limit. v 27 already recovers 0x666732a370d7411b77bb4e304dadc68bd04d44d3 (no code, nonce 0, touched nowhere else in the transaction), so the one recovery is cold: up to 3,100 more under EIP-8151, above the margin.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in code: the precompile call passes GAS minus 25,710, so more gas reaches it; not a fixed-gas card.
- Ruled out: a relayer or another contract in between: both calls are sent straight to this address by plain accounts, and the dossier lists no dependents.
- Ruled out: a key notice: the recovered address is compared with the hash of the caller's own argument, not with a stored key.
- Ruled out: the contract's ETH: it has no exit in the code (only the empty payable fallback), today and under EIP-8151 alike; it is not part of this card's impact or whose.
- Ruled out: copies: the row's family has a second address; the dossier names none and the family's value is all at this address.

### Questions

- No replay of 0xc309bf2c9ae6fe0ad4d494b5668b444d4f477ecb3bd33727b6d670643ec33260 is in the dossier; if the study has eip8151 and eip8151_more_gas runs of it, please add them so that the failure and the fix rest on runs, not on the code fixing no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
