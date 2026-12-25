---
id: contract-7f12e254-7702-own-key-only
format: 2
title: Trading account's signatures and funds lock if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation its signatures
  still count.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f12e25494276311977bf663d47b6ea8c7fc4ccb'
  code: bytecode
  code_url: https://etherscan.io/address/0x7f12e25494276311977bf663d47b6ea8c7fc4ccb#code
  copies: 1
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the account's funds out, before giving this account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x7f12e25494276311977bf663d47b6ea8c7fc4ccb'
  is: delegation
  target: '0x5aa9de04dfbf9d23d166a1d58466047341b939a2'
  says: the account's code is an EIP-7702 delegation to 0x5aa9de04, which EIP-8151 still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x7f12e25494276311977bf663d47b6ea8c7fc4ccb'
  is: 3
  says: 'the account has sent 3 transactions: an EOA in use'
  for:
  - evidence-3
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7f12e25494276311977bf663d47b6ea8c7fc4ccb'
  is: '2502159851151984'
  says: the account holds 0.0025 ETH
  for:
  - evidence-3
  - what
- id: recover
  bytecode: '0x5aa9de04dfbf9d23d166a1d58466047341b939a2'
  has: 60015afa1561177057
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x5aa9de04dfbf9d23d166a1d58466047341b939a2'
  has: 5015611cc5576020630b135d3f60e11b5b6040516001600160e01b03199091168152f35b60206001600160e01b0319611cb2565b6001600160a01b03163014
  says: isValidSignature returns the magic value 0x1626ba7e only when the recovered address equals the account's
    own address, else 0xffffffff
  for:
  - evidence-1
  - what
- id: refused
  call: '0x7f12e25494276311977bf663d47b6ea8c7fc4ccb'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a signature not from the account's key gets the failure value 0xffffffff
  for:
  - evidence-1
  - what
- id: selfonly
  bytecode: '0x5aa9de04dfbf9d23d166a1d58466047341b939a2'
  has: 3033146120d3
  says: the trading functions compare the caller with the account's own address before running
  for:
  - action
  - evidence-2
  - what
  - whose
- id: selfcall
  call: '0x7f12e25494276311977bf663d47b6ea8c7fc4ccb'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xd2fc44bf0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: self only
  says: a trading function called by another address reverts with 'self only'
  for:
  - evidence-2
  - what
- id: bribe
  bytecode: '0x5aa9de04dfbf9d23d166a1d58466047341b939a2'
  has: 4d696e6572206272696265207472616e73666572206661696c6564
  says: 'the logic carries the revert text ''Miner bribe transfer failed'': it pays block builders, as a trading
    bot does'
  for:
  - what
  - whose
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
reviews:
- who: r-7f12e254, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to unverified trading-bot logic: its ERC-1271 reply accepts only its
    own recovery and trading is self-only, so its 0.0025 ETH would lock if it took the logic as real code. PQ-20
    INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and calls show the delegate logic recovers only to the account itself, trading functions are self-only, callbacks check their caller; EIP-3607 blocks sending from code. Candidate on bytecode; PQ-20 INFORMATIONAL, funds-locked fits."
  claims: "a9dd684f436be7ccc55ead778c65a6c3c0109ad4d8293ccb5c9d7d89827bd0ee"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegated logic recovers an ERC-1271 signature and accepts it only when it matches the account's own address. All 11 checks re-ran ok on the node at block 26,438,999."
  claims: "2fa70feb62380f2a6c02db12767baf182700aed2d50554818fd7362db744df93"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "91017821819bb1bd39d5758113e2fd953dd26c724dc59f471db434a52345d7ae"
related: []
---

## What happens

This account runs unverified trading logic through an EIP-7702 delegation, which still works. Its ERC-1271 reply accepts only signatures that recover to the account, and its trading functions run only when it calls itself. As real code it could not sign, and EIP-3607 stops it sending: funds lock.

## Evidence

- The [delegated logic](https://etherscan.io/address/0x5aa9de04dfbf9d23d166a1d58466047341b939a2#code) recovers an ERC-1271 signature and accepts it only when it matches the account's own address.
- Its four trading functions revert with "self only" unless the [account](https://etherscan.io/address/0x7f12e25494276311977bf663d47b6ea8c7fc4ccb) calls itself.
- The [account](https://etherscan.io/address/0x7f12e25494276311977bf663d47b6ea8c7fc4ccb) is an EOA delegated to this logic and holds 0.0025 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 3) whose code is the EIP-7702 indicator to 0x5aa9...39a2 (12,829 bytes, unverified, no storage reads or writes). isValidSignature (0x1626ba7e, entry 0x1c53) takes a 65-byte signature, recovers it with the ecrecover precompile forwarding all gas (0x3017) and returns 0x1626ba7e only when the result equals ADDRESS (0x1cd5-0x1ce0), else 0xffffffff. The four trading entry points (0x3e861cc8, 0x805ea390, 0xd2fc44bf, 0xd3e8d9cc) require CALLER == ADDRESS ('self only') and a transient reentrancy flag. The other entry points are flash-loan and swap callbacks gated by their caller (Spark pool with initiator == this, Morpho, Balancer V3 vault, Uniswap V4 pool manager) or by a transient expected-callback slot (Uniswap V3). The code also pays a 'miner bribe', which marks it as an operator's trading bot. Under EIP-8151 the delegated account still recovers. With this logic as real code, the ERC-1271 reply would refuse every signature, and EIP-3607 stops the account sending, so the self-only functions could not run and no other function moves its ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: fixed gas (breaks-by-itself): the ecrecover call forwards GAS (bytes 60015afa at 0x3017), not a constant; the code calls the precompile once.
- Ruled out: a stored key or second signer: the runtime has no SLOAD or SSTORE in its disassembly; the ERC-1271 path compares only with ADDRESS.
- Ruled out: direct path for others: a call to d2fc44bf from 0x2222...2222 reverts 'self only'; the callbacks check their caller or a transient slot set in the account's own call.
- Ruled out: unused-implementation: the address is a live EOA (nonce 3) with its own balance, not the logic; the 885 other accounts on this code are their own rows.
- Ruled out: replays: the dossier lists no replay and no recovery for this family, so none is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 886 -> 1, every account on the delegate at block 26,438,999 (#3670).
