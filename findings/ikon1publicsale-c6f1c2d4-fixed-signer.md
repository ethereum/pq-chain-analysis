---
id: ikon1publicsale-c6f1c2d4-fixed-signer
format: 2
title: IKON-1 sale stops minting if its fixed signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  name: IKON1PublicSale
  code: verified
  code_url: https://etherscan.io/address/0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd02df983fa12df5413ad43edb26b7afbec44df3'
value:
  usd: 361
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new sale contract with a new signer before the signing key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  file: contracts/CollectionBase.sol
  lines:
  - 134
  - 135
  has: require(signer == _signingAddress, "Invalid signature");
  says: the purchase signature is recovered with ECDSA and must equal the stored signing address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-once
  source: '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  file: contracts/ERC721CollectionBase.sol
  line: 53
  has: require(_signingAddress == address(0), "Already initialized");
  says: the initializer runs only while no signing address is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-set
  source: '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  file: contracts/ERC721CollectionBase.sol
  line: 60
  has: _signingAddress = signingAddress;
  says: the initializer writes the signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  slot: '0x0'
  is: '0x000000000000000000000000685429dd0f6ec716e20053ba88b27bc3e95a36ad'
  says: the stored signing address is 0x685429dd0f6ec716e20053ba88b27bc3e95a36ad
  for:
  - what
- id: signer-code
  code: '0x685429dd0f6ec716e20053ba88b27bc3e95a36ad'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: price
  call: '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  fn: purchasePrice()(uint256)
  is: 200000000000000000
  says: the price is 0.2 ETH per token
  for:
  - what
- id: active
  call: '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  fn: active()(bool)
  is: false
  says: the sale is not active at the block
  for:
  - what
- id: activate
  source: '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  file: contracts/IKON1PublicSale.sol
  lines:
  - 88
  - 89
  has: external override adminRequired
  says: the owner or an admin can activate the sale again
  for:
  - what
- id: owner
  call: '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  fn: owner()(address)
  is: '0xdd02df983fa12df5413ad43edb26b7afbec44df3'
  says: the owner is 0xdd02df983fa12df5413ad43edb26b7afbec44df3
  for:
  - what
- id: owner-live
  nonce: '0xdd02df983fa12df5413ad43edb26b7afbec44df3'
  min: 57
  says: the owner has sent transactions
  for:
  - what
- id: ikon-admin
  call: '0xca87addd5cd072ee4f35870c9f244291fd73e39a'
  fn: isAdmin(address)(bool)
  args:
  - '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  is: true
  says: this sale is still an admin of the IKON-1 token, so a reopened sale can mint
  for:
  - what
- id: withdraw
  source: '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  file: contracts/IKON1PublicSale.sol
  lines:
  - 56
  - 57
  has: function withdraw(address payable recipient, uint256 amount) external override adminRequired
  says: the owner or an admin withdraws the sale's ETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2'
  is: 200000000000000000
  says: the sale holds 0.2 ETH of proceeds
  for:
  - whose
- id: "who-sends"
  source: "0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2"
  file: "contracts/IKON1PublicSale.sol"
  line: 133
  has: "_purchase(msg.sender, amount, message, signature, nonce);"
  says: "purchase acts for its sender: the user sends it with the signature"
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
- who: r-c6f1c2d4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A Manifold-built public sale for IKON-1 whose signing key is set once by the initializer and replaced
    by nothing: moved from rotate-signer-before-migrating to fixed-signer, INFORMATIONAL under PQ-17 (was LOW).
    Paused, but the owner (a live EOA) can reopen it and it is still an admin of the token. Fix: the key holder
    keeps its key as is, or the team deploys a new sale. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validatePurchaseRequest requires recover == _signingAddress (CollectionBase.sol 134-135), set only once in _initialize (ERC721CollectionBase.sol 53, 60); sale reopenable via activate"
  claims: "27e5a0e73653d792729388d5cbfd9a7e51e27fabbde66258528bee8d076d665c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the purchase; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "34a3d6305a39ff9cad4298a18cb8e0ac50318e22945b160c4dc85e1f15ba1053"
related: []
---

## What happens

This sale mints IKON-1 tokens for 0.2 ETH each, only on a signature from one key set at deployment. If that key's account takes real code, buyers cannot mint and cannot make it vouch; no function replaces the key. An EIP-7702 delegation keeps working. The sale is paused; its owner can reopen it.

## Evidence

- [The purchase check](https://etherscan.io/address/0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2#code) recovers the signature with ECDSA and requires the stored signing address.
- [The initializer](https://etherscan.io/address/0xc6f1c2d4c28481f1d02e4506c6fde42f2841e2e2#code) is the only place that sets the signing address, and it runs once.

## Reviewer notes

### Mechanism

purchase (IKON1PublicSale.sol 132-134) and purchaseCrossmint call _purchase, which calls _validatePurchaseRequest (CollectionBase.sol 117-139): it recovers the signature with OpenZeppelin ECDSA (ecrecover, all gas forwarded) and requires signer == _signingAddress (line 135). claim uses the same comparison (line 163). _signingAddress (slot 0) is written only in _initialize (ERC721CollectionBase.sol 60), guarded by _signingAddress == 0 (line 53) and called once from the constructor. No other write exists in the verified source, and the contract is not a proxy. At the block the sale is inactive (active false, startTime 0); the owner, an EOA with nonce 57, can call activate (adminRequired). Mints go through IKON1 (0xca87addd5cd072ee4f35870c9f244291fd73e39a).premint, and this sale is still an admin there. The signing key 0x685429dd0f6ec716e20053ba88b27bc3e95a36ad is a code-less EOA with nonce 0 that signed 8 recovered purchases up to block 17,252,727. Amended text: buyers send the key's signature and lose the purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validatePurchaseRequest and _validatePurchaseRequestWithAmount only recover and compare (CollectionBase.sol 117-166).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas, so nothing breaks with nobody migrating.
- Ruled out: a direct mint without the signature: both premint functions revert with 'premint not allowed' (IKON1PublicSale.sol 70-83).
- Ruled out: a closed path: the sale is inactive, but the live owner can call activate, and this sale is still an admin of the IKON-1 token (isAdmin true at the block).
- Ruled out: locked funds: the 0.2 ETH it holds leaves through withdraw, which the owner or an admin calls without any signature.
- Ruled out: a team name: the source names manifold.xyz as author, not as the team that runs this sale, so no project is given.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
