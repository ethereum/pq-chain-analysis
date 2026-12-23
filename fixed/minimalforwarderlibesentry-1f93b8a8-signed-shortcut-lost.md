---
id: minimalforwarderlibesentry-1f93b8a8-signed-shortcut-lost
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
  address: '0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15'
  name: MinimalForwarderLibesEntry
  code: verified
  code_url: https://etherscan.io/address/0x8ee296139fa710027b34d469cec59d485941f65b#code
  proxy_of: '0x8ee296139fa710027b34d469cec59d485941f65b'
  copies: 2
  family: 6ff61f57a9a670cfca983361b5b47d2e
  upgradeable: 'yes'
  admin: '0x8b69390148fb0de6c82e8167352bacd608346bc4'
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
  storage: '0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x8ee296139fa710027b34d469cec59d485941f65b'
  says: the EIP-1967 implementation slot holds the MinimalForwarderLibesEntry implementation 0x8ee296139fa710027b34d469cec59d485941f65b
  for:
  - what
- id: admin-slot
  storage: '0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x8b69390148fb0de6c82e8167352bacd608346bc4'
  says: the proxy admin slot holds 0x8b69390148fb0de6c82e8167352bacd608346bc4
  for:
  - action
  - evidence-3
- id: initialized
  storage: '0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15'
  slot: '0x0'
  is: 1
  says: the proxy initializer has been used (version 1)
  for:
  - evidence-3
- id: eip712
  call: '0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - MinimalForwarder
  - 0.0.1
  - 1
  - '0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the proxy answers the EIP-712 domain MinimalForwarder 0.0.1 for this address
  for:
  - what
- id: verify-recover
  source: '0x8ee296139fa710027b34d469cec59d485941f65b'
  file: contracts/interfaces/metatx/MinimalForwarderLibesEntry.sol
  lines:
  - 45
  - 50
  has: ).recover(signature);
  says: verify hashes the EIP-712 request and recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match-from
  source: '0x8ee296139fa710027b34d469cec59d485941f65b'
  file: contracts/interfaces/metatx/MinimalForwarderLibesEntry.sol
  line: 49
  has: return _nonces[req.from] == req.nonce && signer == req.from;
  says: a request is valid only if the recovered signer equals req.from and the nonce matches
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x8ee296139fa710027b34d469cec59d485941f65b'
  file: contracts/interfaces/metatx/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: entry-require
  source: '0x8ee296139fa710027b34d469cec59d485941f65b'
  file: contracts/interfaces/metatx/MinimalForwarderLibesEntry.sol
  line: 56
  has: 'require(verify(req, signature), "MinimalForwarder: signature does not match request");'
  says: entry reverts unless verify accepts the signature
  for:
  - evidence-2
- id: entry-forward
  source: '0x8ee296139fa710027b34d469cec59d485941f65b'
  file: contracts/interfaces/metatx/MinimalForwarderLibesEntry.sol
  lines:
  - 59
  - 60
  has: 'req.to.call{gas: req.gas, value: req.value}('
  says: entry calls the request's target with the request's gas and value and appends req.from to its data
  for:
  - evidence-2
  - what
- id: entry-body
  source: '0x8ee296139fa710027b34d469cec59d485941f65b'
  file: contracts/interfaces/metatx/MinimalForwarderLibesEntry.sol
  lines:
  - 52
  - 76
  has: emit Entry(req, signature);
  says: entry verifies the signature, bumps the nonce, forwards the call to req.to and emits Entry
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x8ee296139fa710027b34d469cec59d485941f65b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation code has no ERC-1271 isValidSignature function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x8ee296139fa710027b34d469cec59d485941f65b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation code has no legacy ERC-1271 isValidSignature function
  for:
  - evidence-1
- id: impl-uninit
  storage: '0x8ee296139fa710027b34d469cec59d485941f65b'
  slot: '0x0'
  is: 0
  says: the implementation contract has never been initialized itself
  for:
  - notes
- id: admin-impl-call
  call: '0x8b69390148fb0de6c82e8167352bacd608346bc4'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15'
  is: '0x8ee296139fa710027b34d469cec59d485941f65b'
  says: the admin contract reports 0x8ee296139fa710027b34d469cec59d485941f65b as this proxy's implementation
  for:
  - notes
- id: admin-admin-call
  call: '0x8b69390148fb0de6c82e8167352bacd608346bc4'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15'
  is: '0x8b69390148fb0de6c82e8167352bacd608346bc4'
  says: the admin contract reports itself as this proxy's admin
  for:
  - notes
- id: admin-owner
  call: '0x8b69390148fb0de6c82e8167352bacd608346bc4'
  fn: owner()(address)
  is: '0x26Ba5AE33983EBeD0Ac47c5730C7554b9EF9a1A5'
  says: the admin contract's owner is 0x26Ba5AE33983EBeD0Ac47c5730C7554b9EF9a1A5
  for:
  - action
  - evidence-3
- id: admin-owner-eoa
  code: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
  is: empty
  says: the admin owner is an account without code
  for:
  - action
  - evidence-3
- id: admin-owner-nonce
  nonce: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
  is: 144
  says: the admin owner has sent 144 transactions by the block
  for:
  - action
  - evidence-3
- id: admin-upgrade-fn
  selector: '0x8b69390148fb0de6c82e8167352bacd608346bc4'
  fn: upgrade(address,address)
  says: the admin contract's code has the upgrade function
  for:
  - action
  - evidence-3
- id: admin-upgrade
  source: '0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  line: 62
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner {
  says: the ProxyAdmin upgrade function can be called only by the owner
  for:
  - action
  - evidence-3
- id: proxy-upgrade
  selector: '0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15'
  fn: upgradeTo(address)
  says: the proxy code has the upgradeTo function
  for:
  - action
  - evidence-3
- id: upgrade-ifadmin
  source: '0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: only the proxy's admin can call upgradeTo
  for:
  - action
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1f93b8a8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MinimalForwarderLibesEntry proxy at 0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15: entry() requires
    verify(), which hashes the EIP-712 ForwardRequest, recovers the signer with ECDSA/ecrecover, and requires signer
    == req.from with a matching nonce; there is no ERC-1271 path. A user whose account takes real code stops recovering
    and loses the relayed path, while a direct call to the target remains and an EIP-7702 delegation keeps working.
    LOW -> INFORMATIONAL PQ-19, liveness. The proxy is initialized, its implementation is 0x8ee296139fa710027b34d469cec59d485941f65b,
    its ProxyAdmin 0x8b69390148fb0de6c82e8167352bacd608346bc4 is owned by a code-less account with nonce 144 that
    can upgrade it, and the proxy holds no ETH. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: the proxy points to the verified MinimalForwarderLibesEntry implementation, verify recovers the EIP-712 signer with ECDSA and requires signer == req.from and matching nonce, entry requires verify and forwards, no ERC-1271 selector exists, and the proxy/admin/owner facts match the node."
  claims: "b6bbb9df4040e496cf8a078641db960a7c8708e87a32602b652256ac34b6ce4f"
related: []
---

## What happens

This forwarder relays a user's EIP-712-signed request to a target. It recovers the signer with ECDSA and requires it to equal the request's sender. A user whose account takes real code loses the relayed path; the user can still call the target directly, and an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x8ee296139fa710027b34d469cec59d485941f65b#code) recovers the request's signer with ECDSA and requires it to equal the sender; there is no ERC-1271 path.
- [entry](https://etherscan.io/address/0x8ee296139fa710027b34d469cec59d485941f65b#code) reverts unless verify passes, then calls the request's target with its data and the sender's address appended.
- The [proxy](https://etherscan.io/address/0x1f93b8a8df0d3919dc0874ed235ae3f63fb65a15) is initialized; its admin contract has an active owner and exposes upgrade.

## Reviewer notes

### Mechanism

The address is an EIP-1967 TransparentUpgradeableProxy: its implementation slot holds 0x8ee296139fa710027b34d469cec59d485941f65b (MinimalForwarderLibesEntry) and its admin slot holds 0x8b69390148fb0de6c82e8167352bacd608346bc4. That admin contract reports 0x8ee296139fa710027b34d469cec59d485941f65b as this proxy's implementation and itself as admin; its owner() is 0x26Ba5AE33983EBeD0Ac47c5730C7554b9EF9a1A5, an account without code with nonce 144, and its code has upgrade(address,address), which the ProxyAdmin source restricts to the owner. The proxy is initialized (slot 0 = 1; eip712Domain returns MinimalForwarder 0.0.1 for this address). verify (MinimalForwarderLibesEntry.sol 45-50) hashes the EIP-712 ForwardRequest and calls ECDSAUpgradeable.recover, which reaches ecrecover (ECDSAUpgradeable.sol 139); it returns true only when signer == req.from and the nonce matches (line 49). entry (52-76) requires verify, increments _nonces[req.from], calls req.to with req.gas, req.value and abi.encodePacked(req.data, req.from), and emits Entry. No ERC-1271 selector exists in the implementation. Under EIP-8151 ecrecover returns no address for a signer with real code, so verify returns false and entry reverts; an EIP-7702 delegation still recovers. The forwarder has no other user-callable state-changing function and only relays calls; the user's own account can call req.to directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for signers with code: the implementation has neither isValidSignature selector and the source has no such call (no-1271, no-1271-legacy).
- Ruled out: A stored key: the recovered address is compared with req.from, the sender named in the request, not a stored value (match-from, verify-recover).
- Ruled out: A fixed gas amount: ECDSAUpgradeable calls ecrecover with no gas operand, so the precompile receives the forwarded gas (ecdsa).
- Ruled out: An unused implementation: this address is the initialized proxy (initialized, impl-slot); the implementation 0x8ee296139fa710027b34d469cec59d485941f65b is uninitialized itself (impl-uninit).
- Ruled out: Another state-changing path: the verified source defines only initialize, getNonce, verify and entry, and initialize is already used (initialized, verify-recover, entry-body).
- Ruled out: A target-side restriction: this contract only forwards req.data to req.to and appends req.from; it gates no target call (entry-body, entry-forward).
- Ruled out: A replay: the dossier carries no scan, use or replay entries for this row, so no real transaction is cited.
- Ruled out: A 7702 delegation: EIP-8151 still recovers a delegation indicator, so only real code loses the path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
