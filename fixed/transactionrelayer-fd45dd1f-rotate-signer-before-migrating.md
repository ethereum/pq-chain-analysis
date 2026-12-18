---
id: transactionrelayer-fd45dd1f-rotate-signer-before-migrating
format: 2
title: Securitize relayer stops relaying if its signing keys take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signing key takes real code; the master can grant the issuer role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd45dd1f78f9501b4e37b7a02e24ec29da64917f'
  name: TransactionRelayer
  project: securitize
  code: verified
  code_url: https://etherscan.io/address/0xa9dd4d527bb3974188a01522f888a2e38265bcc9#code
  proxy_of: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move signing to a fresh ECDSA key with setRole, removeRole or setServiceOwner before any signing key's account
  takes real code.
evidence_level: source
checks:
- id: team
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/TransactionRelayer.sol
  line: 2
  has: Copyright 2024 Securitize Inc. All rights reserved.
  says: the verified source of the code this proxy runs names Securitize
  for:
  - project
  - what
- id: impl
  call: '0xfd45dd1f78f9501b4e37b7a02e24ec29da64917f'
  fn: getImplementationAddress()(address)
  is: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  says: the proxy runs the TransactionRelayer implementation
  for:
  - what
- id: entry
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/TransactionRelayer.sol
  lines:
  - 107
  - 120
  has: require(params[2] >= block.number, "Transaction too old");
  says: the signed entry point checks only the params length and the signed block limit before the signature
  for:
  - what
- id: ecdsa
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/TransactionRelayer.sol
  line: 185
  has: address recovered = ecrecover(totalHash, sigV, sigR, sigS);
  says: the order's v, r, s are recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/TransactionRelayer.sol
  lines:
  - 187
  - 188
  has: require(approverRole == ROLE_ISSUER || approverRole == ROLE_MASTER, 'Invalid signature');
  says: the recovered key must hold the issuer or master role in the trust service
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/TransactionRelayer.sol
  lines:
  - 190
  - 205
  has: success := call(
  says: after the check the relayer increments the nonce and calls the destination with the signed value, data and
    gas limit
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  has: 1626ba7e
  absent: true
  says: the relayer's code holds no ERC-1271 selector
  for:
  - what
- id: live
  call: '0xfd45dd1f78f9501b4e37b7a02e24ec29da64917f'
  data: '0x7a08cdb7000000000000000000000000000000000000000000000000000000000000001b2c33159d380427c0f1716831255166e602e09e99b54460c92f3af0bea544762f7ee858f09032a6212b2c8e0a1748a098856f2f67e2dadb077c7ef3d81a830c850000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000b7265766965772d7465737400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000001936d57'
  override:
    '0x712244c054244432d0f9ea16a56121598eba7a2c':
      stateDiff:
        '0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b': '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: 0x
  says: an order signed by a key given the issuer role (by state override) executes at the block
  for:
  - what
- id: badsig
  call: '0xfd45dd1f78f9501b4e37b7a02e24ec29da64917f'
  data: '0x7a08cdb7000000000000000000000000000000000000000000000000000000000000001b2c33159d380427c0f1716831255166e602e09e99b54460c92f3af0bea544762f7ee858f09032a6212b2c8e0a1748a098856f2f67e2dadb077c7ef3d81a830c850000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000b7265766965772d7465737400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000001936d57'
  reverts_with: Invalid signature
  says: the same order from a key without a role is refused
  for:
  - notes
- id: trust
  call: '0xfd45dd1f78f9501b4e37b7a02e24ec29da64917f'
  fn: getDSService(uint256)(address)
  args:
  - 1
  is: '0x712244c054244432d0f9ea16a56121598eba7a2c'
  says: the relayer's trust service at the block
  for:
  - what
- id: trustimpl
  call: '0x712244c054244432d0f9ea16a56121598eba7a2c'
  fn: getImplementationAddress()(address)
  is: '0x54687c2bd1bcb739bc2e9f45ae8d9ab27b9a5623'
  says: the trust service runs the TrustService implementation
  for:
  - notes
- id: owner
  call: '0xfd45dd1f78f9501b4e37b7a02e24ec29da64917f'
  fn: owner()(address)
  is: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  says: the relayer's owner at the block
  for:
  - evidence-2
- id: ownermaster
  call: '0x712244c054244432d0f9ea16a56121598eba7a2c'
  fn: getRole(address)(uint8)
  args:
  - '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: 1
  says: the relayer's owner holds the master role
  for:
  - action
  - evidence-2
  - justification
- id: ownereoa
  code: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: issuer
  call: '0x712244c054244432d0f9ea16a56121598eba7a2c'
  fn: getRole(address)(uint8)
  args:
  - '0x5072ed40eba6be38c2370cad1cb1df0202924e53'
  is: 2
  says: this account holds the issuer role
  for:
  - notes
- id: issuereoa
  code: '0x5072ed40eba6be38c2370cad1cb1df0202924e53'
  is: empty
  says: the issuer account has no code at the block
  for:
  - notes
- id: selfrole
  call: '0x712244c054244432d0f9ea16a56121598eba7a2c'
  fn: getRole(address)(uint8)
  args:
  - '0xfd45dd1f78f9501b4e37b7a02e24ec29da64917f'
  is: 2
  says: the relayer itself holds the issuer role in the trust service
  for:
  - notes
- id: onlymaster
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/service/ServiceConsumer.sol
  line: 51
  has: require(owner() == msg.sender || trustManager.getRole(msg.sender) == ROLE_MASTER, "Insufficient trust level");
  says: owner-or-master functions check the direct caller
  for:
  - notes
- id: setdssrc
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/service/ServiceConsumer.sol
  lines:
  - 143
  - 144
  has: function setDSService(uint256 _serviceId, address _address) public override onlyMaster returns (bool) {
  says: setDSService replaces a service, the trust service included
  for:
  - notes
- id: setds
  call: '0xfd45dd1f78f9501b4e37b7a02e24ec29da64917f'
  fn: setDSService(uint256,address)(bool)
  args:
  - 1
  - '0x000000000000000000000000000000000000beef'
  from: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: true
  says: the owner can repoint the trust service by a direct call
  for:
  - evidence-2
- id: setdsno
  call: '0xfd45dd1f78f9501b4e37b7a02e24ec29da64917f'
  fn: setDSService(uint256,address)(bool)
  args:
  - 1
  - '0x000000000000000000000000000000000000beef'
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: Insufficient trust level
  says: an account without the role cannot
  for:
  - notes
- id: authup
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/BaseDSContract.sol
  line: 34
  has: function _authorizeUpgrade(address) internal override onlyMaster {}
  says: upgrades are owner-or-master only
  for:
  - notes
- id: upgrade
  call: '0xfd45dd1f78f9501b4e37b7a02e24ec29da64917f'
  data: '0x4f1ef286000000000000000000000000a9dd4d527bb3974188a01522f888a2e38265bcc900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: 0x
  says: the owner can upgrade the relayer by a direct call
  for:
  - evidence-2
- id: setrolesrc
  source: '0x54687c2bd1bcb739bc2e9f45ae8d9ab27b9a5623'
  file: contracts/trust/TrustService.sol
  lines:
  - 231
  - 234
  has: require(_role == ISSUER || _role == EXCHANGE || _role == TRANSFER_AGENT, "Invalid target role");
  says: setRole grants the issuer role to a new address
  for:
  - evidence-3
- id: setrole
  call: '0x712244c054244432d0f9ea16a56121598eba7a2c'
  fn: setRole(address,uint8)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 2
  from: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: true
  says: the master can grant the issuer role to a new key
  for:
  - action
  - evidence-3
  - justification
- id: setroleiss
  call: '0x712244c054244432d0f9ea16a56121598eba7a2c'
  fn: setRole(address,uint8)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 2
  from: '0x5072ed40eba6be38c2370cad1cb1df0202924e53'
  is: true
  says: an issuer can grant the issuer role to a new key
  for:
  - notes
- id: removerole
  call: '0x712244c054244432d0f9ea16a56121598eba7a2c'
  fn: removeRole(address)(bool)
  args:
  - '0x5072ed40eba6be38c2370cad1cb1df0202924e53'
  from: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: true
  says: the master can remove an issuer key
  for:
  - action
  - evidence-3
- id: svcowner
  call: '0x712244c054244432d0f9ea16a56121598eba7a2c'
  fn: setServiceOwner(address)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: true
  says: the master can move the master role to a new key
  for:
  - action
  - evidence-3
- id: tmaster
  source: '0x54687c2bd1bcb739bc2e9f45ae8d9ab27b9a5623'
  file: contracts/trust/TrustService.sol
  line: 62
  has: require(roles[msg.sender] == MASTER, "Not enough permissions");
  says: the trust service's role checks use the direct caller
  for:
  - notes
- id: other
  call: '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  fn: getImplementationAddress()(address)
  is: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  says: another proxy runs the same implementation
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfd45dd1f78f9501b4e37b7a02e24ec29da64917f'
  is: 0
  says: the relayer holds no ETH at the block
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
- who: r-fd45dd1f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; relayer''s signed orders accept trust-service master or issuer keys; owner/master can
    re-key, simulated; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relayer orders need an ECDSA key with issuer or master role (TransactionRelayer.sol:185-188); live simulation passes, and setRole/removeRole/setServiceOwner calls by the master succeed"
  claims: "4401ec8d1d3b46ced7d393e7aa4d6a8c72c058e378a8c85672c57dd79a38998d"
related: []
---

## What happens

Securitize's relayer runs any call in an order signed with ECDSA by a key its trust service marks issuer or master; the path is open at the block. Once such a key's account takes real code its orders fail; an EIP-7702 delegation keeps working.

## Evidence

- [executeByInvestorWithBlockLimit](https://etherscan.io/address/0xa9dd4d527bb3974188a01522f888a2e38265bcc9#code) recovers one ECDSA signature and runs the order only if that key holds the issuer or master role.
- The [relayer's owner](https://etherscan.io/address/0xe01605f6b6dc593b7d2917f4a0940db2a625b09e) holds the master role and can repoint the trust service or upgrade the relayer by a direct call.
- The [trust service](https://etherscan.io/address/0x54687c2bd1bcb739bc2e9f45ae8d9ab27b9a5623#code) lets the master grant the issuer role to a new key, remove an old one and move the master role.

## Reviewer notes

### Mechanism

executeByInvestorWithBlockLimit (TransactionRelayer.sol 107-120) requires three params and a signed block limit at or above the current block. doExecuteByInvestor hashes the EIP-712 order with the investor's nonce, recovers v, r, s with ecrecover (185) and requires the trust service's role for the recovered address to be issuer or master (187-188); it then increments the nonce and calls the destination with the signed value, data and gas limit (190-205). The trust service is getDSService(1), 0x712244c0. A simulated order signed by a key given the issuer role through a state override executes at the block; the same order without the role reverts with Invalid signature. The owner 0xe01605f6 has no code and holds the master role; 0x5072ed40 has no code and holds the issuer role; the relayer itself holds the issuer role. setDSService and upgrades are owner-or-master only (ServiceConsumer 51, BaseDSContract 34); simulated setDSService and upgradeToAndCall from the owner succeed, and from another account setDSService reverts. In the trust service the master or an issuer can grant the issuer role, the master can remove an issuer and setServiceOwner moves the master role; simulated calls succeed. These checks use the direct caller (TrustService 62), so a key already on real code can still re-key by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the relayer's code has no ERC-1271 selector and the order carries only v, r and s.
- Ruled out: a pause or closed window: the only guards before the signature are the params length and the signed block limit, and a simulated signed order executes at the block.
- Ruled out: the other proxy 0xb34d4954c08f9ddefb1165e72de399a046b59fde runs the same implementation and is a row of its own.
- Ruled out: ETH: the relayer holds none at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
