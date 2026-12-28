---
id: erc721collectible-db707af2-fixed-signer
format: 2
title: A sale's signing key is fixed and stops working once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If a sale''s key takes real code, its buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  name: ERC721Collectible
  code: verified
  code_url: https://etherscan.io/address/0xdb707af289d5a63bd72e6761f0e91b414485d42a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 67
impact: liveness
unfixed: third-party
action: Have the sale's creator set up a new sale with a new signing key before that key takes real code; a sale's
  key cannot be changed here.
evidence_level: source
checks:
- id: recover
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  line: 240
  has: address signer = message.recover(signature);
  says: the purchase check recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  lines:
  - 241
  - 242
  has: address signingAddress = _signingAddresses[creatorContractAddress][instanceId]; require(signer == signingAddress,
    "Invalid signature");
  says: the recovered address must equal the sale's stored signing address
  for:
  - evidence-1
  - what
- id: claim-recover
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  lines:
  - 264
  - 266
  has: address signer = message.recover(signature); address signingAddress = _signingAddresses[creatorContractAddress][instanceId];
    require(signer == signingAddress, "Invalid signature");
  says: claim recovers the signer and compares it with the same stored address
  for:
  - evidence-1
  - evidence-3
  - what
- id: purchase-call
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/ERC721Collectible.sol
  lines:
  - 190
  - 194
  has: _validatePurchaseRequest(creatorContractAddress, instanceId, message, signature, nonce);
  says: purchase validates the signature before minting
  for:
  - evidence-3
  - what
- id: private-map
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  line: 27
  has: mapping(address => mapping(uint256 => address)) private _signingAddresses;
  says: the signing address is a private mapping with no setter
  for:
  - evidence-2
  - justification
  - what
- id: set-once
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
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
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  line: 63
  has: _signingAddresses[creatorContractAddress][instanceId] = initializationParameters.signingAddress;
  says: initialization writes the sale's signing address, the only write of it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-no-signer
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  lines:
  - 168
  - 174
  has: require(!instance.isActive, "Already active"); instance.purchasePrice = initializationParameters.purchasePrice;
    instance.purchaseLimit = initializationParameters.purchaseLimit; instance.transactionLimit = initializationParameters.transactionLimit;
    instance.presalePurchasePrice = initializationParameters.presalePurchasePrice; instance.presalePurchaseLimit
    = initializationParameters.presalePurchaseLimit; instance.useDynamicPresalePurchaseLimit = initializationParameters.useDynamicPresalePurchaseLimit;
  says: the update function changes prices and limits, not the signing address
  for:
  - evidence-2
  - justification
- id: membership
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  lines:
  - 154
  - 155
  has: function setMembershipAddress(address addr) external override adminRequired { manifoldMembershipContract
    = addr;
  says: setMembershipAddress sets the membership contract, not a signing address
  for:
  - evidence-2
  - justification
- id: init
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/ERC721Collectible.sol
  lines:
  - 39
  - 43
  has: function initializeCollectible( address creatorContractAddress, uint256 instanceId, InitializationParameters
    calldata initializationParameters ) external override creatorAdminRequired(creatorContractAddress) {
  says: a creator contract's admin sets up a sale with its own signing key
  for:
  - action
- id: premint
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/ERC721Collectible.sol
  lines:
  - 59
  - 64
  has: creatorAdminRequired(creatorContractAddress) { CollectibleInstance storage instance = _getInstance(creatorContractAddress,
    instanceId); require(!instance.isActive, "Already active"); _mint(creatorContractAddress, instanceId, msg.sender,
    amount);
  says: the creator admin's premint works only on an inactive sale and mints to chosen addresses
  for:
  - notes
- id: activate
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  lines:
  - 88
  - 92
  has: function activate( address creatorContractAddress, uint256 instanceId, ActivationParameters calldata activationParameters
    ) external override creatorAdminRequired(creatorContractAddress) {
  says: activate is restricted to an admin of the creator contract
  for:
  - what
- id: activate-on
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  line: 110
  has: instance.isActive = true;
  says: activate switches the sale on
  for:
  - what
- id: purchase-guards
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  lines:
  - 277
  - 278
  has: require(instance.isActive, "Inactive"); require(block.timestamp >= instance.startTime, "Purchasing not active");
  says: a purchase needs only an active sale whose start time has passed
  for:
  - notes
- id: signer-fewo
  storage: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  slot: '0x8d2791c417484a32c2a2204cb2910240e63d63829551a20c6e2d32f640690876'
  is: '0x000000000000000000000000689454b88241abe39873856d21c799c6c42469a7'
  says: the FewoWorld sale's stored signing address is 0x689454b88241abe39873856d21c799c6c42469a7
  for:
  - notes
- id: signer-fewo-code
  code: '0x689454b88241abe39873856d21c799c6c42469a7'
  is: empty
  says: that signing key's account has no code at the block
  for:
  - notes
- id: signer-gurt
  storage: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  slot: '0x333b409cca02b9ce3927da2b7503ff9c0aa65783daf73f3cd6ee0a3524f6b4ba'
  is: '0x0000000000000000000000007e234893edbbf28d2a76b286f29b3b55d19a7696'
  says: the Gurt sale's stored signing address is 0x7e234893edbbf28d2a76b286f29b3b55d19a7696
  for:
  - notes
- id: signer-gurt-code
  code: '0x7e234893edbbf28d2a76b286f29b3b55d19a7696'
  is: empty
  says: that signing key's account has no code at the block
  for:
  - notes
- id: sale-fewo
  call: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  fn: state(address,uint256)((bool,bool,bool,uint16,uint16,uint16,uint16,uint16,uint48,uint48,uint48,uint48,uint48,uint256,uint256,uint256,address))
  args:
  - '0x33389a58360b6085a9ff1f7821d5b81304d703e4'
  - 78956784
  is:
  - false
  - true
  - false
  - 0
  - 20000
  - 0
  - 0
  - 18000
  - 0
  - 0
  - 7200
  - 0
  - 0
  - 250000000000000000
  - 250000000000000000
  - 2000
  - '0x295990aC057a3a4b786102A3B61C84eFF764c033'
  says: the FewoWorld sale is inactive, sold 18,000 of 20,000, so 2,000 are left
  for:
  - what
- id: sale-gurt
  call: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  fn: state(address,uint256)((bool,bool,bool,uint16,uint16,uint16,uint16,uint16,uint48,uint48,uint48,uint48,uint48,uint256,uint256,uint256,address))
  args:
  - '0xa6b37067252a222e19067a92490edba11933964c'
  - 1069754608
  is:
  - false
  - true
  - false
  - 0
  - 1000
  - 3
  - 0
  - 1000
  - 0
  - 0
  - 0
  - 0
  - 0
  - 150000000000000000
  - 100000000000000000
  - 0
  - '0xa9667649BFC340a149809667C8457f3c42dABF17'
  says: the Gurt sale is inactive and sold out at 1,000 of 1,000
  for:
  - what
- id: creator-admin
  call: '0x33389a58360b6085a9ff1f7821d5b81304d703e4'
  fn: isAdmin(address)(bool)
  args:
  - '0x295990aC057a3a4b786102A3B61C84eFF764c033'
  is: true
  says: the FewoWorld creator contract's owner is its admin and can call activate
  for:
  - what
- id: init-fewo
  logs: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  topic: '0x61da64dacf5829e3b4534db2a9f2ed9214b5c682bc1499c4742ac98f6e4179bd'
  from: 18220000
  to: 18221999
  count: 1
  has: 00000000000000000000000033389a58360b6085a9ff1f7821d5b81304d703e4
  says: one sale was set up on this contract in that window
  for:
  - what
- id: init-gurt
  logs: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  topic: '0x61da64dacf5829e3b4534db2a9f2ed9214b5c682bc1499c4742ac98f6e4179bd'
  from: 16990658
  to: 16992657
  count: 1
  has: 000000000000000000000000a6b37067252a222e19067a92490edba11933964c
  says: one sale was set up on this contract in that window
  for:
  - what
- id: no-1271
  bytecode: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: ecdsa-gas
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the precompile, called with all the gas the call forwards
  for:
  - notes
- id: fee
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  line: 329
  has: 'return _isActiveMember(msg.sender) ? 0 : (MINT_FEE * numTokens);'
  says: each mint pays a fee that stays in this contract
  for:
  - notes
- id: withdraw
  source: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  file: contracts/manifold/collectible/CollectibleCore.sol
  line: 80
  has: function withdraw(address payable receiver, uint256 amount) external override adminRequired {
  says: the owner or an admin withdraws the ETH held, without a signature
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: tx-buy
  tx: '0xe91dd33fa5bbcee0aa6cab086009ae3a3652d4cc5126a84e89ef1b0f298f79c4'
  to: '0xdb707af289d5a63bd72e6761f0e91b414485d42a'
  ok: true
  says: a real purchase called this contract and succeeded
  for:
  - evidence-3
- id: "who-sends"
  source: "0xdb707af289d5a63bd72e6761f0e91b414485d42a"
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
- who: r-db707af2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC721Collectible 0xdb707af2, verified source read at the block: each of the contract''s two NFT
    sales is bound to one signing key in _signingAddresses, written only by the setup function (CollectibleCore.sol
    line 63, refused for an existing sale at line 58), so no function replaces it and the root issue is fixed-signer,
    not rotate-signer. Both sales are paused at the block (FewoWorld 18,000 of 20,000 sold, Gotta Get Gurt 1,000
    of 1,000), and the FewoWorld sale can be restarted by activate, callable by the creator contract''s owner 0x295990aC,
    a live EOA; the path is dormant, not closed, and the card names that setter. PQ-17 migration notice, INFORMATIONAL
    rather than the study''s LOW: a sale stops for its buyers only once the signing key''s account takes real code,
    and nothing is locked. The refuter re-read the setup write, the sale state and the setter and agreed with no
    objection, including the move. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signing key is written once in setup and no function replaces it, both sales are paused with activate named as the setter, and the card says so; the move to fixed-signer is right."
  claims: "6d1d657f89cc7fd4014cb597204d77badaa6511048e3f84dfdb9d8d8b845c7f3"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 31 checks re-ran ok; purchases and claims mint only with each sale's fixed signing key (no setter, set once); the contract holds no ETH and fees are withdrawn without a signature."
  claims: "cbd1f382a7bf7463f68eebbd2c468f24e790c4e805a8631a306994b9c2dd96c3"
related: []
---

## What happens

A sale mints to buyers who bring an ECDSA signature from the sale's own signing key, written once. If that key's account takes real code, the sale stops and buyers can't make it vouch; an EIP-7702 delegation still signs. Both sales are paused; the creator can restart one.

## Evidence

- [The purchase check](https://etherscan.io/address/0xdb707af289d5a63bd72e6761f0e91b414485d42a#code) recovers the signature with ECDSA and requires the sale's signing address; claim does the same.
- [Sale setup](https://etherscan.io/address/0xdb707af289d5a63bd72e6761f0e91b414485d42a#code) writes a sale's signing address once and refuses a sale that already has one; no later function writes it.
- [A purchase](https://etherscan.io/tx/0xe91dd33fa5bbcee0aa6cab086009ae3a3652d4cc5126a84e89ef1b0f298f79c4) paid this contract and succeeded, so it passed a sale's signature check.

## Reviewer notes

### Mechanism

purchase (ERC721Collectible.sol 130-201) and claim (112-125) call _validatePurchaseRequest or _validatePurchaseRequestWithAmount (CollectibleCore.sol 227-269): OpenZeppelin ECDSA recovers the signer with the precompile (ECDSA.sol 157) and requires signer == _signingAddresses[creator][instanceId] (240-242, 264-266). That mapping is private (line 27) and written only in _initializeCollectible (line 63), which requires the slot empty (line 58); initializeCollectible, a creator admin only, is its only caller. The contract is not a proxy and has no upgrade path. Two sales were set up: creator 0x33389a58 (FewoWorld Fewos), instance 78956784, signer 0x689454b8, 18,000 of 20,000 sold, inactive; creator 0xa6b37067 (Gotta Get Gurt), instance 1069754608, signer 0x7e234893, 1,000 of 1,000 sold, inactive. activate (88-121) is creatorAdminRequired and sets isActive = true (110); the FewoWorld creator's owner 0x295990aC is an admin there, so it can restart that sale. purchase then needs only isActive and startTime passed (277-278). Both signing keys are EOAs without code. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the validators only recover and compare (CollectibleCore.sol 227-269), and the bytecode holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a replaceable key: setMembershipAddress (154-156) sets the membership contract and updateInitializationParameters (161-175) changes prices and limits only; the earlier note's claim was wrong.
- Ruled out: a direct path for buyers: purchase and claim both require the signature; the creator admin's premint (ERC721Collectible.sol 55-83) needs an inactive sale and mints to chosen addresses, so it is not a buyer's path.
- Ruled out: a closed path: both sales are inactive at the block, one with 2,000 of 20,000 left and one sold out; activate (creator admin) can restart either and both creator owners are live EOAs, so the path is dormant, not closed.
- Ruled out: locked funds: the contract holds no ETH at the block (Multicall3 getEthBalance); the mint fees it keeps are paid out by withdraw (CollectibleCore.sol 80) for the owner or an admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
