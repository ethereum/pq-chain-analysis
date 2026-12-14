---
id: externalassetprovideronramp-533ed3be-rotate-signer-before-migrating
format: 2
title: Securitize BUIDL-I on-ramp refuses a signing key whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a signing key's account takes real code; its exchange or issuer role can move
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x533ed3be7ce9d4b1304bb0525e021f9d881249e7'
  name: ExternalAssetProviderOnRamp
  project: securitize
  code: verified
  code_url: https://etherscan.io/address/0xfa2f80b6284efab99d14027a7b16a70e42b0433a#code
  proxy_of: '0xfa2f80b6284efab99d14027a7b16a70e42b0433a'
  copies: 2
  family: 1ebab5f5b49111b85d99dc03be68b031
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Move each signing key's exchange or issuer role to a fresh key in the trust service before that account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xfa2f80b6284efab99d14027a7b16a70e42b0433a'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  line: 173
  has: address signer = ECDSA.recover(digest, signature);
  says: the on-ramp recovers the signer of a pre-approved transaction from an ECDSA signature
  for:
  - evidence-1
  - what
- id: role
  source: '0xfa2f80b6284efab99d14027a7b16a70e42b0433a'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  lines:
  - 177
  - 180
  has: if (signerRole != trustService.EXCHANGE() && signerRole != trustService.ISSUER()) {
  says: the recovered address is accepted only with the exchange or issuer role in the trust service
  for:
  - evidence-1
  - what
- id: trustsvc
  source: '0xfa2f80b6284efab99d14027a7b16a70e42b0433a'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  line: 176
  has: IDSTrustService(dsToken.getDSService(dsToken.TRUST_SERVICE()))
  says: the role is read from the trust service the token points at, service id 1
  for:
  - what
- id: onlyself
  source: '0xfa2f80b6284efab99d14027a7b16a70e42b0433a'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  lines:
  - 91
  - 96
  has: if (_msgSender() != address(this)) {
  says: subscribe refuses every caller but the on-ramp itself
  for:
  - what
- id: selfcall
  source: '0xfa2f80b6284efab99d14027a7b16a70e42b0433a'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  line: 182
  has: Address.functionCall(address(this), txData.data);
  says: the signed data is executed by the on-ramp on itself
  for:
  - what
- id: selector
  source: '0xfa2f80b6284efab99d14027a7b16a70e42b0433a'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  line: 169
  has: '!= this.subscribe.selector'
  says: the signed data must be a call to subscribe
  for:
  - what
- id: register
  source: '0xfa2f80b6284efab99d14027a7b16a70e42b0433a'
  file: contracts/on-ramp/SecuritizeOnRamp.sol
  lines:
  - 129
  - 136
  has: _registerInvestor(
  says: every subscription registers or updates the investor in the registry service first
  for:
  - evidence-3
  - what
- id: ecrecover
  source: '0xfa2f80b6284efab99d14027a7b16a70e42b0433a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer comes from the ecrecover precompile, and a null answer is an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: throws
  source: '0xfa2f80b6284efab99d14027a7b16a70e42b0433a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: the recovery reverts when the precompile returns nothing
  for:
  - justification
  - what
- id: delegation
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns empty output for an account with real code and still recovers an EIP-7702 delegation
  for:
  - evidence-1
- id: setrole
  source: '0x54687c2bd1bcb739bc2e9f45ae8d9ab27b9a5623'
  file: contracts/trust/TrustService.sol
  lines:
  - 231
  - 237
  has: function setRole(address _address, uint8 _role)
  says: the trust service can give a role to another address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removerole
  source: '0x54687c2bd1bcb739bc2e9f45ae8d9ab27b9a5623'
  file: contracts/trust/TrustService.sol
  line: 245
  has: function removeRole(address _address)
  says: and take it from the old address
  for:
  - action
- id: master
  call: '0x712244c054244432d0f9ea16a56121598eba7a2c'
  fn: getRole(address)(uint8)
  args:
  - '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: 1
  says: the account the trust service stores as its owner holds the master role at the block
  for:
  - action
  - evidence-2
  - justification
- id: master-live
  nonce: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: 16
  says: that account is an EOA that has sent 16 transactions
  for:
  - action
  - evidence-2
- id: trust-set
  call: '0x6a9da2d710bb9b700acde7cb81f10f1ff8c89041'
  fn: getDSService(uint256)(address)
  args:
  - 1
  is: '0x712244c054244432d0F9eA16a56121598eBa7a2c'
  says: the token this on-ramp serves points at that trust service for service id 1
  for:
  - evidence-2
  - what
- id: onramp-role
  call: '0x712244c054244432d0f9ea16a56121598eba7a2c'
  fn: getRole(address)(uint8)
  args:
  - '0x533ed3be7ce9d4b1304bb0525e021f9d881249e7'
  is: 0
  says: the on-ramp itself holds no role in the trust service at the block
  for:
  - evidence-3
  - what
- id: registry
  call: '0xf8e91fa34311876302d36d14b4f246044fd4332a'
  fn: getDSService(uint256)(address)
  args:
  - 1
  is: '0x712244c054244432d0F9eA16a56121598eBa7a2c'
  says: the registry service the on-ramp calls reads roles from the same trust service
  for:
  - evidence-3
  - what
- id: registry-check
  source: '0x9aa37ef5b1e75e4c6f7e87f79ac2a4d06e23748a'
  file: contracts/registry/RegistryService.sol
  line: 62
  has: public override onlyIssuerOrTransferAgentOrAbove returns (bool)
  says: updating an investor needs the issuer, transfer agent or master role
  for:
  - evidence-3
  - what
- id: registry-mod
  source: '0x9aa37ef5b1e75e4c6f7e87f79ac2a4d06e23748a'
  file: contracts/service/ServiceConsumer.sol
  lines:
  - 58
  - 62
  has: trustManager.getRole(msg.sender) == ROLE_TRANSFER_AGENT
  says: the role it checks is the caller's own, here the on-ramp's
  for:
  - evidence-3
  - what
- id: sim-role
  call: '0x533ed3be7ce9d4b1304bb0525e021f9d881249e7'
  data: '0xb6c35e18000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041eaac7470d1c011281f925966a397add400b2f38aeb6f710aac008bfd70a1bbf04273e69a4e2482274f65d5ac994bdfae3689edcbfc9625edafc2df2b9b893af61b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000533ed3be7ce9d4b1304bb0525e021f9d881249e700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f746573742d696e766573746f722d31000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002243ca90bd400000000000000000000000000000000000000000000000000000000000001400000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000001936d570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f746573742d696e766573746f722d3100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002555300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Insufficient trust level
  says: with the exchange role stubbed at the signer, the signed call passes the role check and stops in the registry
  override:
    '0x712244c054244432d0f9ea16a56121598eba7a2c':
      stateDiff:
        '0xfffb3a23f5a9cdf440db2b6839b802944cf5b27fce72879b729391003ed23baf': '0x0000000000000000000000000000000000000000000000000000000000000004'
  from: '0x3333333333333333333333333333333333333333'
  for:
  - evidence-3
- id: sim-none
  call: '0x533ed3be7ce9d4b1304bb0525e021f9d881249e7'
  data: '0xb6c35e18000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041eaac7470d1c011281f925966a397add400b2f38aeb6f710aac008bfd70a1bbf04273e69a4e2482274f65d5ac994bdfae3689edcbfc9625edafc2df2b9b893af61b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000533ed3be7ce9d4b1304bb0525e021f9d881249e700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f746573742d696e766573746f722d31000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002243ca90bd400000000000000000000000000000000000000000000000000000000000001400000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000001936d570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f746573742d696e766573746f722d3100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002555300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x6a567a1a'
  says: with no role at the signer, the same signed call reverts InvalidEIP712SignatureError
  from: '0x3333333333333333333333333333333333333333'
  for:
  - notes
- id: token
  call: '0x533ed3be7ce9d4b1304bb0525e021f9d881249e7'
  fn: dsToken()(address)
  is: '0x6a9DA2D710BB9B700acde7Cb81F10F1fF8C89041'
  says: the asset the on-ramp delivers is the token at 0x6a9d
  for:
  - what
- id: symbol
  call: '0x6a9da2d710bb9b700acde7cb81f10f1ff8c89041'
  fn: symbol()(string)
  is: BUIDL-I
  says: that token calls itself BUIDL-I at the block
  for:
  - what
- id: usdc
  call: '0x533ed3be7ce9d4b1304bb0525e021f9d881249e7'
  fn: liquidityToken()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the liquidity token it takes is the token at 0xa0b8
  for:
  - what
- id: usdc-symbol
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: that token calls itself USDC at the block
  for:
  - what
- id: team
  source: '0xfa2f80b6284efab99d14027a7b16a70e42b0433a'
  file: contracts/on-ramp/ExternalAssetProviderOnRamp.sol
  line: 2
  has: Copyright 2026 Securitize Inc. All rights reserved.
  says: the verified source names Securitize as the author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-533ed3be, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The on-ramp''s executePreApprovedTransaction recovers the signer and accepts it only if the trust
    service the token points at answers EXCHANGE or ISSUER; subscribe is reachable only through the contract''s
    own self-call, so the signing account has no direct path. INFORMATIONAL, PQ-17: nothing fails unless a signer''s
    account takes real code, and its role can move first. Dormant at the block: the on-ramp holds no role, and the
    trust service''s master can grant one, so it is dormant rather than closed. Candidate: which accounts hold the
    roles shows only in role-grant logs, and the card names no key. Refuter agreed, re-running the role check and
    a setRole simulation.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executePreApprovedTransaction accepts a signature only when the trust service answers EXCHANGE or ISSUER for the signer, and subscribe is reachable only through the contract's self-call. PQ-17 and INFORMATIONAL fit; the path is dormant and the card says so."
  claims: "3c0c1379fb4a374f1e90e7cba62a85d4dbd7558d006f466e27747a4ecde12724"
related: []
---

## What happens

This on-ramp sells BUIDL-I for USDC. A subscription runs only from a call that an exchange or issuer key signs; a signer whose account takes real code is refused until the trust service moves the role to a new key. The path is dormant: the on-ramp holds no role there, so such calls revert.

## Evidence

- The [signed entry](https://etherscan.io/address/0xfa2f80b6284efab99d14027a7b16a70e42b0433a#code) recovers the signer with ECDSA and requires the exchange or issuer role from the trust service; an EIP-7702 delegation still recovers.
- The [trust service](https://etherscan.io/address/0x712244c054244432d0F9eA16a56121598eBa7a2c#code) is set at the block, and its master can give the exchange or issuer role to a new key.
- At the block the on-ramp holds no role there, so a pre-approved subscription reverts in the [registry](https://etherscan.io/address/0xf8e91Fa34311876302D36D14B4F246044FD4332a#code).

## Reviewer notes

### Mechanism

executePreApprovedTransaction (SecuritizeOnRamp.sol 162-183) requires the signed data to call subscribe (169), builds the EIP-712 digest over the investor id, the destination, the data and that investor's nonce, recovers the signer with OpenZeppelin's ECDSA.recover (173) and accepts it only if the trust service the token points at (176, service id 1) answers EXCHANGE or ISSUER for the recovered address (177-180); it then bumps the nonce and calls subscribe on itself (181-182). subscribe is reachable only through that self-call (91-96, 116). ECDSA.recover reads the precompile (ECDSA.sol 148) and reverts ECDSAInvalidSignature when it answers nothing (149-150, 173), which is what an account with real code makes it do; an EIP-7702 delegation still answers the address. subscribe registers the investor first (129-136), and RegistryService.updateInvestor needs the caller to hold the issuer, transfer agent or master role in the same trust service (RegistryService.sol 62; ServiceConsumer.sol 58-62). The on-ramp's role there is 0 at the block, so every subscription reverts Insufficient trust level; setRole (TrustService.sol 231-237) lets the master give a role to a new key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the implementation's runtime code has no isValidSignature selector, and the only recovery is ECDSA.recover at line 173.
- Ruled out: the same act by a direct call for the signing key: subscribe carries onlySecuritizeOnRamp, so only the on-ramp itself reaches it (91-96, 116, 182); the investor's direct swap is another function and uses no signature.
- Ruled out: the path closed for good: the trust service's master holds role 1 and has sent 16 transactions, and setRole can give the on-ramp the role the registry needs, so the dormancy can be lifted.
- Ruled out: breaks by itself: the recovery is Solidity's ecrecover given all the gas of the call (ECDSA.sol line 148), no gas amount is fixed on the path, and no replay of this contract is on record.
- Ruled out: a signature another party holds and this contract re-checks later: the signature is checked in the same call that uses it (173-182).
- Ruled out: another address's state: the header and every read here are this address's own; 2 addresses run this code and each is its own row.

### Questions

- Which accounts hold the exchange or issuer role in the trust service at the block, and has one signed a pre-approved subscription? Only its role-grant logs show it; the one holder found, the token's issuer service at 0xD8305cCd41fc67Bd7fc0D6653a89452F4c1F7265, is a contract and cannot sign.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
