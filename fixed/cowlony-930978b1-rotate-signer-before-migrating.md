---
id: cowlony-930978b1-rotate-signer-before-migrating
format: 2
title: Cowlony allowlist mints would refuse a signer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves to real code; the owner can set a new signer for a sale with
  addSale.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  name: Cowlony
  project: cowlony-org
  code: verified
  code_url: https://etherscan.io/address/0x930978b16c311fa4a5b41bbca6814078b26908c9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7159ebe5f711d1a131283cf6aeff8ca1fd6e8004'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace a sale's signer with addSale before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  file: contracts/AllowlistSale.sol
  lines:
  - 126
  - 134
  has: ).recover(signature);
  says: the signature is recovered with ECDSA and compared with the stored signer, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: verifykey
  source: '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  file: contracts/AllowlistSale.sol
  lines:
  - 80
  - 84
  has: checkSignature(sale.signer, msg.sender, saleKey)
  says: a sale that is not public requires a signature from the sale's stored signer
  for:
  - evidence-1
  - what
- id: addsale
  source: '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  file: contracts/Cowlony.sol
  lines:
  - 68
  - 75
  has: address signer, bool checkUsedKeys) external onlyOwner {
  says: addSale stores a new signer for a sale id and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  fn: owner()(address)
  is: '0x7159EbE5F711D1A131283cF6AeFF8Ca1fD6E8004'
  says: the owner is 0x7159...8004
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x7159ebe5f711d1a131283cf6aeff8ca1fd6e8004'
  is: empty
  says: the owner account has no code, so it can send transactions
  for:
  - action
  - evidence-2
  - justification
- id: sale1
  call: '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  fn: saleConfig(uint256)(uint256,uint256,uint256,uint256,address,bool,bool,bool)
  args:
  - 1
  is:
  - 1655913600
  - 1655917200
  - 20000000000000000
  - 5
  - '0xe12e7B6DDA6bC392b8441240459f7960E016D7Cb'
  - false
  - false
  - true
  says: sale 1 has a signer and ended at 1655917200 (22 June 2022)
  for:
  - what
- id: sale42
  call: '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  fn: saleConfig(uint256)(uint256,uint256,uint256,uint256,address,bool,bool,bool)
  args:
  - 42
  is:
  - 1655895600
  - 1655906400
  - 20000000000000000
  - 5
  - '0x83C6A23e0bBB11C17cC25dA0F5e3B36D64470deb'
  - false
  - false
  - true
  says: the test sale 42 has a signer and ended at 1655906400 (22 June 2022)
  for:
  - what
- id: sale3
  call: '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  fn: saleConfig(uint256)(uint256,uint256,uint256,uint256,address,bool,bool,bool)
  args:
  - 3
  is:
  - 1656090000
  - 1656104400
  - 0
  - 1
  - '0x842404201Be7CC0bc01f2afe9aF49dFe1A70Bf64'
  - false
  - true
  - false
  says: sale 3 is marked as not existing, so it is removed
  for:
  - what
- id: ts
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is 1794969479, years after every sale ended
  for:
  - what
- id: supply
  call: '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  fn: totalSupply()(uint256)
  is: 4998
  says: total supply is 4998
  for:
  - what
- id: cap
  call: '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  fn: COLLECTION_SIZE()(uint256)
  is: 4998
  says: the collection cap is 4998
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: team
  source: '0x930978b16c311fa4a5b41bbca6814078b26908c9'
  file: contracts/Cowlony.sol
  line: 2
  has: '// Creator: https://github.com/cowlony-org'
  says: the source names its creator, the cowlony-org GitHub organisation
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-930978b1, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Cowlony allowlist mints would refuse a signer whose account takes real code. Cowlony checks an allowlist
    mint against an ECDSA signature from the signer stored for that sale. A signer whose account takes real code
    stops counting; an EIP-7702 delegation keeps working. No signed sale is open and supply is at its cap, so this
    waits until the owner opens a new sale. Replace a sale''s signer with addSale before that signer''s account
    moves to real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 2 of contracts/Cowlony.sol in the verified source reads \"// Creator: https://github.com/cowlony-org\"."
  claims: "8828ee085fd53af77adf539dee1eea925780c186d9ad1186bb8e38c42b0adeda"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cowlony-org: Cowlony.sol:2 reads \"// Creator: https://github.com/cowlony-org\"; all 13 checks and the header facts hold on the node"
  claims: "778284c03fa3426cda7393f32162dfca585c2b1f6749b44ebc63567a08b61779"
related: []
---

## What happens

Cowlony checks an allowlist mint against an ECDSA signature from the signer stored for that sale. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. No signed sale is open and supply is at its cap, so this waits until the owner opens a new sale.

## Evidence

- [checkSignature](https://etherscan.io/address/0x930978b16c311fa4a5b41bbca6814078b26908c9#code) recovers the signer with ECDSA and compares it with the one stored for the sale.
- [addSale](https://etherscan.io/address/0x930978b16c311fa4a5b41bbca6814078b26908c9#code) lets the owner, an account without real code, store a new signer for a sale.

## Reviewer notes

### Mechanism

allowlistMint (Cowlony.sol 125-129) calls verify, which calls verifySaleKey (AllowlistSale.sol 80-89). For a sale that is not public it requires checkSignature(sale.signer, msg.sender, saleKey), which compares the stored sale.signer with ECDSA recover of the hash of the sender (lines 126-134); there is no ERC-1271 path. The signer lives in saleConfig[id]; addSale (onlyOwner, Cowlony.sol 68-87) overwrites it. The owner is an account without real code at the block. At the block sales 1 and 42 hold a signer but ended in June 2022, sale 3 is removed, sale 2 is public (no signer) and totalSupply equals COLLECTION_SIZE (4998).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: checkSignature has none (AllowlistSale.sol 126-134).
- Ruled out: closed for good: a live owner can call addSale, and burn (ERC721ABurnable.sol 22-24) lowers totalSupply; COLLECTION_SIZE is only lowered by burnUnsoldCows.
- Ruled out: the three stored signers (0xe12e..., 0x8424..., 0x83c6...) are accounts without code at the block; the dossier shows 2022 recoveries of two of them in calls to this address.
- Ruled out: a direct path: the public sale 2 mints with no signature, so a signed mint is not the only way in once supply frees.
- Team: line 2 of contracts/Cowlony.sol in the verified source reads "// Creator: https://github.com/cowlony-org".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
