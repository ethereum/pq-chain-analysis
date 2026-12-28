---
id: erc721collectible-60b6c13d-fixed-signer
format: 2
title: Each NFT sale's signing key is fixed and stops working in real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  name: ERC721Collectible
  code: verified
  code_url: https://etherscan.io/address/0x60b6c13d62be7cb135dd626273f4cc09f4c95bba#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa8863bf1c8933f649e7b03eb72109e5e187505ea'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Start a new sale with another signing key before a sale's key moves to real code; a sale's key cannot be
  changed.
evidence_level: source
checks:
- id: recover
  source: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  file: contracts/manifold/collectible/CollectibleCore.sol
  line: 240
  has: address signer = message.recover(signature);
  says: the purchase check recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  file: contracts/manifold/collectible/CollectibleCore.sol
  lines:
  - 241
  - 242
  has: address signingAddress = _signingAddresses[creatorContractAddress][instanceId]; require(signer == signingAddress,
    "Invalid signature");
  says: the recovered address must equal the sale's stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: purchase-sig
  source: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  file: contracts/manifold/collectible/ERC721Collectible.sol
  lines:
  - 190
  - 194
  has: _validatePurchaseRequest(creatorContractAddress, instanceId, message, signature, nonce);
  says: purchase validates the signature before minting
  for:
  - evidence-1
  - what
- id: set-once
  source: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  file: contracts/manifold/collectible/CollectibleCore.sol
  line: 58
  has: require(signingAddress == address(0), "Collectible already initialized");
  says: a sale that already has a signing address cannot be initialized again
  for:
  - action
  - evidence-2
  - justification
  - what
- id: write
  source: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  file: contracts/manifold/collectible/CollectibleCore.sol
  line: 63
  has: _signingAddresses[creatorContractAddress][instanceId] = initializationParameters.signingAddress;
  says: initialization writes the sale's signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init
  source: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  file: contracts/manifold/collectible/ERC721Collectible.sol
  lines:
  - 39
  - 43
  has: function initializeCollectible(
  says: a creator contract's admin initializes a new sale with its own signing key
  for:
  - action
- id: creator-admin
  call: '0xf7a52c3ab5d693c4cbd7f734d96e37b7c48a6fae'
  fn: isAdmin(address)(bool)
  args:
  - '0x5cc15a41774830d9e6d6c7ddee6c6c957932caa1'
  is: true
  says: the creator of the open sale is an admin of its creator contract and can initialize a new sale
  for:
  - action
- id: no-1271
  bytecode: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: open-sale
  call: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  fn: state(address,uint256)((bool,bool,bool,uint16,uint16,uint16,uint16,uint16,uint48,uint48,uint48,uint48,uint48,uint256,uint256,uint256,address))
  args:
  - '0xf7a52c3ab5d693c4cbd7f734d96e37b7c48a6fae'
  - 1069793520
  is:
  - true
  - false
  - false
  - 0
  - 2
  - 0
  - 0
  - 0
  - 1680736259
  - 1680737400
  - 0
  - 0
  - 0
  - 0
  - 0
  - 2
  - '0x5cc15a41774830d9e6d6c7ddee6c6c957932caa1'
  says: sale 1069793520 is active, has sold 0 of 2 and started at 1680736259 (April 2023)
  for:
  - what
- id: remaining
  call: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  fn: purchaseRemaining(address,uint256)(uint16)
  args:
  - '0xf7a52c3ab5d693c4cbd7f734d96e37b7c48a6fae'
  - 1069793520
  is: 2
  says: 2 tokens remain in that sale
  for:
  - what
- id: started
  source: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  file: contracts/manifold/collectible/CollectibleCore.sol
  lines:
  - 277
  - 278
  has: require(instance.isActive, "Inactive"); require(block.timestamp >= instance.startTime, "Purchasing not active");
  says: a purchase needs only an active sale whose start time has passed; no end time is checked
  for:
  - what
- id: signer-store
  storage: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  slot: '0x88ba3acfcbf063e48b2e8dcd55d5559f01dd83e098fb2b74c5bdfccaf367827e'
  is: '0x000000000000000000000000466ec0a30ce6ba925874a7b8f97ce308e979333b'
  says: the open sale's signing address (_signingAddresses, slot 5) is 0x466ec0a3...
  for:
  - what
- id: signer-code
  code: '0x466ec0a30ce6ba925874a7b8f97ce308e979333b'
  is: empty
  says: the open sale's signing key has no code today
  for:
  - what
- id: fee
  source: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  file: contracts/manifold/collectible/CollectibleCore.sol
  line: 329
  has: 'return _isActiveMember(msg.sender) ? 0 : (MINT_FEE * numTokens);'
  says: each mint pays a fee that stays in this contract
  for:
  - whose
- id: withdraw
  source: '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  file: contracts/manifold/collectible/CollectibleCore.sol
  line: 80
  has: function withdraw(address payable receiver, uint256 amount) external override adminRequired {
  says: the owner or an admin withdraws the ETH held
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x60b6c13d62be7cb135dd626273f4cc09f4c95bba'
  is: 2070000000000000
  says: the contract holds 0.00207 ETH, three mint fees of 0.00069 ETH
  for:
  - whose
- id: "who-sends"
  source: "0x60b6c13d62be7cb135dd626273f4cc09f4c95bba"
  file: "contracts/manifold/collectible/ERC721Collectible.sol"
  line: 200
  has: "_mint(creatorContractAddress, instanceId, msg.sender, amount);"
  says: "purchase acts for its sender: buyers send it with the signature"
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
- who: r-60b6c13d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Manifold ERC721 collectible: each sale''s signing key is written once at sale setup (CollectibleCore.sol
    58, 63) and nothing replaces it; one sale is open with 2 tokens left. Moved from rotate-signer-before-migrating
    to fixed-signer (PQ-17), INFORMATIONAL; the old note''s setMembershipAddress sets the membership contract, not
    a signer. Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase/claim require ECDSA signer == _signingAddresses (CollectibleCore.sol:240-242,266), written once at :58-63; no setter (updateInitializationParameters skips it); sale open with 2 left"
  claims: "e283b57b8ed6831807d66543d9e7480830ce57dbf3d3b17e359104815cf93c2e"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each sale's key is set once (set-once check); a refused purchase reverts atomically and the 0.00207 ETH held are owner fees withdrawable without a signature."
  claims: "9e61d10e01d6c388b7738c8f73268d49ae6667aacb31615b2f7ba88d89c98b6d"
related: []
---

## What happens

This contract sells NFTs for creators; each sale sells to a buyer who brings an ECDSA signature from the sale's own signing key, which no function can change. One sale is open, with 2 tokens left. If that key's account takes real code, the sale refuses buyers. Buyers cannot make it vouch.

## Evidence

- [The purchase check](https://etherscan.io/address/0x60b6c13d62be7cb135dd626273f4cc09f4c95bba#code) recovers the signature with ECDSA and requires the sale's stored signing address.
- [Initialization](https://etherscan.io/address/0x60b6c13d62be7cb135dd626273f4cc09f4c95bba#code) writes a sale's signing address and refuses a sale that already has one.

## Reviewer notes

### Mechanism

purchase (ERC721Collectible.sol 130-201) and claim (112-125) call _validatePurchaseRequest or _validatePurchaseRequestWithAmount (CollectibleCore.sol 227-269): OpenZeppelin ECDSA recovers the signer (ecrecover with all gas, ECDSA.sol 157) and requires signer == _signingAddresses[creator][instanceId] (lines 242, 266). That mapping is written only in _initializeCollectible (line 63), which requires the slot to be empty (line 58); initializeCollectible (creator admin only) is its only caller. The contract is not a proxy. Three sales were initialized in April 2023 (blocks 16,985,706 to 16,985,817): creator 0xf7a5... instance 1069756656 (signer 0x11a4..., 2 of 2 sold), creator 0x6ea7... instance 1069758704 (signer 0x9999..., 1 of 1 sold), and creator 0xf7a5... instance 1069793520 (signer 0x466e..., active, start time passed, price 0, 2 of 2 left). purchase checks only isActive and startTime (lines 277-278), not endTime, so that sale is open at the block. Each signer is a code-less EOA with nonce 0. The creator 0x5cc1... is admin of both creator contracts (isAdmin true) and can initialize a new sale with a new key. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the validators only recover and compare (CollectibleCore.sol 227-269), and the bytecode holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a direct path for buyers: purchase and claim both require the signature; the creator admin can deactivate a sale and premint tokens to chosen addresses (ERC721Collectible.sol 55-83), which is not a buyer's path.
- Ruled out: a closed path: sale 1069793520 is active with 2 tokens left and its start time has passed; the two other known sales are sold out, but the creator admin can deactivate and re-activate them with a new claim window, and claim has no supply check.
- Ruled out: a replaceable key: setMembershipAddress, which the earlier note named, sets the membership contract, not a signer (CollectibleCore.sol 154-156).
- Ruled out: locked funds: the 0.00207 ETH held are mint fees that withdraw sends out for the owner or an admin without any signature.
- Ruled out: other sales: logs were read only for blocks 16,985,072 to 16,987,071 (creation and the first 2,000 blocks); the dossier records no other recoveries by this address up to block 24,700,000 and no call in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
