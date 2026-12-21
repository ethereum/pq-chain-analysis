---
id: contract-16e75b73-rotate-signer-before-migrating
format: 2
title: Token sale's signing key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signing key's account takes real code; the owner can replace the key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  code: bytecode
  code_url: https://etherscan.io/address/0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8048e8224253ff04f3662e8dc8a07e51c0fe212f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setSigningAuthority with a new key before the current signing key's account takes real code.
evidence_level: bytecode
checks:
- id: signer
  storage: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  slot: '0x3'
  is: '0xc757a630f0387fdb47f80405e6e6767030736fa4'
  says: storage slot 3 holds the stored signing key
  for:
  - what
- id: signer-eoa
  code: '0xc757a630f0387fdb47f80405e6e6767030736fa4'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: compare
  bytecode: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  has: 03546001600160a01b0390811691161461105f57604051638baa579f60e01b815260040160405180910390fd
  says: the recovered signer is compared with slot 3, and a mismatch reverts
  for:
  - evidence-2
  - justification
  - what
- id: mismatch
  call: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  data: '0x3b92e6270000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000003ade68b1f28adca74c516a13b030680c035e6d72b6d7216a150090967a7c31b24126e5f400000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041471a5af89ffe7ea2e8d7e2dfe630bdaf489dba94f8c4ea69a9c44cf2955de73a77e8a74ff7a88e2dcbf6be46a528b345f590acf0b804846c89242e8e1800e7651b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: '0x8baa579f'
  says: a well-formed signed mint from a key that is not the stored one reverts with the signer-mismatch error
  for:
  - evidence-1
  - what
- id: ecdsa-len
  call: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  data: '0x3b92e6270000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000003ade68b1f28adca74c516a13b030680c035e6d72b6d7216a150090967a7c31b24126e5f400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: 'ECDSA: invalid signature length'
  says: 'the signature goes through ECDSA recovery: a 2-byte signature fails its length check'
  for:
  - what
- id: no1271a
  selector: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: no1271b
  selector: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 form
  for:
  - what
- id: setter
  bytecode: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  has: 5b611495611929565b600380546001600160a01b0319166001600160a01b0392909216919091179055565b
  says: the setter code checks the owner, then writes a new address into slot 3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  fn: owner()(address)
  is: '0x8048e8224253ff04f3662e8dc8a07e51c0fe212f'
  says: the owner is this account
  for:
  - action
- id: owner-gate
  call: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  data: '0xb7737ac100000000000000000000000000000000000000000000000000000000000a11ce'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: 'Ownable: caller is not the owner'
  says: an account that is not the owner cannot call setSigningAuthority
  for:
  - action
- id: owner-call
  call: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  data: '0xb7737ac100000000000000000000000000000000000000000000000000000000000a11ce'
  from: '0x8048e8224253ff04f3662e8dc8a07e51c0fe212f'
  is: 0x
  says: the owner's call to setSigningAuthority does not revert
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x8048e8224253ff04f3662e8dc8a07e51c0fe212f'
  min: 132
  says: the owner account has sent transactions, so it is live
  for:
  - action
  - justification
- id: mint-tx
  tx: '0x65ebf26412f3fa82a35598cd5b7ba9c090943cee523fc08ae4cc5bf429396e90'
  to: '0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab'
  ok: true
  says: a call to the signed-mint function in 2022 succeeded
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-16e75b73, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the card does not say the contract looks dormant (last signed mint Nov 2022, public
    sale ended, the only call in 90 days is setApprovalForAll); a dormant contract that a live owner could restart
    must say so; title: ''Token sale'' is loose; the signed mint is not gated by the sale window, so the card should
    say ''mint'' rather than ''sale'''
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Token sale''s signing key must be replaced before its account takes real code. This contract mints
    a token to a caller who presents an ECDSA signature from one stored key. That key is an ordinary account with
    no code today. If its account takes real code, its signatures stop counting (an EIP-7702 delegation keeps working);
    the owner can swap the key first. Call setSigningAuthority with a new key before the current signing key''s
    account takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections
    kept as the reader''s notes, none a failing part: dormancy: the card does not say the contract looks dormant
    (last signed mint Nov 2022, public sale ended, the only call in 90 days is setApprovalForAll); a dormant contract
    that a live owner could restart must say so; title: ''Token sale'' is loose; the signed mint is not gated by
    the sale window, so the card should say ''mint'' rather than ''sale''.'
related: []
---

## What happens

This contract mints a token to a caller who presents an ECDSA signature from one stored key. That key is an ordinary account with no code today. If its account takes real code, its signatures stop counting (an EIP-7702 delegation keeps working); the owner can swap the key first.

## Evidence

- [A 2022 signed mint](https://etherscan.io/tx/0x65ebf26412f3fa82a35598cd5b7ba9c090943cee523fc08ae4cc5bf429396e90) succeeded; a signature from any other key reverts.
- [The bytecode](https://etherscan.io/address/0x16e75b73ab347bf88950d7fcf3d4db913d8b29ab#code) compares the recovered signer with a stored key that setSigningAuthority replaces.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and eth_calls. Selector 0x3b92e627 takes (saleId, qty, deadline uint32, nonce, digest, signature). It requires the deadline not passed and the nonce unused (then marks it used), requires digest = keccak(abi.encode(caller, this contract, saleId, qty, deadline, nonce)) (this reproduces the digest of the 2022 call), recovers the signature of the eth-signed digest with OpenZeppelin ECDSA (precompile 0x01, all gas forwarded) and requires the result to equal storage slot 3 (revert 0x8baa579f otherwise; code at 0x1033). A match credits the caller's balance for the sale id. Slot 3 is replaced by setSigningAuthority(address) (0xb7737ac1, code at 0x148d), gated by the owner in slot 2. No ERC-1271 call: neither isValidSignature selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: neither isValidSignature selector is in the bytecode; the only comparison is recovered == slot 3.
- Ruled out: Setter unusable: the owner has no code and has sent 132 transactions; a non-owner's call reverts, the owner's eth_call succeeds.
- Ruled out: Direct path: buy(uint256,uint16) (0x310bddff) is a separate paid sale path; I did not establish that it does the same as the signed mint.
- Ruled out: Gas: the recovery forwards all gas (STATICCALL with GAS), so there is no fixed-gas finding.
- Ruled out: Other contracts that depend on this signer: none listed in the dossier; not otherwise checked.

### Questions

- Is the signed mint still in use, and is any sale open? Only event logs show it (mints through the signed function, sale events); the dossier's only call in the last 90 days was another function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
