---
id: artversenft-de2fd96e-rotate-signer-before-migrating
format: 2
title: Artverse signed mints stop if the owner's key moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can name another signing key with setAdmin.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde2fd96e07850762f7afab04753efcf2b3831032'
  name: ArtverseNFT
  code: verified
  code_url: https://etherscan.io/address/0xde2fd96e07850762f7afab04753efcf2b3831032#code
  copies: 1
  admin: '0xe8f939b932b84046b6f48a78f348a8a69a2ca745'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Name a separate signing key with setAdmin before moving the owner's account to real code.
evidence_level: source
checks:
- id: mintcall
  source: '0xde2fd96e07850762f7afab04753efcf2b3831032'
  file: contracts/ArtverseNFT.sol
  line: 74
  has: verifyMintParam(allowance, start, end, baseUri, value, signature);
  says: mint checks the signature before minting
  for:
  - what
- id: recover
  source: '0xde2fd96e07850762f7afab04753efcf2b3831032'
  file: contracts/ArtverseNFT.sol
  line: 64
  has: address signer = ECDSA.recover(messageDigest, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xde2fd96e07850762f7afab04753efcf2b3831032'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: compare
  source: '0xde2fd96e07850762f7afab04753efcf2b3831032'
  file: contracts/ArtverseNFT.sol
  line: 65
  has: require(signer == owner() || signer == admin(), 'invalid signature');
  says: only the owner or the stored admin key is accepted
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xde2fd96e07850762f7afab04753efcf2b3831032'
  file: contracts/ArtverseNFT.sol
  line: 77
  has: Address.sendValue(payable(owner()), msg.value);
  says: mint payments go straight to the owner
  for:
  - whose
- id: setadmin
  source: '0xde2fd96e07850762f7afab04753efcf2b3831032'
  file: contracts/ArtverseNFT.sol
  lines:
  - 30
  - 33
  has: function setAdmin(address newAdmin) public virtual onlyOwner {
  says: the owner sets the admin key by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xde2fd96e07850762f7afab04753efcf2b3831032'
  fn: owner()(address)
  is: '0xe8f939b932b84046b6f48a78f348a8a69a2ca745'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owneracct
  code: '0xe8f939b932b84046b6f48a78f348a8a69a2ca745'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
  - what
- id: admin
  call: '0xde2fd96e07850762f7afab04753efcf2b3831032'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the admin key is unset
  for:
  - action
  - evidence-2
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde2fd96e07850762f7afab04753efcf2b3831032'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: verify-first
  source: '0xde2fd96e07850762f7afab04753efcf2b3831032'
  file: contracts/ArtverseNFT.sol
  lines:
  - 73
  - 75
  has: verifyMintParam(allowance, start, end, baseUri, value, signature);
  says: mint checks the signature before and regardless of the value branch
  for:
  - what
- id: safemint
  source: '0xde2fd96e07850762f7afab04753efcf2b3831032'
  file: contracts/ArtverseNFT.sol
  line: 35
  has: function safeMint(address to, string memory uri) public onlyOwner {
  says: the owner can mint without a signature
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
- who: r-de2fd96e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/what-1/what-2: not only paid mints stop; mint() checks the signature unconditionally (lines
    73-75), so every signed mint, free or paid, stops; say ''signed mints''.; what-2: the owner can still mint directly
    without a signature via safeMint (lines 35-40); the card should say so. (the card was edited after this answer)'
- who: reader-115, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ArtverseNFT: every mint checks an ECDSA signature recovered to owner() or admin(), no ERC-1271
    path; admin is unset, so only the owner signs. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks
    only if the owner''s account takes real code, and the owner (live, no code) can name another key with setAdmin.
    Corrections from the refuter: the title and What happens now say signed mints (free ones too, since the check
    runs before the payment branch), not paid mints, and say the owner can still mint directly with safeMint.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyMintParam (ArtverseNFT.sol:61-71) accepts only owner() or admin() via ECDSA.recover; node shows owner without code, admin() zero, and setAdmin (line 30) is onlyOwner"
  claims: "9490cdcf3e5b4d18c1bfa26d823450aa6c6b0c97a74f9819203b4cefef1dfd73"
related: []
---

## What happens

Every Artverse mint needs an ECDSA signature from the owner or the admin key; the admin key is unset, so only the owner signs. If the owner's account takes real code, signed mints stop until it names another key, though the owner can still mint directly; an EIP-7702 delegation keeps working.

## Evidence

- [verifyMintParam](https://etherscan.io/address/0xde2fd96e07850762f7afab04753efcf2b3831032#code) recovers the signer with ECDSA and accepts only owner() or admin().
- The [owner](https://etherscan.io/address/0xe8f939b932b84046b6f48a78f348a8a69a2ca745) is an account without code, the admin key is unset, and setAdmin lets the owner set one.

## Reviewer notes

### Mechanism

mint (lines 73-84) calls verifyMintParam (lines 61-71), which builds a text message from the caller, allowance, token-id window, base URI and price, hashes it with the Ethereum signed-message prefix, recovers the signer with OpenZeppelin ECDSA.recover (plain ecrecover, no ERC-1271) and requires it to equal owner() or admin(). The payment goes straight to owner() (line 77). setAdmin (lines 30-33, onlyOwner) sets the admin key; transferOwnership replaces the owner. Both are direct calls, so an owner whose account has real code can still call them and restore the signed mint with a new ECDSA key. At the block the owner is an account with no code (nonce 2), admin() is zero, and the token counter (slot 9) is 8: tokens 0 to 7 exist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: verifyMintParam has none, and ECDSA.recover calls ecrecover only (ECDSA.sol line 157).
- Ruled out: a direct path that replaces the signed mint: safeMint (line 35) lets the owner mint without a signature, but a buyer's paid mint through mint needs the signature.
- Ruled out: unused implementation: the address is not a proxy and has its own state (owner set, eight tokens minted).
- Ruled out: a fault with nobody migrating: the recovery uses ecrecover with all gas forwarded by Solidity, no fixed gas amount; the dossier has no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
