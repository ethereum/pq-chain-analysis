---
id: blackisbeautiful-b8ec99b0-fixed-signer
format: 2
title: BlackIsBeautiful mint signer is fixed; do not move its key to real code
status: confirmed
severity: INFORMATIONAL
justification: The signer is a constant and the sale is dormant; its signatures stop counting if that account moves
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8ec99b004b8b7701df6db4f2dc7899505af9d09'
  name: BlackIsBeautiful
  code: verified
  code_url: https://etherscan.io/address/0xb8ec99b004b8b7701df6db4f2dc7899505af9d09#code
  copies: 3
  family: d0d0dc3f9a3bd0f233c7d384facb29e4
  upgradeable: 'no'
  admin: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Keep the allowlist signer''s account a plain key: a constant signer cannot be replaced.'
evidence_level: source
checks:
- id: signer-const
  source: '0xb8ec99b004b8b7701df6db4f2dc7899505af9d09'
  file: BlackIsBeautiful.sol
  line: 58
  has: address public constant ALLOWLIST_SIGNER = 0x8430e0B7be3315735C303b82E4471D59AC152Aa5;
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb8ec99b004b8b7701df6db4f2dc7899505af9d09'
  file: BlackIsBeautiful.sol
  line: 122
  has: return recoverSigner(ethSignedMessageHash, signature) == ALLOWLIST_SIGNER;
  says: the recovered address is compared with the constant
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x8430e0b7be3315735c303b82e4471d59ac152aa5'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - what
- id: sigmode-off
  call: '0xb8ec99b004b8b7701df6db4f2dc7899505af9d09'
  fn: signatureMode()(bool)
  is: false
  says: allowlist signatures are not asked at the block
  for:
  - what
- id: ambassador-off
  call: '0xb8ec99b004b8b7701df6db4f2dc7899505af9d09'
  fn: enableAmbassadorSale()(bool)
  is: false
  says: ambassador sale is disabled at the block
  for:
  - notes
- id: sigmode-setter
  source: '0xb8ec99b004b8b7701df6db4f2dc7899505af9d09'
  file: BlackIsBeautiful.sol
  line: 374
  has: function setSignatureMode(bool _mode) public onlyOwner {
  says: the owner can switch the allowlist back to Merkle proofs
  for:
  - notes
- id: airdrop
  source: '0xb8ec99b004b8b7701df6db4f2dc7899505af9d09'
  file: BlackIsBeautiful.sol
  line: 269
  has: function airdropToAmbassador(uint256 quantity, address recipient) external onlyOwner {
  says: the owner can give ambassadors tokens without a signature
  for:
  - notes
- id: sale-ended
  call: '0xb8ec99b004b8b7701df6db4f2dc7899505af9d09'
  fn: SALE_END_TIMESTAMP()(uint256)
  is: '1660006800'
  says: sale window ended 2022-08-09
  for:
  - justification
  - what
- id: allowlist-sale-off
  call: '0xb8ec99b004b8b7701df6db4f2dc7899505af9d09'
  fn: enableAllowlistSale()(bool)
  is: false
  says: allowlist sale off, so Merkle path is closed until the owner reopens it
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8ec99b0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: card omits dormancy: sale ended 2022-08, allowlist sale off, supply 1 at two blocks;
    what-3/action: Merkle path needs enableAllowlistSale on and new sale times; card implies it is usable now; path-closed:
    not closed, owner is live and can reopen (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter''s three objections resolved in the draft: the card now says the sale ended in August
    2022 and the allowlist sale is off (sale-ended, allowlist-sale-off), drops the claim that the Merkle path is
    usable now, and the action no longer offers it; the owner''s power to reopen is stated. Re-checked with the
    node and accepted by a reviewer model.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant ALLOWLIST_SIGNER (BlackIsBeautiful.sol:58) is compared to the raw ecrecover result (:122) with no ERC-1271 path; the signer is code-free and the dormant state is stated and checked."
  claims: "dbd853ef7afdd25fb1d1c9cee7b0365a5e76b8faef0530322f14beea58e35670"
related: []
---

## What happens

The NFT mint checks allowlist signatures against one fixed signer, an account with no code. Signature minting is off and the sale ended in August 2022; the owner can reopen it. If that account moves to real code, its signatures stop counting and nothing replaces it.

## Evidence

- [ALLOWLIST_SIGNER](https://etherscan.io/address/0xb8ec99b004b8b7701df6db4f2dc7899505af9d09#code) is a constant, and isAllowlisted compares the ecrecover result to it.

## Reviewer notes

### Mechanism

isAllowlisted (BlackIsBeautiful.sol 119-123) recovers the signature with raw ecrecover and compares it to the constant ALLOWLIST_SIGNER (line 58); there is no ERC-1271 path and no setter. It gates allowlistMintNFT only when signatureMode is on (line 180) and ambassadorMintNFT (line 207). The owner can set signatureMode false (setSignatureMode, line 374) and use Merkle proofs, and airdropToAmbassador (line 269) gives ambassadors tokens directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: No fixed gas for ecrecover: the call is a plain Solidity ecrecover.
- Ruled out: Holds no ETH and the owner can reach every non-signature path, so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
