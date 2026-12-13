---
id: foxxies-c7e76248-rotate-signer-before-migrating
format: 2
title: FOXXIES presale needs a new signer if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the whitelist signer's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7e76248bd47dda22db50a1743032082821f6172'
  name: FOXXIES
  code: verified
  code_url: https://etherscan.io/address/0xc7e76248bd47dda22db50a1743032082821f6172#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1e83fc26d0b213e8baf749a7f02ac7bb2ee9fd82'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Name a whitelist signer whose account has no real code before reopening the presale with setUpPresale.
evidence_level: source
checks:
- id: recover
  source: '0xc7e76248bd47dda22db50a1743032082821f6172'
  file: contracts/foxxies.sol
  line: 181
  has: address recoveredAddress = digest.recover(signature);
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc7e76248bd47dda22db50a1743032082821f6172'
  file: contracts/foxxies.sol
  lines:
  - 182
  - 185
  has: recoveredAddress == _presaleConfig.whitelistSigner
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc7e76248bd47dda22db50a1743032082821f6172'
  file: contracts/foxxies.sol
  lines:
  - 100
  - 112
  has: 'presaleConfig = PresaleConfig({whitelistSigner: whitelistSigner, startTime: _startTime, endTime: _endTime});'
  says: setUpPresale, onlyOwner, replaces the signer and the presale times
  for:
  - action
  - evidence-2
  - justification
  - what
- id: window
  source: '0xc7e76248bd47dda22db50a1743032082821f6172'
  file: contracts/foxxies.sol
  line: 172
  has: 'require(block.timestamp < _presaleConfig.endTime, "FOXXIES: presale ended");'
  says: presale minting stops at the stored end time
  for:
  - action
  - what
- id: presale
  call: '0xc7e76248bd47dda22db50a1743032082821f6172'
  fn: presaleConfig()(address,uint32,uint32)
  is:
  - '0x7319a185ab887ebae741fc264fd164c33bbca9cc'
  - 1631390400
  - 1631412000
  says: the signer is 0x7319...a9cc and the presale ended at 1631412000 (2021-09-12 02:00 UTC)
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is 2026-11-18, after the presale's end
  for:
  - what
- id: owner
  call: '0xc7e76248bd47dda22db50a1743032082821f6172'
  fn: owner()(address)
  is: '0x1e83fc26d0b213e8baf749a7f02ac7bb2ee9fd82'
  says: the owner that can call setUpPresale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x1e83fc26d0b213e8baf749a7f02ac7bb2ee9fd82'
  is: 36
  says: the owner is an account that has sent 36 transactions
  for:
  - action
  - justification
- id: ownercode
  code: '0x1e83fc26d0b213e8baf749a7f02ac7bb2ee9fd82'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: signercode
  code: '0x7319a185ab887ebae741fc264fd164c33bbca9cc'
  is: empty
  says: the whitelist signer has no code today, so it still signs
  for:
  - justification
- id: sale-open
  call: '0xc7e76248bd47dda22db50a1743032082821f6172'
  fn: saleConfig()(uint32,uint32,uint32,uint32)
  is:
  - 1631469600
  - 8888
  - 1631469601
  - 8888
  says: the public sale started 2021-09-12 with a per-transaction cap of 8888
  for:
  - what
- id: sale-fn
  source: '0xc7e76248bd47dda22db50a1743032082821f6172'
  file: contracts/foxxies.sol
  lines:
  - 201
  - 212
  has: 'require(block.timestamp >= _saleConfig.startTime, "FOXXIES: sale not started");'
  says: mintTokens has no signature and no end time
  for:
  - what
- id: supply-left
  call: '0xc7e76248bd47dda22db50a1743032082821f6172'
  fn: nextTokenId()(uint256)
  is: 4507
  says: 4506 minted
  for:
  - what
- id: maxsupply
  call: '0xc7e76248bd47dda22db50a1743032082821f6172'
  fn: maxSupply()(uint256)
  is: 8888
  says: the supply cap is 8888
  for:
  - what
- id: price-set
  call: '0xc7e76248bd47dda22db50a1743032082821f6172'
  fn: tokenPrice()(uint256)
  is: 50000000000000000
  says: the price is set to 0.05 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7e76248, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 / direct-path: the card should say the public sale (mintTokens) has been open since September
    2021, needs no signature, and mints the same NFTs at the same price with 4382 left, so a signer migrating blocks
    no buyer today. (the card was edited after this answer)'
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FOXXIES: presale mints need an ECDSA signature of one stored whitelist signer, which the owner,
    a live account, replaces with setUpPresale; the presale ended in 2021 but can be reopened. PQ-17 migration notice,
    INFORMATIONAL (was LOW). Correction after the refuter''s objection: What happens now says the public sale, open
    since 2021, mints the same NFTs at the same price without a signature (checks sale-open, sale-fn, supply-left,
    maxsupply, price-set), so no buyer is blocked today. The signer is also the treasury, paid by a 2,300-gas transfer;
    that is not an ecrecover effect and stays under ruled_out.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; one stored signer a live owner replaces, a PQ-17 INFORMATIONAL notice"
  claims: "119df05d16e32fd3869316bc3b48699ba8890bcfe447ec0d5c85b485f6af5e06"
related: []
---

## What happens

FOXXIES presale mints need an ECDSA signature from one stored whitelist signer, which the owner sets. The presale ended in 2021; the open public sale mints the same NFTs without a signature. A signer with real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [mintPresaleTokens](https://etherscan.io/address/0xc7e76248bd47dda22db50a1743032082821f6172#code) recovers the buyer's EIP-712 signature and requires it to match the stored whitelist signer.
- [setUpPresale](https://etherscan.io/address/0xc7e76248bd47dda22db50a1743032082821f6172#code) lets the owner set a new signer and new presale times.

## Reviewer notes

### Mechanism

mintPresaleTokens (foxxies.sol lines 156-199) builds an EIP-712 digest of (buyer, maxCount), recovers it with OpenZeppelin ECDSA (line 181) and requires the result to equal presaleConfig.whitelistSigner (lines 182-185); it also requires block.timestamp < presaleConfig.endTime (line 172). setUpPresale (lines 100-115, onlyOwner) overwrites the signer, start and end time. At block 26,438,999 the signer is 0x7319...a9cc (an account with no code, nonce 56), the presale ran from 2021-09-11 20:00 to 2021-09-12 02:00 UTC, and the owner 0x1e83...fd82 is an account with no code and nonce 36, so it can reopen the presale. The public sale (mintTokens) needs no signature and is open at the block: start 2021-09-12, 4,506 tokens of 8,888 minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mintPresaleTokens only compares the recovered address (lines 181-185).
- Ruled out: path closed for good: the presale has ended, but the owner is a live account (nonce 36, no code) and setUpPresale can set new times.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which forwards gas normally; the scanner lists no gas constant.
- Ruled out: a separate effect, not an ecrecover one: the signer address is also the treasury, and both mint paths pay it with a 2,300-gas transfer (lines 191, 227); if that account takes real code that needs more gas to receive ETH, minting fails until the owner calls setTreasury.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
