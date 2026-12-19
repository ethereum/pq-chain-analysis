---
id: spacestation-21404f88-rotate-signer-before-migrating
format: 2
title: Campaign NFT claims stop if the manager key moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the manager moves its account to real code; it can replace its key with updateManager
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21404f88ad906610bd4548439eca429b41bff59a'
  name: SpaceStation
  code: verified
  code_url: https://etherscan.io/address/0x21404f88ad906610bd4548439eca429b41bff59a#code
  copies: 3
  family: 58b34968cca6d9c66d6ee65ef99a89e9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call updateManager to install a new signing key before moving the manager account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x21404f88ad906610bd4548439eca429b41bff59a'
  file: SpaceStation.sol
  line: 1436
  has: return ECDSA.recover(digest, signature) == manager;
  says: a signature counts only if the ECDSA-recovered address equals the stored manager
  for:
  - evidence-1
  - justification
  - what
- id: claimsig
  source: '0x21404f88ad906610bd4548439eca429b41bff59a'
  file: SpaceStation.sol
  line: 1135
  has: require(_verify(_hash(_starNFT, _dummyId, _powah, msg.sender), _signature), "Invalid signature");
  says: claim requires the manager's signature over the claim
  for:
  - evidence-1
  - what
- id: batchsig
  source: '0x21404f88ad906610bd4548439eca429b41bff59a'
  file: SpaceStation.sol
  line: 1153
  has: require(_verify(_hashBatch(_starNFT, _dummyIdArr, _powahArr, msg.sender), _signature), "Invalid signature");
  says: claimBatch requires the manager's signature over the batch
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x21404f88ad906610bd4548439eca429b41bff59a'
  file: SpaceStation.sol
  line: 259
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with the ecrecover precompile
  for:
  - what
- id: rotate
  source: '0x21404f88ad906610bd4548439eca429b41bff59a'
  file: SpaceStation.sol
  lines:
  - 1242
  - 1244
  has: manager = newAddress;
  says: updateManager stores a new manager, the key signatures are checked against
  for:
  - action
  - evidence-2
  - justification
- id: onlymgr
  source: '0x21404f88ad906610bd4548439eca429b41bff59a'
  file: SpaceStation.sol
  line: 1542
  has: require(msg.sender == manager, "Only manager can call");
  says: manager-only functions check the caller, not a signature
  for:
  - action
  - evidence-2
  - justification
- id: mgr
  call: '0x21404f88ad906610bd4548439eca429b41bff59a'
  fn: manager()(address)
  is: '0x1211Bf2b0CFc86E1898cf3983EE9e0253CCacD4a'
  says: the stored manager at the block
  for:
  - action
  - evidence-2
  - what
- id: mgrcode
  code: '0x1211bf2b0cfc86e1898cf3983ee9e0253ccacd4a'
  is: empty
  says: the manager account has no code at the block
  for:
  - evidence-2
  - what
- id: mgrnonce
  nonce: '0x1211bf2b0cfc86e1898cf3983ee9e0253ccacd4a'
  min: 144
  says: the manager key has sent at least 144 transactions
  for:
  - notes
- id: paused
  call: '0x21404f88ad906610bd4548439eca429b41bff59a'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - what
- id: feegate
  source: '0x21404f88ad906610bd4548439eca429b41bff59a'
  file: SpaceStation.sol
  line: 1487
  has: require(campaignFeeConfigs[_cid][Operation.Default].isActive, "Operation(DEFAULT) should be activated");
  says: a claim needs an activated campaign
  for:
  - what
- id: activate
  source: '0x21404f88ad906610bd4548439eca429b41bff59a'
  file: SpaceStation.sol
  lines:
  - 1071
  - 1077
  has: ) external onlyManager {
  says: only the manager activates a campaign
  for:
  - what
- id: cid0
  call: '0x21404f88ad906610bd4548439eca429b41bff59a'
  fn: claimBatch(uint256,address,uint256[],uint256[],bytes)()
  args:
  - 0
  - '0x0000000000000000000000000000000000000001'
  - - 1
  - - 1
  - 0x
  reverts_with: Operation(DEFAULT) should be activated
  says: campaign 0 is not active at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x21404f88ad906610bd4548439eca429b41bff59a'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-21404f88, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the card must say the signed path is dormant: no campaign is shown activated (no activation
    event after initialize, EIP-712 domain never initialized, one transaction ever), so claims cannot run until
    the manager activates one (the card was edited after this answer)'
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SpaceStation 0x21404f88: campaign NFTs mint only with an ECDSA signature from the stored manager
    0x1211 (no code, no ERC-1271), which can replace its own key with updateManager by a direct call. INFORMATIONAL
    PQ-17, a candidate. Correction on the refuter''s objection: the card did not say whether the signed path is
    live or dormant; claims also need a campaign the manager activated, and whether one ever was cannot be read
    through the gateway (logs only 2,000 blocks wide; Etherscan, a lead, shows only initialize), so the card now
    says the path state is open and keeps the question. Holds 0 ETH. The refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify (SpaceStation.sol:1436) needs ECDSA signer == manager, a no-code key that can rotate via onlyManager updateManager (1242); paused false and campaign gate read"
  claims: "3f0fcc93ce7958f3d589ddfd8832181e362a06200be43cfc620f7da9936670ee"
related: []
---

## What happens

It mints campaign NFTs only with an ECDSA signature from its manager, an account with no code. If the manager moves to real code, claims fail; an EIP-7702 delegation keeps working. Not paused; claims also need a campaign the manager activated: whether the path is live or dormant is open.

## Evidence

- [claim and claimBatch](https://etherscan.io/address/0x21404f88ad906610bd4548439eca429b41bff59a#code) require the ECDSA signer to equal the stored manager.
- The [manager](https://etherscan.io/address/0x1211bf2b0cfc86e1898cf3983ee9e0253ccacd4a), an account with no code, can replace itself with updateManager by a direct call.

## Reviewer notes

### Mechanism

claim and claimBatch (onlyNoPaused) hash the claim with EIP-712 and call _verify, which returns ECDSA.recover(digest, signature) == manager (line 1436). ECDSA.recover is OpenZeppelin 3.x: it calls the ecrecover precompile with all gas and has no ERC-1271 branch. claimBatch first calls _payFees, which requires campaignFeeConfigs[cid][Default].isActive; claim checks the signature first and then _payFees. A campaign is activated only by activateCampaign (onlyManager). manager is also the admin: updateManager, setPause, activateCampaign and expireCampaign all require msg.sender == manager, so the manager can still rotate by a direct call after moving to real code. At the block manager and treasury_manager are both 0x1211...cd4a, an account with no code and nonce 144; paused is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a manager with code: _verify and the ECDSA library have none (lines 1436, 259).
- Ruled out: a fixed gas amount: the library calls ecrecover through Solidity, which forwards all gas.
- Ruled out: a proxy or upgrade: the address has no DELEGATECALL and no upgrade function.
- Ruled out: another mint path without the manager's signature: only claim and claimBatch call the StarNFT's mint.
- Ruled out: other copies of this code: not reviewed here; each is its own row.

### Questions

- Was any campaign ever activated here? Read EventActivateCampaign logs (topic 0xd3e69059f9a273aa74e99eaa1d2f96fd3ca637806bcc4cd1ba6b7e3908c7801f) of this address from block 12,742,576 (deployment) to 26,438,999. Etherscan, a lead only, lists no logs at all and only two transactions (deployment and initialize, June 2021). If none, the signed path is dormant until the manager activates a campaign, and the card should say so.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
