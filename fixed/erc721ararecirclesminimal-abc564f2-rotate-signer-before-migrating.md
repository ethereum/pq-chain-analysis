---
id: erc721ararecirclesminimal-abc564f2-rotate-signer-before-migrating
format: 2
title: NFT mint vouchers fail if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mint vouchers stop working once the owner's account takes real code; transferOwnership can hand the
  role over first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabc564f238542769d2bd62cb5f040332560029dd'
  name: ERC721ARareCirclesMinimal
  code: verified
  code_url: https://etherscan.io/address/0xabc564f238542769d2bd62cb5f040332560029dd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call transferOwnership to a key that stays an ordinary account before the owner's account takes real code.
evidence_level: source
checks:
- id: validate
  source: '0xabc564f238542769d2bd62cb5f040332560029dd'
  file: contracts/erc-721a-minimal/Mint721AValidator.sol
  lines:
  - 19
  - 22
  has: ECDSA.recover(encodedHash, signature) == signer,
  says: the voucher signature is recovered with ECDSA and must equal the signer passed in; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xabc564f238542769d2bd62cb5f040332560029dd'
  file: contracts/erc-721a-minimal/ERC721ARareCirclesMinimal.sol
  line: 124
  has: validate(owner(), hash, data.signature);
  says: mintAndTransfer passes the owner as the expected signer of the voucher
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xabc564f238542769d2bd62cb5f040332560029dd'
  file: contracts/erc-721a-minimal/ERC721ARareCirclesMinimal.sol
  line: 136
  has: payable(_merchantTreasury).transfer(payout);
  says: the mint payment is forwarded to the merchant treasury, so the contract itself keeps nothing
  for:
  - notes
- id: rotate
  source: '0xabc564f238542769d2bd62cb5f040332560029dd'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 62
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand the owner role to a new address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xabc564f238542769d2bd62cb5f040332560029dd'
  fn: owner()(address)
  is: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
  says: the owner at the block is 0xcb74...a727d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - action
  - evidence-2
  - what
- id: ownernonce
  nonce: '0xcb74867750e6a2de3fb99d024b21f55f825a727d'
  min: 489
  says: the owner has sent transactions, so it is a live account
  for:
  - evidence-2
- id: paused
  call: '0xabc564f238542769d2bd62cb5f040332560029dd'
  fn: paused()(bool)
  is: 'false'
  says: minting is not paused
  for:
  - what
- id: supply
  call: '0xabc564f238542769d2bd62cb5f040332560029dd'
  fn: totalSupply()(uint256)
  is: '200'
  says: 200 tokens are minted
  for:
  - what
- id: cap
  call: '0xabc564f238542769d2bd62cb5f040332560029dd'
  fn: maxSupply()(uint256)
  is: '1000'
  says: the supply cap is 1,000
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
- who: r-abc564f2, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT mint vouchers fail if the owner''s account takes real code. This NFT collection sells mints against
    vouchers its owner signs with ECDSA. If the owner''s account takes real code, vouchers stop being accepted;
    an EIP-7702 delegation keeps working. Minting is not paused and 200 of 1,000 are minted. Call transferOwnership
    to a key that stays an ordinary account before the owner''s account takes real code. INFORMATIONAL PQ-17 (confirmed),
    kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows whose money
    it is).'
related: []
---

## What happens

This NFT collection sells mints against vouchers its owner signs with ECDSA. If the owner's account takes real code, vouchers stop being accepted; an EIP-7702 delegation keeps working. Minting is not paused and 200 of 1,000 are minted.

## Evidence

- [mintAndTransfer](https://etherscan.io/address/0xabc564f238542769d2bd62cb5f040332560029dd#code) checks the voucher against owner() with ECDSA and has no ERC-1271 path.
- [Ownable](https://etherscan.io/address/0xabc564f238542769d2bd62cb5f040332560029dd#code) lets the owner hand the role over with transferOwnership; the owner is an ordinary account now.

## Reviewer notes

### Mechanism

mintAndTransfer (ERC721ARareCirclesMinimal.sol, lines 106-143) hashes the voucher and calls validate(owner(), hash, data.signature). validate (Mint721AValidator.sol, lines 13-23) requires ECDSA.recover(...) == signer, so the recovered address must be the stored owner. Under EIP-8151 an owner whose account has real code recovers nothing, so every voucher fails and the paid mint reverts. transferOwnership (Ownable.sol, line 62) is onlyOwner and installs a new owner. The owner can still mint directly with mintTo (onlyOwner, line 145), which needs no voucher. The new owner must itself be an account whose signatures still recover.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: validate (lines 13-23) has none.
- Ruled out: owner unset or already a contract: owner() is 0xcb74867750e6a2de3fb99d024b21f55f825a727d, which has no code and a nonce of 489 at the block.
- Ruled out: paused or capped: not paused, 200 of 1,000 minted at the block.
- Ruled out: value at risk: the contract holds 0 ETH; mint payments are forwarded to the treasuries in the same call.
- Ruled out: a call that fails under the change alone: no fixed gas amount appears; the recovery is the library's ecrecover.
- Ruled out: use: the dossier shows one call in the last 90 days (function not identified, no recovery by this address) and 121 recoveries of the owner up to block 15,522,152; neither is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
