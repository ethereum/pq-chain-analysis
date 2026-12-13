---
id: karagacha-f220db48-rotate-signer-before-migrating
format: 2
title: KaraGacha minting stops if its whitelist signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting needs a signature from a stored whitelist signer; the owner can replace that key before it
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  name: KaraGacha
  code: verified
  code_url: https://etherscan.io/address/0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x698282ec628c1c007b3773da9cd15434f8e1c6fb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 90
impact: liveness
action: Replace the whitelist signer with setWhitelistSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: signer-cmp
  source: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  file: contracts/Whitelist.sol
  lines:
  - 19
  - 20
  has: getSigner(msg.sender, _signedQty, _nonce, _signature) == whitelistSigner
  says: the mint check compares the recovered address with the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  file: contracts/Whitelist.sol
  line: 45
  has: return ECDSA.recover(digest, _signature);
  says: the voucher is recovered with ECDSA only, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  file: contracts/Whitelist.sol
  lines:
  - 30
  - 32
  has: function setWhitelistSigner(address _address) external onlyOwner
  says: only the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  fn: whitelistSigner()(address)
  is: '0xb403630fE8FBAa09509fA1EdF9D55AbA4152923f'
  says: the stored signer is set to this address at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xb403630fe8fbaa09509fa1edf9d55aba4152923f'
  is: empty
  says: the stored signer is an account with no code at the block
  for:
  - what
- id: owner
  call: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  fn: owner()(address)
  is: '0x698282ec628C1C007b3773DA9cD15434f8E1c6fb'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x698282ec628c1c007b3773da9cd15434f8e1c6fb'
  is: contract
  says: the owner is a deployed contract, not an empty address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-modifier
  source: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  file: contracts/Karafuru3d.sol
  lines:
  - 197
  - 206
  has: isSenderWhitelisted(_signedQty, _nonce, _signature)
  says: publicSalesMint carries the whitelist signature modifier
  for:
  - what
- id: cap-require
  source: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  file: contracts/Karafuru3d.sol
  lines:
  - 139
  - 146
  has: DASalesMintedQty + privateSalesMintedQty + publicSalesMintedQty + GIFT_MAX_QTY < TOTAL_MAX_QTY
  says: every sale mint needs the minted counters plus the gift allowance below the cap
  for:
  - what
- id: da-minted
  call: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  fn: DASalesMintedQty()(uint256)
  is: 4000
  says: the DA sale minted 4,000 tokens
  for:
  - what
- id: private-minted
  call: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  fn: privateSalesMintedQty()(uint256)
  is: 3753
  says: the private sale minted 3,753 tokens
  for:
  - what
- id: public-minted
  call: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  fn: publicSalesMintedQty()(uint256)
  is: 373
  says: the public sale minted 373 tokens
  for:
  - what
- id: gift-max
  call: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  fn: GIFT_MAX_QTY()(uint256)
  is: 7429
  says: the gift allowance counted by the supply check is 7,429
  for:
  - what
- id: total-max
  call: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  fn: TOTAL_MAX_QTY()(uint256)
  is: 15555
  says: the collection's cap is 15,555 tokens
  for:
  - what
- id: supply
  call: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  fn: totalSupply()(uint256)
  is: 15555
  says: 15,555 tokens exist at the block
  for:
  - what
- id: gift-setter
  source: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  file: contracts/Karafuru3d.sol
  lines:
  - 247
  - 249
  has: function changeGiftAmount(uint256 giftAmount) external onlyOwner
  says: the owner can lower the gift allowance with changeGiftAmount
  for:
  - evidence-2
  - what
- id: sales-open
  source: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  file: contracts/PublicSalesActivation.sol
  lines:
  - 16
  - 19
  has: publicSalesStartTime > 0 && block.timestamp >= publicSalesStartTime
  says: a public sale window never closes once its start is set
  for:
  - what
- id: sales-start
  call: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  fn: publicSalesStartTime()(uint256)
  is: 1652882400
  says: public sales started in 2022 and their window is open at the block
  for:
  - what
- id: ecrecover-zero
  source: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 171
  has: if (signer == address(0))
  says: a recovery that gives nothing is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 102
  - 106
  has: _throwError(error);
  says: recover reverts on that error instead of returning an address
  for:
  - what
- id: ecrecover-call
  source: '0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the precompile is called with no gas amount in the source
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f220db48, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KaraGacha''s three sale mints run Whitelist.isSenderWhitelisted, which recovers the voucher with
    ECDSA and requires the stored whitelistSigner, with no ERC-1271 branch; setWhitelistSigner (onlyOwner) replaces
    the key and the owner is a live 1.4.1 Safe (threshold 1, two EOA owners), so the signer rotates before its account
    takes real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). Dormant, not closed: 4,000 DA + 3,753
    private + 373 public + GIFT_MAX_QTY 7,429 = 15,555 = TOTAL_MAX_QTY, but changeGiftAmount (onlyOwner) lowers
    the gift allowance and the public window never closes once its start is set. The stored signer 0xb403630f has
    no code and no transactions. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the whitelist check compares an ECDSA recovery with a stored signer a live Safe replaces, the cap is at its maximum but changeGiftAmount reopens it, and no ERC-1271 path exists."
  claims: "e2566515b1d481a506462b3118a9287e0162575a3f4fb079f7b86cbf0ba10cd8"
related: []
---

## What happens

Minting an NFT here needs an ECDSA signature from a stored whitelist signer. All 15,555 tokens are minted, so minting reverts now; the owner can lower the gift allowance to reopen it. If that signer's account takes real code first, no buyer can mint until the owner sets a new signer.

## Evidence

- The [verified source](https://etherscan.io/address/0xf220db48f0d3ca8a9833e0353e7497dbceae7ac6#code) recovers each mint voucher with ECDSA and requires the result to equal the stored whitelist signer.
- The [owner](https://etherscan.io/address/0x698282ec628c1c007b3773da9cd15434f8e1c6fb#code), a contract, can set that signer with setWhitelistSigner and lower the gift allowance with changeGiftAmount.

## Reviewer notes

### Mechanism

Whitelist.isSenderWhitelisted (Whitelist.sol 13-24) runs on DASalesMint, privateSalesMint and publicSalesMint (Karafuru3d.sol 135, 174, 205). It requires getSigner(msg.sender, _signedQty, _nonce, _signature) == whitelistSigner, and getSigner (34-46) returns ECDSA.recover of the EIP-712 digest, with no ERC-1271 branch. setWhitelistSigner (30-32, onlyOwner) replaces the key; owner() at the block is 0x698282ec628c1c007b3773da9cd15434f8e1c6fb, a 1.4.1 Safe with threshold 1 and two owners. OpenZeppelin's ECDSA.tryRecover returns (address(0), InvalidSignature) when ecrecover gives nothing (ECDSA.sol 169-171), and recover reverts with 'ECDSA: invalid signature' (23-27, 102-106), so a signer with real code makes every sale mint revert. State at the block: public sales started 2022-05-18 and the window stays open once its start is set (PublicSalesActivation 16-19); the DA and private windows ended in 2022. The collection is fully minted: 4,000 DA + 3,753 private + 373 public + GIFT_MAX_QTY 7,429 = 15,555 = TOTAL_MAX_QTY, so the supply require fails, and changeGiftAmount (247-249, onlyOwner) lowers the gift allowance and opens minting again. whitelistSigner is 0xb403630fe8fbaa09509fa1edf9d55aba4152923f, an account with no code and no transactions. This address is not a proxy, runs its own code and is in use: the dossier's 90-day read counts 90 calls to it, the last at block 26,411,370.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: getSigner returns ECDSA.recover and no isValidSignature is called (Whitelist.sol 34-46).
- Ruled out: the key unset or already a contract: whitelistSigner() is 0xb403630fe8fbaa09509fa1edf9d55aba4152923f at the block, an account with no code and no transaction, so the comparison is live.
- Ruled out: the setter unreachable: setWhitelistSigner is onlyOwner and owner() is a deployed 1.4.1 Safe with threshold 1, so a live key can replace the signer.
- Ruled out: the signed path closed for good: minting is at the cap, but changeGiftAmount can lower GIFT_MAX_QTY and the public window never closes once set, so a live key reopens it; the card states the dormancy.
- Ruled out: a direct mint without the signature: gift() is onlyOwner (Karafuru3d.sol 228) and the three sale functions all carry the whitelist modifier.
- Ruled out: a rated gas fault on the recovery: the source calls ecrecover with no gas amount (ECDSA.sol 169), and the study's record holds no replay of this address that fails under the change.
- Ruled out: a signature another party already holds and the contract checks later: the voucher is checked in the same call that mints, so this is a notice, not a rated re-check.
- Ruled out: another copy of this code: the family holds this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
