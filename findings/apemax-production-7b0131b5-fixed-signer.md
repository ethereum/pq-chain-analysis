---
id: apemax-production-7b0131b5-fixed-signer
format: 2
title: Presale mints stop if the fixed pricing authority's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the pricing authority's account takes real code; buyers send the quote and cannot
  make the key vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  name: ApeMax_Production
  code: verified
  code_url: https://etherscan.io/address/0x7b0131b516c9694983ba5ef9793ce65c6579d291#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new token contract before the pricing authority's account takes real code; no function or upgrade
  replaces that key.
evidence_level: source
checks:
- id: mint-fn
  source: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  file: contracts/ApeMax_Production.sol
  lines:
  - 70
  - 94
  has: Helper_Functions.verify_minting_authorization(
  says: mint_apemax checks the buyer's quote with verify_minting_authorization
  for:
  - evidence-1
  - what
- id: mint-public
  source: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  file: contracts/ApeMax_Production.sol
  line: 82
  has: public payable
  says: mint_apemax is public and payable, so the buyer sends the call and the payment
  for:
  - justification
  - what
- id: mint-payer
  source: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  file: contracts/ApeMax_Production.sol
  lines:
  - 116
  - 120
  has: require(msg.value >= one_percent_less, "Incorrect ETH amount sent");
  says: mint_apemax takes the payment from the caller
  for:
  - what
- id: verify-ecrecover
  source: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  file: contracts/Libraries/Helper_Functions.sol
  line: 211
  has: require(ecrecover(keccak256(
  says: the quote is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: verify-compare
  source: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  file: contracts/Libraries/Helper_Functions.sol
  lines:
  - 211
  - 215
  has: == Constants.pricing_authority, "Invalid signature"
  says: the recovered address must equal the pricing authority constant or the call reverts Invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: constant
  source: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  file: contracts/Libraries/Constants.sol
  line: 25
  has: address internal constant pricing_authority = 0x83258645a1E202ED1EAA70cAA015DCfaD8557b3b;
  says: the pricing authority is a constant in the code
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-upgrade
  selector: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - action
  - evidence-2
  - upgradeable
  - what
- id: no-setter
  selector: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  fn: setPricingAuthority(address)
  absent: true
  says: the runtime code has no setPricingAuthority function
  for:
  - action
  - evidence-2
  - what
- id: eip1967
  storage: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-2
  - upgradeable
  - what
- id: authority-code
  code: '0x83258645a1e202ed1eaa70caa015dcfad8557b3b'
  is: empty
  says: the pricing authority account has no code at the block
  for:
  - evidence-3
- id: authority-nonce
  nonce: '0x83258645a1e202ed1eaa70caa015dcfad8557b3b'
  is: 0
  says: the pricing authority account has never sent a transaction
  for:
  - notes
- id: supply
  call: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  fn: totalSupply()(uint256)
  is: 0
  says: no APEMAX has been minted at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the contract has no owner at the block
  for:
  - notes
- id: mint-reverts
  call: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  fn: mint_apemax(address,uint128,uint128,uint32,uint8,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 1
  - 1794969479
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Invalid signature
  says: a mint with a junk signature is refused with Invalid signature at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: init-mint
  source: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  file: contracts/ApeMax_Production.sol
  lines:
  - 47
  - 57
  has: _mint(address(this), Constants.maximum_subsidy);
  says: initialize mints the initial supply; totalSupply 0 shows it has not run
  for:
  - what
- id: no-1271
  selector: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature function
  for:
  - notes
- id: no-1271-legacy
  selector: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature function
  for:
  - notes
- id: lib-link
  bytecode: '0x7b0131b516c9694983ba5ef9793ce65c6579d291'
  has: 73de798add0f5b2ffb69f55fcb692edcc7dc9e9c0d
  says: the runtime code embeds the linked Helper_Functions library address 0xde798add0f5b2ffb69f55fcb692edcc7dc9e9c0d
  for:
  - notes
- id: lib-constant
  bytecode: '0xde798add0f5b2ffb69f55fcb692edcc7dc9e9c0d'
  has: 83258645a1e202ed1eaa70caa015dcfad8557b3b
  says: the linked library's code embeds the pricing authority address
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for an account with real code unless its own code vouched in that transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b0131b5, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: APEMAX''s mint_apemax requires a quote recovered with ecrecover to the pricing_authority constant,
    with no setter, proxy or upgrade; the token has minted no supply at the block. PQ-17 INFORMATIONAL liveness
    notice, unfixed third-party: buyers send the mint and cannot make the key vouch; the key loses nothing. Refuter
    agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: mint_apemax recovers the quote with ecrecover and requires the pricing_authority constant, with no setter, no upgrade selector and an empty EIP-1967 slot; the pricing authority has no code and nonce 0; totalSupply is 0; buyers send the mint and cannot make the key vouch; unfixed third-party."
  claims: "0571ec2b597672fda54016bef207b99d3c417b9b4b4c0a1f412d4038a5db4101"
related: []
---

## What happens

The token's presale mint takes a quote signed by the pricing authority, a key fixed in its code. If that account takes real code, buyers' mints revert: they send the call and cannot make it vouch, and nothing replaces the key. The presale has not started: no supply is minted at this block.

## Evidence

- [mint_apemax](https://etherscan.io/address/0x7b0131b516c9694983ba5ef9793ce65c6579d291#code) recovers the quote with ecrecover and requires it to equal the pricing authority constant.
- The pricing authority is a constant with no setter, and [the contract](https://etherscan.io/address/0x7b0131b516c9694983ba5ef9793ce65c6579d291#code) has no upgrade function; the EIP-1967 implementation slot is empty.
- [The pricing authority account](https://etherscan.io/address/0x83258645a1E202ED1EAA70cAA015DCfaD8557b3b) has no code at the block; the token has minted no supply.

## Reviewer notes

### Mechanism

mint_apemax (ApeMax_Production.sol 70-136, public payable) calls Helper_Functions.verify_minting_authorization (86-94), a public library function run by DELEGATECALL to the linked library 0xde798add0f5b2ffb69f55fcb692edcc7dc9e9c0d. It requires total_minted + quantity < max_presale_quantity and timestamp + 1 day > block time (Helper_Functions.sol 207-208), then requires ecrecover of the eth-signed hash of (amount_payable, quantity, timestamp, currency_index) to equal Constants.pricing_authority (211-215), else 'Invalid signature'. pricing_authority is the constant 0x83258645a1E202ED1EAA70cAA015DCfaD8557b3b (Constants.sol 25); it is declared constant and no function assigns it. The contract is not a proxy and has no upgrade function; its DELEGATECALLs go to the fixed library. On a passing quote the buyer pays ETH, USDT or USDC and quantity is minted to recipient (98-134). At block 26,438,999 totalSupply() is 0, owner() returns the zero address and the contract holds 0 ETH, so the presale has not started. Under EIP-8151 an authority account with real code makes ecrecover return nothing, so the require fails for a buyer who submits a quote; an EIP-7702 delegation still recovers. Amended text: the buyer sends the transaction and the authority's account does not run before the check in it, so the key cannot vouch; buyers lose, not the signer (third-party).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: the runtime code has no isValidSignature selector, and verify_minting_authorization compares only the ecrecover result with the constant.
- Ruled out: a setter or upgrade for the key: pricing_authority is an internal constant (Constants.sol 25); the EIP-1967 implementation slot is empty, no upgrade selector is in the runtime code, and the DELEGATECALLs go to the linked Helper_Functions library 0xde798add0f5b2ffb69f55fcb692edcc7dc9e9c0d.
- Ruled out: the authority already holding code: 0x83258645a1E202ED1EAA70cAA015DCfaD8557b3b has no code at the block and nonce 0 (presumed live).
- Ruled out: a path closed for good: the token has no supply and no owner at the block, and mint_apemax has no pause, window or end flag; the presale has not started rather than ended.
- Ruled out: funds locked by a migrated key: the quote check runs before the payment, and a failed check reverts the whole call, so buyers lose nothing.
- Ruled out: a direct path that mints without a quote: _mint is called only in initialize (to the fixed founder, company and contract addresses) and in mint_apemax after the quote check (lines 48-57 and 131).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
