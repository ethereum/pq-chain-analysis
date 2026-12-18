---
id: vendor-360d9ee6-rotate-signer-before-migrating
format: 2
title: NFT sales stop if the verifier key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier moves its account to real code; the Manager's owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x360d9ee600ab7ae3bbf101df54dae9f62e13ff13'
  name: Vendor
  code: verified
  code_url: https://etherscan.io/address/0x360d9ee600ab7ae3bbf101df54dae9f62e13ff13#code
  copies: 1
  upgradeable: 'no'
  admin: '0x653703f0982d0b38f73c991a3e0bdf5638e40414'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verifier key with the Manager's updateVerifier before the verifier's account moves to real code.
evidence_level: source
checks:
- id: recbuy
  source: '0x360d9ee600ab7ae3bbf101df54dae9f62e13ff13'
  file: contracts/Vendor.sol
  line: 179
  has: ECDSA.recover(_txHash, _sig) == manager.verifier()
  says: a purchase signature must recover to the Manager's verifier
  for:
  - evidence-1
  - justification
  - what
- id: reccancel
  source: '0x360d9ee600ab7ae3bbf101df54dae9f62e13ff13'
  file: contracts/Vendor.sol
  line: 149
  has: ECDSA.recover(_data, _sig) == manager.verifier()
  says: a cancel signature must recover to the Manager's verifier
  for:
  - evidence-1
  - justification
  - what
- id: buycalls
  source: '0x360d9ee600ab7ae3bbf101df54dae9f62e13ff13'
  file: contracts/Vendor.sol
  line: 115
  has: _checkSignature(_saleInfo, _feeInfo, _sig);
  says: purchase always checks the verifier's signature
  for:
  - evidence-1
  - what
- id: cancelcalls
  source: '0x360d9ee600ab7ae3bbf101df54dae9f62e13ff13'
  file: contracts/Vendor.sol
  line: 96
  has: _checkCancelSignature(_saleId, _seller, _sig);
  says: cancelOnSale always checks the verifier's signature
  for:
  - evidence-1
  - what
- id: mgr
  call: '0x360d9ee600ab7ae3bbf101df54dae9f62e13ff13'
  fn: manager()(address)
  is: '0x510ca7d22a84599e7d0f15f09e674056a6255389'
  says: the Vendor's Manager
  for:
  - what
- id: mverifier
  call: '0x510ca7d22a84599e7d0f15f09e674056a6255389'
  fn: verifier()(address)
  is: '0xcd6efa78b56d6f789d9bdba84f60b73ece4f6b86'
  says: the verifier is set
  for:
  - evidence-2
  - justification
  - what
- id: vcode
  code: '0xcd6efa78b56d6f789d9bdba84f60b73ece4f6b86'
  is: empty
  says: the verifier account has no code at the block
  for:
  - notes
- id: slot2
  storage: '0x510ca7d22a84599e7d0f15f09e674056a6255389'
  slot: 2
  is: '0x000000000000000000000000cd6efa78b56d6f789d9bdba84f60b73ece4f6b86'
  says: the Manager stores the verifier in a storage slot
  for:
  - action
  - evidence-2
- id: mvendor
  call: '0x510ca7d22a84599e7d0f15f09e674056a6255389'
  fn: vendor()(address)
  is: '0x360d9ee600ab7ae3bbf101df54dae9f62e13ff13'
  says: the Manager names this address its vendor
  for:
  - what
- id: mowner
  call: '0x510ca7d22a84599e7d0f15f09e674056a6255389'
  fn: owner()(address)
  is: '0x653703f0982d0b38f73c991a3e0bdf5638e40414'
  says: the Manager's owner
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x653703f0982d0b38f73c991a3e0bdf5638e40414'
  is: empty
  says: the owner is an account without code, presumed live
  for:
  - notes
- id: updvok
  call: '0x510ca7d22a84599e7d0f15f09e674056a6255389'
  data: '0x97fc007c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x653703f0982d0b38f73c991a3e0bdf5638e40414'
  is: 0x
  says: updateVerifier succeeds from the Manager's owner
  for:
  - action
  - evidence-2
  - justification
- id: updvother
  call: '0x510ca7d22a84599e7d0f15f09e674056a6255389'
  data: '0x97fc007c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: updateVerifier reverts for anyone else
  for:
  - action
  - evidence-2
  - justification
- id: updm
  source: '0x360d9ee600ab7ae3bbf101df54dae9f62e13ff13'
  file: contracts/Vendor.sol
  line: 81
  has: function updateManager(address _newManager) external onlyOwner
  says: the Vendor's owner can point it at another Manager
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-360d9ee6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to rotate-signer-before-migrating (PQ-17), INFORMATIONAL, candidate (open question: is the
    marketplace still used); Vendor purchase and cancelOnSale need the Manager''s stored verifier signature, the
    owner can updateVerifier; path live but unused; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Vendor.sol:149 and :179 compare ECDSA.recover with the stored manager.verifier(), which the Manager's owner can replace. The path is live: the Manager and Archive both authorize this Vendor."
  claims: "528808ade59ce8c419fb22474eb55885f7c6aaaff09371425072d51d987d3c4e"
related: []
---

## What happens

This Vendor sells game NFTs; every purchase and every sale cancel needs an ECDSA signature that recovers to the verifier stored in its Manager. If the verifier's account takes real code, both stop; an EIP-7702 delegation keeps working. The Manager names this address as its vendor.

## Evidence

- [purchase and cancelOnSale](https://etherscan.io/address/0x360d9ee600ab7ae3bbf101df54dae9f62e13ff13#code) require ECDSA.recover of the signed data to equal manager.verifier().
- [The Manager](https://etherscan.io/address/0x510ca7d22a84599e7d0f15f09e674056a6255389) stores the verifier; its owner can replace it with updateVerifier.

## Reviewer notes

### Mechanism

purchase (Vendor.sol 102-143) calls _checkSignature (115), which hashes the sale and fee data and requires ECDSA.recover(hash, sig) == manager.verifier() (179). cancelOnSale (92-100) calls _checkCancelSignature (96), which requires the recovery of (saleId, msg.sender) to equal manager.verifier() (149). OpenZeppelin ECDSA.recover uses the ecrecover builtin (all gas forwarded) and has no ERC-1271 branch. manager() is 0x510c...5389 (Vendor slot 2); the Manager stores the verifier 0xcd6e...6b86 in slot 2 (no code, nonce 0: an off-chain signing key) and this Vendor in slot 3 (vendor()). Manager.updateVerifier (0x97fc007c) succeeds from its owner 0x6537...0414 and reverts for others with Ownable's message. The same owner owns the Vendor and can point it at another Manager with updateManager (81-84). The owner has nonce 0 and no code: presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path without the verifier's signature: purchase always calls _checkSignature (line 115) and cancelOnSale always calls _checkCancelSignature (line 96); no other function moves NFTs or payment.
- Ruled out: a user's own signature (PQ-19, PQ-16): the recovered address is compared with the stored verifier, never with the buyer or seller, so this is a stored operator key (PQ-17).
- Ruled out: an ERC-1271 path: both checks call only ECDSA.recover (lines 149, 179).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards all gas.
- Ruled out: a closed path: the verifier is set and the Manager names this address its vendor at the block; the owner is presumed live.
- Ruled out: an implementation behind proxies: the address has its own state (owner, manager, archive) and is not a proxy.

### Questions

- Is the marketplace still used? The study's tables hold no calls to this address in the 90 days to the block, and its last purchase is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
