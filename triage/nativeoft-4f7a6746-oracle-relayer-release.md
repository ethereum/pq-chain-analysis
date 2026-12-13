---
id: nativeoft-4f7a6746-oracle-relayer-release
format: 2
title: Native ETH bridge pays out on forgeable LayerZero v1 messages
status: candidate
severity: MEDIUM
justification: A forged oracle hash lets a relayer deliver a payout; the owner can switch verifiers once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  name: NativeOFT
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x4f7a67464b5976d7547c860109e4432d50afb38e#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x707e29eb5bd9119f9ac31d35d95d44637fe6bca0'
value:
  usd: 91714
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the app to LayerZero verifiers that check post-quantum signatures, once such verifiers exist.
evidence_level: onchain
checks:
- id: receive-lib
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getReceiveLibraryAddress(address)(address)
  args:
  - '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  is: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  says: the endpoint takes this app's messages from UltraLightNodeV2
  for:
  - what
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  is: 64944988741653458043
  says: the contract holds 64.94 ETH
  for:
  - evidence-1
  - whose
- id: cap
  call: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  is: 64944988741653458043
  says: the wrapped tokens it holds itself, which caps what a delivery can burn and pay out
  for:
  - what
  - notes
- id: app-config
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xa4662222000000000000000000000000000000000000000000000000000000000000009a0000000000000000000000004f7a67464b5976d7547c860109e4432d50afb38e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000005a54fe5234e811466d5366846283323c954310b2'
  says: 'getAppConfig for chain 154: oracle 0x5a54fe52, relayer 0x902f0971, library version 2'
  for:
  - what
  - evidence-2
  - justification
- id: relayer-gate
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 81
  has: 'require(uaConfig.relayer == msg.sender, "LayerZero: invalid relayer");'
  says: only the app's relayer can submit a packet proof
  for:
  - what
  - notes
- id: oracle-hash
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 88
  has: uint storedConfirmations = hashLookup[uaConfig.oracle][_srcChainId][_lookupHash][_blockData];
  says: the proof is checked against a block hash the app's oracle posted
  for:
  - what
  - evidence-2
  - notes
- id: deliver
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 113
  has: endpoint.receivePayload(_srcChainId, pathData, _dstAddress, _packet.nonce, _gasLimit, _packet.payload);
  says: a proven packet is delivered to the app
  for:
  - what
- id: oracle-mode
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0x71'
  is: '0x000000000000000000000000000000000000000000000000000100e000410044'
  says: the oracle runs in its multisig mode (byte 6 is 1), whose ECDSA signers its own card reads
  for:
  - what
  - notes
- id: peer
  call: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 154
  is: '0xdd69db25f6d620a7bad3023c5d32761d353d3de94f7a67464b5976d7547c860109e4432d50afb38e'
  says: the app trusts a sender on chain 154, so the pathway is live
  for:
  - what
  - notes
- id: credit
  source: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/extension/NativeOFT.sol'
  line: 98
  has: '(bool success, ) = _toAddress.call{value: _amount}("");'
  says: a delivered message pays out of the contract's own balance
  for:
  - what
  - evidence-2
  - notes
- id: deposit
  source: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/extension/NativeOFT.sol'
  line: 33
  has: _mint(msg.sender, msg.value);
  says: the balance comes from users locking funds to send them out
  for:
  - whose
- id: endpoint-gate
  source: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 33
  has: require(_msgSender() == address(lzEndpoint)
  says: lzReceive accepts only the endpoint
  for:
  - what
- id: owner
  call: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  fn: owner()(address)
  is: '0x707e29eb5bd9119f9ac31d35d95d44637fe6bca0'
  says: the owner, who sets the app's LayerZero config
  for:
  - justification
  - action
- id: set-config
  source: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 71
  has: function setConfig(
  says: setConfig is owner-only (LzApp)
  for:
  - justification
  - action
- id: burn
  source: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/extension/NativeOFT.sol'
  line: 97
  has: _burn(address(this), _amount);
  says: a delivery burns wrapped tokens the contract holds before sending ETH
  for:
  - what
  - notes
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-5a54fe52-layerzero-dvn-ecdsa-signers
---

## What happens

This LayerZero v1 native ETH OFT holds 64.94 ETH and pays it out when a transfer from chain 154 is delivered. Delivery needs its oracle's block hash, signed by ECDSA keys a quantum computer could forge, and its relayer's proof.

## Evidence

- The [contract](https://etherscan.io/address/0x4f7a67464b5976d7547c860109e4432d50afb38e#readContract) holds 64.94 ETH.
- [UltraLightNodeV2](https://etherscan.io/address/0x4d73adb72bc3dd368966edd0f0b2148401a178e2#readContract) `getAppConfig` names the oracle and relayer whose posts deliver chain 154 messages.

## Reviewer notes

### Mechanism

lzReceive accepts only the endpoint and the trusted sender for chain 154. A message is delivered when UltraLightNodeV2 0x4d73adb7 accepts it, once the app's relayer 0x902f0971 (checked as msg.sender) proves the packet against a block hash posted by the app's oracle 0x5a54fe52 with at least 10 confirmations. The release pays from the contract's balance (the credit line). The owner 0x707e29eb can move the app to other verifiers (setConfig); the fix needs post-quantum verifiers to exist first: several parties, MEDIUM. The ETH it holds backs wrapped tokens held by users and by the contract itself (locked for transfers out); a delivery burns from the contract's own balance, which equals its ETH at the block.

### Checks

- eth_getCode at block 26,590,000: 14,173 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x707e29eb5bd9119f9ac31d35d95d44637fe6bca0
- Sourcify/Blockscout/Routescan for 0x4f7a67464b5976d7547c860109e4432d50afb38e: verified, name NativeOFT
- value at block 26,590,000: 64.94 ETH + 1 priced token = $91,714
- Config read for chain 154 only, the pathway with a trusted sender; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.

### Questions

- What signs for relayer 0x902f0971, and who can call it: it has no card, so this entry does not claim a forged relayer.
