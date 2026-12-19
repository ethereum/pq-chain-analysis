---
id: emrecruit-5c38df0c-rotate-signer-before-migrating
format: 2
title: EMRecruit free mints and level-ups stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  name: EMRecruit
  code: verified
  code_url: https://etherscan.io/address/0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd7623fe8a86cca808978bc4750eff42e6b81a73f'
value:
  usd: 25
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Set a new key with setSystemSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  file: contracts/EMRecruit.sol
  line: 56
  has: address signer = _msgHash.toEthSignedMessageHash().recover(_signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  file: contracts/EMRecruit.sol
  line: 57
  has: require(signer == _signer, "INVALID_SIGNATURE");
  says: the recovered address must equal the given signer
  for:
  - evidence-1
  - what
- id: mint-sig
  source: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  file: contracts/EMRecruit.sol
  lines:
  - 148
  - 153
  has: onlyValidSignature(_msgHash, _signature, systemSigner)
  says: safeMint, the free mint, needs a signature from systemSigner
  for:
  - evidence-1
  - what
- id: level-sig
  source: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  file: contracts/EMRecruit.sol
  lines:
  - 197
  - 202
  has: onlyValidSignature(_msgHash, _signature, systemSigner)
  says: levelUp, the free level-up, needs a signature from systemSigner
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  slot: 17
  is: '0x00000000000000000001a9ba1a9468f329ecfefea5b298c0ee42f99285d90404'
  says: the stored systemSigner is 0xa9ba1a9468f329ecfefea5b298c0ee42f99285d9 (packed with the level settings and
    the reveal flag)
  for:
  - what
- id: signer-code
  code: '0xa9ba1a9468f329ecfefea5b298c0ee42f99285d9'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: setter
  source: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  file: contracts/EMRecruit.sol
  lines:
  - 282
  - 284
  has: function setSystemSigner(address _systemSigner) public onlyOwner nonReentrant {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  fn: owner()(address)
  is: '0xd7623fe8a86cca808978bc4750eff42e6b81a73f'
  says: the owner that can call setSystemSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xd7623fe8a86cca808978bc4750eff42e6b81a73f'
  is: 278
  says: the owner is an account that has sent transactions
  for:
  - evidence-2
  - justification
- id: paused
  call: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so the signed functions are open
  for:
  - notes
- id: supply
  call: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  fn: totalSupply()(uint256)
  is: 2845
  says: 2,845 tokens exist, below the 3,000 cap that safeMint checks
  for:
  - notes
- id: buy
  source: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  file: contracts/EMRecruit.sol
  lines:
  - 165
  - 178
  has: function buyRecuit(uint256 _quatity)
  says: buyRecuit mints for payment without a signature
  for:
  - what
- id: payfor
  source: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  file: contracts/EMRecruit.sol
  lines:
  - 211
  - 222
  has: function payForlevelUp(uint256 _tokenId, uint8 _level)
  says: payForlevelUp raises a level for payment without a signature
  for:
  - what
- id: withdraw
  source: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  file: contracts/EMRecruit.sol
  lines:
  - 318
  - 323
  has: function withdraw() public onlyOwner {
  says: the ETH the contract holds is sale proceeds the owner withdraws
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  is: 13800000000000000
  says: the contract holds 0.0138 ETH
  for:
  - whose
- id: past-use
  tx: '0xfc05ec15bf047e8f3d554730196e150136a926aebb165c7f00020e7ff9995667'
  to: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  ok: true
  says: a safeMint with a signature from the stored signer succeeded
  for:
  - notes
- id: vip-period
  call: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  fn: vipMintingPeriod()(uint256)
  is: 1
  says: the VIP window lasts one second, so vipSale is closed at the block
  for:
  - what
- id: vip-setters
  source: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  file: contracts/EMRecruit.sol
  lines:
  - 286
  - 292
  has: function setVipMintingPeriod(uint256 _period) public onlyOwner nonReentrant {
  says: the owner can reopen the VIP window
  for:
  - what
- id: vip-sig
  source: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  file: contracts/EMRecruit.sol
  lines:
  - 181
  - 187
  has: onlyValidSignature(_msgHash, _signature, systemSigner)
  says: vipSale, a payable mint, needs the systemSigner signature
  for:
  - what
- id: vip-start
  call: '0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75'
  fn: vipSaleStartTime()(uint256)
  is: 1660481049
  says: the VIP sale started in 2022
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c38df0c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''Paid mints need no signature'' is false: vipSale is a paid mint that requires the signer
    (window closed now, owner can reopen it); say the open paid mint buyRecuit and payForlevelUp need none, and
    name vipSale as a closed signed path (the card was edited after this answer)'
- who: reader-45, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EMRecruit: free mints, free level-ups and the paid VIP mint require OpenZeppelin ECDSA 4.7.0
    recovery of the stored signer, no ERC-1271; the owner replaces it with setSystemSigner. LOW to INFORMATIONAL
    migration notice (PQ-17). Correction on the refuter''s objection: the card said paid mints need no signature,
    but vipSale is paid and signed (closed now, owner can reopen); the card now names vipSale and says only buyRecuit
    and payForlevelUp are unsigned.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint, levelUp and vipSale require the stored signer via ECDSA (mint-sig, level-sig, vip-sig); buyRecuit and payForlevelUp need none (buy, payfor); owner resets (setter)"
  claims: "3d4ed939072a1aba59e626dce1e630d0f6842f3bb1326373fd25410922f2d2a7"
related: []
---

## What happens

EMRecruit gives free mints and free level-ups to callers who bring an ECDSA signature from one stored signer key. If that key moves to real code, both stop until the owner sets a new key, as does the paid VIP mint, closed now but reopenable. buyRecuit and payForlevelUp need no signature.

## Evidence

- [safeMint and levelUp](https://etherscan.io/address/0x5c38df0cba8dcd7250a14cd2fefaa4c452c74e75#code) recover the signature with ECDSA and require the stored signer; no ERC-1271 path exists.
- The [owner](https://etherscan.io/address/0xd7623fe8a86cca808978bc4750eff42e6b81a73f) can replace the signer key with setSystemSigner.

## Reviewer notes

### Mechanism

onlyValidSignature (EMRecruit.sol lines 55-58) recovers the signature over the eth-signed hash with OpenZeppelin ECDSA 4.7.0 (recover only, no ERC-1271 step at all) and requires it to equal systemSigner. safeMint (line 152) and levelUp (line 201) use it with systemSigner; vipSale (line 186) too. systemSigner is a private variable packed in storage slot 17 (ERC721A 4.2.0 slots 0-7, Ownable+Pausable slot 8, ReentrancyGuard 9, then the contract's own): it holds 0xa9ba1a9468f329ecfefea5b298c0ee42f99285d9, the address the 2023 safeMint transaction recovered; that account has no code and nonce 0. setSystemSigner (lines 282-284, onlyOwner) replaces it; the owner 0xd7623f...a73f is an EOA with nonce 278. At the block the contract is not paused, totalSupply is 2,845 below the 3,000 cap, so safeMint and levelUp are live; vipSale is closed because vipMintingPeriod is 1 second, which the owner can change (setVipMintingPeriod, setVipSaleStartTime).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: onlyValidSignature has none (lines 55-58), and OpenZeppelin ECDSA 4.7.0 recover never asks a contract.
- Ruled out: a paused or sold-out contract: paused() is false and totalSupply() is 2,845 below the 3,000 cap at the block.
- Ruled out: a direct call by the key holder for the same act (patterns.md step 3, PQ-19): the signer key is not the owner and has sent no transaction; free mint and free level-up have no direct call. Paid buyRecuit and payForlevelUp, and the owner's safeMintByOwner and levelUpByOwner, do related acts without a signature.
- Ruled out: a failure with nobody migrating: the recovery goes through OpenZeppelin's ecrecover call with all gas, no fixed gas amount; no replays are listed in the dossier.
- Ruled out: a signature held and acted on later (PQ-15): each signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
