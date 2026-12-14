---
id: ethenaminting-980c680a-signed-shortcut-lost
format: 2
title: Benefactors whose accounts take real code must name another order signer
status: confirmed
severity: INFORMATIONAL
justification: Works until a benefactor moves to real code; it can then name another signer by its own call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  name: EthenaMinting
  code: verified
  code_url: https://etherscan.io/address/0x980c680a90631c8ea49fa37b47abc3154219ec1a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have each benefactor name a signer without real code via setDelegatedSigner before moving its account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  file: contracts/EthenaMinting.sol
  line: 314
  has: address signer = ecrecover(taker_order_hash, v, r, s);
  says: the order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  file: contracts/EthenaMinting.sol
  line: 315
  has: if (!(signer == order.benefactor || delegatedSigner[signer] == order.benefactor)) revert InvalidSignature();
  says: the recovered address must be the benefactor or a signer delegated by it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: len65
  source: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  file: contracts/EthenaMinting.sol
  line: 312
  has: if (signature.signature_bytes.length != 65) revert InvalidSignatureLength();
  says: only a 65-byte signature passes
  for:
  - evidence-1
  - what
- id: delegate
  source: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  file: contracts/EthenaMinting.sol
  lines:
  - 205
  - 207
  has: delegatedSigner[_delegateTo] = msg.sender;
  says: any account names a delegated signer by its own call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintrole
  source: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  file: contracts/EthenaMinting.sol
  line: 150
  has: onlyRole(MINTER_ROLE) belowMaxMintPerBlock(order.usde_amount)
  says: mint is called by a minter and capped per block
  for:
  - what
- id: redeemrole
  source: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  file: contracts/EthenaMinting.sol
  line: 169
  has: onlyRole(REDEEMER_ROLE) belowMaxRedeemPerBlock(order.usde_amount)
  says: redeem is called by a redeemer and capped per block
  for:
  - what
- id: no1271
  bytecode: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271
  for:
  - what
- id: no1271old
  bytecode: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  has: 20c13b0b
  absent: true
  says: the code never asks legacy ERC-1271
  for:
  - what
- id: capmint
  call: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  fn: maxMintPerBlock()(uint256)
  is: '100000000000000000000000'
  says: the mint cap per block is 100,000 USDe
  for:
  - what
- id: capredeem
  call: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  fn: maxRedeemPerBlock()(uint256)
  is: '100000000000000000000000'
  says: the redeem cap per block is 100,000 USDe
  for:
  - what
- id: minter1
  call: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x13d2e29d174d075fa63cbc335a85d4a39bc71d5b'
  is: true
  says: 0x13d2...5b holds the minter role
  for:
  - what
- id: minter2
  call: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1d475dd6312d21b80eb6123937fe7abc4640ada5'
  is: true
  says: 0x1d47...a5 holds the minter role
  for:
  - what
- id: redeemer1
  call: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x44ac9762eec3a11893fefb11d028bb3102560094137c3ed4518712475b2577cc'
  - '0x13d2e29d174d075fa63cbc335a85d4a39bc71d5b'
  is: true
  says: 0x13d2...5b holds the redeemer role
  for:
  - what
- id: minterkey1
  code: '0x13d2e29d174d075fa63cbc335a85d4a39bc71d5b'
  is: empty
  says: that minter has no code
  for:
  - notes
- id: minterkey2
  code: '0x1d475dd6312d21b80eb6123937fe7abc4640ada5'
  is: empty
  says: that minter has no code
  for:
  - notes
- id: usde
  call: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  fn: usde()(address)
  is: '0x8191dc3053fe4564c17694cb203663d3c07b8960'
  says: the token this contract mints
  for:
  - notes
- id: usdeminter
  call: '0x8191dc3053fe4564c17694cb203663d3c07b8960'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  is: true
  says: the token still lets this contract mint
  for:
  - what
- id: capset
  source: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  file: contracts/EthenaMinting.sol
  line: 189
  has: function setMaxMintPerBlock(uint256 _maxMintPerBlock) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role sets the caps
  for:
  - what
- id: disable
  source: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  file: contracts/EthenaMinting.sol
  line: 199
  has: function disableMintRedeem() external onlyRole(GATEKEEPER_ROLE)
  says: the gatekeeper sets both caps to zero
  for:
  - what
- id: admin
  call: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862'
  is: true
  says: the owner holds the admin role
  for:
  - what
- id: threshold
  call: '0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862'
  fn: getThreshold()(uint256)
  is: 5
  says: the admin needs 5 signatures
  for:
  - notes
- id: gk
  call: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3c63e605be3290ab6b04cfc46c6e1516e626d43236b034f09d7ede1d017beb0c'
  - '0xb6ecae7413a3e78a3e10f15afe3066e79566cca3'
  is: true
  says: 0xb6ec...cca3 holds the gatekeeper role
  for:
  - what
- id: gkkey
  code: '0xb6ecae7413a3e78a3e10f15afe3066e79566cca3'
  is: empty
  says: the gatekeeper has no code
  for:
  - notes
- id: steth
  call: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  fn: isSupportedAsset(address)(bool)
  args:
  - '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  is: true
  says: stETH is a supported asset
  for:
  - notes
- id: native
  call: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  fn: isSupportedAsset(address)(bool)
  args:
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  is: true
  says: the native-token placeholder is supported
  for:
  - notes
- id: custody
  source: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  file: contracts/EthenaMinting.sol
  lines:
  - 210
  - 214
  has: onlyRole(MINTER_ROLE)
  says: transferToCustody moves assets to a custodian for a minter
  for:
  - notes
- id: notproxy
  storage: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation slot
  for:
  - notes
- id: ownercode
  code: '0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862'
  is: contract
  says: the owner and admin is a contract
  for:
  - notes
- id: owner
  call: '0x980c680a90631c8ea49fa37b47abc3154219ec1a'
  fn: owner()(address)
  is: '0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862'
  says: the owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-980c680a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only signer check, live signed path, benefactor can rotate its delegated signer;
    PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOrder (EthenaMinting.sol:312-315) is ECDSA-only with a delegatedSigner fallback set by setDelegatedSigner (205-207); caps, roles and USDe minter read live at the block"
  claims: "72f8c15016c115210b81be7772b4c633576d2c96b45d068a4e9d4a7a04293fff"
related: []
---

## What happens

Role holders mint and redeem USDe here on orders that the benefactor, or a signer it named, signs; only ECDSA counts. It is live: minters hold roles and caps are 100,000 USDe per block; the admin sets them, the gatekeeper can zero them. A benefactor with real code keeps access by naming a signer.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x980c680a90631c8ea49fa37b47abc3154219ec1a#code) takes a 65-byte ECDSA signature and accepts the benefactor or a signer it delegated to.
- [setDelegatedSigner](https://etherscan.io/address/0x980c680a90631c8ea49fa37b47abc3154219ec1a#code) lets any account name a signer by its own call.

## Reviewer notes

### Mechanism

mint (MINTER_ROLE) and redeem (REDEEMER_ROLE) call verifyOrder, which requires a 65-byte signature, recovers it with ecrecover and accepts it when the recovered address is order.benefactor or delegatedSigner[recovered] is the benefactor. setDelegatedSigner(x) stores delegatedSigner[x] = msg.sender, so a benefactor names a signer by its own call; that signer must itself be an account without real code. Guards at the block: maxMintPerBlock and maxRedeemPerBlock are 1e23 each, set by DEFAULT_ADMIN_ROLE (held by the owner, a contract with threshold 5) and zeroed by GATEKEEPER_ROLE (held by 0xb6ec...cca3, an account without code); 0x13d2...5b and 0x1d47...a5 hold MINTER_ROLE and REDEEMER_ROLE and have no code; the token at usde() grants this contract its MINTER_ROLE. Supported assets include stETH and the native-token placeholder. transferToCustody lets a minter move any asset to a listed custodian without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for benefactors with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in in verifyOrder (line 314), which forwards all gas.
- Ruled out: an unused implementation: the address is not a proxy and its own state is set (owner, caps, roles read at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
