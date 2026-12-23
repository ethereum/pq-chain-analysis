---
id: attnairdropdistributor-25ee03ab-fixed-signer
format: 2
title: Airdrop claims stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner, the same account, can still send
  the tokens out.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25ee03ab4a9543496456a6cabf27f3510b6f356b'
  name: ATTNAirdropDistributor
  code: verified
  code_url: https://etherscan.io/address/0x25ee03ab4a9543496456a6cabf27f3510b6f356b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Pay any pending claimants with withdrawRemainingTokens, or redeploy with a new signer, before the signer
  account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x25ee03ab4a9543496456a6cabf27f3510b6f356b'
  file: contracts/ATTNAirdropDistributor.sol
  line: 98
  has: return ECDSA.recover(hash, v, r, s);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0x25ee03ab4a9543496456a6cabf27f3510b6f356b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and asks no ERC-1271
  for:
  - evidence-1
- id: compare
  source: '0x25ee03ab4a9543496456a6cabf27f3510b6f356b'
  file: contracts/ATTNAirdropDistributor.sol
  lines:
  - 72
  - 78
  has: if (recoveredSigner != signer) revert InvalidSignature();
  says: claim pays the caller only when the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: set-once
  source: '0x25ee03ab4a9543496456a6cabf27f3510b6f356b'
  file: contracts/ATTNAirdropDistributor.sol
  lines:
  - 41
  - 53
  has: signer = _signer;
  says: the signer is written in initialize, the contract's only assignment to it
  for:
  - action
  - evidence-1
  - what
- id: init-locked
  call: '0x25ee03ab4a9543496456a6cabf27f3510b6f356b'
  data: '0xbe203094000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: '0xf92ee8a9'
  says: 'initialize reverts with InvalidInitialization: it cannot run again'
  for:
  - action
  - evidence-1
  - what
- id: signer
  call: '0x25ee03ab4a9543496456a6cabf27f3510b6f356b'
  fn: signer()(address)
  is: '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x25ee03ab4a9543496456a6cabf27f3510b6f356b'
  fn: owner()(address)
  is: '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: signer-eoa
  code: '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  is: 210
  says: 'the signer account has sent 210 transactions: a live key'
  for:
  - evidence-2
- id: withdraw
  source: '0x25ee03ab4a9543496456a6cabf27f3510b6f356b'
  file: contracts/ATTNAirdropDistributor.sol
  lines:
  - 107
  - 112
  has: function withdrawRemainingTokens(address to, uint256 amount) external onlyOwner {
  says: the owner can transfer the token to any address without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: held
  call: '0x17d19aebaf67a1b44b92368e50c9961da73e7361'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25ee03ab4a9543496456a6cabf27f3510b6f356b'
  is: '1000000000000000000'
  says: the contract holds 10^18 base units of the airdrop token
  for:
  - evidence-2
  - what
- id: symbol
  call: '0x17d19aebaf67a1b44b92368e50c9961da73e7361'
  fn: symbol()(string)
  is: QTL
  says: the airdrop token's symbol
  for:
  - evidence-2
  - what
- id: decimals
  call: '0x17d19aebaf67a1b44b92368e50c9961da73e7361'
  fn: decimals()(uint8)
  is: '18'
  says: 18 decimals, so the contract holds 1 QTL
  for:
  - evidence-2
  - what
- id: token
  call: '0x25ee03ab4a9543496456a6cabf27f3510b6f356b'
  fn: token()(address)
  is: '0x17d19aebaf67a1b44b92368e50c9961da73e7361'
  says: the token the airdrop pays
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x25ee03ab, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ATTNAirdropDistributor pays a claimant only on an EIP-712 signature that ECDSA-recovers to a signer
    set once in initialize, which cannot run again. Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness,
    unfixed third-party: claimants send the claims and cannot make the signer vouch (owner''s rulings of 2026-12-19).
    Corrected by the reader on the verifier''s rejection: the author filed PQ-19 because the owner (the same account)
    can send the tokens out with withdrawRemainingTokens, but an owner''s withdrawal is another party''s act and
    does not replace the signed path claimants take (tools/verify_card.md), so the pattern, issue and unfixed changed
    and what-2, justification and ruled_out say so. The refuter had agreed with the PQ-19 text; the corrected card
    was checked again and accepted.'
- who: "reader-191"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (ATTNAirdropDistributor.sol:63-81) needs a signer set only in initialize (line 52, init locked); claimants send claims and cannot make it vouch: PQ-17, unfixed third-party"
  claims: "8327df089a476234ce027f0f61823ccf5b2d30ab6f5e45af644dc85703f55c0a"
related: []
---

## What happens

This airdrop pays a claimant only when an ECDSA signature recovers to its stored signer, which is the owner's account and which no function can replace. Claimants send their claims and cannot make that account vouch: if it takes real code, claims stop. The owner can still send out the 1 QTL held.

## Evidence

- [claim](https://etherscan.io/address/0x25ee03ab4a9543496456a6cabf27f3510b6f356b#code) recovers the signature with ECDSA and reverts unless it equals the signer that only initialize sets; initialize cannot run again.
- [The signer](https://etherscan.io/address/0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff) is also the owner, a plain account; withdrawRemainingTokens lets the owner send the contract's 1 QTL anywhere without a signature.

## Reviewer notes

### Mechanism

claim(amount, v, r, s) requires a non-zero amount and that the caller has not claimed, builds an EIP-712 Claim(account = msg.sender, campaignId, amount, the caller's next nonce) hash and recovers it with OpenZeppelin 5.1 ECDSA.recover(hash, v, r, s), which calls ecrecover and has no ERC-1271 branch. The result must equal the stored signer or the call reverts with InvalidSignature; on a match it marks the caller as claimed and transfers the token to the caller. signer is written only in initialize (line 52), and initialize reverts with InvalidInitialization at the block, so the key cannot be replaced; the contract is not a proxy and has no upgrade path. At the block the signer and the owner are the same plain account (210 transactions sent). withdrawRemainingTokens(to, amount) is onlyOwner and transfers the token to any address with no signature, so the owner can pay a claimant the same tokens directly, whatever code its account has. Under the studied change, a signature of an account with real code recovers nothing, so claims stop; under the amended text the claim passes when the signer's account vouches in the claimant's transaction. Ownership can be transferred with transferOwnership; the direct payment then belongs to the new owner, while the signer stays fixed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A lost shortcut beside a direct act: withdrawRemainingTokens is the owner's act, not the claimant's claim, so it does not replace the signed path claimants take (PQ-17); per the owner's rulings of 2026-12-19 (#3442, #3437) a claim voucher users submit from a key fixed in the code is this notice with unfixed third-party.
- Ruled out: An ERC-1271 path for a signer with code: claim calls ECDSA.recover(hash, v, r, s) only (OpenZeppelin 5.1, line 160), with no code-size branch.
- Ruled out: A fixed-gas recovery: the library's ecrecover call (line 148) forwards all remaining gas, so the change does not break claims by itself.
- Ruled out: A signature checked again after others relied on it: the claimant presents the signature in the same call that pays it and gives nothing in return beforehand.
- Ruled out: Unused code: the address is not a proxy, it was initialized itself (initialize reverts as already done) and holds 1 QTL at the block. Its activity was not read.
- Ruled out: A key already unusable: the signer account has no code at the block and has sent 210 transactions.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
