---
id: proofofemotionalwork-e8e206e0-rotate-signer-before-migrating
format: 2
title: Proof registry refuses its owner's signatures once the owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can name a new key first by a
  direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  name: ProofOfEmotionalWork
  code: verified
  code_url: https://etherscan.io/address/0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa375b581097e84c322371e3cff4fc1203f789977'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new ECDSA key with transferOwnership before the owner's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  file: ProofOfEmotionalWork.sol
  line: 193
  has: recovered = ecrecover(ethSignedHash, v, r, s);
  says: the proof's signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  file: ProofOfEmotionalWork.sol
  line: 179
  has: return _recover(ethHash, signature) == owner;
  says: a signature counts only if the recovered address equals the stored owner
  for:
  - evidence-1
  - what
- id: refuse
  source: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  file: ProofOfEmotionalWork.sol
  line: 137
  has: if (!_validOwnerSignature(proofHash, request.ownerSignature)) revert InvalidOwnerSignature();
  says: mint reverts with InvalidOwnerSignature when the owner did not sign the proof
  for:
  - evidence-1
- id: owner-nonzero
  source: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  file: ProofOfEmotionalWork.sol
  line: 104
  has: if (newOwner == address(0)) revert ZeroAddress();
  says: the owner can never be set to the zero address, so a recovery of zero never matches it
  for:
  - what
- id: transfer
  source: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  file: ProofOfEmotionalWork.sol
  lines:
  - 103
  - 108
  has: owner = newOwner;
  says: transferOwnership lets the owner replace itself with a new address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  file: ProofOfEmotionalWork.sol
  line: 95
  has: modifier onlyOwner() { if (msg.sender != owner) revert NotOwner(); _; }
  says: transferOwnership checks the caller, not a signature
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  fn: owner()(address)
  is: '0xA375b581097E84c322371E3CFf4fc1203F789977'
  says: the stored owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0xa375b581097e84c322371e3cff4fc1203f789977'
  is: empty
  says: the owner's account has no code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xa375b581097e84c322371e3cff4fc1203f789977'
  is: 137
  says: the owner has sent 137 transactions
  for:
  - evidence-2
  - justification
- id: deploy
  tx: '0x75652ec50ef1d88cbaf39b3846aa8a695f4b5d0b5879e5958218185904d75818'
  ok: true
  says: the owner 0xa375…9977 deployed this address at block 25,011,899
  for:
  - evidence-2
  - what
- id: born-before
  code: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  at: 25011898
  is: empty
  says: no code at this address at block 25,011,898
  for:
  - what
- id: born
  code: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  at: 25011899
  is: contract
  bytes: 3440
  says: the code is at this address from block 25,011,899
  for:
  - what
- id: count
  call: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  fn: recordCount()(uint256)
  is: '0'
  says: no proof has ever been recorded
  for:
  - what
- id: stub-ok
  call: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  data: '0x536480eb0000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222223333333333333333333333333333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000007a120000000000000000000000000000000000000000000000000000000000000038400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006553f10000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000041ace903b351c84c1f11baf3288ca59e20a52fd5ec8d088414e15ef1db3b374675365795282d2a605cee4305fb202fda9df686e8fdb8b0c2d1c51eb5bf780f74ef1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0xe4740c9f6b6f2b725aa9ae921a8b69f725a5542458e996da3a98d3278f3ab7f0'
  says: 'with a test key stored as owner, a proof that key signed is recorded by any sender: no pause or other guard
    closes mint'
  for:
  - what
- id: wrong-sig
  call: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  data: '0x536480eb0000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222223333333333333333333333333333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000007a120000000000000000000000000000000000000000000000000000000000000038400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006553f10000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000041ace903b351c84c1f11baf3288ca59e20a52fd5ec8d088414e15ef1db3b374675365795282d2a605cee4305fb202fda9df686e8fdb8b0c2d1c51eb5bf780f74ef1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x38a85a8d'
  says: the same proof, not signed by the real owner, reverts with InvalidOwnerSignature
  for:
  - evidence-1
- id: zero-recovery
  call: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  data: '0x536480eb0000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222223333333333333333333333333333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000007a120000000000000000000000000000000000000000000000000000000000000038400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006553f10000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0x38a85a8d'
  says: a signature that recovers to zero reverts with InvalidOwnerSignature
  for:
  - what
- id: no-1271
  bytecode: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature(bytes32,bytes)
  has: 1626ba7e
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  has: 20c13b0b
  for:
  - notes
- id: all-gas
  bytecode: '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  has: 60015afa
  says: the call to the recovery precompile forwards all remaining gas
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96'
  is: '0'
  says: the address holds no ETH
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
- who: r-e8e206e0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProofOfEmotionalWork: mint records a proof only when ecrecover equals the stored owner (lines
    179, 193; owner never zero), so a zero recovery reverts InvalidOwnerSignature; no ERC-1271. The owner (EOA,
    deployer) can transferOwnership by direct call. Open but unused: recordCount 0 since deployment at block 25,011,899;
    holds 0 ETH. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm mint is open, requires the nonzero owner's ECDSA signature, and supports owner rotation; no alternative mint path or duplicate finding exists."
  claims: "03a4577c3d44e18bfa7334963356b967762e246285bed9f9fb3d4839968a1838"
related: []
---

## What happens

This contract records a wellness proof when anyone submits it signed with ECDSA by the owner. It is open, but none has been recorded since deployment at block 25,011,899. If the owner's account takes real code, proofs are refused until a new owner is set; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xe8e206e0b0dc3d628af2f99d35abe9a96f9fcd96#code) recovers the signer with ecrecover and reverts with InvalidOwnerSignature unless it is the owner.
- The [owner](https://etherscan.io/address/0xa375b581097e84c322371e3cff4fc1203f789977), an account without code that deployed this contract, can name a new owner with transferOwnership.

## Reviewer notes

### Mechanism

mint validates the request's fields, computes proofHash over a domain, chain id, this address and every field, and rejects a repeated proof hash or event key. _validOwnerSignature applies the EIP-191 prefix; _recover returns zero for a signature that is not 65 bytes, adds 27 to a v below 27 and then returns zero for a v other than 27 or 28 or a high s; otherwise it calls ecrecover, which forwards all remaining gas to the precompile. The recovered address must equal the stored owner, else mint reverts with InvalidOwnerSignature. Under EIP-8151 an owner with real code recovers as zero; the owner is never zero (the constructor and transferOwnership refuse it), so every proof is refused with InvalidOwnerSignature. With the owner slot stubbed to a test key, a signed proof is recorded from any sender, so no other guard closes the path; recordCount is 0 at the block, so no proof has been recorded since the owner deployed the contract at block 25,011,899. transferOwnership is onlyOwner, a check of msg.sender, so the owner can set a new ECDSA key before or after migrating, as long as its account can still make the call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a failure with nobody migrating: the recovery call forwards all remaining gas (GAS STATICCALL to precompile 1); no fixed gas amount.
- Ruled out: a direct path: mint has no owner branch; recording a proof always needs the owner's signature, whoever sends it.
- Ruled out: a closed path: there is no pause, the owner is a live account without code, and the stubbed-owner call records a proof.
- Ruled out: a proxy or unused implementation: the address is not a proxy and is used alone; its owner is set by the constructor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
