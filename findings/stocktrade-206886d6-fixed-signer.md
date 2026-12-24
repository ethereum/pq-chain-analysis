---
id: stocktrade-206886d6-fixed-signer
format: 2
title: Stock trading stops if its price signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the sale of their stock tokens and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096'
  name: StockTrade
  code: verified
  code_url: https://etherscan.io/address/0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 13
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the price signer's account free of real code, or deploy a new trading contract with a new key and move
  users first.
evidence_level: source
checks:
- id: recover
  source: '0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096'
  file: contracts/swisscheese/trade/StockTrade.sol
  lines:
  - 202
  - 203
  has: ).toEthSignedMessageHash().recover(signature) ==
  says: the signature is recovered with ECDSA and must equal signerWalletAddress
  for:
  - evidence-1
  - justification
  - what
- id: buysell
  source: '0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096'
  file: contracts/swisscheese/trade/StockTrade.sol
  lines:
  - 274
  - 284
  has: validateSignature(
  says: sellStock, like buyStock at line 228, runs the validateSignature modifier
  for:
  - evidence-1
  - what
- id: setonce
  source: '0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096'
  file: contracts/swisscheese/trade/StockTrade.sol
  line: 54
  has: signerWalletAddress = initialSignerWalletAddress;
  says: the constructor writes the signer; no other line assigns it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096'
  fn: signerWalletAddress()(address)
  is: '0x0acbf91e8ec7c00fff8ded25381c9d85e7141065'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x0acbf91e8ec7c00fff8ded25381c9d85e7141065'
  is: empty
  says: the signer's account has no code at the block, so it signs today
  for:
  - action
  - what
- id: tx
  tx: '0x7be75d6a4f189aae1ac7e6d5b247c99a47260ae75f49c13ad89cf32f2ca4ceca'
  to: '0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096'
  ok: true
  says: a buyStock call to this contract succeeded
  for:
  - evidence-3
- id: signerthen
  storage: '0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096'
  slot: '0x2'
  is: '0x0000000000000000000000000acbf91e8ec7c00fff8ded25381c9d85e7141065'
  at: 17826385
  says: the signer stored when that buy passed is the same key
  for:
  - evidence-3
- id: withdraw
  source: '0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096'
  file: contracts/swisscheese/trade/StockTrade.sol
  lines:
  - 320
  - 324
  has: ) external nonReentrant onlyAdmin {
  says: an admin of the permission manager can withdraw ETH or tokens the contract holds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096'
  is: '7008223593989765'
  says: the contract holds about 0.007 ETH
  for:
  - whose
- id: last-trade
  logs: '0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096'
  topic: '0x16990b6517c9c17a0bbc5e6d01fbdbe913ef21198df4a5527294bda3d1d871a0'
  from: 22375358
  to: 22375358
  count: 1
  says: a StockTraded event at block 22,375,358 (2025-04-29), the last signed trade the study found
  for:
  - justification
  - notes
  - what
- id: "who-sends"
  source: "0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096"
  file: "contracts/swisscheese/trade/StockTrade.sol"
  line: 274
  has: "function sellStock("
  says: "sellStock is external and burns from its sender: the holder sends it"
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
- who: r-206886d6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what/justification: the contract is dormant (0 calls in 90 days; last signed trade at block 22,375,358),
    and a live admin and signer could restart it; the notice must state this dormancy, and the card text does not
    (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: StockTrade (verified): buyStock and sellStock require an OpenZeppelin ECDSA signature that recovers
    to signerWalletAddress (lines 202-203), written only in the constructor (line 54); no setter writes it, so the
    row moves from rotate-signer to fixed-signer, INFORMATIONAL (was LOW): it breaks only if the signer''s holder
    moves that account to real code, after which trading stops for good. The signer is a codeless account, nonce
    0, presumed live. Reader correction after the refuter: What happens now states the contract is idle (last StockTraded
    event at block 22,375,358, 2025-04-29; 0 calls in 90 days) but can resume, backed by a log check. whose operator
    kept: an admin withdraws funds through withdrawFunds.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyStock and sellStock require ECDSA recover == signerWalletAddress (StockTrade.sol:202-203), written only in the constructor (line 54, the source's sole assignment); signer read at the block"
  claims: "347d95bcfa162349f4294516fe6afc0ed46ddbe03ec68795b0b9d8f7abbd9d80"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holders hold the key's signature and lose the sale of their stock tokens; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "fdd07d53368c3a0a284d3840f8d11f5c60443f901a7f781a05b16506e4f4cd43"
related: []
---

## What happens

Stock tokens are bought and sold here only at a price signed by one key set at deployment; no function replaces it. If its account takes real code, holders cannot sell here and cannot make it vouch; an EIP-7702 delegation keeps working. The last trade was in April 2025.

## Evidence

- [validateSignature](https://etherscan.io/address/0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096#code) requires the recovered address to equal signerWalletAddress, for both buyStock and sellStock.
- [The constructor](https://etherscan.io/address/0x206886d62a0c8cf4c2cb40e35cfd3038b3ad9096#code) is the one place that writes signerWalletAddress.
- [A buy in August 2023](https://etherscan.io/tx/0x7be75d6a4f189aae1ac7e6d5b247c99a47260ae75f49c13ad89cf32f2ca4ceca) passed with a signature from the same key.

## Reviewer notes

### Mechanism

buyStock (line 217) and sellStock (line 274) both run the validateSignature modifier (lines 177-208). It hashes the caller, token, amounts, side and timestamp, applies the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA and requires the result to equal signerWalletAddress (lines 202-203). signerWalletAddress (line 40) is written only in the constructor (line 54); no other line of the source assigns it, and the contract is not a proxy. At the block the stored signer is 0x0acbf91e8ec7c00fff8ded25381c9d85e7141065, an account with no code and nonce 0, and the GOOGL stock token used in the 2023 buy is still enabled. Under EIP-8151, if that account takes real code, recover returns nothing and every trade reverts with Invalid Signature until a new contract is deployed. Admin functions (createStockToken, updateStockTokenConfig, withdrawFunds) go through the permission manager, not the signer, so the operator can still withdraw what the contract holds. Amended text: holders send the key's signature and lose the sale of their stock tokens when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: validateSignature has none (lines 177-208).
- Ruled out: a setter for the signer: the old note named setSignatureValidityDurationInSeconds, updatePermissionManagerAddress and updateStockTokenConfig, but none of them writes signerWalletAddress; the only write is line 54, so the root issue is the fixed signer, not a rotation.
- Ruled out: something failing with nobody migrating: the recovery uses OpenZeppelin ECDSA with all gas forwarded, and the dossier lists no replay that fails.
- Ruled out: a closed path: the signer is set, its account has no code, and the GOOGL token of the 2023 buy is still enabled; that token's supply is 0 at the block, so no one holds GOOGL to sell back.
- Ruled out: a direct path without the signature: buyStock and sellStock have no other route; admins can only create, enable or disable tokens and withdraw funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
