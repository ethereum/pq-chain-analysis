---
id: roostaking-cb6e4b9b-rotate-signer-before-migrating
format: 2
title: RooStaking reward claims stop if its claim signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the claim signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1'
  name: RooStaking
  code: verified
  code_url: https://etherscan.io/address/0x22454b56bc58f8d3d68ae143a9f5ba4209d455db#code
  proxy_of: '0x22454b56bc58f8d3d68ae143a9f5ba4209d455db'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9b8c73fa7cf85a4c5375812a5dae77612f693d8b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the claim signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x22454b56bc58f8d3d68ae143a9f5ba4209d455db'
  file: contracts/RooStaking.sol
  lines:
  - 182
  - 184
  has: require(signer == authorizedSigner, "Invalid signer");
  says: a claim is recovered with ECDSA and must come from the stored authorizedSigner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x22454b56bc58f8d3d68ae143a9f5ba4209d455db'
  file: contracts/RooStaking.sol
  line: 201
  has: roolahToken.mint(msg.sender, claimTransaction.amount);
  says: a valid claim mints Roolah to the caller
  for:
  - what
- id: setter
  source: '0x22454b56bc58f8d3d68ae143a9f5ba4209d455db'
  file: contracts/RooStaking.sol
  lines:
  - 93
  - 95
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces authorizedSigner with setSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unstake
  source: '0x22454b56bc58f8d3d68ae143a9f5ba4209d455db'
  file: contracts/RooStaking.sol
  lines:
  - 145
  - 151
  has: IERC721(token).safeTransferFrom(address(this), msg.sender, tokenId);
  says: unstakeToken returns a staked NFT to its staker with no signature
  for:
  - what
  - whose
- id: stake-in
  source: '0x22454b56bc58f8d3d68ae143a9f5ba4209d455db'
  file: contracts/RooStaking.sol
  line: 132
  has: tokenContract.transferFrom(msg.sender, address(this), tokenId);
  says: the NFTs held are users' own, staked from their wallets
  for:
  - whose
- id: signer
  call: '0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1'
  fn: authorizedSigner()(address)
  is: '0xe70c9b6097828280b84cd0109cf4757d437d5137'
  says: the claim signer is set
  for:
  - action
  - what
- id: signer-code
  code: '0xe70c9b6097828280b84cd0109cf4757d437d5137'
  is: empty
  says: the claim signer has no code at the block
  for:
  - notes
- id: owner
  call: '0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1'
  fn: owner()(address)
  is: '0x2749aaa7f3a91fa64ef57dd2a32055757f4dec21'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x2749aaa7f3a91fa64ef57dd2a32055757f4dec21'
  is: 44
  says: the owner is a live account that has sent transactions
  for:
  - evidence-2
  - justification
- id: admin-owner
  call: '0x9b8c73fa7cf85a4c5375812a5dae77612f693d8b'
  fn: owner()(address)
  is: '0x2749aaa7f3a91fa64ef57dd2a32055757f4dec21'
  says: the same account owns the proxy admin
  for:
  - evidence-2
- id: paused
  call: '0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1'
  fn: paused()(bool)
  is: false
  says: claims are open at the block
  for:
  - notes
- id: minter
  call: '0xbb6eeb74377d7ee402adaecb88d7cf9494aa2814'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1'
  is: 0x
  says: Roolah lets this proxy mint
  for:
  - what
- id: joey
  call: '0x9d46c1bfdb45b0e751d70c1baa777536392e215c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1'
  is: 2186
  says: the proxy holds 2,186 staked Joey NFTs
  for:
  - what
  - whose
- id: troop
  call: '0x928f072c009727fbad81bbf3aaa885f9fea65fcf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1'
  is: 2378
  says: the proxy holds 2,378 staked RooTroop NFTs
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cb6e4b9b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RooStaking proxy: mints rewards only on claims signed by the stored signer via plain ecrecover,
    no ERC-1271; owner (live, also owns ProxyAdmin) can setSigner first; unstaking needs no signature. Key-rotation
    notice: INFORMATIONAL (PQ-17). Refuter agreed; whose (users'' staked NFTs) backed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "46ad988d61c4b3c267ed471d863ee33435756296d06861ef73b2baf42a99f93f"
related: []
---

## What happens

RooStaking holds 4,564 staked Joey and RooTroop NFTs and mints Roolah rewards only on an ECDSA signature from its stored claim signer. If that signer's account takes real code, claims stop until the owner sets a new signer. Unstaking needs no signature and keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x22454b56bc58f8d3d68ae143a9f5ba4209d455db#code) recovers each claim with ECDSA and requires the stored signer; setSigner, owner only, replaces it.
- The [owner](https://etherscan.io/address/0x2749aaa7f3a91fa64ef57dd2a32055757f4dec21) can call setSigner and also owns the proxy's admin contract.

## Reviewer notes

### Mechanism

The proxy runs RooStaking. claimRewards and claimAndUnstakeTokens call _extractClaimTransaction (lines 181-189), which recovers the signer of the hashed call data with OpenZeppelin ECDSA and requires it to equal authorizedSigner; _claimRewards (lines 191-204) then checks wallet, expiry and nonce and mints Roolah to the caller. The proxy is a Roolah minter (a mint call from it succeeds at the block). setSigner (line 93-95, onlyOwner) replaces authorizedSigner. unstakeToken (lines 145-154) returns a staked NFT to its staker with no signature, and is not gated by pause. At the block: not paused, authorizedSigner 0xe70c...5137 has no code and nonce 0, owner 0x2749...ec21 has no code and nonce 44 and also owns ProxyAdmin 0x9b8c...8d3d.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _extractClaimTransaction only calls ECDSA recover (lines 181-189).
- Ruled out: a locked exit: unstakeToken and batchUnstakeTokens need no signature, so staked NFTs stay withdrawable; only Roolah reward claims depend on the signer.
- Ruled out: a closed path: the contract is not paused, the signer and the Roolah token are set, and the proxy can still mint Roolah at the block.
- Ruled out: an effect with nobody migrating: the recovery uses the precompile through OpenZeppelin ECDSA with all gas forwarded; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
