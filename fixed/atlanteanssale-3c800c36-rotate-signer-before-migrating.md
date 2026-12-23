---
id: atlanteanssale-3c800c36-rotate-signer-before-migrating
format: 2
title: Free Atlanteans claims stop if the server key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the server key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  name: AtlanteansSale
  project: atlantis-world
  code: verified
  code_url: https://etherscan.io/address/0x2b78a6d69ae67f7e816ef3ef6d8d20cd86706dab#code
  proxy_of: '0x2b78a6d69ae67f7e816ef3ef6d8d20cd86706dab'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6822d23d19a30a2e529e0d5539951f300aca830f'
value:
  usd: 469
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new server key with setServer before moving the current server account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2b78a6d69ae67f7e816ef3ef6d8d20cd86706dab'
  file: solidity/contracts/AtlanteansSale.sol
  line: 465
  has: 'require(hash.toEthSignedMessageHash().recover(signature) == server, ''AtlanteansSale: Invalid signature.'');'
  says: the claim signature is recovered with ECDSA and must equal the stored server address
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x2b78a6d69ae67f7e816ef3ef6d8d20cd86706dab'
  file: solidity/contracts/AtlanteansSale.sol
  lines:
  - 453
  - 476
  has: _mint(msg.sender, numAtlanteans);
  says: claimSummon mints the claimed Atlanteans to the caller
  for:
  - evidence-1
  - what
- id: setserver
  source: '0x2b78a6d69ae67f7e816ef3ef6d8d20cd86706dab'
  file: solidity/contracts/AtlanteansSale.sol
  lines:
  - 764
  - 767
  has: function setServer(address _server) external onlyOwner validAddress(_server) {
  says: the owner can replace the server key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x2b78a6d69ae67f7e816ef3ef6d8d20cd86706dab'
  file: solidity/contracts/AtlanteansSale.sol
  lines:
  - 843
  - 844
  has: 'payable(treasury).call{value: address(this).balance'
  says: the owner can send the whole ETH balance to the treasury
  for:
  - whose
- id: team
  source: '0x2b78a6d69ae67f7e816ef3ef6d8d20cd86706dab'
  file: solidity/contracts/AtlanteansSale.sol
  line: 23
  has: Atlantis World is building the Web3 social metaverse
  says: the verified source names Atlantis World
  for:
  - project
- id: server
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: server()(address)
  is: '0xfbece3757da012a12037ae6243dd5328b8ee1fff'
  says: the stored server key
  for:
  - action
  - what
- id: server-eoa
  code: '0xfbece3757da012a12037ae6243dd5328b8ee1fff'
  is: empty
  says: the server account has no code today
  for:
  - what
- id: owner
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: owner()(address)
  is: '0xafe2163299b9010379dcc15a067fcd7a9ccd6a17'
  says: the owner that can call setServer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xafe2163299b9010379dcc15a067fcd7a9ccd6a17'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: paused
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - notes
- id: claims-started
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: claimsStarted()(bool)
  is: true
  says: the claim phase has started
  for:
  - notes
- id: claims-ended
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: claimsEnded()(bool)
  is: true
  says: the listed claim end time has passed
  for:
  - notes
- id: claims-gate
  source: '0x2b78a6d69ae67f7e816ef3ef6d8d20cd86706dab'
  file: solidity/contracts/AtlanteansSale.sol
  lines:
  - 453
  - 455
  has: 'require(claimsStarted(), ''AtlanteansSale: Claim phase not started'');'
  says: claimSummon checks that claims started and the cap, not the end time
  for:
  - notes
- id: proxy-admin-owner
  call: '0x6822d23d19a30a2e529e0d5539951f300aca830f'
  fn: owner()(address)
  is: '0xafe2163299b9010379dcc15a067fcd7a9ccd6a17'
  says: the same owner holds the proxy admin
  for:
  - notes
- id: num-claimed
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: numClaimed()(uint256)
  is: 414
  says: 414 claims used
  for:
  - notes
- id: max-claim
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: maxForClaim()(uint256)
  is: 1442
  says: the claim cap is 1,442
  for:
  - notes
- id: minter
  call: '0x47691834cbb96ce5fbcd1c82f3804fba63460370'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  is: true
  says: the Atlanteans token grants this sale its minter role
  for:
  - notes
- id: numdaminters
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: numDaMinters()(uint256)
  is: 9
  says: nine Dutch auction entries
  for:
  - whose
- id: refund0
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: refundOwed(address)(uint256)
  args:
  - '0xa8e50cdc20be6693994c67dee892780ce81dbef8'
  is: 0
  says: nothing is owed back to auction entry 0
  for:
  - whose
- id: refund1
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: refundOwed(address)(uint256)
  args:
  - '0x6f9bb7e454f5b3eb2310343f0e99269dc2bb8a1d'
  is: 0
  says: nothing is owed back to auction entry 1
  for:
  - whose
- id: refund2
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: refundOwed(address)(uint256)
  args:
  - '0xb3f2b0001a4a82e6ed9dab52224da11788798cdd'
  is: 0
  says: nothing is owed back to auction entry 2
  for:
  - whose
- id: refund3
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: refundOwed(address)(uint256)
  args:
  - '0x45cb42a5479f598a147201725e4423a48566cfe7'
  is: 0
  says: nothing is owed back to auction entry 3
  for:
  - whose
- id: refund4
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: refundOwed(address)(uint256)
  args:
  - '0xd0ed626826d0f4e58692b17b7202fef2ebe2660a'
  is: 0
  says: nothing is owed back to auction entry 4
  for:
  - whose
- id: refund5
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: refundOwed(address)(uint256)
  args:
  - '0x144e16c0414ed5cd35fb984a20f51015c82ec35c'
  is: 0
  says: nothing is owed back to auction entry 5
  for:
  - whose
- id: refund6
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: refundOwed(address)(uint256)
  args:
  - '0x701d0ecb3ba780de7b2b36789aec4493a426010a'
  is: 0
  says: nothing is owed back to auction entry 6
  for:
  - whose
- id: refund7
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: refundOwed(address)(uint256)
  args:
  - '0x82669f146d6740a55f4267ae86af0b39df35013c'
  is: 0
  says: nothing is owed back to auction entry 7
  for:
  - whose
- id: refund8
  call: '0x3c800c367e75ce460287cee10db0b2c6e7c894f3'
  fn: refundOwed(address)(uint256)
  args:
  - '0x036c545ae4f68059b4c83f7e3814429d4c73c089'
  is: 0
  says: nothing is owed back to auction entry 8
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3c800c36, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AtlanteansSale proxy: claimSummon needs an ECDSA signature from the stored server key, which
    the live owner replaces with setServer; claims still open (414 of 1,442). PQ-17, INFORMATIONAL (re-rated from
    LOW); 0.26 ETH of sale proceeds, the operator''s. Team from the source comment. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimSummon (AtlanteansSale.sol:465) requires ECDSA recovery == stored server, no ERC-1271; setServer (764-767, onlyOwner) replaces it; node confirms server, owner, open claims"
  claims: "980e2adf4ba696f40196a8070b867a218f669655c191f7194bd7fa398bf551ad"
related: []
---

## What happens

This sale mints free Atlanteans to holders who send a claim signed by one stored server key, checked with ECDSA. If that key's account moves to real code, claims stop; an EIP-7702 delegation keeps working. The owner can set a new server key.

## Evidence

- [claimSummon](https://etherscan.io/address/0x2b78a6d69ae67f7e816ef3ef6d8d20cd86706dab#code) recovers the claim signature with ECDSA and requires it to equal the stored server address.
- [setServer](https://etherscan.io/address/0x2b78a6d69ae67f7e816ef3ef6d8d20cd86706dab#code) lets the [owner](https://etherscan.io/address/0xafe2163299b9010379dcc15a067fcd7a9ccd6a17) replace the server key.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running AtlanteansSale. claimSummon (lines 453-479) builds a hash of the caller, scrollsAmount, numAtlanteans and the remaining claim, recovers the signature with OpenZeppelin ECDSA (eth-signed message) and requires the result to equal the stored server (line 465). It then mints through the Atlanteans token. setServer (lines 764-767, onlyOwner) replaces server. At the block the server is 0xfbec...1fff, an account without code; the owner is 0xafe2...6a17, an account without code, which also owns the proxy admin. The contract is not paused, claims have started, and 414 of 1442 claims are used. claimsEndTime has passed, but claimSummon checks only claimsStarted, so the claim path is still open. The sale token grants this proxy its MINTER_ROLE. The 0.26 ETH held is sale proceeds: refundOwed is zero for all nine Dutch auction entries, and withdrawAll (owner) sends the balance to the treasury.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a server with code: claimSummon has none (line 465 compares the recovered address directly).
- Ruled out: a direct call that does the same act: the server cannot claim for a holder; the owner can mint to anyone with teamSummon (line 486), a separate team path that is not the holder's claim.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin ECDSA calls ecrecover with all gas; the 30,000 gas in _safeTransferETH (line 836) is an ETH transfer, not a recovery.
- Ruled out: a closed path: not paused, claims started, claimsEnded is not checked by claimSummon, 1,028 claims remain, and the proxy holds the token's MINTER_ROLE.
- Ruled out: a signature relied on before an on-chain check: the claim signature is checked in the same call that uses it, so it is not a rated issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
