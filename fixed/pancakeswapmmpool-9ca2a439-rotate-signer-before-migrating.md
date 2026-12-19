---
id: pancakeswapmmpool-9ca2a439-rotate-signer-before-migrating
format: 2
title: PancakeSwap MM pool quotes stop if a market maker's key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a market maker's key moves to real code; the owner can register a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ca2a439810524250e543ba8fb6e88578af242bc'
  name: PancakeSwapMMPool
  code: verified
  code_url: https://etherscan.io/address/0x9ca2a439810524250e543ba8fb6e88578af242bc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xecc90d54b10add1ab746abe7e83abe178b72aa9e'
value:
  usd: 138
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register a new market maker key with createMMInfo before a signing key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9ca2a439810524250e543ba8fb6e88578af242bc'
  file: contracts/PancakeSwapMMPool.sol
  line: 152
  has: return _account == digest.recover(_signature);
  says: the quote signer is recovered with ECDSA and compared with the named market maker
  for:
  - evidence-1
  - justification
  - what
- id: swap
  source: '0x9ca2a439810524250e543ba8fb6e88578af242bc'
  file: contracts/PancakeSwapMMPool.sol
  lines:
  - 79
  - 84
  has: require(verifyQuoteSignature(_mmSigner, _quote, signature), "wrong signature");
  says: swap requires the market maker's signature on the quote
  for:
  - evidence-1
  - what
- id: create
  source: '0x9ca2a439810524250e543ba8fb6e88578af242bc'
  file: contracts/PancakeSwapMMPool.sol
  lines:
  - 163
  - 172
  has: ) external onlyOwner {
  says: the owner registers a market maker key with createMMInfo
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x9ca2a439810524250e543ba8fb6e88578af242bc'
  fn: owner()(address)
  is: '0xecc90d54b10add1ab746abe7e83abe178b72aa9e'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: threshold
  call: '0xecc90d54b10add1ab746abe7e83abe178b72aa9e'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe with threshold 3
  for:
  - what
- id: active
  call: '0x9ca2a439810524250e543ba8fb6e88578af242bc'
  fn: getMMInfo(address)(string,address,bool)
  args:
  - '0xff8ba4d1fc3762f6154cc942ccf30049a2a0cec6'
  is:
  - Tokka
  - '0xff8ba4d1fc3762f6154cc942ccf30049a2a0cec6'
  - true
  says: market maker Tokka is registered and active
  for:
  - evidence-2
  - what
- id: mmcode
  code: '0xff8ba4d1fc3762f6154cc942ccf30049a2a0cec6'
  is: empty
  says: Tokka's signing key is an account with no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ca2a439-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the card should state that the pool has been dormant since 2024 (last recovery at block
    20,841,844, 0 calls in 90 days) while the owner can restart it'
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PancakeSwap MM pool (verified): a swap needs a quote signed by a registered market maker''s key,
    checked with ECDSA; the only market maker found registered and active, Tokka, has a key account. The owner,
    a Safe needing 3 signatures, registers a new key with createMMInfo. Re-rated from LOW to INFORMATIONAL PQ-17;
    a candidate while other market makers are an open question. The refuter''s only objection (state dormancy since
    2024) is not taken: no check on the card''s block backs it without a wide log read, and the card leaves it as
    a question.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that passed again on the node: plain ECDSA recovery against the market maker's stored address, owner-only createMMInfo, a 3-threshold Safe as owner, and active Tokka whose key has no code. PQ-17, migration-notice, INFORMATIONAL and liveness follow the rules, and the open questions properly keep the card a candidate."
  claims: "1941b2c06e8c02a1bedb66bbaf3c571584ca8a88cffb65749ae33ffa90bb0230"
related: []
---

## What happens

This pool fills a user's swap only with a quote signed by a registered market maker's key, recovered with ECDSA. If that key's account moves to real code, its quotes stop verifying and swaps against it fail; an EIP-7702 delegation keeps working. The owner, a 3-of-n Safe, can register a new key.

## Evidence

- [verifyQuoteSignature](https://etherscan.io/address/0x9ca2a439810524250e543ba8fb6e88578af242bc#code) compares the ECDSA-recovered signer with the market maker named in the swap.
- [getMMInfo](https://etherscan.io/address/0x9ca2a439810524250e543ba8fb6e88578af242bc#readContract) shows market maker Tokka active, its signing key an account with no code.

## Reviewer notes

### Mechanism

swap (lines 74-128) requires verifyQuoteSignature(_mmSigner, quote, signature) and then that mmInfos[_mmSigner].active is true. verifyQuoteSignature (lines 130-153) hashes the quote with EIP-712 and returns _account == digest.recover(_signature), OpenZeppelin ECDSA with no ERC-1271 path. The market maker is keyed by its signing address: the owner registers one with createMMInfo (lines 163-177) and removes it with removeMMInfo; the market maker itself can only change its treasury and active flag. There is no direct path for the market maker to approve a quote, so a key that takes real code stops all its quotes until the owner registers a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: verifyQuoteSignature uses ECDSA.recover only (line 152).
- Ruled out: Fixed gas: the code uses OpenZeppelin ECDSA, which forwards all gas to the recovery.
- Ruled out: Other recovered signers 0x2008b6c3 and 0x945bcf56 are not registered at the block (getMMInfo returns a zero treasury).

### Questions

- Are other market makers registered besides Tokka? Only CreateMMInfo logs show the full list.
- Is the pool still in use? No call in the 90 days before the block; the last recovery known is at block 20,841,844.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
