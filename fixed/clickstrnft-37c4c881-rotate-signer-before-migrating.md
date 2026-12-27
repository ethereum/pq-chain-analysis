---
id: clickstrnft-37c4c881-rotate-signer-before-migrating
format: 2
title: Clickstr achievement claims stop if the signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims fail only once the signer key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37c4c8817a6f87e6a0984b5e8fd73c9f07f8f849'
  name: ClickstrNFT
  code: verified
  code_url: https://etherscan.io/address/0x37c4c8817a6f87e6a0984b5e8fd73c9f07f8f849#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf55e4fac663ad8db80284620f97d95391ab002ef'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x37c4c8817a6f87e6a0984b5e8fd73c9f07f8f849'
  file: contracts/ClickstrNFT.sol
  line: 143
  has: if (ethSignedHash.recover(signature) != signer) revert InvalidSignature();
  says: claim mints only when the ECDSA-recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recoverbatch
  source: '0x37c4c8817a6f87e6a0984b5e8fd73c9f07f8f849'
  file: contracts/ClickstrNFT.sol
  line: 184
  has: if (ethSignedHash.recover(signatures[i]) != signer) revert InvalidSignature();
  says: claimBatch makes the same check for each tier
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x37c4c8817a6f87e6a0984b5e8fd73c9f07f8f849'
  file: contracts/ClickstrNFT.sol
  lines:
  - 247
  - 250
  has: function setSigner(address _newSigner) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x37c4c8817a6f87e6a0984b5e8fd73c9f07f8f849'
  fn: owner()(address)
  is: '0xf55e4fac663ad8db80284620f97d95391ab002ef'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x37c4c8817a6f87e6a0984b5e8fd73c9f07f8f849'
  fn: signer()(address)
  is: '0xf55e4fac663ad8db80284620f97d95391ab002ef'
  says: the stored signer key is the owner's own account
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0xf55e4fac663ad8db80284620f97d95391ab002ef'
  is: empty
  says: the owner and signer account has no code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xf55e4fac663ad8db80284620f97d95391ab002ef'
  is: 4
  says: the owner and signer account has sent transactions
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
- who: r-37c4c881, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ClickstrNFT: claims need the signature of one stored key; the owner, the same live account, can replace
    it. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim and claimBatch require the recovered signer to equal the stored one; owner and signer are one live account that can set another: PQ-17, covered."
  claims: "1b327dfcad2f5466739ca9bf2892738a123ddb03994b16210d4c66bcbead57ea"
related: []
---

## What happens

This contract mints achievement NFTs to users who submit a claim signed by one stored signer key, checked with ECDSA. If that key's account takes real code, claims fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [claim and claimBatch](https://etherscan.io/address/0x37c4c8817a6f87e6a0984b5e8fd73c9f07f8f849#code) mint only when the ECDSA signer of the claim equals the stored signer.
- [setSigner](https://etherscan.io/address/0x37c4c8817a6f87e6a0984b5e8fd73c9f07f8f849#code) lets the owner replace that key; the owner and the signer are one account without code.

## Reviewer notes

### Mechanism

claim (lines 125-158) checks the tier and that it was not claimed, hashes msg.sender, tier and this address, and reverts unless ECDSA.recover of the eth-signed hash equals the stored signer (line 143); it then marks the claim and mints. claimBatch (lines 165-200) does the same per tier (line 184). ECDSA.recover is OpenZeppelin's, a plain ecrecover with all gas forwarded (ECDSA.sol line 148). setSigner (lines 247-252, onlyOwner, a plain caller check in Ownable lines 63-64) replaces the signer with any non-zero address. At block 26,438,999 signer() and owner() both return 0xf55e4fac663ad8db80284620f97d95391ab002ef, an account without code with nonce 4. If that account takes real code, recover no longer returns it and every claim reverts with InvalidSignature until the owner calls setSigner with a new key; the owner can still call setSigner from its own code, as it is a plain msg.sender check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim and claimBatch compare only the ECDSA-recovered address (lines 143, 184).
- Ruled out: a direct path for the same act: the only mints are in claim and claimBatch (lines 155, 199); the owner has no mint function.
- Ruled out: a break with nobody migrating: the recovery is OpenZeppelin ECDSA.recover with all gas forwarded, no fixed gas amount; the dossier lists no replays.
- Ruled out: a key that is unset or already has code: signer() is 0xf55e...02ef, which has no code and nonce 4 at the block.
- Ruled out: use of the claim path: the dossier records no calls in the 90 days to the block; the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
