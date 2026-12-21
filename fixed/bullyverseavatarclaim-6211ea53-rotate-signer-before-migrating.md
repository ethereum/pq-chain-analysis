---
id: bullyverseavatarclaim-6211ea53-rotate-signer-before-migrating
format: 2
title: 'BullyverseAvatarClaim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The treasury has not approved the claim contract; once it does, a signer with real code breaks the claim.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6211ea539e6281f7cebe01a3362456c98e7b9b5f'
  name: BullyverseAvatarClaim
  code: verified
  code_url: https://etherscan.io/address/0x6211ea539e6281f7cebe01a3362456c98e7b9b5f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e9f89d7c39e8bdd092326fa1bfda02d5d12575e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateClaimInfo before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6211ea539e6281f7cebe01a3362456c98e7b9b5f'
  file: contracts/BullyverseAvatarClaim.sol
  line: 40
  has: if (ECDSA.recover(hash, signature) != signer) revert SignatureMismatch();
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6211ea539e6281f7cebe01a3362456c98e7b9b5f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6211ea539e6281f7cebe01a3362456c98e7b9b5f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6211ea539e6281f7cebe01a3362456c98e7b9b5f'
  file: contracts/BullyverseAvatarClaim.sol
  line: 46
  has: function updateClaimInfo
  says: updateClaimInfo changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: payout
  source: '0x6211ea539e6281f7cebe01a3362456c98e7b9b5f'
  file: contracts/BullyverseAvatarClaim.sol
  line: 43
  has: avatar.safeTransferFrom(treasury, msg.sender, tokenId);
  says: A claim admitted by signature ends by moving the avatar out of the treasury
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: treasury
  call: '0x6211ea539e6281f7cebe01a3362456c98e7b9b5f'
  fn: treasury()(address)
  is: '0xbb9910a23c4c3167b70aa09ce3b2e32c8bcd15b7'
  says: The treasury is 0xbb9910a23c4c3167b70aa09ce3b2e32c8bcd15b7 at the block
  for:
  - evidence-3
  - notes
- id: avatar
  call: '0x6211ea539e6281f7cebe01a3362456c98e7b9b5f'
  fn: avatar()(address)
  is: '0x6c56578d790ce7d0d63b16ecf0046eb95cd9c73b'
  says: The avatar collection is 0x6c56578d790ce7d0d63b16ecf0046eb95cd9c73b
  for:
  - evidence-3
  - notes
- id: not-approved
  call: '0x6c56578d790ce7d0d63b16ecf0046eb95cd9c73b'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xbb9910a23c4c3167b70aa09ce3b2e32c8bcd15b7'
  - '0x6211ea539e6281f7cebe01a3362456c98e7b9b5f'
  is: false
  says: The treasury has not approved the claim contract for its avatars at the block, so the transfer reverts
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: treasury-held
  call: '0x6c56578d790ce7d0d63b16ecf0046eb95cd9c73b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb9910a23c4c3167b70aa09ce3b2e32c8bcd15b7'
  is: 133
  says: The treasury holds 133 avatars at the block
  for:
  - evidence-3
  - notes
- id: treasury-code
  code: '0xbb9910a23c4c3167b70aa09ce3b2e32c8bcd15b7'
  is: empty
  says: 'the treasury has no code: an ECDSA key controls it'
  for:
  - evidence-2
  - notes
- id: treasury-nonce
  nonce: '0xbb9910a23c4c3167b70aa09ce3b2e32c8bcd15b7'
  is: 449
  says: The treasury has sent 449 transactions, so it can grant the approval
  for:
  - evidence-2
  - notes
- id: repoint
  source: '0x6211ea539e6281f7cebe01a3362456c98e7b9b5f'
  file: contracts/BullyverseAvatarClaim.sol
  line: 49
  has: treasury = _treasury;
  says: updateClaimInfo can also point the claim at another treasury
  for:
  - evidence-2
  - notes
- id: owner
  call: '0x6211ea539e6281f7cebe01a3362456c98e7b9b5f'
  fn: owner()(address)
  is: '0x7e9f89d7c39e8bdd092326fa1bfda02d5d12575e'
  says: The owner is 0x7e9f89d7c39e8bdd092326fa1bfda02d5d12575e at the block
  for:
  - evidence-2
  - notes
- id: owner-code
  code: '0x7e9f89d7c39e8bdd092326fa1bfda02d5d12575e'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x7e9f89d7c39e8bdd092326fa1bfda02d5d12575e'
  is: 84
  says: The owner has sent 84 transactions
  for:
  - evidence-2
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim checks ECDSA.recover against stored signer (line 40), no 1271 selector in bytecode; updateClaimInfo (line 46) lets the live EOA owner (nonce 84) replace it"
  claims: "75c3a7dd0ce7d0ee653fac493dada94c1242d6f54b3ae3a06169aca64b415102"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: treasury has not approved the claim contract so the transfer (line 43) reverts; live treasury EOA can approve, owner can repoint; updateClaimInfo (line 46) replaces signer"
  claims: "a579dba84af5e77dd1dc61c69e7acdea639fe00d673f95236562c8ee2b76f2b8"
related: []
---

## What happens

BullyverseAvatarClaim's signed claim is shut: it moves avatars from a treasury that has not approved it, so the transfer reverts. The treasury can approve it, or the owner can repoint it; a signer with real code then breaks the claim. EIP-7702 delegations work; updateClaimInfo replaces the signer.

## Evidence

- [claim](https://etherscan.io/address/0x6211ea539e6281f7cebe01a3362456c98e7b9b5f#code) checks the signature with ECDSA against the stored signer, then moves the avatar from the treasury to the caller.
- [updateClaimInfo](https://etherscan.io/address/0x6211ea539e6281f7cebe01a3362456c98e7b9b5f#code) replaces the signer or the treasury; only the owner can call it. The treasury, an account without code with 449 transactions, can approve the claim.
- The [treasury](https://etherscan.io/address/0xbb9910a23c4c3167b70aa09ce3b2e32c8bcd15b7) holds 133 avatars but has not approved the claim contract at the block.

## Reviewer notes

### Mechanism

claim (contracts/BullyverseAvatarClaim.sol, line 24) recovers a signer on line 40 and tests it on line 40 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateClaimInfo (contracts/BullyverseAvatarClaim.sol, line 46) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claim (contracts/BullyverseAvatarClaim.sol, line 24) recovers the signature (line 40), then moves the avatar out of the treasury (line 43), and the treasury has not approved the claim contract at the block, so the transfer reverts after the signature passes. The path is not closed for good: the live treasury EOA can setApprovalForAll, or the owner can repoint the treasury with updateClaimInfo (line 46).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the missing treasury approval and who can grant it; migration notice and rating stand.
