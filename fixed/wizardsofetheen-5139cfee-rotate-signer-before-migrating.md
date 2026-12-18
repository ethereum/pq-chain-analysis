---
id: wizardsofetheen-5139cfee-rotate-signer-before-migrating
format: 2
title: 'Wizards of Etheen: replace the whitelist key before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist sale is shut. If the owner reopens it, a key with real code blocks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  name: WizardsOfEtheen
  code: verified
  code_url: https://etherscan.io/address/0x5139cfee9e8533d9f52be27be183ec60c7222274#code
  copies: 1
  upgradeable: 'no'
  admin: '0x10096e86443d38b04501835e1af421fe7b294ac8'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 83
impact: liveness
action: Replace the key with setWhitelistSigningAddress before its account moves to real code, if the whitelist
  sale reopens.
evidence_level: source
checks:
- id: recover
  source: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  file: contracts/EIP712Whitelisting.sol
  line: 75
  has: address recoveredAddress = digest.recover(signature);
  says: requiresWhitelist recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  file: contracts/EIP712Whitelisting.sol
  line: 76
  has: if(recoveredAddress != whitelistSigningKey) revert InvalidSignature();
  says: the recovered address must equal the stored key
  for:
  - evidence-1
  - justification
  - what
- id: uses
  source: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  file: contracts/WizardsOfEtheen.sol
  lines:
  - 138
  - 141
  has: requiresWhitelist(signature)
  says: mintWhitelist runs the signature check
  for:
  - what
- id: setter
  source: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  file: contracts/EIP712Whitelisting.sol
  lines:
  - 52
  - 53
  has: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner {
  says: the owner can replace the signing key
  for:
  - action
- id: signer-slot
  storage: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  slot: '0x9'
  is: '0x000000000000000000000000db5c43a65e23481b714ef19f462d467d4eb85826'
  says: the stored signing key is set at the block
  for:
  - what
- id: signer-eoa
  code: '0xdb5c43a65e23481b714ef19f462d467d4eb85826'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: no-1271
  bytecode: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: flag
  source: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  file: contracts/WizardsOfEtheen.sol
  line: 145
  has: if (whitelistSaleIsActive == false) revert PresaleNotActive();
  says: mintWhitelist reverts while the whitelist sale is off
  for:
  - evidence-2
  - justification
  - what
- id: flag-off
  call: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  fn: whitelistSaleIsActive()(bool)
  is: false
  says: the whitelist sale is off at the block
  for:
  - evidence-2
  - justification
  - what
- id: cap
  source: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  file: contracts/WizardsOfEtheen.sol
  line: 146
  has: if (totalWhitelistMints() + _count - 1 >= maxWhitelistSupply) {
  says: mintWhitelist reverts once the whitelist cap is used
  for:
  - evidence-2
  - what
- id: cap-max
  call: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  fn: maxWhitelistSupply()(uint256)
  is: '2500'
  says: the whitelist cap is 2,500
  for:
  - what
- id: cap-used
  call: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  fn: totalWhitelistMints()(uint256)
  is: '2500'
  says: 2,500 whitelist mints are used
  for:
  - evidence-2
  - what
- id: reopen
  source: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  file: contracts/WizardsOfEtheen.sol
  lines:
  - 179
  - 180
  has: function flipWhitelistSaleState() external onlyOwner {
  says: the owner can turn the whitelist sale back on
  for:
  - evidence-2
  - justification
  - what
- id: reopen-cap
  source: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  file: contracts/WizardsOfEtheen.sol
  lines:
  - 191
  - 192
  has: function setMaxWhitelistSupply(uint256 _maxSupply) external onlyOwner {
  says: the owner can raise the whitelist cap
  for:
  - what
- id: owner
  call: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  fn: owner()(address)
  is: '0x10096e86443d38b04501835e1af421fe7b294ac8'
  says: the owner is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x10096e86443d38b04501835e1af421fe7b294ac8'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-live
  nonce: '0x10096e86443d38b04501835e1af421fe7b294ac8'
  is: 52
  says: the owner has sent transactions
  for:
  - what
- id: pub-on
  call: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  fn: saleIsActive()(bool)
  is: true
  says: the public sale is on
  for:
  - evidence-2
- id: pub-cap
  source: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  file: contracts/WizardsOfEtheen.sol
  line: 95
  has: if (totalTokenSupply() + _count - 1 > maxSupply - reserveSupply) {
  says: public mint reverts above maxSupply minus the reserve
  for:
  - evidence-2
- id: pub-supply
  call: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  fn: totalTokenSupply()(uint256)
  is: '4259'
  says: 4,259 counted mints, above 4,508 - 250
  for:
  - evidence-2
- id: pub-max
  call: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  fn: maxSupply()(uint256)
  is: '4508'
  says: maxSupply is 4,508
  for:
  - evidence-2
- id: pub-reserve
  call: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  fn: reserveSupply()(uint256)
  is: '250'
  says: reserveSupply is 250
  for:
  - evidence-2
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: pay-split
  source: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  file: contracts/WizardsOfEtheen.sol
  line: 161
  has: payable(splitter).transfer(msg.value);
  says: each whitelist mint forwards its payment to the team's PaymentSplitter
  for:
  - whose
- id: split-release
  source: '0x5139cfee9e8533d9f52be27be183ec60c7222274'
  file: contracts/WizardsOfEtheen.sol
  lines:
  - 212
  - 216
  has: if (msg.sender == devWallet || msg.sender == ownerWallet) {
  says: only the dev or owner wallet can release the splitter's payouts
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5139cfee, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wizards of Etheen NFT: whitelist mints check an ECDSA signature against stored key 0xdb5c…5826, with
    no ERC-1271 path; the owner can replace it with setWhitelistSigningAddress. Confirmed INFORMATIONAL PQ-17, dormant:
    the whitelist sale is off and its 2,500 cap used, and the owner can reopen both. Added whose operator under
    the lead''s new rule: mint payments go straight to the team''s PaymentSplitter, which only the dev or owner
    wallet releases, and the contract holds no ETH. The refuter agreed with the card before that addition.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requiresWhitelist (EIP712Whitelisting.sol:75-76) accepts only stored key, no 1271; sale off and 2,500/2,500 used at block, owner can reopen (lines 179, 191): dormant"
  claims: "e7b72e7399d32e7842d57148b8910ea0eadda92678b0c6a744f6d308b6a8fb99"
related: []
---

## What happens

Wizards of Etheen mints to whitelisted buyers whose address a stored key signed, checked with ECDSA only. That sale is off and its 2,500 mints are used up; the owner can reopen it. A key moved to real code would then block it; an EIP-7702 delegation still works.

## Evidence

- [requiresWhitelist](https://etherscan.io/address/0x5139cfee9e8533d9f52be27be183ec60c7222274#code) recovers the signature with ECDSA and accepts only the stored key; the code never asks that account.
- [mintWhitelist](https://etherscan.io/address/0x5139cfee9e8533d9f52be27be183ec60c7222274#code) is off and full; the owner can reopen it. The unsigned public mint is on but sold out.

## Reviewer notes

### Mechanism

mintWhitelist (WizardsOfEtheen.sol line 138) runs the requiresWhitelist modifier (EIP712Whitelisting.sol lines 56-78): it rebuilds the EIP-712 digest of Minter(msg.sender), recovers the signer with OpenZeppelin ECDSA.recover (ecrecover) on line 75 and reverts unless it equals whitelistSigningKey (storage slot 9, 0xdb5c43a6..., an account without code). setWhitelistSigningAddress (line 52) is onlyOwner. After the modifier, mintWhitelist reverts unless whitelistSaleIsActive (line 145, false at the block, flipped by the owner with flipWhitelistSaleState, line 179) and unless totalWhitelistMints + count - 1 < maxWhitelistSupply (line 146; 2,500 of 2,500 used, raised by the owner with setMaxWhitelistSupply, line 191). The owner 0x10096e86... has no code and has sent 52 transactions. checkWhitelist is a view that runs the same modifier. Under EIP-8151 the recovery returns no address for a key whose account has real code, so every whitelist signature fails; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: path closed for good: the owner is a live account without code and can flip the sale flag and raise the cap, so the path is dormant, not closed.
- Ruled out: the unsigned public mint as an alternative today: saleIsActive is true but totalTokenSupply 4,259 exceeds maxSupply - reserveSupply = 4,258, so mint() reverts for any count; the owner can raise maxSupply with setMaxSupply.
- Ruled out: a rated issue that breaks by itself: the recovery goes through Solidity's ecrecover with all gas; no fixed gas; no replay is listed for this code.
- Ruled out: holdings: not claimed on the card; mints forward ETH to a PaymentSplitter, and Etherscan lists no token, NFT or ERC-1155 transfers to this address up to the block (a lead).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
