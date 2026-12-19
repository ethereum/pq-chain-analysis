---
id: issuetokendistributionmanager-ce4a9ee9-rotate-signer-before-migrating
format: 2
title: Referral codes signed by a platform registrar fail if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a registrar key moves to real code; the platform's Super can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce4a9ee91fab7694d3afce3427d25da43c897ec5'
  name: IssueTokenDistributionManager
  code: verified
  code_url: https://etherscan.io/address/0xce4a9ee91fab7694d3afce3427d25da43c897ec5#code
  copies: 2
  family: b3667d928d515b38e5eff71f2c418034
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a registrar key moves its account to real code, add a new plain key as Registrar on the platform
  controller and remove the old one.
evidence_level: source
checks:
- id: ecdsa
  source: '0xce4a9ee91fab7694d3afce3427d25da43c897ec5'
  file: contracts/IssueTokenDistributionManager.sol
  line: 1638
  has: address signer = ecrecover(ethHash, v, r, s);
  says: addReferrerEmailHashAsExpander recovers the registrar's signature with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: admin
  source: '0xce4a9ee91fab7694d3afce3427d25da43c897ec5'
  file: contracts/IssueTokenDistributionManager.sol
  line: 1643
  has: if (!IController(peerTreasuryController).isPlatformAdmin(signer, KECCAK_REGISTRAR)) revert();
  says: the call reverts unless the recovered address is a platform Registrar
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xce4a9ee91fab7694d3afce3427d25da43c897ec5'
  file: contracts/IssueTokenDistributionManager.sol
  line: 1610
  has: if (!IIssueTokenSaleManagerExpansion(sm).isReferrerEmailHashActive(expanderCommitHash)) revert();
  says: the sender's own referral code must be active on the sale manager
  for:
  - what
- id: setref
  source: '0xce4a9ee91fab7694d3afce3427d25da43c897ec5'
  file: contracts/IssueTokenDistributionManager.sol
  line: 1649
  has: IIssueTokenSaleManagerExpansion(sm).setReferrerEmailHash(hash, true);
  says: on success it activates the new referral code on the sale manager
  for:
  - what
- id: sm
  call: '0xce4a9ee91fab7694d3afce3427d25da43c897ec5'
  fn: saleManager()(address)
  is: '0xa3d98498db75e752abb389850d569c8fab3061da'
  says: the sale manager this contract writes to
  for:
  - what
- id: ctl
  call: '0xce4a9ee91fab7694d3afce3427d25da43c897ec5'
  fn: peerTreasuryController()(address)
  is: '0x98b3bbce3bb25cc2ae4145b527165ca0062011e4'
  says: the project controller asked about the signer
  for:
  - what
- id: platform
  call: '0x98b3bbce3bb25cc2ae4145b527165ca0062011e4'
  fn: PLATFORM_CONTROLLER()(address)
  is: '0x789b3fada6dcc8ce6cd1d1171e845885a27813b0'
  says: the project controller forwards platform-admin questions to this platform controller
  for:
  - action
  - evidence-1
- id: fwd
  source: '0x98b3bbce3bb25cc2ae4145b527165ca0062011e4'
  file: contracts/Controller.sol
  line: 681
  has: return  IController(PLATFORM_CONTROLLER).isOfficialEntityFast(adminHash, addr);
  says: isPlatformAdmin asks the platform controller's list
  for:
  - action
  - evidence-1
  - what
- id: zero
  call: '0x98b3bbce3bb25cc2ae4145b527165ca0062011e4'
  fn: isPlatformAdmin(address,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  reverts_with: '0x27fd0962'
  says: a zero recovery makes the registrar check revert with BadAddr
  for:
  - what
- id: reg1
  call: '0x98b3bbce3bb25cc2ae4145b527165ca0062011e4'
  fn: isPlatformAdmin(address,bytes32)(bool)
  args:
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  is: true
  says: 0xead140af… is an active platform Registrar
  for:
  - notes
- id: reg2
  call: '0x98b3bbce3bb25cc2ae4145b527165ca0062011e4'
  fn: isPlatformAdmin(address,bytes32)(bool)
  args:
  - '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  is: true
  says: 0x60c45e6d… is an active platform Registrar
  for:
  - notes
- id: regcount
  call: '0x789b3fada6dcc8ce6cd1d1171e845885a27813b0'
  fn: getEntityCount(bytes32)(uint256)
  args:
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  is: 2
  says: the platform's Registrar list has two entries
  for:
  - notes
- id: k1eoa
  code: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: empty
  says: registrar and Super 0xead140af… is a plain account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: k2eoa
  code: '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  is: empty
  says: registrar 0x60c45e6d… is a plain account
  for:
  - notes
- id: dmsc
  call: '0x98b3bbce3bb25cc2ae4145b527165ca0062011e4'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0x0c3f32ed3a01a8e621759e53dd99ded3fdc58eed2b4be7383666a02fd2a759c5'
  - '0xce4a9ee91fab7694d3afce3427d25da43c897ec5'
  is: true
  says: this contract is an official SmartContract of the project, so the sale manager accepts its write
  for:
  - what
- id: smgate
  source: '0xa3d98498db75e752abb389850d569c8fab3061da'
  file: contracts/IssueTokenSaleManager.sol
  lines:
  - 602
  - 607
  has: KECCAK_SMART_CONTRACT, msg.sender,
  says: setReferrerEmailHash admits a TokenAdmin or an official SmartContract
  for:
  - what
- id: flags
  call: '0xa3d98498db75e752abb389850d569c8fab3061da'
  fn: projectFlags()(uint32)
  is: 1327513664
  says: bit 1 (referral required) and bit 2 (referral expansion) are clear
  for:
  - what
- id: flagconst
  source: '0xa3d98498db75e752abb389850d569c8fab3061da'
  file: contracts/IssueTokenSaleManager.sol
  lines:
  - 483
  - 484
  has: uint8 private constant PF_REFERRAL_EMAIL_REQUIRED = 1;
  says: referral required is bit 1
  for:
  - what
- id: flaguse
  source: '0xa3d98498db75e752abb389850d569c8fab3061da'
  file: contracts/IssueTokenSaleManager.sol
  lines:
  - 2248
  - 2251
  has: if (!isReferrerEmailHashActive(referredByEmailHash)) revert ReferrerNotActive();
  says: registration requires an active referral code when the referral flag is on
  for:
  - what
- id: setflags
  source: '0xa3d98498db75e752abb389850d569c8fab3061da'
  file: contracts/IssueTokenSaleManager.sol
  lines:
  - 881
  - 885
  has: function setProjectFlags(uint32 newFlags) external {
  says: a TokenAdmin sets the project flags
  for:
  - what
- id: tadmin
  source: '0xa3d98498db75e752abb389850d569c8fab3061da'
  file: contracts/IssueTokenSaleManager.sol
  line: 586
  has: if (!IController(peerTreasuryController).isOfficialEntityFast(KECCAK_TOKEN_ADMIN, msg.sender)) revert NotTokenAdmin();
  says: _requireTokenAdmin asks the project controller's TokenAdmin list
  for:
  - what
- id: k1ta
  call: '0x98b3bbce3bb25cc2ae4145b527165ca0062011e4'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0xd01c1f89706a0671c5c44ffc5d689adc3a21bfa657c0a0afa7ee1daea6936cb3'
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: true
  says: 0xead140af… is a TokenAdmin of the project
  for:
  - what
- id: k2ta
  call: '0x98b3bbce3bb25cc2ae4145b527165ca0062011e4'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0xd01c1f89706a0671c5c44ffc5d689adc3a21bfa657c0a0afa7ee1daea6936cb3'
  - '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  is: false
  says: registrar 0x60c45e6d… is not a TokenAdmin of the project
  for:
  - notes
- id: remove
  source: '0x789b3fada6dcc8ce6cd1d1171e845885a27813b0'
  file: contracts/Controller.sol
  lines:
  - 625
  - 652
  has: if (!isOfficialEntityFast(KECCAK_SUPER_ADMIN, msg.sender)) revert OnlySuper();
  says: a platform Super removes a Registrar with removeOfficialEntity
  for:
  - action
  - evidence-2
  - justification
- id: add
  source: '0x789b3fada6dcc8ce6cd1d1171e845885a27813b0'
  file: contracts/Controller.sol
  lines:
  - 479
  - 510
  has: if (!isOfclSC && !isOfficialEntityFast(KECCAK_SUPER_ADMIN, msg.sender)) revert OnlySuper();
  says: a platform Super adds a Registrar with addOfficialEntity
  for:
  - action
  - evidence-2
  - justification
- id: super
  call: '0x789b3fada6dcc8ce6cd1d1171e845885a27813b0'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0xd732b5956b958ee551c6a12db95e096f9b8a89621d01f137c835e13f57d2c8b4'
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: true
  says: 0xead140af… is a Super of the platform controller
  for:
  - action
  - evidence-2
  - justification
- id: supercount
  call: '0x789b3fada6dcc8ce6cd1d1171e845885a27813b0'
  fn: getEntityCount(bytes32)(uint256)
  args:
  - '0xd732b5956b958ee551c6a12db95e096f9b8a89621d01f137c835e13f57d2c8b4'
  is: 1
  says: the platform controller's Super list has one entry
  for:
  - evidence-2
- id: active
  call: '0xa3d98498db75e752abb389850d569c8fab3061da'
  fn: saleActive()(bool)
  is: false
  says: the sale is not active at the block
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce4a9ee91fab7694d3afce3427d25da43c897ec5'
  is: 0
  says: this contract holds no USDC, its distribution stablecoin
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xce4a9ee91fab7694d3afce3427d25da43c897ec5'
  is: 0
  says: this contract holds no ETH
  for:
  - notes
- id: direct
  source: '0xa3d98498db75e752abb389850d569c8fab3061da'
  file: contracts/IssueTokenSaleManager.sol
  lines:
  - 922
  - 931
  has: function setReferrerEmailHash(bytes32 hash, bool isActive) public {
  says: a TokenAdmin can activate a referral code directly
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
- who: r-ce4a9ee9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IssueTokenDistributionManager 0xce4a9ee9. addReferrerEmailHashAsExpander recovers a platform
    registrar''s personal_sign signature with ecrecover. It then needs isPlatformAdmin(signer, Registrar), which
    the project controller 0x98b3bbce passes on to the platform controller 0x789b3fad. If that passes, it turns
    on a referral code on sale manager 0xa3d98498. A zero recovery makes the check revert with BadAddr. The platform
    has two Registrars, 0xead140af and 0x60c45e6d, both plain accounts. Its only Super, 0xead140af, adds and removes
    Registrars. Dormant at block 26438999: projectFlags is 1327513664, so referrals are not required, and saleActive
    is false. A TokenAdmin, for example plain account 0xead140af, can change the flags. The contract holds no ETH
    and no USDC. Rated INFORMATIONAL, PQ-17 rotate-signer-before-migrating. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish registrar-only ECDSA recovery, rejection of zero recovery, live Super key rotation, and the stated referral flags; no duplicate exists."
  claims: "8cb09772e347b85bc7a061ffdb4d1489243c5b42d3b2340957b6b8e70be074b0"
related: []
---

## What happens

This contract activates a referral code on its project's sale for a referrer who sends a platform registrar's ECDSA signature. If the registrar's account takes real code, the call reverts; an EIP-7702 delegation still works. Referrals are not required at the block; a token admin can require them.

## Evidence

- [addReferrerEmailHashAsExpander](https://etherscan.io/address/0xce4a9ee91fab7694d3afce3427d25da43c897ec5#code) recovers the signer with ecrecover and needs it on the platform's Registrar list.
- [The platform controller](https://etherscan.io/address/0x789b3fada6dcc8ce6cd1d1171e845885a27813b0#code) lets its Super, a plain account, add and remove Registrars.

## Reviewer notes

### Mechanism

addReferrerEmailHashAsExpander checks expiry, requires the sender's own referral code to be active on the bound sale manager (0xa3d98498), recovers a personal_sign signature over this contract, the sender, both hashes and the expiry with ecrecover, and requires isPlatformAdmin(signer, Registrar) on the project controller (0x98b3bbce), which forwards to the platform controller (0x789b3fad). It then calls setReferrerEmailHash(hash, true), which the sale manager admits because this contract is an official SmartContract of the project. Under EIP-8151 a registrar with real code recovers as zero; isOfficialEntityFast(…, 0) reverts with BadAddr, so the call reverts. The platform Registrar list has two entries, both active plain accounts: 0xead140af and 0x60c45e6d. The platform controller's one Super, 0xead140af (a plain account), adds and removes Registrars. The sale manager reads referral codes at registration when projectFlags bit 1 is set; projectFlags is 1327513664 (bits 1 and 2 clear), and a TokenAdmin can change it with setProjectFlags.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a registrar with code: the function has none (lines 1612-1643).
- Ruled out: a direct path: a TokenAdmin can call setReferrerEmailHash on the sale manager itself; that is the project admin acting, not the referrer, and registrar 0x60c45e6d is not a TokenAdmin. Registrar 0xead140af is also a TokenAdmin here.
- Ruled out: closed for good: the referral flag is clear and the sale inactive (saleActive false) at the block, but TokenAdmin 0xead140af, a plain account, can set the flags.
- Ruled out: a fault without migration: the recovery forwards all gas and a zero recovery only reverts.
- Ruled out: funds at stake: this contract holds no ETH and no USDC at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
