---
id: passssssssssssssssssssssssssssssssssssssssss-createdbynftgm-1a4f1577-fixed-signer
format: 2
title: NFT presale rejects whitelisted buyers if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: The dormant presale trusts one fixed key; if that account takes real code, buyers cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  name: Passssssssssssssssssssssssssssssssssssssssss_CreatedByNFTGM
  code: verified
  code_url: https://etherscan.io/address/0x1a4f15776c98bdeb4f00ee6531bc92870294f657#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6eb2bfe08da170d18f7ed7b27ec28b23fc69cef2'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before reopening the presale, switch off its whitelist check with setPresaleInfo if the signer's account
  has real code.
evidence_level: source
checks:
- id: key
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  line: 50
  has: address public validator = 0x1dAc6e36d28EDEF697Be57aCb75c46a63f65A113;
  says: validator is set to one address in the source, at deployment
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: key-now
  call: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  fn: validator()(address)
  is: '0x1dac6e36d28edef697be57acb75c46a63f65a113'
  says: validator still holds that address at the block
  for:
  - evidence-2
  - justification
  - what
- id: key-code
  code: '0x1dac6e36d28edef697be57acb75c46a63f65a113'
  is: empty
  says: the validator account has no code at the block, so its signatures recover today
  for:
  - what
- id: presale
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  line: 84
  has: function presale(uint64 qty, bytes calldata signature) external payable {
  says: 'presale is external and payable, with no caller restriction: the buyer sends the call that carries the
    signature'
  for:
  - justification
  - what
- id: whitelist
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  lines:
  - 89
  - 91
  has: checkWhitelistMintValidator(msg.sender, signature);
  says: while whiteOpen is true, presale checks the signature given for the caller
  for:
  - action
  - evidence-3
  - justification
  - what
- id: against-key
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  line: 102
  has: validator, "invalid validator sign!");
  says: the signature is checked against validator
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  line: 106
  has: require(ECDSA.recover(hashCode, sign) == signer, words);
  says: the recovered address must equal validator, or the call reverts; no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: mint-to-buyer
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  line: 95
  has: _safeMint(msg.sender, qty);
  says: a presale that passes mints to the buyer
  for:
  - what
- id: window
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  line: 86
  has: block.timestamp > preSaleInfo.endTimestamp) revert SaleInactive();
  says: presale reverts after its end time
  for:
  - what
- id: settings
  call: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  fn: preSaleInfo()(bool,uint64,uint64,uint256,uint64,uint64,bool)
  is:
  - true
  - 1660255200
  - 1660297500
  - 100000000000000
  - 2
  - 5
  - true
  says: the presale's end time is 1660297500 (12 August 2022) and its whitelist check is on
  for:
  - what
- id: closed
  call: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  data: '0xbcca3910000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x3f886774'
  says: presale reverts with SaleInactive() at the block
  for:
  - justification
  - what
- id: reopen
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  lines:
  - 139
  - 141
  has: function setPresaleInfo(PreSaleInfo memory _preSaleInfo) external onlyOwner {
  says: 'the owner can write new presale settings: dates, supply and the whitelist switch'
  for:
  - action
  - evidence-3
  - what
- id: reopen-call
  call: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  data: '0xd57a8c0b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000062f57be000000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6eb2bfe08da170d18f7ed7b27ec28b23fc69cef2'
  is: 0x
  says: a simulated setPresaleInfo from the owner with a later end time succeeds at the block
  for:
  - action
  - evidence-3
  - what
- id: owner
  call: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  fn: owner()(address)
  is: '0x6eb2bfe08da170d18f7ed7b27ec28b23fc69cef2'
  says: the owner is a live address, not zero
  for:
  - action
  - evidence-3
  - what
  - whose
- id: owner-nonce
  nonce: '0x6eb2bfe08da170d18f7ed7b27ec28b23fc69cef2'
  min: 81
  says: the owner account has sent transactions
  for:
  - notes
- id: no-set-validator
  selector: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  fn: setValidator(address)
  absent: true
  says: the deployed code has no setValidator function
  for:
  - evidence-2
  - justification
- id: no-set-signer
  selector: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  fn: setSigner(address)
  absent: true
  says: the deployed code has no setSigner function
  for:
  - evidence-2
  - justification
- id: setters
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  lines:
  - 131
  - 177
  has: function setRoyalties(
  says: the owner's functions write the token URI, the two sales' settings and the royalties, mint tokens and withdraw
    ETH; none writes validator
  for:
  - evidence-2
  - justification
- id: public
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  lines:
  - 72
  - 82
  has: function mint(uint256 qty) external payable {
  says: the public sale mints without a signature, inside its own dates
  for:
  - notes
- id: public-settings
  call: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  fn: publicSaleInfo()(uint64,uint64,uint256,uint64)
  is:
  - 1660297800
  - 1660298400
  - 100000000000000
  - 2
  says: the public sale's end time has passed too (12 August 2022)
  for:
  - notes
- id: free
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  lines:
  - 143
  - 146
  has: function freeMint(uint256 qty, address recipient) external onlyOwner {
  says: the owner can mint to any recipient without a signature, up to the supply
  for:
  - notes
- id: withdraw
  source: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  file: '@nftgm/GMERC721A.sol'
  lines:
  - 162
  - 166
  has: 'withdrawAddresses.call{value : balance}("");'
  says: the contract's ETH goes to withdrawAddresses, on the owner's call
  for:
  - whose
- id: payee
  call: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  fn: withdrawAddresses()(address)
  is: '0x6eb2bfe08da170d18f7ed7b27ec28b23fc69cef2'
  says: withdrawAddresses is the owner's own address
  for:
  - whose
- id: tokens
  call: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  fn: totalSupply()(uint256)
  is: 5
  says: 5 tokens exist at the block
  for:
  - notes
- id: cap
  call: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  fn: supply()(uint256)
  is: 10
  says: the supply setting is 10
  for:
  - notes
- id: count
  call: '0x1a4f15776c98bdeb4f00ee6531bc92870294f657'
  fn: getPreSaleCount()(uint256)
  is: 1
  says: the presale counter is 1
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a4f1577, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: checkSign compares the recovered address with whatever signer it is given, and accepts
    another address''s signature when called directly. Say instead: checkWhitelistMintValidator requires the recovered
    address to equal the fixed validator address (lines 100-107). Everything else in the card holds. (the card was
    edited after this answer)'
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: an NFTGM collection whose presale needs a signature of a validator key set in the code, and
    buyers submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant:
    both sales ended in August 2022 and the owner can reopen them. Refuter disagreed on the function one Evidence
    bullet names; corrected.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: an NFTGM collection whose presale needs a signature of a validator key set in the code, and buyers submit it. PQ-17 INFORMATIONAL, liveness, unfi"
  claims: "f2abb8854e6d0f35fbe7a868b554dc96e6303ea646d355d4a1d0aa173ae1ba84"
related: []
---

## What happens

This NFT collection's whitelist presale mints to buyers who submit a signature from one fixed key. If that key's account takes real code, the presale rejects them, and buyers cannot make it vouch. The presale is dormant: its end date passed in August 2022, but the owner can reopen it.

## Evidence

- [checkWhitelistMintValidator](https://etherscan.io/address/0x1a4f15776c98bdeb4f00ee6531bc92870294f657#code) requires the ECDSA-recovered address to equal the fixed validator address.
- [The contract](https://etherscan.io/address/0x1a4f15776c98bdeb4f00ee6531bc92870294f657#code) has no function that replaces the validator.
- [setPresaleInfo](https://etherscan.io/address/0x1a4f15776c98bdeb4f00ee6531bc92870294f657#code) lets the owner set new presale dates or switch the whitelist check off.

## Reviewer notes

### Mechanism

presale (GMERC721A.sol, lines 84-98) checks the open flag, the dates, the presale supply and the price. While whiteOpen is true it calls checkWhitelistMintValidator (100-103), and checkSign (105-107) requires ECDSA.recover to equal validator, else it reverts with "invalid validator sign!". validator is a storage variable set inline at line 50; no function writes it and the contract is not a proxy. The buyer sends presale and loses the mint when the check fails (the payment reverts with it); the signer loses nothing and only its own code could vouch. An EIP-7702 delegation at the signer keeps working. State at the block: dormant. The presale ended at 1660297500 and the public sale at 1660298400 (both 12 August 2022); the owner can set new dates for either. 5 tokens exist, the supply setting is 10, the presale counter is 1 of 5.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for validator: the owner functions (lines 131-177) write other fields, and the deployed selectors include none for it.
- Ruled out: an ERC-1271 path: checkSign (line 106) compares the ECDSA result only.
- Ruled out: a presale closed for good: a simulated setPresaleInfo from the owner with a later end date succeeds at the block.
- Ruled out: another way to mint: mint (72-82) needs no signature but its dates have passed too; the owner can reopen it, mint with freeMint or airdrop, or switch whiteOpen off. These depend on the owner, not on the buyer.
- Ruled out: who holds the validator key: not established. It is not the owner's address, so the action speaks to the owner about the setting the owner controls.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
