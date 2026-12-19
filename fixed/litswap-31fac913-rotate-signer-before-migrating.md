---
id: litswap-31fac913-rotate-signer-before-migrating
format: 2
title: LitSwap stops executing offers if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31fac913e035d26e4fff88aa548033b68dd85a61'
  name: LitSwap
  code: verified
  code_url: https://etherscan.io/address/0xbd4ff14ff389c6b71daddfcbd6aadc4e5cf97304#code
  proxy_of: '0xbd4ff14ff389c6b71daddfcbd6aadc4e5cf97304'
  copies: 2
  family: 8d2b5e2031302eaceb6930e4c05fc500
  upgradeable: 'yes'
  admin: '0x90c3aaabf4d043d61c283381b238da1b5d00a78a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbd4ff14ff389c6b71daddfcbd6aadc4e5cf97304'
  file: LitSwap.sol
  line: 2051
  has: if (ECDSAUpgradeable.recover(hashTransferRequest(transferRequest, hashId), signature) != signerAddress) {
  says: executeOffer reverts unless the ECDSA recovery equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-del
  source: '0xbd4ff14ff389c6b71daddfcbd6aadc4e5cf97304'
  file: LitSwap.sol
  line: 2068
  has: if (ECDSAUpgradeable.recover(hashDeleteRequest(id, fee, maker), signature) != signerAddress) {
  says: deleteOffer reverts unless the ECDSA recovery equals the stored signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbd4ff14ff389c6b71daddfcbd6aadc4e5cf97304'
  file: LitSwap.sol
  lines:
  - 1893
  - 1895
  has: function setSignerAddress(address signer) public onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x31fac913e035d26e4fff88aa548033b68dd85a61'
  fn: owner()(address)
  is: '0xAc7AD70d02A2E25f2455a299d0c26C75f3f09394'
  says: the owner that can call setSignerAddress at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xac7ad70d02a2e25f2455a299d0c26c75f3f09394'
  is: 4
  says: the owner account has sent transactions
  for:
  - notes
- id: signer
  storage: '0x31fac913e035d26e4fff88aa548033b68dd85a61'
  slot: 201
  is: '0x0000000000000000000000002134e8ffb0f037db08d58dac685940af61f89b31'
  says: signerAddress is set to a non-zero key at the block
  for:
  - what
- id: signer-code
  code: '0x2134e8ffb0f037db08d58dac685940af61f89b31'
  is: empty
  says: the signer account has no code at the block, so its signatures still recover
  for:
  - notes
- id: signer-nonce
  nonce: '0x2134e8ffb0f037db08d58dac685940af61f89b31'
  is: 0
  says: the signer key has never sent a transaction; it signs off chain and is presumed live
  for:
  - notes
- id: admin-owner
  call: '0x90c3aaabf4d043d61c283381b238da1b5d00a78a'
  fn: owner()(address)
  is: '0xAc7AD70d02A2E25f2455a299d0c26C75f3f09394'
  says: the same account owns the ProxyAdmin, which can upgrade the proxy
  for:
  - notes
- id: reentrancy
  storage: '0x31fac913e035d26e4fff88aa548033b68dd85a61'
  slot: 101
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the reentrancy guard is in its not-entered state
  for:
  - notes
- id: paused
  call: '0x31fac913e035d26e4fff88aa548033b68dd85a61'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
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
- who: r-31fac913, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: LitSwap executeOffer/deleteOffer check one stored signer; owner can
    setSignerAddress. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "003efeed7c2a6648e9627cab7905ceee7e3be52fa17b485151cfcb55bc0dd21c"
related: []
---

## What happens

LitSwap executes and deletes swap offers only when they carry an ECDSA signature of one stored signer key, and it is not paused. If that key's account moves to real code, both calls revert until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [executeOffer](https://etherscan.io/address/0xbd4ff14ff389c6b71daddfcbd6aadc4e5cf97304#code) reverts unless the recovered address equals the stored signer; deleteOffer does the same.
- The [owner](https://etherscan.io/address/0xac7ad70d02a2e25f2455a299d0c26c75f3f09394) can replace the signer with setSignerAddress.

## Reviewer notes

### Mechanism

The proxy runs LitSwap. executeOffer (nonReentrant, whenNotPaused) calls validateExecution: msg.value at least the offer's value, caller is the receiver, validUntil not passed, offer not executed, then ECDSA recover of the EIP-712 hash must equal signerAddress (line 2051), else revert. deleteOffer (nonReentrant, whenNotPaused) checks the fee, caller is the maker, and recovers against signerAddress (line 2068). At the block the proxy is initialized, not paused, the reentrancy status is 1, and signerAddress (slot 201) is an account with no code and nonce 0. setSignerAddress (onlyOwner, line 1893) replaces it; the owner is an account with no code and nonce 4, and also owns the ProxyAdmin, so it can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: validateExecution and validateDeletion only compare the ECDSA recovery with signerAddress (lines 2051, 2068).
- Ruled out: a gas amount fixed in code: the recovery goes through the library's ecrecover call with all gas, so nothing breaks under the change with nobody migrating.
- Ruled out: a signature another party holds and relies on later: the signer approves offers, and the owner can replace the signer, so this is a notice.
- Ruled out: paused or unset: paused() is false and the signer slot holds a non-zero address at the block.
- Ruled out: fee withdrawal: withdraw (line 2075) needs no signature, so the signer's key does not touch it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
