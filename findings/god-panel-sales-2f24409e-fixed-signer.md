---
id: god-panel-sales-2f24409e-fixed-signer
format: 2
title: 'GOD Panels sale: its presale signer cannot be replaced, must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f24409edd57d5e01f54b15882768eb3bc2fc39c'
  name: God_Panel_sales
  code: verified
  code_url: https://etherscan.io/address/0x2f24409edd57d5e01f54b15882768eb3bc2fc39c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc28e36160fa592bea6ba851c43deae506a5ea1c'
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the presale signer's account free of real code, or deploy a new sale contract with a new signer before
  it migrates.
evidence_level: source
checks:
- id: mint-approved
  source: '0x2f24409edd57d5e01f54b15882768eb3bc2fc39c'
  file: contracts/God_Panel_sales.sol
  line: 320
  has: require(verify(info), "Unauthorised access secret");
  says: mint_approved mints only when the voucher verifies
  for:
  - what
- id: recover
  source: '0x2f24409edd57d5e01f54b15882768eb3bc2fc39c'
  file: contracts/ssp/dusty.sol
  lines:
  - 193
  - 194
  has: return signer == recovered;
  says: verify recovers the signer with ecrecover and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x2f24409edd57d5e01f54b15882768eb3bc2fc39c'
  file: contracts/ssp/dusty.sol
  line: 56
  has: signer = _signer;
  says: the signer is written in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x2f24409edd57d5e01f54b15882768eb3bc2fc39c'
  slot: 25
  is: '0x000000000000000000000000669f499e7ba51836bb76f7dd2bc3c1a37a5342d7'
  says: the stored signer is 0x669f...42d7
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0x669f499e7ba51836bb76f7dd2bc3c1a37a5342d7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x2f24409edd57d5e01f54b15882768eb3bc2fc39c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x2f24409edd57d5e01f54b15882768eb3bc2fc39c'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - what
- id: used
  tx: '0x257a2d4dda6366a650f9a0306b62dfa7c663dc1517c9b6d47d1bd1aa3b9b8bad'
  to: '0x2f24409edd57d5e01f54b15882768eb3bc2fc39c'
  ok: true
  says: a mint_approved call to this sale succeeded
  for:
  - evidence-2
- id: minted
  storage: '0x2f24409edd57d5e01f54b15882768eb3bc2fc39c'
  slot: 37
  is: '0x00000000000000000000000000000000000000000000000000000000000002e6'
  says: 742 user mints so far
  for:
  - justification
- id: cap
  bytecode: '0x2f24409edd57d5e01f54b15882768eb3bc2fc39c'
  has: 7f0000000000000000000000000000000000000000000000000000000000000dac
  says: the immutable user-mintable cap of 3,500 is in the code
  for:
  - justification
- id: token-mints
  call: '0x66c687c73a1fb42fdf2391fc9da90048189dd97d'
  data: '0x134f33370000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x2f24409edd57d5e01f54b15882768eb3bc2fc39c'
  is: 0x
  says: the GOD Panels token still mints when this sale calls mintCards
  for:
  - justification
- id: "who-sends"
  source: "0x2f24409edd57d5e01f54b15882768eb3bc2fc39c"
  file: "contracts/God_Panel_sales.sol"
  line: 317
  has: "address from = msg.sender;"
  says: "mint_approved acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x2f24409edd57d5e01f54b15882768eb3bc2fc39c"
  file: "contracts/ssp/recovery.sol"
  line: 16
  has: "function retrieveERC20(address _tracker, uint256 amount)"
  says: "only the owner takes out the tokens held"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f24409e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: God_Panel_sales (verified): presale mint vouchers are checked against one stored ECDSA signer set
    only in the constructor (dusty.sol line 56), with no setter; the old note''s replaceable-owner signer was wrong.
    Moved from rotate-signer-before-migrating to fixed-signer; INFORMATIONAL, confirmed; the signed path is still
    open (742 of 3,500 user mints used). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint_approved requires verify (God_Panel_sales.sol:320), which compares ecrecover with signer (dusty.sol:193-194), set only in the constructor (dusty.sol:56); signer 0x669f has no code; cap 742/3,500."
  claims: "bc0ac50d194f36ac8c8d3d5a4fac043d1c74f37203e109158a4a6b9a5b62fb30"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "0c83fa29a63bb70d57e1858c2b4c510c10f8a2d3d0a699e8262b9d09d4e88669"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "9baabdd87d92df0241aaa8c1bb809f30e073e1c8e3766e9c876b6df74286cf6a"
related: []
---

## What happens

This sale mints GOD Panels to a buyer when a voucher signed by one stored key with ECDSA allows it. That key is set once at deployment and no function replaces it. If the signer's account takes real code, signed mints stop. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x2f24409edd57d5e01f54b15882768eb3bc2fc39c#code) compares the ECDSA-recovered address with the stored signer, set only in the constructor.
- [A signed presale mint](https://etherscan.io/tx/0x257a2d4dda6366a650f9a0306b62dfa7c663dc1517c9b6d47d1bd1aa3b9b8bad) through this check succeeded in April 2022.

## Reviewer notes

### Mechanism

mint_approved (God_Panel_sales.sol line 320) requires verify(info) with info.from set to the caller. verify (dusty.sol lines 159-195) hashes the caller, window, prices and allowance, prefixes the Ethereum signed message header, calls ecrecover and returns signer == recovered. The signer variable (slot 25, 0x669f...42d7, an account with no code) is assigned only in dusty's constructor (line 56); no other function in the verified source writes it, and the contract is not a proxy. The voucher carries its own start and end, so the signer can open a new window at any time. Guards read at the block: user-mintable cap 3,500 (immutable) against 742 minted (slot 37); per-address presale limit 5 (slot 11); the GOD Panels token accepts mintCards from this contract (call from the sale address succeeds). The path is open while the signer signs. Amended text: buyers send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither isValidSignature selector, and verify has no code-size branch.
- Ruled out: a setter for the signer: Ownable's transferOwnership changes the owner, not the signer; the owner can only set sale dates, wallets and withdraw. card_with_card keeps its own cwc_signer, but every function that used its verify is commented out.
- Ruled out: a closed path: the cap (742 of 3,500 user mints) and the token's minting permission are open at the block; the vouchers set their own windows.
- Ruled out: a direct path: mint() and mintDiscountPresaleWithGalaxis mint without a signature, but only in sale windows that the owner or permitted addresses set, at the stored prices; they are not the signed allowance.
- Ruled out: a fault usable today: verify binds the voucher to the caller (info.from = msg.sender).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
