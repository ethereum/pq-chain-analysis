---
id: sales-58635162-fixed-signer
format: 2
title: Signed mints of this card sale stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the signed mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  name: sales
  code: verified
  code_url: https://etherscan.io/address/0x58635162ed6a528078bd88537c74b4390cbd8321#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc28e36160fa592bea6ba851c43deae506a5ea1c'
value:
  usd: 78
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new sale with another signer before the signer's account takes real code; no function here replaces
  the key.
evidence_level: source
checks:
- id: verify-call
  source: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  file: contracts/sales.sol
  line: 365
  has: require(verify(info), "Unauthorised access secret");
  says: mint_approved mints only if verify accepts the signature
  for:
  - evidence-2
  - what
- id: cmp
  source: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  file: contracts/ssp/dusty.sol
  lines:
  - 195
  - 196
  has: return signer == recovered;
  says: verify recovers the signer with ecrecover and accepts only the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bytecode-cmp
  bytecode: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  has: 6019546001600160a01b03908116911614
  says: the runtime code compares the recovered address with storage slot 25
  for:
  - evidence-1
  - what
- id: slot-signer
  storage: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  slot: '0x19'
  is: '0x000000000000000000000000669f499e7ba51836bb76f7dd2bc3c1a37a5342d7'
  says: the stored signer is 0x669f499e7ba51836bb76f7dd2bc3c1a37a5342d7
  for:
  - evidence-1
  - what
- id: set-once
  source: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  file: contracts/ssp/dusty.sol
  line: 56
  has: signer = _signer;
  says: the constructor writes the signer
  for:
  - action
  - justification
  - what
- id: no-setsigner
  selector: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  fn: setSigner(address)
  absent: true
  says: there is no setSigner function
  for:
  - action
  - justification
  - what
- id: no-updatesigner
  selector: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  fn: updateSigner(address)
  absent: true
  says: there is no updateSigner function
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - what
- id: window
  source: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  file: contracts/sales.sol
  lines:
  - 366
  - 367
  has: require(block.timestamp < info.end, "sale period over");
  says: the signed mint's time window comes from the signed data
  for:
  - what
- id: signer-eoa
  code: '0x669f499e7ba51836bb76f7dd2bc3c1a37a5342d7'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: permitted
  call: '0xedec929e45e1fc9d151e2dd2c416af4a43075bfa'
  fn: permitted(address)(bool)
  args:
  - '0x58635162ed6a528078bd88537c74b4390cbd8321'
  is: true
  says: the card token lets this sale mint
  for:
  - what
- id: mint-ok
  call: '0xedec929e45e1fc9d151e2dd2c416af4a43075bfa'
  fn: mintCards(uint256,address)()
  args:
  - 1
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  is: ''
  says: the token still mints a card for this sale
  for:
  - what
- id: mint-cap
  call: '0xedec929e45e1fc9d151e2dd2c416af4a43075bfa'
  fn: mintCards(uint256,address)()
  args:
  - 4063
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  reverts_with: This would exceed the number of cards available
  says: the token's supply cap refuses a request for 4,063 cards
  for:
  - what
- id: sale-end
  storage: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  slot: '0x9'
  is: '0x000000000000000000000000000000000000000000000000000000006253a7c0'
  says: the public sale ended on 2022-04-11
  for:
  - what
- id: set-dates
  source: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  file: contracts/sales.sol
  lines:
  - 459
  - 461
  has: function setSaleDates(uint256 start, uint256 end) external onlyAllowed {
  says: the owner or a token-permitted address can set new sale dates
  for:
  - what
- id: owner
  call: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  fn: owner()(address)
  is: '0xbC28e36160fA592BEA6bA851c43Deae506A5ea1C'
  says: the owner is 0xbc28e36160fa592bea6ba851c43deae506a5ea1c
  for:
  - what
- id: owner-eoa
  code: '0xbc28e36160fa592bea6ba851c43deae506a5ea1c'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: tx
  tx: '0xadbf16e97e61d94db15140d5e4ee02e2dbee400c2cb2ae85028536d9d04392e8'
  to: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  ok: true
  says: a mint_approved call to this sale succeeded at block 14,410,587
  for:
  - evidence-2
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x58635162ed6a528078bd88537c74b4390cbd8321'
  is: 43125000000000000
  says: the sale holds 0.043125 WETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x58635162ed6a528078bd88537c74b4390cbd8321'
  is: 0
  says: the sale holds no ETH
  for:
  - whose
- id: retrieve-erc20
  source: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  file: contracts/ssp/recovery.sol
  lines:
  - 16
  - 20
  has: IERC20(_tracker).transfer(msg.sender, amount);
  says: the owner withdraws any ERC-20 the sale holds
  for:
  - whose
- id: split
  source: '0x58635162ed6a528078bd88537c74b4390cbd8321'
  file: contracts/sales.sol
  line: 400
  has: _split(amount);
  says: a signed mint's payment goes straight to the sale's wallets
  for:
  - whose
- id: "who-sends"
  source: "0x58635162ed6a528078bd88537c74b4390cbd8321"
  file: "contracts/sales.sol"
  line: 361
  has: "address from = msg.sender;"
  says: "mint_approved acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-58635162, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-17 as fixed-signer; signer set only in constructor, signed mint
    open.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer fixed: set only in constructor (dusty.sol:56), verify compares ecrecover to slot 25 (dusty.sol:195-196), no setter/1271; token permits 4,062 more mints, path open"
  claims: "722d8cdc91184e17d906e0fd98594b156a00959a8d66aff4f22bf2e7de6174d5"
- who: "reader-41, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer set only in constructor (dusty.sol:56), verify compares ecrecover to slot 25 (195-196), no setter or 1271; path live: token permits mints, userMinted 658 of 5055"
  claims: "a52a695b4debe4332f55615fbadcc6c5a9c60508cff3cb3ffdc6f54f6d3dbac0"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 23 checks re-ran ok; signed mints are a refused act on a fixed signer (no setter); payments go straight to the sale's wallets and the 0.043 WETH held is withdrawn by the owner."
  claims: "9b229032e0e7dee7ddbdda257c9e6a845544bf61c3b13790faeb3ddff9efd709"
related: []
---

## What happens

Signed mints need a signature from one stored signer key that no function replaces. If that account takes real code, they stop. Minters cannot make it vouch; an EIP-7702 delegation keeps working. They are open at the block; the unsigned public sale closed in 2022 and the owner can reopen it.

## Evidence

- [verify](https://etherscan.io/address/0x58635162ed6a528078bd88537c74b4390cbd8321#code) recovers the signer with ecrecover and accepts only the stored signer key.
- [A signed mint](https://etherscan.io/tx/0xadbf16e97e61d94db15140d5e4ee02e2dbee400c2cb2ae85028536d9d04392e8) succeeded in March 2022.

## Reviewer notes

### Mechanism

mint_approved (sales.sol 355-403) sets info.from to the caller and requires verify(info) (dusty.sol 161-196): it hashes the buyer, window, prices, allowance and free flag, recovers with ecrecover (all gas, no fixed amount) and compares with the storage variable signer (slot 25, 0x669f499e7ba51836bb76f7dd2bc3c1a37a5342d7). The constructor writes signer (dusty.sol 56); no function writes it again. The time window comes from the signed data, so the signer can open a new one any time. Guards after the signature: the per-buyer allowance in the signature, the sale's user-mint cap (658 minted), and the token's mintCards, which needs this sale permitted (true) and supply below its cap: a call from this sale mints a card, and one for 4,063 reverts at the cap. Payments are split at once to the wallets (_split); the sale holds 0.043125 WETH that only the owner retrieves (retrieveERC20). mint(), the unsigned full-price sale, needs the sale window (ended 2022-04-11); setSaleDates (owner or a token-permitted address) reopens it. Amended text: minters need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: verify only compares the ecrecover result (dusty.sol 195-196); the code has no isValidSignature selector.
- Ruled out: A rotation setter (the old root issue): no function writes signer; card_with_card's cwc_signer and sale_configuration's _signer are not used by any live function (the card_with_card mints are commented out). The key is fixed, so the root issue is fixed-signer.
- Ruled out: A fixed gas amount: the ecrecover staticcall forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: Path closed: the signer is an account with no code (nonce 5) and the token still accepts mints from this sale at the block.
- Ruled out: A direct replacement: mint() and mintDiscountPresaleWithGalaxis mint without a signature but only in the owner-set sale or presale windows, both closed since 2022, and at fixed prices; they do not replace per-buyer signed allowances.
- Ruled out: Holdings: an ERC-1155 spam token (balance 1) is also held; not described on the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
