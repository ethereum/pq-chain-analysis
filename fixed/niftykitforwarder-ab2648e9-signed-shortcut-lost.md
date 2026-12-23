---
id: niftykitforwarder-ab2648e9-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose relayed calls through this forwarder
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the relayed path, and only by moving its own account to real code; a direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36'
  name: NiftyKitForwarder
  code: verified
  code_url: https://etherscan.io/address/0x6b67620e889d5874503ea794d17504ad88e620cc#code
  proxy_of: '0x6b67620e889d5874503ea794d17504ad88e620cc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x810e469a8041f091e90dcec6aac33e267e847d94'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade the forwarder to accept ERC-1271 signatures, or tell users to call targets directly once their accounts
  take real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x6b67620e889d5874503ea794d17504ad88e620cc'
  says: the EIP-1967 implementation slot holds the NiftyKitForwarder implementation
  for:
  - what
- id: admin-slot
  storage: '0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x810e469a8041f091e90dcec6aac33e267e847d94'
  says: the proxy admin slot holds 0x810e469a8041f091e90dcec6aac33e267e847d94
  for:
  - action
  - evidence-3
- id: initialized
  storage: '0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36'
  slot: '0x0'
  is: 1
  says: the proxy's initializer has been used
  for:
  - evidence-3
- id: impl-uninit
  storage: '0x6b67620e889d5874503ea794d17504ad88e620cc'
  slot: '0x0'
  is: 0
  says: the implementation was never initialized itself
  for:
  - notes
- id: eip712
  call: '0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - MinimalForwarder
  - 0.0.1
  - 1
  - '0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the proxy answers the EIP-712 domain MinimalForwarder 0.0.1 for this address
  for:
  - what
- id: verify-recover
  source: '0x6b67620e889d5874503ea794d17504ad88e620cc'
  file: '@openzeppelin/contracts-upgradeable/metatx/MinimalForwarderUpgradeable.sol'
  lines:
  - 45
  - 50
  has: ).recover(signature);
  says: verify hashes the EIP-712 request and recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match-from
  source: '0x6b67620e889d5874503ea794d17504ad88e620cc'
  file: '@openzeppelin/contracts-upgradeable/metatx/MinimalForwarderUpgradeable.sol'
  line: 49
  has: return _nonces[req.from] == req.nonce && signer == req.from;
  says: a request is valid only if the recovered signer equals req.from and the nonce matches
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x6b67620e889d5874503ea794d17504ad88e620cc'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile, with no fixed gas
  for:
  - evidence-1
  - justification
  - what
- id: execute-require
  source: '0x6b67620e889d5874503ea794d17504ad88e620cc'
  file: '@openzeppelin/contracts-upgradeable/metatx/MinimalForwarderUpgradeable.sol'
  lines:
  - 52
  - 56
  has: 'require(verify(req, signature), "MinimalForwarder: signature does not match request");'
  says: execute has no modifier and reverts unless verify accepts the signature
  for:
  - evidence-2
  - what
- id: execute-forward
  source: '0x6b67620e889d5874503ea794d17504ad88e620cc'
  file: '@openzeppelin/contracts-upgradeable/metatx/MinimalForwarderUpgradeable.sol'
  lines:
  - 59
  - 61
  has: abi.encodePacked(req.data, req.from)
  says: execute calls the request's target with the request's gas, value and data, with req.from appended
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x6b67620e889d5874503ea794d17504ad88e620cc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x6b67620e889d5874503ea794d17504ad88e620cc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 isValidSignature function
  for:
  - evidence-1
- id: admin-owner
  call: '0x810e469a8041f091e90dcec6aac33e267e847d94'
  fn: owner()(address)
  is: '0x2475dD9EB982F8969F7939aD69f59dC4696a14ff'
  says: the admin contract's owner is 0x2475dD9EB982F8969F7939aD69f59dC4696a14ff
  for:
  - action
  - evidence-3
- id: admin-owner-eoa
  code: '0x2475dd9eb982f8969f7939ad69f59dc4696a14ff'
  is: empty
  says: the admin owner is an account without code
  for:
  - action
  - evidence-3
- id: admin-owner-nonce
  nonce: '0x2475dd9eb982f8969f7939ad69f59dc4696a14ff'
  is: 7
  says: the admin owner has sent 7 transactions by the block
  for:
  - action
  - evidence-3
- id: admin-upgrade-fn
  selector: '0x810e469a8041f091e90dcec6aac33e267e847d94'
  fn: upgrade(address,address)
  says: the admin contract's code has the upgrade function
  for:
  - action
  - evidence-3
- id: admin-upgrade
  source: '0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  line: 62
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner {
  says: the ProxyAdmin upgrade function can be called only by its owner
  for:
  - action
  - evidence-3
- id: admin-impl-call
  call: '0x810e469a8041f091e90dcec6aac33e267e847d94'
  fn: getProxyImplementation(address)(address)
  args:
  - '0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36'
  is: '0x6b67620e889d5874503ea794d17504ad88e620cc'
  says: the admin contract reports this proxy's implementation
  for:
  - notes
- id: proxy-upgrade
  selector: '0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36'
  fn: upgradeTo(address)
  says: the proxy code has the upgradeTo function
  for:
  - evidence-3
- id: upgrade-ifadmin
  source: '0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: only the proxy's admin can call upgradeTo
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ab2648e9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: NiftyKit MinimalForwarder proxy running 0x6b67620e: relays only when the ECDSA signer
    equals req.from, no ERC-1271; NiftyKit collections take msg.sender on direct calls. PQ-19 INFORMATIONAL. Refuter
    agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: niftykitforwarder-ab2648e9-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "02ed23ef6be774d634c333dbb2d89a5e08fbc2ab4ac6826824cf0c6f95ee95dd"
related: []
---

## What happens

This forwarder relays a user's EIP-712-signed request to a target. It recovers the signer with ECDSA and requires it to equal the request's sender. A user whose account takes real code loses the relayed path; the user can still call the target directly, and an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x6b67620e889d5874503ea794d17504ad88e620cc#code) recovers the request's signer with ECDSA and requires it to equal the sender; there is no ERC-1271 path.
- [execute](https://etherscan.io/address/0x6b67620e889d5874503ea794d17504ad88e620cc#code) reverts unless verify passes, then calls the request's target with its data and the sender's address appended.
- The [proxy](https://etherscan.io/address/0xab2648e957f699ad9fd5f3e9c0734d7a03bd7a36) is initialized; its admin contract has an owner account that has sent transactions and can upgrade it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 TransparentUpgradeableProxy whose implementation slot holds 0x6b67620e889d5874503ea794d17504ad88e620cc (NiftyKitForwarder, an OpenZeppelin MinimalForwarderUpgradeable) and whose admin slot holds the ProxyAdmin 0x810e469a8041f091e90dcec6aac33e267e847d94. The ProxyAdmin reports that implementation and itself as admin; its owner() is 0x2475dD9EB982F8969F7939aD69f59dC4696a14ff, an account without code with nonce 7, and its upgrade function is onlyOwner. The proxy is initialized (slot 0 = 1) and answers eip712Domain MinimalForwarder 0.0.1 for its own address. verify (MinimalForwarderUpgradeable.sol 45-50) hashes the EIP-712 ForwardRequest and recovers the signer through ECDSAUpgradeable, which calls ecrecover with all gas (line 139); it returns true only when signer == req.from and the nonce matches (line 49). execute (52-76) requires verify, bumps the nonce, and calls req.to with req.gas, req.value and req.data with req.from appended. There is no pause flag, deadline or role check on this path, and no ERC-1271 selector in the implementation. Under EIP-8151 ecrecover returns nothing for a signer with real code, so verify is false and execute reverts; an EIP-7702 delegation still recovers. The forwarder only relays: req.from can send the same call to req.to itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: neither isValidSignature selector is in the implementation code (no-1271, no-1271-legacy).
- Ruled out: A stored key: the recovered address is compared with req.from, the sender named in the request (match-from).
- Ruled out: A fixed gas amount: ecrecover is called with no gas operand, so the precompile gets the forwarded gas (ecdsa).
- Ruled out: An unused address: this proxy is initialized and answers the domain for itself (initialized, eip712); the implementation 0x6b67620e889d5874503ea794d17504ad88e620cc is uninitialized itself (impl-uninit) and was removed by another row as not in use.
- Ruled out: Guards on the signed path: execute has no modifier, pause flag or deadline; only the signature and the nonce gate it (execute-require, match-from).
- Ruled out: Funds held: the proxy holds no ETH at the block (eth); which targets trust this forwarder needs logs and was not read, so the card names none and whose stays empty.
- Ruled out: A replay: the dossier carries no scan, use or replay entries for this row, so no real transaction is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
