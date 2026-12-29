---
id: contract-657772bc-fixed-signer
format: 2
title: Signed quotes stop working if the fixed quote signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the quote signer takes real code, takers lose the quote and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x657772bca06fce84295531a33ed9dc761b2b8f63'
  code: bytecode
  code_url: https://etherscan.io/address/0x657772bca06fce84295531a33ed9dc761b2b8f63#code
  copies: 1
  admin: '0x7f4a8ff98b2b2996dc96d95a358ecf9f7473b397'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the quote signer's account free of real code, or deploy a new contract with a replaceable signer before
  it moves.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x657772bca06fce84295531a33ed9dc761b2b8f63'
  has: 60015afa156105cc575f517f000000000000000000000000d7bb87916b9820430d807585d79514bc37567bff6001600160a01b03908116911614
  says: the result of the ecrecover precompile, called with all gas, is compared with the constant 0xd7bb…7bff
  for:
  - action
  - evidence-1
  - justification
  - what
- id: getter
  call: '0x657772bca06fce84295531a33ed9dc761b2b8f63'
  fn: quoteSigner()(address)
  is: '0xd7bb87916b9820430d807585d79514bc37567bff'
  says: quoteSigner() returns that constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0x657772bca06fce84295531a33ed9dc761b2b8f63'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: signer-eoa
  code: '0xd7bb87916b9820430d807585d79514bc37567bff'
  is: empty
  says: the quote signer has no code at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x657772bca06fce84295531a33ed9dc761b2b8f63'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: "who-sends"
  bytecode: "0x657772bca06fce84295531a33ed9dc761b2b8f63"
  has: "331480159061069b57"
  says: "the quote function compares its sender with the account the quote names"
  for:
  - what
  - justification
  - notes
- id: cancel
  call: "0x657772bca06fce84295531a33ed9dc761b2b8f63"
  data: "0x1b7e747c"
  from: "0x00000000000000000000000000000000000a11ce"
  is: "0x"
  says: "any account can call 0x1b7e747c, with no argument and no signature"
  for: [notes]
- id: not-paused
  call: "0x657772bca06fce84295531a33ed9dc761b2b8f63"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused at the block"
  for: [notes]
- id: signer-nonce
  nonce: "0xd7bb87916b9820430d807585d79514bc37567bff"
  is: 3
  says: "the quote signer has sent 3 transactions"
  for: [notes]
- id: owner-code
  code: "0x7f4a8ff98b2b2996dc96d95a358ecf9f7473b397"
  is: empty
  says: "the owner has no code"
  for: [notes]
- id: owner-nonce
  nonce: "0x7f4a8ff98b2b2996dc96d95a358ecf9f7473b397"
  is: 34
  says: "the owner has sent 34 transactions"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-657772bc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: signed quotes pass only from one signer written into its code (0xd7bb...7bff,
    plain), recovered with all gas, with no setter and no ERC-1271 path. Re-rated from MEDIUM to INFORMATIONAL PQ-17;
    holds 0 ETH, not paused, live owner. Stays a candidate (the signed function is not decoded). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the ecrecover result with constant 0xd7bb\u20267bff, which quoteSigner() returns; there is no isValidSignature, the signer has no code and the contract holds 0 ETH."
  claims: "a943f8ab9019fece6898e81cb77ae07421e658fb7f1144b01e70898cb30a146a"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the full-gas ecrecover result with the PUSH32 constant quoteSigner() returns; no 1271 selector; quote requires the named taker as sender; not paused"
  claims: "fd775bb8d7189c5420bbcd6aac169525f10c32b8f9443399a52291923f9abfd1"
related: []
---

## What happens

It accepts a quote only from the account the quote names, with a signature of one quote signer written into its code. No function replaces that signer. If its account takes real code, signed quotes stop working and takers can't make it vouch; an EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- The [contract's code](https://etherscan.io/address/0x657772bca06fce84295531a33ed9dc761b2b8f63#code) compares the recovered address with a constant, which quoteSigner() returns.

## Reviewer notes

### Mechanism

Unverified code. The signed function calls the ecrecover precompile with all gas (PUSH1 1, GAS, STATICCALL at 0x58a) and compares the result with a PUSH32 constant 0xd7bb87916b9820430d807585d79514bc37567bff (0x595-0x5c3); quoteSigner() (0xf413bdb3) returns the same constant. The selector table has 13 functions: setPaused, weth, paused, acceptOwnership, nonces, owner, distributor, pendingOwner, transferOwnership, quoteSigner and three unnamed; no SSTORE of the signer exists because it is an immutable. The signer is an account with no code and nonce 3; the owner 0x7f4a…b397 is an account with no code and nonce 34; the contract is not paused. The taker sends the quote: the decompiled code refuses any other sender. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so no fixed-gas issue.
- Ruled out: an ERC-1271 path for a signer with code: the recovered address is compared with the constant directly, and no isValidSignature selector (0x1626ba7e) is in the code.
- The two other selectors: 0x1b7e747c raises its caller's own nonce, which cancels that caller's quotes, and uses no signature. 0x33f600a4 is the signed quote itself, settled in its taker's own call. The decompiler and the disassembly show no function that takes a deposit first.
- Never used: no transaction and no internal call to this address up to the block. So nobody has paid in and waits for a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: the open question is answered: both selectors read, and the contract was never called (#6055).
- 2026-12-29: confirmed; the pause flag and the signer's and owner's accounts read at the block (#6335).
