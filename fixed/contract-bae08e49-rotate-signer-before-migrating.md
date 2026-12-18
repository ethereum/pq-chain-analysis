---
id: contract-bae08e49-rotate-signer-before-migrating
format: 2
title: Claims and refunds stop if the signer key moves to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the admin can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  code: bytecode
  code_url: https://etherscan.io/address/0xbae08e49ce5ff7264240f5bacfa1782997276f90#code
  copies: 2
  family: 952aa4dcd81ba721a06741c43bded4fc
  admin: '0x075bcd1ef5d4453f7ebc56ce69193584196f3483'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the admin replace the signer key with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: claim-fn
  selector: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  fn: claimTokens(uint256,uint256,bytes)
  says: the code has claimTokens, which takes a signature as bytes
  for:
  - what
- id: refund-fn
  selector: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  fn: refund(uint256,uint256,bytes)
  says: the code has refund, which takes a signature as bytes
  for:
  - what
- id: ecrec
  bytecode: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  has: 019060a0016020604051602081039080840390855afa15
  says: the code calls precompile 0x01 (ecrecover) with all the gas and reverts if the call fails
  for:
  - evidence-1
  - justification
  - what
- id: cmp-claim
  bytecode: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  has: 6001600160a01b03161461075a57
  says: the claim path compares the recovered address with an address and reverts when they differ
  for:
  - evidence-1
  - justification
  - what
- id: cmp-refund
  bytecode: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  has: 6001600160a01b031614610b3e57
  says: the refund path compares the recovered address with an address and reverts when they differ
  for:
  - evidence-1
  - justification
  - what
- id: signer-is
  call: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  fn: signer()(address)
  is: '0xcec6d476fa9bcd2264e763f04ef2abc89f4af94b'
  says: signer() returns this key
  for:
  - what
- id: signer-slot
  storage: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  slot: '0x1'
  is: '0xcec6d476fa9bcd2264e763f04ef2abc89f4af94b'
  says: storage slot 1 holds the same key
  for:
  - what
- id: no-1271
  bytecode: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: signer-eoa
  nonce: '0xcec6d476fa9bcd2264e763f04ef2abc89f4af94b'
  is: 0
  says: the signer address has never sent a transaction
  for:
  - what
- id: set-fn
  selector: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  fn: setSigner(address)
  says: the code has setSigner
  for:
  - evidence-2
- id: set-gate
  bytecode: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  has: 6000546001600160a01b0316331461098c57
  says: setSigner requires the caller to equal the address in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: set-write
  bytecode: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  has: 600180546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner then overwrites slot 1 with the new key
  for:
  - action
- id: admin-is
  call: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  fn: admin()(address)
  is: '0x075bcd1ef5d4453f7ebc56ce69193584196f3483'
  says: the admin is this address
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  code: '0x075bcd1ef5d4453f7ebc56ce69193584196f3483'
  is: empty
  says: the admin account has no code
  for:
  - action
- id: admin-live
  nonce: '0x075bcd1ef5d4453f7ebc56ce69193584196f3483'
  is: 87
  says: the admin account has sent 87 transactions
  for:
  - action
  - justification
- id: tx-admin
  tx: '0x36859e23e4659d48524617bc74f31bef9b133024b1dc56f212579e0635aa0ab9'
  to: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  ok: true
  says: a successful call to this contract from the admin's account
  for:
  - evidence-2
- id: bal-ag
  call: '0xe276bd40f5c3d58371eb78b19fe7a149f1431fb9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  is: 0
  says: it holds none of the AG token, the one idoToken() names
  for:
  - what
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  is: 0
  says: it holds no USDT
  for:
  - what
- id: ido-is
  call: '0xbae08e49ce5ff7264240f5bacfa1782997276f90'
  fn: idoToken()(address)
  is: '0xe276bd40f5c3d58371eb78b19fe7a149f1431fb9'
  says: idoToken() names the AG token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bae08e49, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Claims and refunds stop if the signer key moves to real code unrotated. The claim and refund functions
    recover a signature with ECDSA and require it to come from the one stored signer key. If that signer moves its
    account to real code, its signatures stop counting; an EIP-7702 delegation keeps working. At the block it holds
    no tokens. Have the admin replace the signer key with setSigner before the signer''s account moves to real code.
    INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The claim and refund functions recover a signature with ECDSA and require it to come from the one stored signer key. If that signer moves its account to real code, its signatures stop counting; an EIP-7702 delegation keeps working. At the block it holds no tokens.

## Evidence

- [The claim and refund code](https://etherscan.io/address/0xbae08e49ce5ff7264240f5bacfa1782997276f90#code) calls ecrecover with all the gas and compares the result with the stored signer; it is not verified.
- [A call to emergencyWithdraw](https://etherscan.io/tx/0x36859e23e4659d48524617bc74f31bef9b133024b1dc56f212579e0635aa0ab9) came from the admin's account, which can call setSigner.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. Both claimTokens(uint256,uint256,bytes) and refund(uint256,uint256,bytes) end in a helper that splits the 65-byte signature and calls the ecrecover precompile with all the gas (GAS before STATICCALL), then compare the result with storage slot 1 (EQ, revert otherwise). Slot 1 is the signer; signer() and getSigner() read it. setSigner(address) requires CALLER == slot 0 (the admin), rejects the zero address and overwrites slot 1. No path asks the signer's account (no staticcall to it, no ERC-1271 selector).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the code has neither selector 0x1626ba7e nor 0x20c13b0b, so a signer with real code is never asked.
- Ruled out: Gas: the recovery gets all the gas, not a fixed amount, so there is no fixed-gas fault.
- Ruled out: Rechecked later: the signature is checked in the call that uses it, so it is not a signature other parties relied on earlier.
- Ruled out: Another copy runs this code (family of 2); it is its own row. emergencyWithdraw and eWA exist and were not read; no claim is made about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
