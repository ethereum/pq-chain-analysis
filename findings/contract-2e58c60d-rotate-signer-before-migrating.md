---
id: contract-2e58c60d-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the trusted signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the trusted signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee820458f4ba22590984d1880fd65d1a94aa8e40'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 51
impact: liveness
action: Replace the trusted signer with setTrustedSigner before the signer key's account takes real code.
evidence_level: bytecode
checks:
- id: claim-disp
  bytecode: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  has: 639bf5ee661461029b57
  says: the dispatcher sends selector 0x9bf5ee66 (claim) to 0x029b
  for:
  - what
- id: claim-body
  bytecode: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  has: 5b6108ef56
  says: from 0x02a9 the claim arguments are decoded and control jumps to the claim body at 0x08ef
  for:
  - notes
- id: ecrecover
  bytecode: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  has: 6020604051602081039080840390855afa
  says: the recovery calls precompile 0x01 (ecrecover) by STATICCALL with all remaining gas
  for:
  - evidence-1
  - what
- id: signer-compare
  bytecode: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  has: 6004549091506001600160a01b03808316911614610a8457604051638baa579f60e01b
  says: claim loads storage slot 4, compares the recovered address with it and reverts InvalidSignature (0x8baa579f)
    on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent too
  for:
  - notes
- id: set-owner
  bytecode: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  has: 6107c9611025565b6001600160a01b0381166107f05760405163d92e233d
  says: setTrustedSigner's body runs the owner check at 0x1025 and rejects the zero address
  for:
  - what
- id: owner-check
  bytecode: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  has: 5f546001600160a01b031633146107225760405163118cdaa760e01b
  says: that owner check requires the caller to equal the owner in slot 0, else reverts OwnableUnauthorizedAccount
  for:
  - action
  - what
- id: set-store
  bytecode: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  has: 600480546001600160a01b0319166001600160a01b0392909216919091179055
  says: the setter then writes the new address into slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token
  bytecode: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  has: 7b9f36a2f331ece03a7483d2713cfd806f9beef2
  says: the reward token is a constant in the code
  for:
  - what
- id: claim-pays
  bytecode: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  has: 610b4c6001600160a01b037f0000000000000000000000007b9f36a2f331ece03a7483d2713cfd806f9beef2163383610feb56
  says: the claim's no-lock branch transfers the reward token to the caller through the token's transfer
  for:
  - evidence-3
  - what
- id: signer
  call: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  fn: trustedSigner()(address)
  is: '0xf684f65ecc99e49c5e7951066007cbc0c9d5f853'
  says: the trusted signer at the block
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  slot: '0x4'
  is: '0x000000000000000000000000f684f65ecc99e49c5e7951066007cbc0c9d5f853'
  says: the signer is the address in storage slot 4
  for:
  - notes
- id: signer-code
  code: '0xf684f65ecc99e49c5e7951066007cbc0c9d5f853'
  is: empty
  says: the signer's account has no code, so its signatures recover today
  for:
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0xf684f65ecc99e49c5e7951066007cbc0c9d5f853'
  is: 0
  says: the signer has never sent a transaction, so nothing shows its key retired
  for:
  - notes
- id: owner
  call: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  fn: owner()(address)
  is: '0xee820458f4ba22590984d1880fd65d1a94aa8e40'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - what
- id: owner-live
  nonce: '0xee820458f4ba22590984d1880fd65d1a94aa8e40'
  is: 22
  says: the owner is an account that sends transactions, so setTrustedSigner can be called
  for:
  - action
  - justification
- id: paused
  call: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - what
- id: sig-refused
  call: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  data: '0x9bf5ee66000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041267eac908d8bb62d06ce6acd602178148a13c862fad880cb0781e61fef9cc8ed63c05be5ebb77f218e5b3ee8b9355f386152f3b8c113dc84c03bb23930b60c461c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x8baa579f'
  says: a well-formed 65-byte signature whose recovery is not the stored signer is refused with InvalidSignature
  for:
  - what
- id: voucher-passes
  call: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  data: '0x9bf5ee66000000000000000000000000000000000000000000000000000009251cb4060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ad701f300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041267eac908d8bb62d06ce6acd602178148a13c862fad880cb0781e61fef9cc8ed63c05be5ebb77f218e5b3ee8b9355f386152f3b8c113dc84c03bb23930b60c461c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb3e10b68644b95c5302a13b5403b59ee36cfeef4'
  at: 26231757
  is: 0x
  says: the voucher that was mined on 2026-10-20 passes at the block before it, so the stored signer's signature
    is what the gate accepts
  for:
  - notes
- id: voucher-changed
  call: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  data: '0x9bf5ee6600000000000000000000000000000000000000000000000000000009251cb40600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ad701f300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041267eac908d8bb62d06ce6acd602178148a13c862fad880cb0781e61fef9cc8ed63c05be5ebb77f218e5b3ee8b9355f386152f3b8c113dc84c03bb23930b60c461c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb3e10b68644b95c5302a13b5403b59ee36cfeef4'
  at: 26231757
  reverts_with: '0x8baa579f'
  says: the same voucher with its amount changed recovers another address and is refused, so the signature covers
    the claim
  for:
  - notes
- id: voucher-expired
  call: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  data: '0x9bf5ee66000000000000000000000000000000000000000000000000000009251cb4060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ad701f300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041267eac908d8bb62d06ce6acd602178148a13c862fad880cb0781e61fef9cc8ed63c05be5ebb77f218e5b3ee8b9355f386152f3b8c113dc84c03bb23930b60c461c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb3e10b68644b95c5302a13b5403b59ee36cfeef4'
  reverts_with: '0x157fd87e'
  says: at the pinned block the same voucher has expired (VoucherExpired, 0x157fd87e)
  for:
  - notes
- id: claim-tx
  tx: '0xf228c5e068838229c10cc5754719fb5b523dde9b9bdc7f0c661b7c999bdbce07'
  to: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  ok: true
  says: a claim that recovered the trusted signer succeeded on 2026-10-20
  for:
  - evidence-3
  - what
- id: reward-balance
  call: '0x7b9f36a2f331ece03a7483d2713cfd806f9beef2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  is: 276261720000000
  says: the contract holds the reward token for claims
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x7b9f36a2f331ece03a7483d2713cfd806f9beef2'
  fn: symbol()(string)
  is: IRISTOKEN
  says: the reward token's symbol
  for:
  - notes
- id: no-proxy
  storage: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so no upgrade replaces the code
  for:
  - notes
- id: sel-claim
  selector: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  fn: claim(uint256,uint8,uint256,uint256,bytes)
  says: the running code has the signed claim entry
  for:
  - notes
- id: sel-set
  selector: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  fn: setTrustedSigner(address)
  says: the running code has the owner's setter for the signer
  for:
  - notes
- id: sel-emergency
  selector: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  fn: emergencyWithdraw(uint256)
  says: the running code has an owner function that moves the reward token out
  for:
  - notes
- id: sel-rescue
  selector: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  fn: rescueToken(address,uint256)
  says: and another that moves other tokens out
  for:
  - notes
- id: sel-withdraw
  selector: '0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f'
  fn: withdraw(uint256)
  says: the running code has the position withdrawal, which takes no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e58c60d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0x2e58c60d (unverified 6,800 bytes, claim contract): claim recovers with ECDSA over (caller, amount,
    tier, nonce, deadline) and requires the recovered address to equal storage slot 4, the trusted signer (0xf684f65e...,
    a code-less account with nonce 0), which setTrustedSigner replaces under an owner check (owner 0xee82..., nonce
    22, live); the real voucher from block 26,231,757 still passes and the same call with slot 4 changed reverts
    InvalidSignature, so the gate is the stored signer and not the caller. Kept PQ-17, INFORMATIONAL, impact liveness,
    bytecode: the signer only authorises users'' claims, so there is no direct twin; the path is live (not paused,
    claims paid in October 2026) and the contract holds 276,261.72 IRISTOKEN for claims. Fix: setTrustedSigner with
    a replacement key before the signer''s account takes real code. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the stored signer slot and its getter, the signer's empty code and nonce, the owner and its nonce, the setter's owner check accepted for the owner and refused for a stranger and the zero address, the claim digest and the compare with slot 4, a real voucher passing and the same call refused when slot 4 changes, the ECDSA zero-recovery revert, the absent ERC-1271 selectors, the token balance and the empty EIP-1967 slot. PQ-17 INFORMATIONAL follows: a stored signer with an owner-only setter whose migration stops claims."
  claims: "b999d6abf9a7e4c723f737d818c74c7a4a2343ea78948366f538bebc52c6f56f"
related: []
---

## What happens

This contract pays IRISTOKEN for claims signed by one stored trusted signer; higher tiers lock a share. If that signer's account takes real code, claims revert until the owner sets a new signer; an EIP-7702 delegation keeps working. Claims are live: not paused, and one was paid in October 2026.

## Evidence

- [The contract's code](https://etherscan.io/address/0x2e58c60de3a312f83d55b89af5c6a8dc5fa6b51f#code) recovers each claim's signer with ECDSA and reverts InvalidSignature unless it equals the address in slot 4.
- [0xf684…f853](https://etherscan.io/address/0xf684f65ecc99e49c5e7951066007cbc0c9d5f853) is the trusted signer at the block and has no code; setTrustedSigner, open only to the owner, replaces it.
- [A claim on 2026-10-20](https://etherscan.io/tx/0xf228c5e068838229c10cc5754719fb5b523dde9b9bdc7f0c661b7c999bdbce07) was paid with that signer's voucher, and the contract holds the reward token for the next.

## Reviewer notes

### Mechanism

Unverified bytecode. claim(uint256,uint8,uint256,uint256,bytes) (selector 0x9bf5ee66, body 0x08ef) takes the reentrancy guard and the pause check, requires amount != 0 (ZeroAmount), tier <= 4 (InvalidTier), block.timestamp <= deadline (VoucherExpired) and nonces[msg.sender] == nonce (InvalidNonce), builds an EIP-712 digest over (msg.sender, amount, tier, nonce, deadline) (typehash 0xe8f0a9c4...) and recovers it with OZ ECDSA.tryRecover at 0x15d4, a STATICCALL to precompile 0x01 with GAS. At 0x0a5a it requires the result to equal slot 4, else reverts InvalidSignature (0x8baa579f). It raises the nonce, adds to totalClaimedPoints and pays amount * payoutBps[tier] / 10000 of the reward token (constant 0x7b9f36a2...) to the caller for tier 0; for the other tiers it records a position with that amount and an unlock time of now + lockDuration[tier]. setTrustedSigner (body 0x07c1) runs the owner check at 0x1025 (CALLER == slot 0), rejects the zero address, emits an event and writes slot 4 at 0x0849. trustedSigner() (0xf74d5480) returns slot 4.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer whose account has real code: neither isValidSignature selector is in the code, and the recovery result is compared with slot 4.
- Ruled out: the signer unset or already an account with real code: trustedSigner() is 0xf684...f853 at the block, its code is empty and its nonce is 0.
- Ruled out: the path closed for good: paused() is false, the owner (nonce 22) can call setTrustedSigner, and a claim was paid on 2026-10-20.
- Ruled out: a direct twin of the signer's act: the signer only authorises users' claims and no function lets it claim for them, so this is a stored-key notice, not a lost shortcut.
- Ruled out: funds locked by the signer's migration: withdraw(uint256) pays a matured position to its owner with no signature, so what stops is new claims, not the exit from positions already recorded.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to precompile 0x01 takes GAS, so a higher recovery price cannot make it fail.
- Ruled out: another party's signature re-checked later: the voucher is checked in the call that uses it, so this is not a voided-by-migration finding.
- Ruled out: a proxy or an upgrade: the EIP-1967 implementation slot is empty and the contract runs its own code.
- Ruled out: a replay: the dossier's record holds no replay for this address, so none is cited.
- Ruled out: that the contract holds nothing: it holds 276,261.72 IRISTOKEN for claims, unpriced, so value.usd is 0; the owner can move the reward token out with emergencyWithdraw and other tokens with rescueToken, so `whose` stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
