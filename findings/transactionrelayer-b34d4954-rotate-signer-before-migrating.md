---
id: transactionrelayer-b34d4954-rotate-signer-before-migrating
format: 2
title: Securitize relayer refuses issuer signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a signer's account takes real code; its issuer or master role can move to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  name: TransactionRelayer
  project: securitize
  code: verified
  code_url: https://etherscan.io/address/0xa9dd4d527bb3974188a01522f888a2e38265bcc9#code
  proxy_of: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move each signing key's issuer or master role to a fresh key in the trust service before that account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/TransactionRelayer.sol
  line: 185
  has: address recovered = ecrecover(totalHash, sigV, sigR, sigS);
  says: the signer is recovered with the ecrecover builtin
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
  says: the recovered address must hold the issuer or master role in the trust service
  for:
  - evidence-1
  - justification
  - what
- id: blocklimit
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/TransactionRelayer.sol
  lines:
  - 117
  - 119
  has: require(params[2] >= block.number, "Transaction too old");
  says: the only guards before the signature are the params length and the signed block limit
  for:
  - what
- id: callout
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/TransactionRelayer.sol
  lines:
  - 190
  - 205
  has: noncePerInvestor[toBytes32(senderInvestor)]++;
  says: after the check the nonce is bumped and the destination is called with the data and value
  for:
  - what
- id: trustsvc
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/service/ServiceConsumer.sol
  lines:
  - 153
  - 155
  has: return IDSTrustService(getDSService(TRUST_SERVICE));
  says: the role is read from the contract stored for service id 1
  for:
  - evidence-1
  - what
- id: trustset
  call: '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  fn: getDSService(uint256)(address)
  args:
  - 1
  is: '0xf5c2a2dfb7ceef960ead6cfda7441436213e8ced'
  says: the trust service is set at the block
  for:
  - what
- id: ts-impl
  storage: '0xf5c2a2dfb7ceef960ead6cfda7441436213e8ced'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000054687c2bd1bcb739bc2e9f45ae8d9ab27b9a5623'
  says: the trust service runs TrustService 0x5468…5623
  for:
  - notes
- id: trustowner
  storage: '0xf5c2a2dfb7ceef960ead6cfda7441436213e8ced'
  slot: '0x0'
  is: '0x00000000000000000000000059c1eacec450c57dcb9b8725d0f96635c2b676ee'
  says: the trust service's owner slot holds 0x59c1…76ee
  for:
  - notes
- id: sim-live
  call: '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  data: '0x7a08cdb7000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001936d58'
  reverts_with: Invalid signature
  says: a signed call with a junk signature and a block limit one block ahead passes every guard and reverts only
    at the role check
  for:
  - what
- id: legacy
  call: '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  data: '0x13c01cb9000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not implemented
  says: execute reverts not implemented
  for:
  - notes
- id: legacy-src
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/TransactionRelayer.sol
  lines:
  - 83
  - 95
  has: require(false, "not implemented");
  says: executeByInvestor reverts not implemented
  for:
  - notes
- id: no1271
  selector: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no1271-old
  selector: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - what
- id: owner
  call: '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  fn: owner()(address)
  is: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  says: the relayer's owner at the block
  for:
  - evidence-2
- id: owner-code
  code: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  is: 64
  says: the owner account has sent 64 transactions
  for:
  - notes
- id: master
  call: '0xf5c2a2dfb7ceef960ead6cfda7441436213e8ced'
  fn: getRole(address)(uint8)
  args:
  - '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  is: 1
  says: the owner account holds the master role in the trust service
  for:
  - evidence-2
- id: iss1
  call: '0xf5c2a2dfb7ceef960ead6cfda7441436213e8ced'
  fn: getRole(address)(uint8)
  args:
  - '0x22f53b51e4272f954f25bc377b1b759c6c5a528b'
  is: 2
  says: 0x22f5…528b holds the issuer role
  for:
  - what
- id: iss1-code
  code: '0x22f53b51e4272f954f25bc377b1b759c6c5a528b'
  is: empty
  says: 0x22f5…528b has no code
  for:
  - what
- id: iss2
  call: '0xf5c2a2dfb7ceef960ead6cfda7441436213e8ced'
  fn: getRole(address)(uint8)
  args:
  - '0x506a9c4f170e9224f4b2fb3f9661f168b93a15e8'
  is: 2
  says: 0x506a…15e8 holds the issuer role
  for:
  - notes
- id: iss2-code
  code: '0x506a9c4f170e9224f4b2fb3f9661f168b93a15e8'
  is: empty
  says: 0x506a…15e8 has no code
  for:
  - notes
- id: relrole
  call: '0xf5c2a2dfb7ceef960ead6cfda7441436213e8ced'
  fn: getRole(address)(uint8)
  args:
  - '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  is: 2
  says: the relayer itself holds the issuer role
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  is: 0
  says: the relayer holds no ETH
  for:
  - notes
- id: onlymaster
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/service/ServiceConsumer.sol
  lines:
  - 49
  - 53
  has: require(owner() == msg.sender || trustManager.getRole(msg.sender) == ROLE_MASTER, "Insufficient trust level");
  says: onlyMaster lets the owner or a master-role holder through
  for:
  - evidence-2
- id: setds
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/service/ServiceConsumer.sol
  lines:
  - 143
  - 147
  has: function setDSService(uint256 _serviceId, address _address) public override onlyMaster returns (bool) {
  says: setDSService replaces a service, master only
  for:
  - evidence-2
- id: upg
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/BaseDSContract.sol
  line: 34
  has: function _authorizeUpgrade(address) internal override onlyMaster {}
  says: upgrades are master only
  for:
  - evidence-2
- id: set-owner
  call: '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  fn: setDSService(uint256,address)(bool)
  args:
  - 1
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  is: true
  says: a call from the owner replaces the trust service
  for:
  - evidence-2
- id: set-issuer
  call: '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  fn: setDSService(uint256,address)(bool)
  args:
  - 1
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x22f53b51e4272f954f25bc377b1b759c6c5a528b'
  reverts_with: Insufficient trust level
  says: an issuer cannot replace the trust service
  for:
  - notes
- id: upg-owner
  call: '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  data: '0x4f1ef286000000000000000000000000a9dd4d527bb3974188a01522f888a2e38265bcc900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  is: 0x
  says: a call from the owner upgrades the relayer
  for:
  - evidence-2
- id: ts-onlymaster
  source: '0x54687c2bd1bcb739bc2e9f45ae8d9ab27b9a5623'
  file: contracts/trust/TrustService.sol
  lines:
  - 61
  - 64
  has: require(roles[msg.sender] == MASTER, "Not enough permissions");
  says: the trust service's master functions need the master role
  for:
  - notes
- id: ts-setrole
  source: '0x54687c2bd1bcb739bc2e9f45ae8d9ab27b9a5623'
  file: contracts/trust/TrustService.sol
  lines:
  - 231
  - 237
  has: require(_role == ISSUER || _role == EXCHANGE || _role == TRANSFER_AGENT, "Invalid target role");
  says: setRole grants issuer, exchange or transfer agent roles, never master
  for:
  - action
  - justification
- id: ts-remove
  source: '0x54687c2bd1bcb739bc2e9f45ae8d9ab27b9a5623'
  file: contracts/trust/TrustService.sol
  lines:
  - 245
  - 252
  has: require(role != MASTER, "Cannot remove master");
  says: removeRole removes any role but master
  for:
  - action
- id: ts-owner
  source: '0x54687c2bd1bcb739bc2e9f45ae8d9ab27b9a5623'
  file: contracts/trust/TrustService.sol
  lines:
  - 199
  - 206
  has: function setServiceOwner(address _address) public override onlyMaster returns (bool) {
  says: setServiceOwner moves the master role to a new address
  for:
  - action
  - justification
- id: rm-owner
  call: '0xf5c2a2dfb7ceef960ead6cfda7441436213e8ced'
  fn: removeRole(address)(bool)
  args:
  - '0x22f53b51e4272f954f25bc377b1b759c6c5a528b'
  from: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  is: true
  says: the master can remove an issuer's role
  for:
  - action
- id: add-owner
  call: '0xf5c2a2dfb7ceef960ead6cfda7441436213e8ced'
  fn: setRole(address,uint8)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 2
  from: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  is: true
  says: the master can grant the issuer role to a new key
  for:
  - action
  - justification
- id: add-issuer
  call: '0xf5c2a2dfb7ceef960ead6cfda7441436213e8ced'
  fn: setRole(address,uint8)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 2
  from: '0x22f53b51e4272f954f25bc377b1b759c6c5a528b'
  is: true
  says: an issuer can grant the issuer role too
  for:
  - notes
- id: move-master
  call: '0xf5c2a2dfb7ceef960ead6cfda7441436213e8ced'
  fn: setServiceOwner(address)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  from: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  is: true
  says: the master can move the master role to a new key
  for:
  - action
  - justification
- id: team
  source: '0xa9dd4d527bb3974188a01522f888a2e38265bcc9'
  file: contracts/utils/TransactionRelayer.sol
  line: 2
  has: Copyright 2024 Securitize Inc. All rights reserved.
  says: the verified source names Securitize as the author
  for:
  - project
- id: exec-try
  call: '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  fn: execute(uint8,bytes32,bytes32,address,uint256,bytes,address,uint256)()
  args:
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 0x
  - '0x0000000000000000000000000000000000000001'
  - 100000
  reverts_with: not implemented
  says: a call to execute reverts with 'not implemented'
  for:
  - notes
- id: execinv-try
  call: '0xb34d4954c08f9ddefb1165e72de399a046b59fde'
  fn: executeByInvestor(uint8,bytes32,bytes32,string,address,uint256,bytes,address,uint256)()
  args:
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - x
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 0x
  - '0x0000000000000000000000000000000000000001'
  - 100000
  reverts_with: not implemented
  says: a call to executeByInvestor reverts with 'not implemented'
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
- who: r-b34d4954, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; relayer''s signed orders accept trust-service master or issuer keys; owner/master can
    re-key, simulated; the unsigned execute paths revert, tried; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover at TransactionRelayer.sol:185 gated by issuer/master role (187-188), no 1271 selector; sim-live reaches the role check, and master/issuer rotation calls succeed"
  claims: "fa18fa1397d68b9ee74d9edaf31615ae1d199fa1ee1e530e36ebc6ebf64a7a52"
related: []
---

## What happens

The relayer runs any call signed with ECDSA by an account with the issuer or master role in its trust service; it never asks ERC-1271. The path is live: the service is set and a test call reaches the role check. A signer whose account takes real code is refused; an EIP-7702 delegation keeps working.

## Evidence

- [The relayer's code](https://etherscan.io/address/0xa9dd4d527bb3974188a01522f888a2e38265bcc9#code) recovers the signer with ecrecover and requires the issuer or master role from its trust service.
- At this block the [owner account](https://etherscan.io/address/0x59c1eacec450c57dcb9b8725d0f96635c2b676ee) holds the master role and can upgrade the relayer or repoint its trust service.

## Reviewer notes

### Mechanism

executeByInvestorWithBlockLimit (TransactionRelayer.sol 107-120) needs three params and a block limit not yet passed (117-118), then doExecuteByInvestor builds an EIP-712 digest over the call and the investor's nonce, recovers the signer with ecrecover (185) and requires ROLE_ISSUER or ROLE_MASTER from getTrustService().getRole (187-188); it bumps the nonce and calls the destination with the relayer's value (190-205). There is no pause flag. The trust service is service id 1 (ServiceConsumer.sol 153-155), set at the block to 0xf5c2…8ced, a proxy running TrustService 0x5468…5623, whose owner slot is the owner account 0x59c1…76ee. At the block 0x59c1…76ee holds the master role, and the accounts 0x22f5…528b and 0x506a…15e8 hold the issuer role; all three have no code. 0x59c1…76ee is also the relayer's owner (nonce 64). setDSService (143-147) and upgrades (BaseDSContract.sol 34) are onlyMaster: owner() or a master-role holder (ServiceConsumer.sol 51). In the trust service, setRole grants only issuer, exchange or transfer agent roles (231-237), removeRole removes issuer roles (245-252), and setServiceOwner moves the master role (199-206). A simulated call from the owner sets service id 1, upgrades the relayer, removes an issuer, grants a new one and moves the master role; an issuer can grant an issuer role; an issuer cannot set service id 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the runtime code has neither isValidSignature selector, and the only recovery is ecrecover at line 185.
- Ruled out: another signed or direct path that does the same act: calls to execute and executeByInvestor at the block revert 'not implemented' (exec-try, execinv-try).
- Ruled out: path closed or dormant: the trust service is set and a test call with a junk signature and a future block limit reverts only at the role check, Invalid signature.
- Ruled out: breaks by itself: the recovery is Solidity's ecrecover, which forwards all gas; no fixed gas amount is on the path.
- Ruled out: a rated signature-rechecked finding: each signature is checked in the call that uses it, and its investor nonce is then bumped.
- Ruled out: the relayer itself holds the issuer role in the trust service and holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
