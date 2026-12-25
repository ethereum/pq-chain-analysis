---
id: contract-175a51bc-7702-own-key-only
format: 2
title: Account's own-key signed calls stop if it takes this logic as real code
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
  address: '0x175a51bcab02b8f6f58e27802a033a6c3f883167'
  code: bytecode
  code_url: https://etherscan.io/address/0x175a51bcab02b8f6f58e27802a033a6c3f883167#code
  copies: 2
  family: '0xe4562775ec429326d96706e082ab1cdafe5962eea0ca6944e2d09d39f3aacf24'
value:
  usd: 13
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x175a51bcab02b8f6f58e27802a033a6c3f883167'
  is: delegation
  target: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  says: the account's code is an EIP-7702 delegation to 0x2852a7cc
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x175a51bcab02b8f6f58e27802a033a6c3f883167'
  is: 7
  says: the account's nonce is 7
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x175a51bcab02b8f6f58e27802a033a6c3f883167'
  is: '7418369231768429'
  says: the account holds 0.0074 ETH
  for:
  - evidence-2
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x175a51bcab02b8f6f58e27802a033a6c3f883167'
  is: '0'
  says: the account holds no USDC
  for:
  - evidence-2
- id: ctr
  call: '0x175a51bcab02b8f6f58e27802a033a6c3f883167'
  fn: nonce()(uint256)
  is: '0'
  says: the delegate's signed-call counter for this account is 0
  for:
  - evidence-2
- id: rec
  bytecode: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  has: 60019060a0016020604051602081039080840390855afa
  says: the delegate calls the ecrecover precompile (0x01) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp1
  bytecode: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  has: 14610ba7576040516282b429
  says: the first signed path reverts with Unauthorized unless the recovered signer equals the account's own address
  for:
  - evidence-1
  - what
- id: cmp2
  bytecode: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  has: 14610d5d576040516282b429
  says: the second signed path reverts with Unauthorized unless the recovered signer equals the account's own address
  for:
  - evidence-1
  - what
- id: sel1
  bytecode: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  has: 63653ce021
  says: the delegate dispatches the signed path 0x653ce021
  for:
  - evidence-1
- id: no1271
  selector: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate has no ERC-1271 function
  for:
  - what
- id: no1271old
  bytecode: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  has: 20c13b0b
  absent: true
  says: the delegate has no legacy ERC-1271 selector
  for:
  - what
- id: self
  bytecode: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  has: 3330146108d657
  says: executeBatch runs only when the caller is the account itself
  for:
  - notes
- id: authz
  call: '0x175a51bcab02b8f6f58e27802a033a6c3f883167'
  fn: AUTHORIZED_CALLER()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the delegate's authorized caller is the zero address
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-175a51bc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EOA delegated by EIP-7702 to unverified code at 0x2852a7cc whose two signed paths run a call
    only when the signature recovers to the account itself; no ERC-1271 path, executeBatch needs a call from the
    account, execute(bytes,bytes) needs the account or a zero AUTHORIZED_CALLER, and sweep always reverts here.
    Re-rated LOW to INFORMATIONAL (PQ-20, funds-locked): EIP-8151 keeps the delegation working, so nothing breaks
    unless the account takes this logic as real code, when it could neither sign nor send and its ETH would be locked.
    Bytecode evidence, so the card stays a candidate. Fix: keep the delegation or move to logic with another key
    first. Author and refuter agree; reader''s correction after the pre-filing check: the Reviewer notes said sweep
    accepts the account itself, but it accepts only AUTHORIZED_CALLER, so it always reverts here (as the refuter
    read it).'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate disassembly: both signed paths (0xa9a, 0xc7e) check the counter, use an EIP-712 domain naming ADDRESS, require recovered == ADDRESS; sweep needs nonzero AUTHORIZED_CALLER."
  claims: "3f5b7ec3eb27ec0d18c734c8e1b8eb11284097624f2ca354b8107a49a3cd73f8"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate is unverified bytecode; its two signed paths revert unless the recovered signer is the account itself. All 15 checks re-ran ok on the node at block 26,438,999."
  claims: "c78455f8a13a91d784e7c242a1d967d8f46a1d3817405fcaa7208e45139489ce"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its signed paths run a call only when the signature recovers to the account itself; no other key or ERC-1271 check exists. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [delegate](https://etherscan.io/address/0x2852a7cc5b6520278104527f495e474ef49e5ebf#code) is unverified bytecode; its two signed paths revert unless the recovered signer is the account itself.
- The [account](https://etherscan.io/address/0x175a51bcab02b8f6f58e27802a033a6c3f883167) delegates to it, has nonce 7, holds 0.0074 ETH and no USDC, and its signed-call counter is 0.

## Reviewer notes

### Mechanism

The address is an EOA whose code is an EIP-7702 delegation to unverified 0x2852a7cc5b6520278104527f495e474ef49e5ebf (USDC, Circle's MessageTransmitter and a treasury are immutables). Read from the disassembly: two signed entry points, 0x653ce021 (value, target, data, nonce, signature) and 0x87b1fb43 (six arguments, ending in nonce and signature), open to any caller. Each checks the nonce against the stored counter, builds an EIP-712 digest whose domain names this address, recovers the signer with OpenZeppelin ECDSA (staticcall to 0x01 with all gas), requires it to equal ADDRESS (else Unauthorized 0x82b42900), increments the counter and makes the call. executeBatch (0x34fcd5be) requires CALLER == ADDRESS, so only the account's own transaction runs it. execute(bytes,bytes) accepts the account itself or AUTHORIZED_CALLER, an immutable that reads zero here; sweep (0x62c06767) accepts only AUTHORIZED_CALLER, so it always reverts here. Under EIP-8151 the delegation keeps recovering; as real code ecrecover returns nothing for the account and EIP-3607 stops its transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct path: executeBatch and execute(bytes,bytes) need a call from the account itself, which EIP-3607 stops once it has real code.
- Ruled out: another key: AUTHORIZED_CALLER reads zero, so sweep and the caller branch of execute are closed here; no stored signer, no isValidSignature selector (new or legacy).
- Ruled out: a fixed gas amount: the call to 0x01 forwards GAS, so nothing breaks at activation; the signed paths were never used (counter 0).
- Ruled out: one other address runs the same delegate code (family of 2); this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies stay 2, every account on the delegate at block 26,438,999 (#3670), and one card's account that joined later.
