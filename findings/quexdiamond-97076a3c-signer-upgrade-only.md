---
id: quexdiamond-97076a3c-signer-upgrade-only
format: 2
title: Quex oracle requests wait if its stored signer takes real code
status: confirmed
severity: HIGH
justification: "If the signer's account takes real code, users' reserved fees stay locked unless the live owner upgrades the diamond."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  name: QuexDiamond
  project: quex
  code: verified
  code_url: https://etherscan.io/address/0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96#code
  copies: 3
  family: "0x6d83a9c223a43d22361847298918d873e571e6da24a5bd5db281cc79da426e2b"
  upgradeable: 'yes'
  admin: '0x6f373fd4c0f501f5f6828ba21b1ea88fe4596cf6'
value:
  usd: 18
  whose: mixed
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Upgrade the diamond to add a setter for the trust domain signer before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xc9c9e9bec3a3064c88c2c01ab859d16d63f99d35'
  file: contracts/facets/actions/QuexActionFacet.sol
  line: 274
  has: return ECDSA.recover(ethSignedMessageHash, signature.v, signature.r, signature.s) == tdAddress;
  says: each oracle message's signer is recovered with ECDSA and compared to tdAddress
  for:
  - evidence-1
  - what
- id: tdsigner
  source: '0xc9c9e9bec3a3064c88c2c01ab859d16d63f99d35'
  file: contracts/facets/actions/QuexActionFacet.sol
  line: 260
  has: address tdAddress = ITrustDomainRegistry(address(this)).getTDSignerAddress(tdId);
  says: the signer compared is the one stored for the trust domain tdId
  for:
  - evidence-1
  - what
- id: sigrevert
  source: '0xc9c9e9bec3a3064c88c2c01ab859d16d63f99d35'
  file: contracts/facets/actions/QuexActionFacet.sol
  lines:
  - 261
  - 262
  has: if (!_isSignatureValid(message, signature, tdAddress)) { revert OracleMessage_SignatureIsInvalid();
  says: a signature that does not recover to that signer reverts the call
  for:
  - what
- id: fulfill
  source: '0xc9c9e9bec3a3064c88c2c01ab859d16d63f99d35'
  file: contracts/facets/actions/QuexActionFacet.sol
  lines:
  - 121
  - 138
  has: _ensureOracleMessageIsValid(message, signature, flow, tdId);
  says: fulfillRequest checks the message signature before paying and calling the consumer
  for:
  - what
- id: push
  source: '0xc9c9e9bec3a3064c88c2c01ab859d16d63f99d35'
  file: contracts/facets/actions/QuexActionFacet.sol
  lines:
  - 31
  - 38
  has: _ensureOracleMessageIsValid(message, signature, flow, tdId);
  says: pushData checks the message signature before paying and calling the consumer
  for:
  - what
- id: ecdsa
  source: '0xc9c9e9bec3a3064c88c2c01ab859d16d63f99d35'
  file: '@solidstate/contracts/cryptography/ECDSA.sol'
  lines:
  - 70
  - 71
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) revert ECDSA__InvalidSignature();
  says: ecrecover returning nothing makes the recovery revert
  for:
  - what
- id: stored
  source: '0xe7828848f5e8d51a898a53baf4521530f725169d'
  file: contracts/facets/trust_domain/TrustDomainFacet.sol
  lines:
  - 164
  - 166
  has: function getTDSignerAddress(uint256 tdId) external view returns (address) { return TrustDomainStorage.layout().tdSignerAddress[tdId];
    }
  says: the trust domain signer is read from a stored per-domain address
  for:
  - evidence-1
  - what
- id: addtd
  source: '0xe7828848f5e8d51a898a53baf4521530f725169d'
  file: contracts/facets/trust_domain/TrustDomainFacet.sol
  lines:
  - 127
  - 133
  has: tdId = _calculateTDId(tdQuote); if (layout.tdQuotes[tdId].REPORT_DATA1 != 0) { revert TDAlreadyExists();
    } bytes memory publicKey = abi.encodePacked(tdQuote.REPORT_DATA1, tdQuote.REPORT_DATA2); address tdAddress =
    _convertPublicKeyToAddress(publicKey);
  says: a domain's signer is derived from its quote and an existing domain cannot be added again
  for:
  - justification
  - what
- id: store
  source: '0xe7828848f5e8d51a898a53baf4521530f725169d'
  file: contracts/facets/trust_domain/TrustDomainFacet.sol
  line: 149
  has: layout.tdSignerAddress[tdId] = tdAddress;
  says: addTD stores the derived signer for the trust domain
  for:
  - justification
  - what
- id: revokeonly
  source: '0xe7828848f5e8d51a898a53baf4521530f725169d'
  file: contracts/facets/trust_domain/TrustDomainFacet.sol
  line: 220
  has: function revokeTD(uint256 tdId) external onlyOwner {
  says: only the owner can revoke a trust domain
  for:
  - justification
  - what
- id: revokedel
  source: '0xe7828848f5e8d51a898a53baf4521530f725169d'
  file: contracts/facets/trust_domain/TrustDomainFacet.sol
  line: 225
  has: delete layout.tdSignerAddress[tdId];
  says: revoking deletes the stored signer
  for:
  - justification
  - what
- id: diamondcut
  source: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  file: contracts/diamond/DiamondWritable.sol
  line: 17
  has: function diamondCut(FacetCut[] calldata facetCuts, address target, bytes calldata data) external onlyOwner
    {
  says: the diamond's upgrade function is onlyOwner
  for:
  - action
  - justification
  - upgradeable
  - what
- id: owner
  call: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  fn: owner()(address)
  is: '0x6f373fd4c0f501f5f6828ba21b1ea88fe4596cf6'
  says: the diamond's owner at the block
  for:
  - action
  - justification
  - upgradeable
- id: ownerlive
  code: '0x6f373fd4c0f501f5f6828ba21b1ea88fe4596cf6'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - justification
  - upgradeable
- id: ownernonce
  nonce: '0x6f373fd4c0f501f5f6828ba21b1ea88fe4596cf6'
  is: 157
  says: the owner account has sent 157 transactions, so it is live
  for:
  - action
- id: facetaction
  call: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x60ac751f'
  is: '0xc9c9e9bec3a3064c88c2c01ab859d16d63f99d35'
  says: the diamond routes fulfillRequest's selector to facet 0xC9c9E9BE
  for:
  - notes
- id: facettd
  call: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x9d2d5e10'
  is: '0xe7828848f5e8d51a898a53baf4521530f725169d'
  says: the diamond routes getTDSignerAddress's selector to facet 0xe7828848
  for:
  - notes
- id: signer
  call: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  fn: getTDSignerAddress(uint256)(address)
  args:
  - '6039799637576712285927785107408733378632157504405189194591335273897471656957'
  is: '0xb86eeae9e3f0d3a91ce353cb0efeaff17cf16e6f'
  says: the stored signer of trust domain 6039… at the block
  for:
  - evidence-2
- id: signerslot
  storage: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  slot: '0x81cb97667c1c812750f4d40b1683701d96c4755eabdcace67a6d40bbd8acce1e'
  is: '0x000000000000000000000000b86eeae9e3f0d3a91ce353cb0efeaff17cf16e6f'
  says: the stored signer slot for trust domain 6039… holds 0xB86E…
  for:
  - evidence-2
- id: valid
  call: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  fn: isTDValid(uint256)(bool)
  args:
  - '6039799637576712285927785107408733378632157504405189194591335273897471656957'
  is: true
  says: the trust domain is valid at the block
  for:
  - evidence-2
- id: inpool
  call: '0xe83bb2038f098e7ad40dc03298f4337609e6b0d5'
  fn: isInPool(uint256)(bool)
  args:
  - '6039799637576712285927785107408733378632157504405189194591335273897471656957'
  is: true
  says: the trust domain is in the pool used by the flows
  for:
  - evidence-2
- id: signercode
  code: '0xb86eeae9e3f0d3a91ce353cb0efeaff17cf16e6f'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: bal7
  call: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  fn: balance(uint256)(uint256)
  args:
  - 7
  is: 9852232988118761
  says: subscription 7 holds 0.009852 ETH at the block
  for:
  - evidence-3
  - whose
- id: withdraw7
  call: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  fn: withdrawableBalance(uint256)(uint256)
  args:
  - 7
  is: 3837369899778761
  says: subscription 7's owner can withdraw 0.003837 ETH; 0.006015 ETH is reserved
  for:
  - evidence-3
  - whose
- id: sub7owner
  storage: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  slot: '0x19aa1dddcbffef856a4a6d87ac63752469b1b0d957241959a8395e99fa3669a1'
  is: '0x0000000000000000000000002b86495fb79d573934517aeaaf81e9fea9e284f6'
  says: subscription 7's owner is 0x2b86…, not the diamond owner
  for:
  - whose
- id: sub7reserved
  storage: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  slot: '0x19aa1dddcbffef856a4a6d87ac63752469b1b0d957241959a8395e99fa3669a0'
  is: '0x00000000000000000000000000000000000000000000000000155e7c71c0cc20'
  says: subscription 7 has 0.006015 ETH reserved
  for:
  - evidence-3
  - what
- id: sub8owner
  storage: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  slot: '0x07cd83f497e7154a5c3669f3f97ee63c5d4496071f4f46e9a430b4920c8a04c1'
  is: '0x0000000000000000000000006f373fd4c0f501f5f6828ba21b1ea88fe4596cf6'
  says: subscription 8's owner is the diamond owner
  for:
  - whose
- id: withdraw
  source: '0xeb78940aa96cb5b4fdf60e3ecc0e730de20ece51'
  file: contracts/facets/monetary/DepositManagerFacet.sol
  lines:
  - 53
  - 60
  has: function withdraw(uint256 subscriptionId, address receiver) external override nonReentrant { DepositManagerStorage.Layout
    storage l = DepositManagerStorage.layout(); DepositManagerStorage.Subscription storage s = l.subscriptions[subscriptionId];
    if (msg.sender != s.owner) { revert IQuexActionRegistry.Subscription_WrongCaller(); } uint256 withdrawable =
    this.withdrawableBalance(subscriptionId);
  says: only a subscription's owner can withdraw its withdrawable balance
  for:
  - whose
- id: withdrawable
  source: '0xeb78940aa96cb5b4fdf60e3ecc0e730de20ece51'
  file: contracts/facets/monetary/DepositManagerFacet.sol
  lines:
  - 95
  - 98
  has: function withdrawableBalance(uint256 subscriptionId) external view override returns (uint256) { DepositManagerStorage.Subscription
    storage s = DepositManagerStorage.layout().subscriptions[subscriptionId]; return s.balance - s.reserved; }
  says: only the unreserved balance can be withdrawn
  for:
  - what
  - whose
- id: cancelowner
  source: '0xc9c9e9bec3a3064c88c2c01ab859d16d63f99d35'
  file: contracts/facets/actions/QuexActionFacet.sol
  line: 181
  has: if (request.owner != msg.sender) {
  says: only the request's owner can cancel it
  for:
  - what
- id: cancelrelease
  source: '0xc9c9e9bec3a3064c88c2c01ab859d16d63f99d35'
  file: contracts/facets/actions/QuexActionFacet.sol
  line: 193
  has: DepositManagerFacet(address(this)).release(request.subscriptionId, requestPrice);
  says: cancelRequest releases the request's reserved fee back to the subscription
  for:
  - what
- id: req295
  storage: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  slot: '0xa33cd159ac36555db4c8435ef596f9e6dfa02ee41c7ee3700bbe4770bb5376a2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000030'
  says: request 295 is pending for flow 48 at the block
  for:
  - evidence-3
  - what
- id: req295owner
  storage: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  slot: '0xa33cd159ac36555db4c8435ef596f9e6dfa02ee41c7ee3700bbe4770bb5376a8'
  is: '0x000000000000000000000000f10d82ee760e6142863001d9bca785453c99cbf2'
  says: request 295's owner is the UFarm Quex oracle proxy
  for:
  - evidence-3
  - justification
  - what
- id: ufarmimpl
  storage: '0xf10d82ee760e6142863001d9bca785453c99cbf2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000de962646111f8c2fbea35f4198e7ca1bdffc7604'
  says: the UFarm oracle proxy points to that implementation at the block
  for:
  - notes
- id: ufarmreq
  source: '0xde962646111f8c2fbea35f4198e7ca1bdffc7604'
  file: project/contracts/oracles/UFarmQuexOracle.sol
  line: 206
  has: oracleRequestId = IQuexActionRegistry(quexCore).createRequest(flowId, subscriptionId);
  says: the UFarm oracle creates requests on this diamond
  for:
  - evidence-3
  - what
- id: ufarmnocancel
  selector: '0xde962646111f8c2fbea35f4198e7ca1bdffc7604'
  fn: cancelRequest(uint256)
  absent: true
  says: the UFarm oracle implementation has no cancelRequest selector
  for:
  - what
- id: tx107
  tx: '0xd3d5cae5b91b984780b8159effa485a2d183d73b765b2e438e664eeec95a025c'
  to: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  ok: true
  says: a successful fulfillRequest at block 24,640,719
  for:
  - notes
- id: project
  source: '0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96'
  file: contracts/QuexRoles.sol
  line: 4
  has: library QuexRoles {
  says: the verified source names its role library QuexRoles
  for:
  - project
- id: addtdopen
  source: '0xe7828848f5e8d51a898a53baf4521530f725169d'
  file: contracts/facets/trust_domain/TrustDomainFacet.sol
  lines:
  - 114
  - 122
  has: function addTD( TDQuote memory tdQuote, uint qeId, uint256 x, uint256 y, bytes32 authenticationData, uint256
    r, uint256 s ) external returns (uint256 tdId) {
  says: addTD has no caller gate
  for:
  - notes
- id: addpool
  source: '0x8f8fbc3c20febc02ee769d849ff09c713d2dda4d'
  file: contracts/facets/oracles/common/td_policy_facet/TrustDomainPolicyFacet.sol
  lines:
  - 21
  - 23
  has: function addToPool(uint256 tdId) external onlyRole(QuexRoles.Manager) { TrustDomainPolicyStorage.layout().allowedTDs[tdId]
    = 1; }
  says: the pool's Manager can add a trust domain to the pool
  for:
  - notes
- id: poolmgr
  call: '0xe83bb2038f098e7ad40dc03298f4337609e6b0d5'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xc8935964ff9a146a753e867ea3890f562b75604c6d6883305d776151177a5a74'
  - 0
  is: '0xfc030fe3499c1b34f4cdff61078e44869661dd24'
  says: the pool's Manager is 0xfC03… at the block
  for:
  - notes
- id: poolmgrlive
  code: '0xfc030fe3499c1b34f4cdff61078e44869661dd24'
  is: empty
  says: the pool's Manager account has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-97076a3c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: third-party: the Quex diamond''s action
    facet recovers oracle messages with ECDSA and requires the trust domain''s stored signer; addTD sets it once
    and only a diamond upgrade can replace it; request 295 from the UFarm oracle is pending with reserved fees;
    the signer cannot send the checking call and users cannot make it vouch. Author and refuter agree; no reader
    correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the diamond's action facet recovers each oracle message with ECDSA and requires equality with the trust domain's stored signer, which has no code; only addTD sets it and only an upgrade replaces it; request 295 is pending with reserved fees; the signer cannot send the checking call and users cannot make it vouch, so unfixed third-party fits; no other card covers this contract."
  claims: "68beeeaf113efdbae36c14376b368c86161eb018b0eaa460266805c12b4f2935"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users with a pending request lose; only the live owner's upgrade prevents it. The checks were re-read at the card's block."
  claims: "e75fdfc47d72ec82073c3053c73309aa14e692f17b8a566f9a6ab67eb7565250"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: reserved fees lock; the live owner can upgrade the diamond to add a signer setter; checks re-ran at the block."
  claims: "e75fdfc47d72ec82073c3053c73309aa14e692f17b8a566f9a6ab67eb7565250"
related: []
---

## What happens

The oracle accepts data pushes and answers only when an ECDSA signature recovers to the trust domain's stored signer. That signer is set when the domain is added; only an upgrade replaces it. If it takes real code, recovery reverts, answers stop, and reserved fees lock; users cannot make it vouch.

## Evidence

- [The action facet](https://etherscan.io/address/0xC9c9E9BEc3A3064C88C2c01ab859d16d63F99d35#code) recovers each message's signer with ECDSA and requires it to equal the trust domain's stored signer.
- The stored signer [0xB86E…](https://etherscan.io/address/0xB86EeAe9e3F0D3a91cE353CB0EfEaFF17CF16E6f) of trust domain 6039… is valid and in pool 0xE83b… at the block; it has no code.
- [Request 295](https://etherscan.io/address/0x97076a3c0a414e779f7bec2bd196d4fdaadfdb96#code) from the UFarm oracle is pending at the block; the subscription holds 0.0060 ETH reserved for pending requests.

## Reviewer notes

### Mechanism

The diamond routes fulfillRequest (0x60ac751f) to facet 0xC9c9E9BE (QuexActionFacet.sol) and getTDSignerAddress (0x9d2d5e10) to facet 0xe7828848 (TrustDomainFacet.sol). fulfillRequest (line 138) and pushData (line 38) call _ensureOracleMessageIsValid, which checks isTDValid and isInPool, reads tdAddress = getTDSignerAddress(tdId) (line 260), and requires _isSignatureValid (lines 266-274) to recover the hash to tdAddress, or reverts (lines 261-262). ECDSA.recover calls ecrecover and reverts ECDSA__InvalidSignature on address(0) (ECDSA.sol lines 70-71); under EIP-8151 it returns nothing when the signer has real code; an EIP-7702 delegation still recovers. tdSignerAddress[tdId] is written only by addTD (TrustDomainFacet.sol lines 127-149: tdId from the quote, reverts TDAlreadyExists for an existing tdId, signer from REPORT_DATA1/2) and deleted by revokeTD, onlyOwner (lines 220-225); the upgrade path is diamondCut, onlyOwner (DiamondWritable.sol line 17), and owner() 0x6F37… is live. At the block tdId 6039… has stored signer 0xB86E… (no code), valid and in pool 0xE83b…; request 295 (owner UFarm oracle 0xF10d82…) is pending; subscription 7 has 0.006015 ETH reserved (0.003837 withdrawable), and UFarm's implementation 0xde962646… has no cancelRequest selector. Tx 0xd3d5… at block 24,640,719 is a successful fulfillRequest.

### Checks

- Ruled out: an ERC-1271 path: _isSignatureValid only calls ECDSA.recover (QuexActionFacet.sol lines 266-274).
- Ruled out: a setter for the stored signer: TrustDomainFacet writes tdSignerAddress only at line 149 (addTD, reverts TDAlreadyExists for an existing tdId) and deletes it at line 225 (revokeTD, onlyOwner).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover without a gas cap (ECDSA.sol lines 70-71).
- Ruled out: a direct path without the signature: pushData and fulfillRequest both call _ensureOracleMessageIsValid; createRequest and cancelRequest do not call the consumer.
- Ruled out: a facet mismatch: the block's facets() maps 0x60ac751f to 0xC9c9E9BE and 0x9d2d5e10 to 0xe7828848; the diamond's own source lists an older facet.
- Ruled out: other trust domains: pool membership needs logs, so the card does not claim the checked domain is the only one.
- Ruled out: a new trust domain: addTD is permissionless with a valid quote and the pool's Manager 0xfC03… can call addToPool; it adds a new tdId and does not change an existing stored signer.
- Ruled out: the subscription owner's withdrawal: subscription 7's owner 0x2b86… (a delegated EOA) can withdraw 0.003837 ETH, not the 0.006015 ETH reserved.
- Ruled out: transaction 0xd3d5… at block 24,640,719: fulfillRequest succeeded (request 107, tdId 6039…); the study's table gives the last recovery there.

### History

- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25).
