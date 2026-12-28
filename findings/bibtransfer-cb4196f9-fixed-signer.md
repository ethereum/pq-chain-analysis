---
id: bibtransfer-cb4196f9-fixed-signer
format: 2
title: NFT sale stops if its fixed whitelist key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb4196f9fe511f16d00235e4a958f6c2f1089945'
  name: BIBtransfer
  code: verified
  code_url: https://etherscan.io/address/0xcb4196f9fe511f16d00235e4a958f6c2f1089945#code
  copies: 1
  upgradeable: 'no'
  admin: '0x623e8ee5ffe6debfa1be7c58210f00241a34290c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Move the sale to a contract with a replaceable signer before the whitelist key's account takes real code.
evidence_level: source
checks:
- id: const
  source: '0xcb4196f9fe511f16d00235e4a958f6c2f1089945'
  file: BIBtransfer.sol
  line: 22
  has: address public constant WHITELIST_SIGNER = 0x8430e0B7be3315735C303b82E4471D59AC152Aa5;
  says: the whitelist signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: check
  source: '0xcb4196f9fe511f16d00235e4a958f6c2f1089945'
  file: BIBtransfer.sol
  line: 129
  has: return recoverSigner(ethSignedMessageHash, signature) == WHITELIST_SIGNER;
  says: isWhitelisted accepts only a signature that recovers to the constant signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xcb4196f9fe511f16d00235e4a958f6c2f1089945'
  file: BIBtransfer.sol
  line: 134
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover, with no ERC-1271 branch
  for:
  - what
- id: mintwl
  source: '0xcb4196f9fe511f16d00235e4a958f6c2f1089945'
  file: BIBtransfer.sol
  line: 149
  has: require(isWhitelisted(msg.sender, signature), "Address not whitelisted");
  says: a purchase requires the whitelist signature
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0xcb4196f9fe511f16d00235e4a958f6c2f1089945'
  file: BIBtransfer.sol
  lines:
  - 191
  - 193
  has: function withdraw() public payable onlyOwner {
  says: the owner withdraws the collected ETH to itself without a signature
  for:
  - justification
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcb4196f9fe511f16d00235e4a958f6c2f1089945'
  is: '0'
  says: the contract holds no ETH
  for:
  - justification
  - whose
- id: paused
  call: '0xcb4196f9fe511f16d00235e4a958f6c2f1089945'
  fn: salePaused()(bool)
  is: 'false'
  says: the sale is not paused
  for:
  - what
- id: supply
  call: '0xcb4196f9fe511f16d00235e4a958f6c2f1089945'
  fn: supply()(uint256)
  is: '6'
  says: 6 NFTs have been sold
  for:
  - what
- id: max
  call: '0xcb4196f9fe511f16d00235e4a958f6c2f1089945'
  fn: maxSupply()(uint256)
  is: '150'
  says: up to 150 can be sold
  for:
  - what
- id: transferred
  call: '0xcb4196f9fe511f16d00235e4a958f6c2f1089945'
  fn: nftsTransferred()(uint256)
  is: '6'
  says: all 6 sold NFTs have been delivered
  for:
  - what
- id: signerkey
  code: '0x8430e0b7be3315735c303b82e4471d59ac152aa5'
  is: empty
  says: the whitelist key has no code today
  for:
  - what
- id: "who-sends"
  source: "0xcb4196f9fe511f16d00235e4a958f6c2f1089945"
  file: "BIBtransfer.sol"
  line: 149
  has: "require(isWhitelisted(msg.sender, signature), \"Address not whitelisted\");"
  says: "whitelistMintNFT acts for its sender: buyers send it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-cb4196f9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: purchases stop only if the fixed whitelist key moves to real code; the contract
    holds 0 ETH and the owner withdraws without a signature.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMintNFT requires recoverSigner == constant WHITELIST_SIGNER (lines 22, 129, 134, 149); sale unpaused, 6 of 150 sold; withdraw is owner-only"
  claims: "a71bcd81b5b69a8c8a119300ccf0c6807ca176716a190cd7a457ef0a44a9ebac"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks re-ran ok; purchases are refused if the constant whitelist key takes real code; the contract holds no ETH and the owner withdraws without a signature, so nothing sits behind it."
  claims: "6caa61b8281df105f64dc59314142284c3976a9f313d54e651c2f121b09a57b9"
related: []
---

## What happens

This contract sells NFTs to buyers who show a signature from one whitelist key fixed in its code. If that key's account takes real code, purchases are refused and no function can replace the key. Buyers cannot make it vouch. The sale is open: 6 of 150 sold and delivered.

## Evidence

- [whitelistMintNFT](https://etherscan.io/address/0xcb4196f9fe511f16d00235e4a958f6c2f1089945#code) requires a signature that recovers to the constant WHITELIST_SIGNER.

## Reviewer notes

### Mechanism

whitelistMintNFT (BIBtransfer.sol, lines 146-158) requires isWhitelisted(msg.sender, signature). isWhitelisted (lines 126-130) hashes the buyer's address as an Ethereum signed message, recovers it with ecrecover (line 134) and compares it with WHITELIST_SIGNER, an address constant (line 22). No function sets it and the contract is not a proxy. whitelistMintNFT is the only function that raises owedNfts, which transferOwedNfts (owner only) needs before it moves NFTs from the vault. Buyers' ETH stays in the contract until the owner calls withdraw (lines 191-199), which needs no signature. At the block the sale is not paused, supply is 6 of maxSupply 150, nftsTransferred is 6, the balance is 0, the owner is an EOA with nonce 68 and the whitelist key is an EOA with nonce 1 and no code. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isWhitelisted has none (lines 126-135).
- Ruled out: a direct path: no other function raises owedNfts or sells NFTs; the owner's setters change price, supply and limits but not the signer (lines 53-107).
- Ruled out: a closed path: salePaused is false and the owner is a live EOA (nonce 68), supply 6 is below maxSupply 150.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas; nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: funds locked: the contract holds 0 ETH and withdraw is owner-only without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
