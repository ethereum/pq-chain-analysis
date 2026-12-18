---
id: battlepass-5428a611-rotate-signer-before-migrating
format: 2
title: Pass whitelist mint stops if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the whitelist signer's account takes real code; the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5428a611192c4fce14ef56eff8ee7dab93b8de86'
  name: BattlePass
  code: verified
  code_url: https://etherscan.io/address/0x5428a611192c4fce14ef56eff8ee7dab93b8de86#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcd5b5ca341a5fdf7232d1a716456f77ac3dec123'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the whitelist signer with setWhitelistSaleConfig before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5428a611192c4fce14ef56eff8ee7dab93b8de86'
  file: BattlePass.sol
  line: 1700
  has: address signer = ECDSA.recover(hash, signature);
  says: whitelistMint recovers the signer of the caller's message with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x5428a611192c4fce14ef56eff8ee7dab93b8de86'
  file: BattlePass.sol
  lines:
  - 1702
  - 1705
  has: signer == config.whitelistSigner,
  says: the recovered address must equal the stored whitelist signer, else the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5428a611192c4fce14ef56eff8ee7dab93b8de86'
  file: BattlePass.sol
  lines:
  - 1759
  - 1765
  has: config.whitelistSigner = signer;
  says: setWhitelistSaleConfig, owner only, replaces the whitelist signer
  for:
  - action
  - evidence-2
  - justification
- id: saleon
  source: '0x5428a611192c4fce14ef56eff8ee7dab93b8de86'
  file: BattlePass.sol
  line: 1747
  has: return _price != 0 && _startTime != 0 && block.timestamp >= _startTime;
  says: a sale is on when price and start time are set and the start time has passed
  for:
  - what
- id: publicmint
  source: '0x5428a611192c4fce14ef56eff8ee7dab93b8de86'
  file: BattlePass.sol
  lines:
  - 1767
  - 1772
  has: config.publicSaleStartTime = timestamp;
  says: the owner sets the public sale start time, which opens mint()
  for:
  - what
- id: withdraw
  source: '0x5428a611192c4fce14ef56eff8ee7dab93b8de86'
  file: BattlePass.sol
  lines:
  - 1813
  - 1820
  has: '(bool success, ) = msg.sender.call{value: address(this).balance}("");'
  says: the owner withdraws all ETH the contract holds
  for:
  - whose
- id: config
  call: '0x5428a611192c4fce14ef56eff8ee7dab93b8de86'
  fn: config()(uint32,uint32,uint64,address)
  is:
  - 1651842000
  - 4294967295
  - 1
  - '0x8a3427441c0a110b926a41648c5d2e38ce0ce1f5'
  says: whitelist sale started in May 2022, public sale set to 2106, price 1 wei, signer 0x8a34...e1f5
  for:
  - what
- id: signercode
  code: '0x8a3427441c0a110b926a41648c5d2e38ce0ce1f5'
  is: empty
  says: the whitelist signer has no code at the block
  for:
  - what
- id: owner
  call: '0x5428a611192c4fce14ef56eff8ee7dab93b8de86'
  fn: owner()(address)
  is: '0xcd5b5ca341a5fdf7232d1a716456f77ac3dec123'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: ownerempty
  code: '0xcd5b5ca341a5fdf7232d1a716456f77ac3dec123'
  is: empty
  says: the owner is an account without code at the block
  for:
  - evidence-2
- id: ownercode
  nonce: '0xcd5b5ca341a5fdf7232d1a716456f77ac3dec123'
  min: 91
  says: the owner account has sent 91 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x5428a611192c4fce14ef56eff8ee7dab93b8de86'
  fn: totalSupply()(uint256)
  is: 357
  says: 357 of 2,000 passes are minted
  for:
  - what
- id: mintx
  tx: '0x53e7089960ca8f4c7e644978c57d12bb997bce183d56482d9ccace45e0339eac'
  to: '0x5428a611192c4fce14ef56eff8ee7dab93b8de86'
  ok: true
  says: a successful whitelistMint call to this contract
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5428a611, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BattlePass: whitelist mint recovers the caller''s message signed by the stored key and requires
    it; setWhitelistSaleConfig lets the owner (account without code, 91 transactions) replace the key. Whitelist
    sale open at the block (1 wei, 357 of 2,000); public mint closed until 2106 unless the owner opens it. Migration
    notice, PQ-17, INFORMATIONAL (from LOW). Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BattlePass.sol 1700-1705 requires the ECDSA-recovered address to equal config.whitelistSigner; setWhitelistSaleConfig is the owner's; saleon reads the sale open at the block"
  claims: "2d0e2077d7f10be15c92d9b8d245db7beeb7c94b7cc5462b9251df3ecc33ca3f"
related: []
---

## What happens

This pass collection mints whitelist passes only for a buyer whose address a stored signer key signed with ECDSA; that sale is open at the block. If that signer's account takes real code, whitelist mints stop; an EIP-7702 delegation keeps working. The public mint is closed until the owner opens it.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x5428a611192c4fce14ef56eff8ee7dab93b8de86#code) recovers the signature with ECDSA and requires it to equal the stored whitelist signer.
- The [owner](https://etherscan.io/address/0x5428a611192c4fce14ef56eff8ee7dab93b8de86#code), an account without code, can replace the signer with setWhitelistSaleConfig.
- A [whitelist mint](https://etherscan.io/tx/0x53e7089960ca8f4c7e644978c57d12bb997bce183d56482d9ccace45e0339eac) went through the signed path.

## Reviewer notes

### Mechanism

whitelistMint (BattlePass.sol, lines 1669-1710) checks the sale is on (price and start time set, start passed), the supply cap of 2,000 and one mint per address, then builds an eth-signed message of the caller's address and ':1', recovers it with OpenZeppelin ECDSA (line 1700) and requires the result to equal config.whitelistSigner (lines 1702-1705). setWhitelistSaleConfig (lines 1759-1765, onlyOwner) sets the start time and the signer. At the block config is: whitelist start 1651842000 (passed), public start 4294967295 (year 2106), price 1 wei, signer 0x8a3427441c0a110b926a41648c5d2e38ce0ce1f5 (no code, nonce 0, a key that signs off chain); 357 minted. The owner 0xcd5b5ca341a5fdf7232d1a716456f77ac3dec123 has no code and nonce 91, so it is live. mint() needs no signature but its start time is 2106; setPublicSaleConfig (owner) can open it. withdraw sends the whole balance to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: whitelistMint has none (lines 1700-1705).
- Ruled out: the key unset or already a contract: config() returns signer 0x8a3427441c0a110b926a41648c5d2e38ce0ce1f5, which has no code at the block.
- Ruled out: the path closed for good: the whitelist start time passed, price is nonzero and 357 of 2,000 are minted, so the sale is open; the owner is a live account.
- Ruled out: a direct path without a signature: mint() exists but its start time is 4294967295; only the owner can open it (setPublicSaleConfig).
- Ruled out: something breaking with nobody migrating: the recovery forwards all gas through OpenZeppelin ECDSA, and the dossier lists no replay.
- Ruled out: the owner's reserve as an alternative: it requires total supply at most 50, and 357 are minted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
