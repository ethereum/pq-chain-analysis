---
id: crumbos-8f60ee65-fixed-signer
format: 2
title: CRUMBOS whitelist mints stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer moves to real code; buyers submit its vouchers and cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  name: CRUMBOS
  code: verified
  code_url: https://etherscan.io/address/0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x87faab05be6ffd3143e2150b2da656fcc0ec40dd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Mint for whitelisted buyers with sendGifts, or deploy a new contract, if the whitelist signer's account
  takes real code.
evidence_level: source
checks:
- id: fixedkey
  source: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  file: CRUMBOS.sol
  line: 1084
  has: address private whitelistVerify = 0xbF3e689B25F460F695FC5a6715aA9c74de79e52F;
  says: the whitelist signer is set at deployment to 0xbF3e689B
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  file: CRUMBOS.sol
  line: 1104
  has: require(check(id,signature) == whitelistVerify, "You are not whitelisted.");
  says: mint requires the voucher to recover to the whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  file: CRUMBOS.sol
  lines:
  - 1126
  - 1129
  has: return ECDSA.recover(digest, signature);
  says: the voucher is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: zero
  source: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  file: CRUMBOS.sol
  lines:
  - 929
  - 932
  has: if (signer == address(0)) {
  says: an empty recovery is an error, not a match
  for:
  - what
- id: supply
  source: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  file: CRUMBOS.sol
  line: 1099
  has: require(totalSupply() + quantity < maxTokentoMint, "NOT_ENOUGH_SUPPLY_TO_MINT_DESIRED_AMOUNT");
  says: mint needs the supply below the mint cap
  for:
  - evidence-2
  - what
- id: setcap
  source: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  file: CRUMBOS.sol
  lines:
  - 1165
  - 1167
  has: function setMaxTokentoMint(uint _temp) onlyOwner public {
  says: the owner can set the mint cap
  for:
  - evidence-2
  - what
- id: gifts
  source: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  file: CRUMBOS.sol
  lines:
  - 1111
  - 1114
  has: function sendGifts(address[] memory _wallets) external onlyOwner{
  says: the owner can mint to any wallets without a signature
  for:
  - action
- id: total
  call: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  fn: totalSupply()(uint256)
  is: 77
  says: 77 tokens are minted
  for:
  - evidence-2
  - what
- id: cap
  call: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  fn: maxTokentoMint()(uint256)
  is: 40
  says: the mint cap is 40
  for:
  - evidence-2
  - what
- id: sale
  call: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  fn: privateSale()(bool)
  is: true
  says: the sale flag is on
  for:
  - notes
- id: mintshut
  call: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  fn: mint(uint256,uint256,bytes)
  args:
  - 1
  - 0
  - 0x
  reverts_with: NOT_ENOUGH_SUPPLY_TO_MINT_DESIRED_AMOUNT
  says: a mint now reverts on the supply cap
  for:
  - evidence-2
- id: owner
  call: '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  fn: owner()(address)
  is: '0x87faab05be6ffd3143e2150b2da656fcc0ec40dd'
  says: the owner
  for:
  - action
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x87faab05be6ffd3143e2150b2da656fcc0ec40dd'
  is: 367
  says: the owner has sent 367 transactions
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x87faab05be6ffd3143e2150b2da656fcc0ec40dd'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: signercode
  code: '0xbf3e689b25f460f695fc5a6715aa9c74de79e52f'
  is: empty
  says: the whitelist signer has no code today
  for:
  - notes
- id: signernonce
  nonce: '0xbf3e689b25f460f695fc5a6715aa9c74de79e52f'
  is: 0
  says: the whitelist signer has never sent a transaction; it signs off chain
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f60ee65, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter agreed with no objections; card kept as drafted'
- who: "reader-196"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistVerify is fixed at CRUMBOS.sol:1084 with no writer; mint (1104) checks a voucher buyers submit; cap 40 < 77 minted, owner can raise it (setcap, node reads)"
  claims: "00c9cb8a17baeceb11cab49470821c0308ac6887f544b50b5fe6b48a7f370910"
related: []
---

## What happens

CRUMBOS mints an NFT only for a voucher that recovers to a whitelist signer set at deployment; no function replaces it. If that account takes real code, every voucher fails and buyers cannot make it vouch; a delegation keeps working. Minting is shut now: 77 minted, cap 40, which the owner can raise.

## Evidence

- [mint](https://etherscan.io/address/0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b#code) requires the voucher to recover to whitelistVerify, 0xbF3e689B, set at deployment; no function writes it.
- [The contract](https://etherscan.io/address/0x8f60ee65dd44260d09628fc6ddc49bbc0f52577b#code) has minted 77 against a mint cap of 40; its owner, an account that sends transactions, can raise the cap.

## Reviewer notes

### Mechanism

mint (CRUMBOS.sol 1097-1109) requires privateSale, totalSupply() + quantity < maxTokentoMint, the per-transaction and per-address limits and the exact price, then check(id, signature) == whitelistVerify (1104), then an unused voucher id. check calls _verify (1126-1129), which hashes the id with EIP-712 and calls OpenZeppelin ECDSA.recover; tryRecover calls ecrecover (929) and returns an error for address zero (930-932), which recover turns into a revert, so an empty answer under EIP-8151 is never a match. whitelistVerify is a private state variable initialised at line 1084 to 0xbF3e689B25F460F695FC5a6715aA9c74de79e52F; it appears only there and at 1104, so no function writes it. At the block privateSale() is true, totalSupply() is 77 and maxTokentoMint() is 40, so every mint reverts on the supply check; the owner 0x87faab05 (no code, nonce 367) can raise the cap with setMaxTokentoMint (1165-1167) and reopen it. The signer has no code and nonce 0: it signs off chain only. Buyers send mint themselves with a voucher the signer gave them; they cannot make the signer's account vouch, so the amended text does not cover them. The owner can still mint to any wallet without a signature through sendGifts and sendGiftsToWallet (1111-1120), within maxToken 100.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mint compares only the ECDSA result with whitelistVerify (1104, 1126-1129); the source has no isValidSignature.
- Ruled out: a setter for the signer: whitelistVerify occurs only at lines 1084 and 1104; no function assigns it, and the contract is not a proxy.
- Ruled out: a path closed for good: minting is shut by the cap (77 minted, cap 40), but the owner, an account with no code that has sent 367 transactions, can raise maxTokentoMint.
- Ruled out: a direct path for buyers: mint always needs the voucher; only the owner mints without one, through sendGifts.
- Ruled out: a signature checked again after others relied on it: a buyer holds the voucher but pays and mints in the same call that checks it, so nothing is lost before the check.
- Ruled out: a break with nobody migrating: ECDSA.recover calls the precompile with all remaining gas (no fixed gas amount).
- Ruled out: ETH held: Multicall3 getEthBalance returns 0; token holdings other than ETH were not read, so the card makes no claim about them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
