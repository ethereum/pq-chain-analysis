---
id: invitetoken-374655c6-rotate-signer-before-migrating
format: 2
title: InviteToken's signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures stop counting if the signer's account takes real code; the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x374655c61a27d90a7e4598d4b5daa10cf87c493f'
  name: InviteToken
  code: verified
  code_url: https://etherscan.io/address/0x990eb97fb8d937fc8f0450e4589ca74fcf2b5f4a#code
  proxy_of: '0x990eb97fb8d937fc8f0450e4589ca74fcf2b5f4a'
  copies: 2
  family: 0c8b207673d4cb9c24f2551cf8d7dade
  upgradeable: 'yes'
  admin: '0x390a8b094a06ec0b9b7f15eeb05dc4a50e28a0af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0x990eb97fb8d937fc8f0450e4589ca74fcf2b5f4a'
  file: src/InviteToken.sol
  line: 188
  has: address signer = ECDSA.recover(
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x990eb97fb8d937fc8f0450e4589ca74fcf2b5f4a'
  file: src/InviteToken.sol
  line: 205
  has: if (signer != InviteTokenStorage.layout()._trustedSigner) {
  says: the recovered address is compared with the stored trusted signer and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x990eb97fb8d937fc8f0450e4589ca74fcf2b5f4a'
  file: src/InviteToken.sol
  lines:
  - 253
  - 255
  has: function setTrustedSigner(address newSigner) external onlyOwner {
  says: the owner replaces the trusted signer
  for:
  - evidence-2
  - justification
- id: soldout
  source: '0x990eb97fb8d937fc8f0450e4589ca74fcf2b5f4a'
  file: src/InviteToken.sol
  line: 277
  has: return totalSupply() + amount > MAX_SUPPLY;
  says: a mint of any amount reverts once the supply has reached the maximum
  for:
  - what
- id: signer
  call: '0x374655c61a27d90a7e4598d4b5daa10cf87c493f'
  fn: trustedSigner()(address)
  is: '0x8241eCF45491b73F57aB026bd9DC910Aa512739E'
  says: the stored trusted signer at the block
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x8241ecf45491b73f57ab026bd9dc910aa512739e'
  is: empty
  says: the trusted signer holds no code at the block, so its signatures count today
  for:
  - what
- id: owner
  call: '0x374655c61a27d90a7e4598d4b5daa10cf87c493f'
  fn: owner()(address)
  is: '0x390a8b094a06ec0b9b7f15eeb05dc4a50e28a0af'
  says: the owner at the block is a live contract account
  for:
  - evidence-2
  - justification
- id: safe-version
  call: '0x390a8b094a06ec0b9b7f15eeb05dc4a50e28a0af'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner answers like a Safe 1.3.0
  for:
  - evidence-2
- id: threshold
  call: '0x390a8b094a06ec0b9b7f15eeb05dc4a50e28a0af'
  fn: getThreshold()(uint256)
  is: '2'
  says: the Safe needs two owner approvals
  for:
  - evidence-2
  - justification
- id: supply
  call: '0x374655c61a27d90a7e4598d4b5daa10cf87c493f'
  fn: totalSupply()(uint256)
  is: '512'
  says: 512 tokens are minted at the block
  for:
  - what
- id: maxsupply
  call: '0x374655c61a27d90a7e4598d4b5daa10cf87c493f'
  fn: MAX_SUPPLY()(uint256)
  is: '512'
  says: the maximum supply is 512
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-374655c6, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: InviteToken''s signer key must be replaced before its account takes real code. InviteToken mints
    to buyers who bring a signature from one stored signer key, recovered with ECDSA. If the signer''s account took
    real code, its signatures would stop counting; an EIP-7702 delegation keeps working. All 512 invite tokens are
    already minted, so a signed mint reverts as sold out today. INFORMATIONAL PQ-17 (confirmed), kept from the old
    entry. Refuter agree.'
related: []
---

## What happens

InviteToken mints to buyers who bring a signature from one stored signer key, recovered with ECDSA. If the signer's account took real code, its signatures would stop counting; an EIP-7702 delegation keeps working. All 512 invite tokens are already minted, so a signed mint reverts as sold out today.

## Evidence

- [_validateMintWithSig](https://etherscan.io/address/0x990eb97fb8d937fc8f0450e4589ca74fcf2b5f4a#code) recovers the signer with ECDSA and reverts unless it is the stored trusted signer.
- [setTrustedSigner](https://etherscan.io/address/0x990eb97fb8d937fc8f0450e4589ca74fcf2b5f4a#code) lets the owner, a Safe multisig with threshold 2, replace the stored signer.

## Reviewer notes

### Mechanism

mintWithSig (InviteToken.sol 158-185) calls _validateMintWithSig (187-213), which recovers the signer of the mint message with OpenZeppelin ECDSA.recover (188-202) and reverts InvalidSigner unless it equals the stored _trustedSigner (205). There is no ERC-1271 branch. setTrustedSigner (253-255) is onlyOwner; the owner at the block is a Safe 1.3.0 with threshold 2. The signer is a plain account that has never sent a transaction (nonce 0), so it is presumed live. mintWithSig also needs notSoldOut, and totalSupply equals MAX_SUPPLY (512) at the block. Who holds the signer key is not shown by the code or the chain, so the action is left empty.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _validateMintWithSig has none (lines 187-213).
- Ruled out: a closed path: the sale is sold out, but the owner Safe can upgrade the proxy (upgradeTo, _authorizeUpgrade onlyOwner, lines 290-297), so it is not closed for good.
- Ruled out: a direct path: adminMint (218-223) lets the owner mint without a signature, but it is also stopped by notSoldOut; it does not replace the signed mint for buyers.
- Ruled out: a failure under the change with nobody migrating: no gas amount is set around the recovery, and the one call in the 90 days (a transaction to another account) made no recovery at this address.
- Ruled out: the other address running the same code: not read here; each copy is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
