---
id: tokenstaking-5bb3e2fc-rotate-signer-before-migrating
format: 2
title: Trusted signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  name: TokenStaking
  code: verified
  code_url: https://etherscan.io/address/0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0#code
  copies: 3
  family: e9936eddc91ff39317c279473d7769a7
  upgradeable: 'no'
  admin: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the trusted signer with setTrustedSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 32
  has: contract TokenStaking is OApp
  says: the contract's declared name
  for:
  - name
- id: stake-fn
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 171
  has: function stake(
  says: the stake entry point
  for:
  - what
- id: unstake-fn
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 239
  has: function unstake(
  says: the unstake entry point
  for:
  - what
- id: stake-body
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  lines:
  - 171
  - 228
  has: _verifyStakeSignature(msg.sender, amount
  says: the whole stake function reads the pause flag and calls the signature check
  for:
  - notes
- id: unstake-body
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  lines:
  - 239
  - 290
  has: _verifyUnstakeSignature(msg.sender, stakeIndex
  says: the whole unstake function reads the pause flag and calls the signature check
  for:
  - notes
- id: stake-paused
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 180
  has: if (paused) revert ContractPaused();
  says: stake reverts when the pause flag is set
  for:
  - notes
- id: unstake-paused
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 247
  has: if (paused) revert ContractPaused();
  says: unstake reverts when the pause flag is set
  for:
  - notes
- id: verify-stake-fn
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 303
  has: function _verifyStakeSignature(
  says: the stake signature check
  for:
  - evidence-1
- id: verify-unstake-fn
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 332
  has: function _verifyUnstakeSignature(
  says: the unstake signature check
  for:
  - notes
- id: verify-stake-body
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  lines:
  - 303
  - 322
  has: address recoveredSigner = messageHash.recover(signature);
  says: the whole stake signature check recovers an address from the signature bytes
  for:
  - evidence-1
- id: verify-unstake-body
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  lines:
  - 332
  - 350
  has: address recoveredSigner = messageHash.recover(signature);
  says: the whole unstake signature check recovers an address from the signature bytes
  for:
  - notes
- id: cmp-stake
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 319
  has: if (recoveredSigner != trustedSigner) {
  says: the stake check compares the recovered address with trustedSigner
  for:
  - evidence-1
  - what
- id: cmp-unstake
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 347
  has: if (recoveredSigner != trustedSigner) {
  says: the unstake check compares the recovered address with trustedSigner
  for:
  - what
- id: recover-lib
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 91
  - 94
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) {
  says: the library recover takes the signature bytes and returns the address tryRecover finds
  for:
  - notes
- id: signer-decl
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 36
  has: address public trustedSigner;
  says: the stored trusted signer
  for:
  - evidence-1
- id: setter-fn
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 99
  has: function setTrustedSigner(address _newSigner) external onlyOwner {
  says: the setter and its onlyOwner guard
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  file: contracts/TokenStaking.sol
  line: 101
  has: trustedSigner = _newSigner;
  says: the setter assigns the stored signer
  for:
  - notes
- id: signer
  call: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  fn: trustedSigner()(address)
  is: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  says: the stored trusted signer at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  is: empty
  says: the trusted signer account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  min: 1
  says: the trusted signer account has sent transactions
  for:
  - what
- id: owner
  call: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  fn: owner()(address)
  is: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  says: the owner is the same account as the trusted signer
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  fn: paused()(bool)
  is: false
  says: the pause flag reads false at the block
  for:
  - what
- id: rotate-guard
  call: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  fn: setTrustedSigner(address)
  args:
  - '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: a call from another account reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-ok
  call: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  from: '0x1ce762e6e0f1a283b2668aa32a436423021fd8d9'
  reverts: false
  says: the same call from the owner passes
  data: '0x56a1c7010000000000000000000000001ce762e6e0f1a283b2668aa32a436423021fd8d9'
  for:
  - action
  - justification
  - what
- id: erc1271
  bytecode: '0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5bb3e2fc, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks unless the signer''s account takes real code, and the owner
    can replace the signer. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake/unstake recover a signer and compare with trustedSigner (TokenStaking.sol:319,347); setTrustedSigner is onlyOwner (:99), guard and owner read, paused false, signer has no code."
  claims: "e251dc36cf85e7af553454c622535a7cd571176ecf621f865061623cc6e68dc5"
related: []
---

## What happens

Stake and unstake need a signature that recovers to the stored trusted signer. That account has no code and has sent transactions; the owner, the same account, can replace it with setTrustedSigner. Pause flag reads false.

## Evidence

- [The stake check](https://etherscan.io/address/0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0#code) recovers an address from the signature and compares it with trustedSigner.
- [setTrustedSigner](https://etherscan.io/address/0x5bb3e2fc4ff8a3a8e618116c2bec16cfc5ea66b0#code) is onlyOwner; other callers revert.

## Reviewer notes

### Mechanism

stake-body and unstake-body call the signature checks verify-stake-fn and verify-unstake-fn, which recover an address with recover-lib and compare it with the stored signer (cmp-stake, cmp-unstake). setter-write replaces the signer under the guard shown by rotate-guard and rotate-ok. The signer is read by signer, its account by signer-code and signer-nonce.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 branch: verify-stake-body and verify-unstake-body recover from the signature bytes and compare the address; erc1271 shows the selector 0x1626ba7e absent from the runtime code.

### Questions

- The deadline, nonce and used-signature guards of stake and unstake depend on caller inputs and were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
