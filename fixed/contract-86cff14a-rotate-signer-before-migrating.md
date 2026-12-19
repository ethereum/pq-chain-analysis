---
id: contract-86cff14a-rotate-signer-before-migrating
format: 2
title: Recipient claims stop if the attestor's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the attestor's account takes real code; governance can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe'
  code: bytecode
  code_url: https://etherscan.io/address/0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the attestor key with setAttestor before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: domain
  bytecode: '0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe'
  has: 464c4f4f5220526563697069656e7420436c61696d73
  says: the code holds the EIP-712 domain name 'FLOOR Recipient Claims'
  for:
  - what
- id: ecrecover
  bytecode: '0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe'
  has: 604080515f808252602082018084528a905260ff891692820192909252606081018790526080810186905260019060a0016020604051602081039080840390855afa158015610efd573d5f80
  says: a signature is recovered by a staticcall to precompile 1 that forwards all remaining gas
  for:
  - justification
  - what
- id: cmp1
  bytecode: '0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe'
  has: 5b600454604080516020601f8a018190048102820181019092528881529293506001600160a01b03909116916104d4918491908a908a90819084018382808284375f92019190915250610b1192505050565b6001600160a01b0316146104fb576040516361330e9360e01b815260040160405180910390fd
  says: the first signed function reads storage slot 4 and reverts with BadSigner unless the recovered address equals
    it
  for:
  - evidence-1
  - justification
  - what
- id: cmp2
  bytecode: '0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe'
  has: 6001600160a01b0316146108e9576040516361330e9360e01b815260040160405180910390fd
  says: the second signed function reverts with BadSigner unless the recovered address equals the slot read before
    it
  for:
  - evidence-1
  - what
- id: noerc
  bytecode: '0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: noerc2
  bytecode: '0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: setatt
  bytecode: '0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe'
  has: 5b6002546001600160a01b03163314610a0657604051632d5be4cb60e21b815260040160405180910390fd5b6001600160a01b038116610a2d57604051633f32aabd60e21b815260040160405180910390fd5b6002546001600160a01b0390811690821603610a5c5760405163493eac5d60e01b815260040160405180910390fd5b600480546001600160a01b038381166001600160a01b03198316811790
  says: 'setAttestor body: caller must be governance (slot 2), new key non-zero and not governance, then it is written
    to slot 4'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: att
  call: '0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe'
  fn: attestor()(address)
  is: '0x692f40b3ee04e0f4030a52e6ca6d75b448357c34'
  says: the attestor at the block
  for:
  - evidence-1
  - what
- id: gov
  call: '0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe'
  fn: governance()(address)
  is: '0x5bf22553e4fd55ff316959f32fae5e88b1ebace4'
  says: governance at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: govcode
  code: '0x5bf22553e4fd55ff316959f32fae5e88b1ebace4'
  is: empty
  says: governance is an account with no code
  for:
  - action
  - evidence-2
- id: govnonce
  nonce: '0x5bf22553e4fd55ff316959f32fae5e88b1ebace4'
  min: 1
  says: governance has sent transactions, so its key is in use
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-86cff14a, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Recipient claims stop if the attestor''s account takes real code. Two functions of this claims contract
    act on a request only when the stored attestor key signed it with ECDSA; any other signer reverts. If the attestor''s
    account moves to real code it stops counting and requests revert until governance replaces it; an EIP-7702 delegation
    keeps working. Replace the attestor key with setAttestor before that key''s account moves to real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Two functions of this claims contract act on a request only when the stored attestor key signed it with ECDSA; any other signer reverts. If the attestor's account moves to real code it stops counting and requests revert until governance replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe#code) compares the recovered signer with the stored attestor and reverts with BadSigner when they differ.
- [setAttestor](https://etherscan.io/address/0x86cff14ab88b4271124ac8abdd77c9f7c7de2afe#code) can be called only by governance, an account that has sent transactions; it replaces the attestor.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. Two external functions take a deadline, a recipient and a signature. Each hashes an EIP-712 message (domain name FLOOR Recipient Claims), recovers the signer with the ecrecover precompile (OpenZeppelin ECDSA shape, all gas forwarded, 65-byte signatures only), and reverts with BadSigner unless it equals storage slot 4, the attestor. setAttestor (guarded by governance in slot 2, non-zero, not governance itself) writes that slot. governance() is an account with nonce 541 and no code; the attestor has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile is called with all remaining gas.
- Ruled out: an unset key: the attestor slot holds a non-zero address at the block.
- Ruled out: setAttestor with no live caller: governance is an account with no code that has sent 541 transactions.

### Questions

- Who holds the attestor key? The code does not say, so the action is addressed to whoever calls setAttestor.
- The code is unverified: what do the two signed functions release or change after the signature passes (they call the contract named in the request)? A reader with verified source or the team should say, and whose funds or service that is.
- Does the called contract offer the same act by a direct call, without the attestor's signature (then PQ-19)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
