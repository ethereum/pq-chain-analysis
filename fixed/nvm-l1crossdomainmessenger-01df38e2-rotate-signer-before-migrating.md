---
id: nvm-l1crossdomainmessenger-01df38e2-rotate-signer-before-migrating
format: 2
title: Users' L2-to-L1 messages stall if the sequencer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A sequencer account with real code voids every receipt until the owner replaces the key; rotate it
  first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01df38e20738c58af8141504aa6c88013d3d6c5a'
  name: NVM_L1CrossDomainMessenger
  project: nahmii
  code: verified
  code_url: https://etherscan.io/address/0x0e14f07bcdcacec46677dff02685f049a7c3928c#code
  proxy_of: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Replace the sequencer key in the AddressManager before the sequencer's account takes real code.
evidence_level: source
checks:
- id: proxy-name
  storage: '0x01df38e20738c58af8141504aa6c88013d3d6c5a'
  slot: '0x086fdc44cdc02e4d81e4ed71516e2eac6abfc70b4b3469bbe49f76770d60614e'
  is: '0x4e564d5f4c3143726f7373446f6d61696e4d657373656e676572000000000034'
  says: the proxy stores NVM_L1CrossDomainMessenger as its implementation name
  for:
  - proxy_of
  - upgradeable
- id: proxy-am
  storage: '0x01df38e20738c58af8141504aa6c88013d3d6c5a'
  slot: '0x0884f48915792ec260c210d5aded4e944b7391889a1c4f1d53273ade65fd6d4d'
  is: '0x0000000000000000000000007934915c03ea2e2c4d69c269f45598b738ddee08'
  says: the proxy's address manager is 0x7934915c
  for:
  - proxy_of
  - upgradeable
- id: proxy-fallback
  source: '0x01df38e20738c58af8141504aa6c88013d3d6c5a'
  file: contracts/optimistic-ethereum/libraries/resolver/Lib_ResolvedDelegateProxy.sol
  lines:
  - 53
  - 62
  has: target.delegatecall(msg.data)
  says: the fallback resolves the name in the address manager and delegatecalls the result
  for:
  - proxy_of
  - upgradeable
- id: impl
  call: '0x7934915c03ea2e2c4d69c269f45598b738ddee08'
  fn: getAddress(string)(address)
  args:
  - NVM_L1CrossDomainMessenger
  is: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  says: the AddressManager resolves NVM_L1CrossDomainMessenger to 0x0e14f07b
  for:
  - proxy_of
  - upgradeable
- id: impl-code
  code: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  is: contract
  bytes: 14053
  says: the implementation has 14,053 bytes of code at the block
  for:
  - notes
- id: resolve
  source: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  file: contracts/nahmii/libraries/resolver/Lib_AddressResolver.sol
  lines:
  - 42
  - 52
  has: return libAddressManager.getAddress(_name);
  says: resolve reads the address from libAddressManager by name
  for:
  - action
  - evidence-1
  - evidence-2
  - upgradeable
  - what
- id: relay-sig
  source: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  file: contracts/nahmii/NVM/bridge/messaging/NVM_L1CrossDomainMessenger.sol
  line: 408
  has: Lib_Receipt.verifyOperatorSignature(_receipt, resolve("NVM_Sequencer")) &&
  says: relayMessage checks the receipt signature against resolve("NVM_Sequencer")
  for:
  - action
  - evidence-1
  - justification
  - what
- id: receipt-recover
  source: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  file: contracts/nahmii/libraries/codec/Lib_Receipt.sol
  lines:
  - 30
  - 37
  has: address operatorAddress = keccak256(encoded).recover(_receipt.operatorSignature); return _operatorAddress
    == operatorAddress;
  says: the receipt signature is recovered with ECDSA and must equal the operator address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  lines:
  - 67
  - 68
  has: 'address signer = ecrecover(hash, v, r, s); require(signer != address(0), "ECDSA: invalid signature");'
  says: ECDSA.recover calls ecrecover and reverts when it returns no address
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  has: 1626ba7e
  absent: true
  says: the implementation code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  has: 20c13b0b
  absent: true
  says: the implementation code has no legacy isValidSignature selector
  for:
  - notes
- id: sequencer
  call: '0x7934915c03ea2e2c4d69c269f45598b738ddee08'
  fn: getAddress(string)(address)
  args:
  - NVM_Sequencer
  is: '0x44ef162dc605b89d65a06a84482e1561cdd0000b'
  says: NVM_Sequencer is 0x44Ef162d at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - evidence-3
  - what
- id: sequencer-code
  code: '0x44ef162dc605b89d65a06a84482e1561cdd0000b'
  is: empty
  says: the sequencer account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sequencer-nonce
  nonce: '0x44ef162dc605b89d65a06a84482e1561cdd0000b'
  is: '0'
  says: the sequencer account has sent no transactions
  for:
  - notes
- id: relayer
  call: '0x7934915c03ea2e2c4d69c269f45598b738ddee08'
  fn: getAddress(string)(address)
  args:
  - NVM_L2MessageRelayer
  is: '0x0000000000000000000000000000000000000000'
  says: NVM_L2MessageRelayer is the zero address at the block
  for:
  - evidence-3
- id: only-relayer
  source: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  file: contracts/nahmii/NVM/bridge/messaging/NVM_L1CrossDomainMessenger.sol
  lines:
  - 101
  - 110
  has: if (relayer != address(0)) {
  says: onlyRelayer lets anyone call when NVM_L2MessageRelayer is zero
  for:
  - evidence-3
- id: paused
  call: '0x01df38e20738c58af8141504aa6c88013d3d6c5a'
  fn: paused()(bool)
  is: false
  says: the messenger is not paused at the block
  for:
  - evidence-3
- id: owner
  call: '0x01df38e20738c58af8141504aa6c88013d3d6c5a'
  fn: owner()(address)
  is: '0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7'
  says: the messenger's owner is the Safe 0xF92087f4
  for:
  - notes
- id: am-owner
  call: '0x7934915c03ea2e2c4d69c269f45598b738ddee08'
  fn: owner()(address)
  is: '0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7'
  says: the AddressManager's owner is the same Safe
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: setter
  source: '0x7934915c03ea2e2c4d69c269f45598b738ddee08'
  file: contracts/nahmii/libraries/resolver/Lib_AddressManager.sol
  lines:
  - 39
  - 55
  has: addresses[nameHash] = _address;
  says: setAddress writes the address for a name in the AddressManager
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: setter-only
  source: '0x7934915c03ea2e2c4d69c269f45598b738ddee08'
  file: contracts/nahmii/libraries/resolver/Lib_AddressManager.sol
  lines:
  - 43
  - 44
  has: onlyOwner
  says: only the AddressManager owner can call setAddress
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: safe-owners
  call: '0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7'
  fn: getOwners()(address[])
  is:
  - '0x47aeba9687c4ea807e5096d3ea78921a20272d7e'
  - '0xa4793e13f77bf49dea75423ecc858829d4262a4b'
  - '0x0c4648c4b23bdb62a0436b3d5236c251cbd1c8d6'
  - '0xc9ee434ba2a3e361717fe96cfc45c3c4527b7854'
  - '0x83454e8e99f37856ae645211ae6e77ec11c43d05'
  - '0x5683950935ee541861048f7b5b900b82df021062'
  says: the owner Safe has six owner accounts
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: safe-threshold
  call: '0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7'
  fn: getThreshold()(uint256)
  is: '3'
  says: three of the six owners must confirm a Safe call
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: safe-nonce
  call: '0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7'
  fn: nonce()(uint256)
  is: '9'
  says: the Safe has executed nine transactions
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: safe-master
  call: '0xf92087f4dcbc518c8b5bf832fb01df0d3cc908c7'
  fn: masterCopy()(address)
  is: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: the Safe proxy runs singleton 0xd9Db270c
  for:
  - action
- id: safe-exec
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)
  says: the Safe singleton has execTransaction
  for:
  - action
  - upgradeable
- id: libam
  call: '0x01df38e20738c58af8141504aa6c88013d3d6c5a'
  fn: libAddressManager()(address)
  is: '0x7934915c03ea2e2c4d69c269f45598b738ddee08'
  says: the messenger's libAddressManager is 0x7934915c
  for:
  - notes
- id: init
  call: '0x01df38e20738c58af8141504aa6c88013d3d6c5a'
  fn: initialize(address)()
  args:
  - '0x7934915C03eA2E2C4D69c269F45598B738ddee08'
  reverts_with: 'Initializable: contract is already initialized'
  says: 'initialize reverts: the messenger is already initialized'
  for:
  - notes
- id: relay-check
  source: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  file: contracts/nahmii/NVM/bridge/messaging/NVM_L1CrossDomainMessenger.sol
  lines:
  - 253
  - 261
  has: Provided message could not be verified.
  says: relayMessage reverts unless the state and storage proofs verify
  for:
  - what
- id: relay-exec
  source: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  file: contracts/nahmii/NVM/bridge/messaging/NVM_L1CrossDomainMessenger.sol
  lines:
  - 280
  - 281
  has: (bool success, ) = _target.call(_message);
  says: once verified, relayMessage calls the target with the message
  for:
  - what
- id: l2-to-l1
  source: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  file: contracts/nahmii/NVM/bridge/messaging/NVM_L1CrossDomainMessenger.sol
  lines:
  - 34
  - 35
  has: from L2 onto L1
  says: the messenger relays messages from L2 onto L1
  for:
  - what
- id: l2-messenger
  call: '0x7934915c03ea2e2c4d69c269f45598b738ddee08'
  fn: getAddress(string)(address)
  args:
  - NVM_L2CrossDomainMessenger
  is: '0x4200000000000000000000000000000000000007'
  says: NVM_L2CrossDomainMessenger is the predeploy 0x4200...0007
  for:
  - what
- id: name-src
  source: '0x0e14f07bcdcacec46677dff02685f049a7c3928c'
  file: contracts/nahmii/NVM/bridge/messaging/NVM_L1CrossDomainMessenger.sol
  line: 41
  has: contract NVM_L1CrossDomainMessenger is
  says: the verified source under contracts/nahmii/ names this contract NVM_L1CrossDomainMessenger
  for:
  - evidence-1
  - name
  - project
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01df38e2, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NVM_L1CrossDomainMessenger proxy 0x01df38e2 (implementation 0x0e14f07b via the AddressManager 0x7934915c):
    relayMessage verifies the sequencer''s receipt signature with Lib_Receipt.verifyOperatorSignature against resolve(NVM_Sequencer)
    = 0x44Ef162d (no code, nonce 0) in the same call that relays the message, with NVM_L2MessageRelayer the zero
    address and paused() false; ECDSA.recover reverts when ecrecover returns no address. The owner Safe 0xF920...
    (3-of-6, nonce 9) can replace the sequencer key with setAddress (onlyOwner). Corrected after the verifier rejected
    PQ-15: the signature is checked in the call that relays it (not a signature acted on before), and NVM_Sequencer
    is a stored key replaceable on a direct call, so it is PQ-17 rotate-signer-before-migrating, migration notice,
    INFORMATIONAL, funds-locked, covered by the amended text by rotation (no unfixed). Rewrote the issue, pattern,
    severity, title, justification, action, What happens and notes; reworded a check description and an evidence
    bullet to remove banned wording; submit ACCEPTED and the verifier accepted.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass at block 26,438,999: relayMessage recovers the sequencer's receipt signature with ECDSA, the owner Safe can rotate NVM_Sequencer via setAddress, and no other finding covers this address."
  claims: "2c3a5a57343a5fc625feb2ea3133ff7a0e8167356d5e3dc0dcab2c80b5ba86c5"
- who: skylenet:T-01a299cb-f191-743d-8b13-4cd9476be8cc
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: relayMessage is open to the sequencer itself and to relayers because NVM_L2MessageRelayer is the zero
    address, so the sequencer can send the checking transaction and the sequencer's own account vouches for the receipt
    signature in that call. Users' messages stall, not the signer's funds. The owner Safe 0xF92087f4 (3-of-6) can also
    replace the sequencer key directly with Lib_AddressManager.setAddress, an onlyOwner call that recovers no signature,
    before or after the migration (checks only-relayer, relay-sig, setter, setter-only, am-owner, safe-threshold)."
related: []
---

## What happens

This messenger relays L2-to-L1 messages after checking the sequencer's signature on the receipt. If the sequencer's account takes real code, recovery returns no address and the relay reverts, so users' messages stall. The owner Safe can replace the sequencer key with setAddress before it migrates.

## Evidence

- [NVM_L1CrossDomainMessenger](https://etherscan.io/address/0x0e14f07BCdCacEC46677DFf02685f049A7c3928C#code) recovers the receipt signature with ECDSA and requires it to equal the AddressManager's NVM_Sequencer entry.
- [Lib_AddressManager](https://etherscan.io/address/0x7934915C03eA2E2C4D69c269F45598B738ddee08#code) lets its owner, a live 3-of-6 Safe, replace the sequencer entry with setAddress.
- The sequencer [0x44Ef162d](https://etherscan.io/address/0x44Ef162dc605B89d65a06A84482E1561cDD0000b) has no code at the block; the messenger is unpaused and relayMessage is open to every relayer.

## Reviewer notes

### Mechanism

The address is a Lib_ResolvedDelegateProxy: its fallback resolves "NVM_L1CrossDomainMessenger" (keccak slot 0) through the address manager at slot 1 (0x7934915c...) to 0x0e14f07b... and delegatecalls it (Lib_ResolvedDelegateProxy.sol 49-62). relayMessage (NVM_L1CrossDomainMessenger.sol 229-303) requires _verifyXDomainMessage; _verifyStateRootProof (390-411) requires the state root and transaction hash to match the receipt, Lib_Receipt.verifyOperatorSignature(_receipt, resolve("NVM_Sequencer")) (line 408) and insideFraudProofWindow == false. verifyOperatorSignature (Lib_Receipt.sol 20-38) recovers keccak256(abi.encodePacked(stateRoot, index, nvmTransactionHash)) from receipt.operatorSignature with ECDSA.recover and compares it with resolve("NVM_Sequencer"). ECDSA.recover calls ecrecover and requires signer != address(0) (ECDSA.sol 67-68); an EIP-7702 delegation still recovers, real code returns no address, so relayMessage reverts. At the block NVM_Sequencer is 0x44Ef162d... (no code, nonce 0), NVM_L2MessageRelayer is zero, paused() is false; Safe 0xF920... (3-of-6, nonce 9) owns both and can setAddress. The receipt signature is checked in the call that relays the message, and NVM_Sequencer is a stored key the owner Safe can replace on a direct call: PQ-17, covered by the amended text by rotation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: verifyOperatorSignature calls ECDSA.recover only (Lib_Receipt.sol 36; ECDSA.sol 67-68); 1626ba7e and 20c13b0b absent.
- Ruled out: No path without the sequencer signature: _verifyStateRootProof always calls verifyOperatorSignature (NVM_L1CrossDomainMessenger.sol 405-410).
- Ruled out: The signer cannot take the message back: pause and blockMessage are onlyOwner (lines 143-162), the owner is the separate Safe 0xF920..., and the sequencer is not one of its owners.
- Ruled out: Key state: NVM_Sequencer is 0x44Ef... (code empty, nonce 0, presumed live), NVM_L2MessageRelayer is zero, paused() false; the path is open.
- Ruled out: Not fixed gas: ECDSA.recover forwards all gas (ECDSA.sol 67); the failure is the empty recovery.
- Ruled out: Covered by rotation: the owner Safe can call setAddress directly to replace the sequencer key; the relayer cannot make the sequencer's account vouch.
- Ruled out: In use: the proxy stores and resolves NVM_L1CrossDomainMessenger; initialize reverts as the messenger is initialized.
- Ruled out: PQ-17, not PQ-15: relayMessage checks the receipt signature in the call that relays the message, and NVM_Sequencer is a stored key replaceable by the owner Safe.
- Ruled out: 90-day activity was not established (no count in the dossier; logs not read).
- Ruled out: The implementation 0x0e14... is the code behind this proxy; the dossier lists no other copies.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
