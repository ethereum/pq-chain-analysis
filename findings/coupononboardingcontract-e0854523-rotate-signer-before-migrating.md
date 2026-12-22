---
id: coupononboardingcontract-e0854523-rotate-signer-before-migrating
format: 2
title: Coupon holders lose redemptions if the DAO signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Coupons stop when the signer account takes real code; the DAO can replace the key with a configuration
  proposal.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  name: CouponOnboardingContract
  code: verified
  code_url: https://etherscan.io/address/0xe08545237ace6e004472798b5d6068b9d7f85505#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace the coupon signer key with a DAO configuration proposal before the signer account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  file: contracts/adapters/CouponOnboarding.sol
  line: 118
  has: address recoveredKey = ECDSA.recover(hash, signature);
  says: redeemCoupon recovers the coupon signature with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  file: contracts/adapters/CouponOnboarding.sol
  line: 120
  has: require(recoveredKey == signerAddress, "invalid sig");
  says: the recovered address must equal the DAO's configured signer
  for:
  - evidence-1
  - what
- id: signer-config
  source: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  file: contracts/adapters/CouponOnboarding.sol
  lines:
  - 112
  - 113
  has: dao.getAddressConfiguration(SignerAddressConfig)
  says: the signer is read from the DAO's address configuration
  for:
  - evidence-1
  - what
- id: key
  source: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  file: contracts/adapters/CouponOnboarding.sol
  line: 54
  has: keccak256("coupon-onboarding.signerAddress")
  says: the signer configuration key is coupon-onboarding.signerAddress
  for:
  - what
- id: signer
  call: '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  fn: getAddressConfiguration(bytes32)(address)
  args:
  - '0x2b2d04f280ad63526e525ab4a58c15135c57704db39b1bad89a9d025e200b01d'
  is: '0x6b1302c7c63671fdbbe604d1a0ccaab63a025176'
  says: the DAO's configured coupon signer is 0x6B13…5176
  for:
  - action
  - evidence-2
  - justification
- id: signer-then
  call: '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  at: 24326695
  fn: getAddressConfiguration(bytes32)(address)
  args:
  - '0x2b2d04f280ad63526e525ab4a58c15135c57704db39b1bad89a9d025e200b01d'
  is: '0x6b1302c7c63671fdbbe604d1a0ccaab63a025176'
  says: the same signer was configured when the sample coupon was redeemed
  for:
  - evidence-2
- id: signer-code
  code: '0x6b1302c7c63671fdbbe604d1a0ccaab63a025176'
  is: empty
  says: the configured signer has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x6b1302c7c63671fdbbe604d1a0ccaab63a025176'
  is: 0
  says: the configured signer has sent no transactions
  for:
  - evidence-2
- id: redeem
  source: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  file: contracts/adapters/CouponOnboarding.sol
  lines:
  - 99
  - 138
  has: ) external reentrancyGuard(dao) {
  says: redeemCoupon is external with only the reentrancy guard
  for:
  - what
- id: credit
  source: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  file: contracts/adapters/CouponOnboarding.sol
  line: 134
  has: bank.addToBalance(authorizedMember, tokenAddrToMint, amount);
  says: a redeemed coupon credits the named member's bank balance
  for:
  - what
- id: member-add
  source: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  file: contracts/adapters/CouponOnboarding.sol
  line: 136
  has: potentialNewMember(authorizedMember, dao, bank);
  says: the coupon adds the named member to the DAO
  for:
  - what
- id: balance
  call: '0x76dac0ac1b608c8e5d030ddeefb3ce7af7a83d0e'
  fn: balanceOf(address,address)(uint160)
  args:
  - '0x67dd26b2f7f08357937876d14369cf5efb836663'
  - '0x00000000000000000000000000000000000Ff1CE'
  is: 1000000
  says: the sample coupon's member holds the 1,000,000 units credited by the redemption
  for:
  - evidence-2
- id: member
  call: '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  fn: isMember(address)(bool)
  args:
  - '0x67dd26b2f7f08357937876d14369cf5efb836663'
  is: true
  says: the sample coupon's member is a DAO member
  for:
  - evidence-2
- id: tx
  tx: '0x200dad0a5e5238e35d18d16bb6d5f3a60d63d02be75398039c64f46c8c181cd2'
  to: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  ok: true
  says: a real coupon redemption transaction succeeded
  for:
  - evidence-2
  - what
- id: log
  logs: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  topic: '0xc761c7e179107268c13117c13d4201d156d9e466dc50fd48486d025f00f280c4'
  from: 24326695
  to: 24326695
  count: 1
  has: 67dd26b2f7f08357937876d14369cf5efb836663
  says: the redemption emitted CouponRedeemed for the member
  for:
  - evidence-2
- id: hash
  call: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  fn: hashCouponMessage(address,(address,uint256,uint256))(bytes32)
  args:
  - '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  - - '0x67dd26b2f7f08357937876d14369cf5efb836663'
    - 1000000
    - 1580
  is: '0x0a12f6682997a2dbf11aebcd01fafb742c499cbbb29f4506832e180e5b48816f'
  says: the sample coupon hashes to the signed message
  for:
  - evidence-2
- id: sig
  call: '0x0000000000000000000000000000000000000001'
  data: '0x0a12f6682997a2dbf11aebcd01fafb742c499cbbb29f4506832e180e5b48816f000000000000000000000000000000000000000000000000000000000000001c68cceb2b8525d867771bdd290a6fd74d7c231925f20ddec5f3f6d6931b56664e4c13efc8ed1831d51df968a093adccad59975fae47cf5c7fd50f20980d256e92'
  is: '0x0000000000000000000000006b1302c7c63671fdbbe604d1a0ccaab63a025176'
  says: the sample coupon signature recovers the configured signer 0x6B13…5176
  for:
  - evidence-2
- id: ecdsa-zero
  source: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 160
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a zero recovery is returned as InvalidSignature
  for:
  - what
- id: ecdsa-revert
  source: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts on an invalid signature
  for:
  - what
- id: no-proxy
  storage: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: configure
  source: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  file: contracts/adapters/CouponOnboarding.sol
  line: 72
  has: dao.setAddressConfiguration(SignerAddressConfig, signerAddress);
  says: configureDao writes the signer into the DAO's address configuration
  for:
  - notes
- id: configure-gate
  source: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  file: contracts/adapters/CouponOnboarding.sol
  line: 71
  has: ) external onlyAdapter(dao) {
  says: configureDao is callable only by an adapter of the DAO
  for:
  - notes
- id: configure-revert
  call: '0xe08545237ace6e004472798b5d6068b9d7f85505'
  fn: configureDao(address,address,address)
  args:
  - '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  - '0x6b1302c7c63671fdbbe604d1a0ccaab63a025176'
  - '0x00000000000000000000000000000000000Ff1CE'
  from: '0xb18ebca2464bc4db22dc36e6e0964673902f5846'
  reverts_with: accessDenied
  says: configureDao reverts with accessDenied when called from the Configuration adapter
  for:
  - notes
- id: acl
  call: '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  fn: hasAdapterAccess(address,uint8)(bool)
  args:
  - '0xe08545237ace6e004472798b5d6068b9d7f85505'
  - 3
  is: false
  says: this adapter's ACL has no SET_CONFIGURATION flag
  for:
  - notes
- id: state
  call: '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  fn: state()(uint8)
  is: 1
  says: the DAO is READY, not in creation mode
  for:
  - notes
- id: dao-set
  source: '0x09be8dc299168b6af79158a2051fac0abf02f89e'
  file: contracts/core/DaoRegistry.sol
  lines:
  - 246
  - 248
  has: hasAccess(this, AclFlag.SET_CONFIGURATION)
  says: setAddressConfiguration requires SET_CONFIGURATION
  for:
  - action
  - evidence-3
  - justification
- id: dao-clone
  bytecode: '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  has: 09be8dc299168b6af79158a2051fac0abf02f89e
  says: the DAO clone delegates to the DaoRegistry implementation 0x09be…
  for:
  - notes
- id: config-acl
  call: '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  fn: hasAdapterAccess(address,uint8)(bool)
  args:
  - '0xb18ebca2464bc4db22dc36e6e0964673902f5846'
  - 3
  is: true
  says: the Configuration adapter has SET_CONFIGURATION permission
  for:
  - action
  - evidence-3
  - justification
- id: config-set
  source: '0xb18ebca2464bc4db22dc36e6e0964673902f5846'
  file: contracts/adapters/Configuration.sol
  line: 112
  has: dao.setAddressConfiguration(config.key, config.addressValue);
  says: a configuration proposal writes address configurations, including the signer key
  for:
  - action
  - evidence-3
  - justification
- id: config-member
  source: '0xb18ebca2464bc4db22dc36e6e0964673902f5846'
  file: contracts/adapters/Configuration.sol
  line: 57
  has: ) external override onlyMember(dao) reentrancyGuard(dao) {
  says: a DAO member submits a configuration proposal
  for:
  - action
  - evidence-3
  - justification
- id: config-vote
  source: '0xb18ebca2464bc4db22dc36e6e0964673902f5846'
  file: contracts/adapters/Configuration.sol
  lines:
  - 98
  - 102
  has: votingContract.voteResult(dao, proposalId) == IVoting.VotingState.PASS
  says: processProposal requires the proposal's vote to pass
  for:
  - action
  - evidence-3
  - justification
- id: voting
  call: '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  fn: getAdapterAddress(bytes32)(address)
  args:
  - '0x0e49311626a26ba5be58a3b13d239908e80ce0dffdd5c50bf1d9c82ff35d1ab3'
  is: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  says: the DAO has a registered voting adapter
  for:
  - action
  - evidence-3
  - justification
- id: voting-vote
  selector: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  fn: voteResult(address,bytes32)
  says: the voting adapter implements voteResult
  for:
  - action
  - evidence-3
  - justification
- id: voting-name
  call: '0x8ce2ef998bdfca14ae6ea8cc9223c33a995aef9e'
  fn: getAdapterName()(string)
  is: OffchainVotingContract
  says: the registered voting adapter is OffchainVotingContract
  for:
  - notes
- id: members
  call: '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  fn: getNbMembers()(uint256)
  is: 60
  says: the DAO has 60 members
  for:
  - action
  - evidence-3
- id: manager-signer
  call: '0xba3129bcf4338034e4641f125cd11e02a738c44f'
  fn: getAddressConfiguration(bytes32)(address)
  args:
  - '0xccb792cf5c872f54ba26dbd36631db113bbeb25e8fe13d33c3c23e2828cc0538'
  is: '0x6b1302c7c63671fdbbe604d1a0ccaab63a025176'
  says: the same account is the Manager adapter's signer
  for:
  - notes
- id: manager-set
  source: '0xdf843a6ca37281e368211ee941f632557498e574'
  file: contracts/adapters/Manager.sol
  line: 259
  has: dao.setAddressConfiguration(config.key, config.addressValue);
  says: the Manager's signed proposal writes address configurations
  for:
  - notes
- id: manager-sig
  source: '0xdf843a6ca37281e368211ee941f632557498e574'
  file: contracts/adapters/Manager.sol
  lines:
  - 125
  - 130
  has: SignatureChecker.isValidSignatureNow(
  says: the Manager checks its signed proposal against Manager.signerAddress with SignatureChecker
  for:
  - notes
- id: manager-configure
  source: '0xdf843a6ca37281e368211ee941f632557498e574'
  file: contracts/adapters/Manager.sol
  line: 100
  has: dao.setAddressConfiguration(SignerAddressConfig, signerAddress);
  says: the Manager's configureDao writes Manager.signerAddress, not the coupon key
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe08545237ace6e004472798b5d6068b9d7f85505'
  is: 0
  says: the contract holds 0 ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e0854523, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: third-party: CouponOnboardingContract''s
    redeemCoupon recovers the coupon with ECDSA and requires equality with the DAO''s configured signer; the member
    or a relayer sends the redemption and cannot make the signer vouch; the DAO can replace the key by a configuration
    proposal through its Configuration adapter. Author and refuter agree; no reader correction. Card checked with
    verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: redeemCoupon recovers the coupon with ECDSA and requires equality with the DAO's configured signer, which is an account with no code; the member or a relayer sends the redemption, not the signer, so unfixed third-party fits; the DAO can replace the key by a configuration proposal through the Configuration adapter; no other card covers this contract."
  claims: "47fe7f329dcb035331c2c0ab223f2221e2a79a0258c144cf00e848d6e6fb736d"
related: []
---

## What happens

Coupons redeem when ECDSA recovery matches the DAO's signer, crediting the named member's balance and membership. The member or a relayer submits it, not the signer; if the signer account takes real code, ECDSA recovery fails and coupon holders cannot redeem. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xe08545237ace6e004472798b5d6068b9d7f85505#code) recovers each coupon with ECDSA and requires it to equal the DAO's configured signer.
- The [DAO](https://etherscan.io/address/0xba3129bcf4338034e4641f125cd11e02a738c44f#code) configures signer [0x6B13…5176](https://etherscan.io/address/0x6b1302c7c63671fdbbe604d1a0ccaab63a025176), an account with no code and nonce 0; a [sample redemption](https://etherscan.io/tx/0x200dad0a5e5238e35d18d16bb6d5f3a60d63d02be75398039c64f46c8c181cd2) recovered it.
- The DAO's [Configuration adapter](https://etherscan.io/address/0xb18ebca2464bc4db22dc36e6e0964673902f5846#code) writes address configurations, including the signer key, when a member proposal passes a vote.

## Reviewer notes

### Mechanism

redeemCoupon (CouponOnboarding.sol 99-138) reads the signer from the DAO's addressConfiguration under keccak256("coupon-onboarding.signerAddress") (112-113, 53-54), hashes the coupon with the DAO address, chain id and this contract (81-97, 115-116), recovers it with OpenZeppelin ECDSA.recover (118) and requires equality with the signer (120). It sets the nonce flag, reads tokenAddrToMint (UNITS, 0x000...Ff1CE), credits the member through the bank (134) and adds the member (136). OpenZeppelin tryRecover calls ecrecover (ECDSA.sol 157) and returns InvalidSignature when it returns zero (158-160), so recover reverts (27); under EIP-8151 ecrecover returns zero when the signer account has real code, so redeemCoupon reverts (an EIP-7702 delegation still recovers). The DAO 0xba31… is a clone of DaoRegistry 0x09be…; its signer is 0x6B13…5176 (no code, nonce 0), also the Manager signer. The Configuration adapter 0xb18e… writes address configurations after a member proposal passes the voting adapter; the Manager adapter 0xdf84… writes them when signed by its signer. This contract's configureDao is onlyAdapter and calls setAddressConfiguration, but this adapter's ACL is 64, so configureDao reverts accessDenied.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: redeemCoupon calls ECDSA.recover directly (CouponOnboarding.sol 118); the inherited Signatures.isValidSignature view is not called on this path.
- Ruled out: configureDao: this adapter's ACL is 64 (NEW_MEMBER only) and the DAO is READY, so configureDao reverts accessDenied from an adapter; it cannot set the key.
- Ruled out: Key replacement: the Configuration adapter (ACL 10, SET_CONFIGURATION) writes address configurations in processProposal after a member proposal passes the OffchainVotingContract voting adapter; the Manager adapter (ACL 59) writes them in processSignedProposal signed by Manager.signerAddress, the same 0x6B13…. Not fixed in code or upgrade-only.
- Ruled out: Not PQ-15: the coupon signature is checked in the same call that credits the member; not PQ-16: the recovered address is the DAO's signer, not the member; not PQ-19: no direct call redeems the same coupon.
- Ruled out: Not PQ-14: ECDSA.sol calls ecrecover without a gas cap (157); nothing breaks on activation day.
- Ruled out: Not a proxy: EIP-1967 slot empty; no upgradeTo selector; one copy of the code (copies 1).
- Ruled out: Value: 0 ETH held at the block; value.usd 0; the coupon credits internal UNITS to the named member.
- Ruled out: Not a wallet: one operator signer, not an owner set.
- Ruled out: Sample redemption: tx 0x200dad… at block 24,326,695 (2026-01-27) was sent by 0x1C8c…, not the member 0x67dd… or the signer; its signature recovers the configured signer and the member's UNITS balance is 1,000,000.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
