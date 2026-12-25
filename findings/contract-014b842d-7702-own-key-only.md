---
id: contract-014b842d-7702-own-key-only
format: 2
title: Account's batch calls stop if it takes its batch logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x014b842d5913497c9a7a4f6c04bfabd5334efdc6'
  code: bytecode
  code_url: https://etherscan.io/address/0x014b842d5913497c9a7a4f6c04bfabd5334efdc6#code
  copies: 72
  family: '0x8999a14029c737e684c8ce76a9e573842ad8c85b8e6dd99cfe027183b82c68fa'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x014b842d5913497c9a7a4f6c04bfabd5334efdc6'
  is: delegation
  target: '0xf5f53fd1f149e5546a468315ba20d80823869144'
  says: the account's code is an EIP-7702 delegation to the batch logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x014b842d5913497c9a7a4f6c04bfabd5334efdc6'
  is: 1
  says: 'the account has nonce 1: an EOA'
  for:
  - evidence-3
  - whose
- id: own
  bytecode: '0xf5f53fd1f149e5546a468315ba20d80823869144'
  has: 5b6001600160a01b033091160361018b57
  says: the signed batch continues only when the recovered address equals the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xf5f53fd1f149e5546a468315ba20d80823869144'
  has: 60015afa156107c757
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - notes
- id: self
  bytecode: '0xf5f53fd1f149e5546a468315ba20d80823869144'
  has: 3033036102a857
  says: the unsigned batch continues only when the caller is the account itself
  for:
  - action
  - evidence-2
  - what
- id: no1271
  selector: '0xf5f53fd1f149e5546a468315ba20d80823869144'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - notes
- id: badsig
  call: '0x014b842d5913497c9a7a4f6c04bfabd5334efdc6'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Invalid signature
  says: a signed batch whose signature recovers to another address reverts
  for:
  - evidence-1
  - what
- id: selfno
  call: '0x014b842d5913497c9a7a4f6c04bfabd5334efdc6'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Invalid authority
  says: the unsigned batch reverts for a caller other than the account
  for:
  - evidence-2
  - what
- id: selfok
  call: '0x014b842d5913497c9a7a4f6c04bfabd5334efdc6'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x014b842d5913497c9a7a4f6c04bfabd5334efdc6'
  is: 0x
  says: the unsigned batch succeeds when the account calls itself
  for:
  - evidence-2
- id: ctr
  storage: '0x014b842d5913497c9a7a4f6c04bfabd5334efdc6'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the batch nonce is 1: one batch has run on this account'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x014b842d5913497c9a7a4f6c04bfabd5334efdc6'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x014b842d5913497c9a7a4f6c04bfabd5334efdc6'
  is: '0'
  says: the account holds no USDT
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x014b842d5913497c9a7a4f6c04bfabd5334efdc6'
  is: '0'
  says: the account holds no USDC
  for:
  - evidence-3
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-014b842d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x014b842d is an EOA (nonce 1) delegated by EIP-7702 to unverified batch
    logic 0xf5f5..9144 (matching the BatchCallAndSponsor tutorial) that runs a batch only when the signature recovers
    to the account itself or the account calls itself; no ERC-1271, no stored key, recovery forwards all gas. A
    migration notice (PQ-20, INFORMATIONAL); impact liveness because the account holds no ETH, USDT or USDC. One
    batch has run (slot 0 is 1). Bytecode evidence only, so it stays a candidate. The refuter agreed with no objections.
    No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg, own, self, badsig, selfno, selfok, bal and no1271 pass at the block: the 7702 logic accepts only the account's own signature or self-call, as PQ-20 describes"
  claims: "4f480c3381e20603c3d203f55c085f262d99aee9a70e5955759d086968555178"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed: a foreign-key signed batch reverts, the unsigned batch reverts for strangers and passes for the account itself; no ERC-1271; nonce, ETH, USDT and USDC are read."
  claims: "d1fd85e8fb7f392ce0f82037d22c997242a026bf81fe804fb81e674901424744"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 72, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "8f7d510b0e21794c804a8ec9ce5f47deb73f39764894d24c9884002aa74db4bc"
related: []
---

## What happens

This account runs batch-call logic through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when the account calls itself. As real code its own key would recover nothing and it could not send transactions. It holds no ETH today.

## Evidence

- The [delegated logic](https://etherscan.io/address/0xf5f53fd1f149e5546a468315ba20d80823869144#code) runs a signed batch only when the recovered signer equals the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0xf5f53fd1f149e5546a468315ba20d80823869144#code) runs only when the caller is the account itself.
- The [account](https://etherscan.io/address/0x014b842d5913497c9a7a4f6c04bfabd5334efdc6) delegates to this logic, has nonce 1, has run one batch and holds no ETH, USDT or USDC.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to unverified logic 0xf5f53fd1f149e5546a468315ba20d80823869144 (2,067 bytes, three selectors: execute((address,uint256,bytes)[]) 0x3f707e6b, execute((address,uint256,bytes)[],bytes) 0x6171d1c9, nonce() 0xaffed0e0; strings 'Invalid signature', 'Invalid authority', 'Call reverted'). The signed execute hashes the batch with an Ethereum signed message prefix, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x79f), and at 0x172-0x182 requires the recovered address to equal ADDRESS, else reverts 'Invalid signature'. Any caller may submit it. The unsigned execute (0x298-0x29e) requires CALLER == ADDRESS, else 'Invalid authority'. Both paths increment the nonce in slot 0 (0x40a-0x41e) and run the calls with all gas. No other selector exists: no isValidSignature, no owner or stored key; the fallback only stops. As a delegation the account keeps recovering under EIP-8151. As real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending, so neither path could run.

### Checks

- Header facts: this address alone, at block 26,438,999; 72 accounts delegate to this code.
- Ruled out: erc1271 or a stored key: the code has only the three selectors above, isValidSignature 0x1626ba7e is absent, and storage holds only the nonce in slot 0.
- Ruled out: direct-path for another party: the unsigned batch reverts 'Invalid authority' for a caller other than the account; a signed batch whose signature recovers to another address reverts 'Invalid signature'.
- Ruled out: breaks-by-itself: the recovery forwards all gas (PUSH1 0x01 GAS STATICCALL), so no fixed gas amount fails under EIP-8151; the dossier lists no replay.
- Ruled out: unused-implementation: this is a live EOA holding a delegation, not the logic; slot 0 shows one batch has run. The row counts 73 addresses with this code; the dossier names none, so no copy is checked here.
- Ruled out: old card: filed LOW; an own-key notice is INFORMATIONAL, and with nothing priced held the loss is its signatures (liveness).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 73 -> 72, every account on the delegate at block 26,438,999 (#3670).
