---
id: contract-5f01d8db-rotate-signer-before-migrating
format: 2
title: Swap node refuses quotes if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1'
  code: bytecode
  code_url: https://etherscan.io/address/0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1#code
  copies: 2
  family: 09d7976904a8f783854e4e8fe4a0921d
  upgradeable: 'no'
  admin: '0xf14d9321cbbf8f44949b1bc8cbe6c52dc918291e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before signed quotes are used here, set a signer with setSigner, and replace it before that key's account
  moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1'
  has: 45434453413a20696e76616c6964207369676e6174757265206c656e677468
  says: the code holds the ECDSA library's 'invalid signature length' error, so signatures are recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1'
  has: 696e76616c6964207369676e6572
  says: the code holds an 'invalid signer' revert string
  for:
  - evidence-1
  - justification
  - what
- id: quote
  bytecode: '0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1'
  has: 63726f73736465782071756f7465
  says: 'the code holds a ''crossdex quote'' string: it deals with signed quotes'
  for:
  - what
- id: no1271
  bytecode: '0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not appear in the code
  for:
  - evidence-1
  - what
- id: owner
  call: '0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1'
  fn: owner()(address)
  is: '0xf14d9321cbbf8f44949b1bc8cbe6c52dc918291e'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-live
  nonce: '0xf14d9321cbbf8f44949b1bc8cbe6c52dc918291e'
  min: 23
  says: 'the owner has sent at least 23 transactions: a live key'
  for:
  - action
  - what
- id: set-owner
  call: '0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0xf14d9321cbbf8f44949b1bc8cbe6c52dc918291e'
  is: 0x
  says: setSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSigner reverts for any caller other than the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1'
  is: '0'
  says: this address holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-144, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17 under the lead''s 12-17 ruling on #3217, a candidate: judged at its own address;
    quotes are checked with ECDSA against the key the live owner sets with setSigner; dormant here. Whether a held
    quote is rechecked later and the recovery''s gas stay open questions (unverified code).'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode holds OZ ECDSA and 'invalid signer' strings, no 1271 selector; owner() is a live EOA and setSigner runs only for it; the card's dormant claim holds"
  claims: "775e878081c48e45cb7150f092c4df85e9e075854c1328c16beca966cfca6333"
related: []
---

## What happens

This swap contract checks signed quotes with ECDSA against the signer key its owner sets. It holds no ETH at the block and is dormant here; the live owner can set or replace that key with setSigner. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1#code) holds the ECDSA library's errors and an "invalid signer" error, and no ERC-1271 call.
- [setSigner](https://etherscan.io/address/0x5f01d8dbb00b2ccfcdaf1b98418b373792d7d7c1#code) runs for the owner and reverts for any other caller.

## Reviewer notes

### Mechanism

Unverified code (no decompiled source used). The runtime holds OpenZeppelin ECDSA's revert strings (invalid signature, invalid signature length, invalid s and v values), a 'crossdex quote' string and an 'invalid signer' revert string, plus the selectors signer() and setSigner(address). This is the shape of a quote verifier: the recovered address is compared with the stored signer and the call reverts with 'invalid signer' when they differ. setSigner(address) succeeds in eth_call from the owner 0xf14d9321... and reverts with 'Ownable: caller is not the owner' from another address. The owner is an account without code with 23 transactions sent. Neither the ERC-1271 selector 0x1626ba7e nor the legacy 0x20c13b0b appears in the code, so a signer with real code is not asked another way.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code.
- Ruled out: judging the proxy 0xf26942a1f32efe61aba54dfd0d5e3cff693d72d2 that also runs this code: it has its own settled row; this card is about this address's own state only.
- Ruled out: a gas amount fixed below the new recovery price: not looked for beyond the ECDSA library shape; no replay exists for this address (no transactions in 90 days).

### Questions

- The code is unverified: which external function recovers the quote signature and compares it with signer() is read from the code's strings and selectors only, not traced through the bytecode.
- Whether a quote someone already holds is checked again later on chain (which would make it PQ-15) is not read: the swap and executeMessage bodies are not resolved from the unverified code.
- How much gas the signature recovery gets is not read from the unverified code, so a fixed gas amount (PQ-14) is not ruled out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
