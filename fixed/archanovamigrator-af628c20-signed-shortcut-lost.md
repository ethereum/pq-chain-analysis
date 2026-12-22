---
id: archanovamigrator-af628c20-signed-shortcut-lost
format: 2
title: Archanova migration stops for owner devices whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An owner device whose account takes real code loses this signed path; it can call executeTransaction
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf628c207513c5e51d894b3733056b8080634923'
  name: ArchanovaMigrator
  code: verified
  code_url: https://etherscan.io/address/0xaf628c207513c5e51d894b3733056b8080634923#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell Archanova account owners to use the account's executeTransaction directly when a device account takes
  real code.
evidence_level: source
checks:
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code; a delegation still recovers
  for:
  - justification
  - what
- id: recover
  source: '0xaf628c207513c5e51d894b3733056b8080634923'
  file: ArchanovaMigrator.sol
  line: 752
  has: recoverAddress(archanovaAccountDeviceSignature);
  says: the migrator recovers the signer from the device signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xaf628c207513c5e51d894b3733056b8080634923'
  file: ECDSALib.sol
  line: 37
  has: result = ecrecover(messageHash, v, r, s);
  says: the library recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: device-check
  source: '0xaf628c207513c5e51d894b3733056b8080634923'
  file: ArchanovaMigrator.sol
  lines:
  - 754
  - 761
  has: '(bool exists, bool isOwner, ) = ArchanovaAccount(archanovaAccount).devices( recovered ); require( exists
    && isOwner, "ArchanovaMigrator: Invalid archanova account device signature" );'
  says: the recovered signer must be an owner device stored by the Archanova account
  for:
  - evidence-1
  - justification
  - what
- id: acct-devices
  source: '0xaf628c207513c5e51d894b3733056b8080634923'
  file: ArchanovaAccount.sol
  lines:
  - 10
  - 16
  has: struct Device { bool isOwner; bool exists; bool existed; } mapping(address => Device) public devices;
  says: the Archanova account stores a device set with owner and exists flags
  for:
  - evidence-1
  - what
- id: acct-add
  source: '0xaf628c207513c5e51d894b3733056b8080634923'
  file: ArchanovaAccount.sol
  lines:
  - 38
  - 49
  has: function addDevice( address device, bool isOwner ) virtual external; function removeDevice( address device
    ) virtual external;
  says: the Archanova account interface declares addDevice and removeDevice
  for:
  - notes
- id: transfer-fn
  source: '0xaf628c207513c5e51d894b3733056b8080634923'
  file: ArchanovaMigrator.sol
  lines:
  - 94
  - 113
  has: function transferBalance( address payable archanovaAccount, address payable etherspotAccount, uint256 value,
    bytes calldata archanovaAccountDeviceSignature ) external
  says: transferBalance takes an Archanova account, an Etherspot account and a device signature
  for:
  - what
- id: erc20-fn
  source: '0xaf628c207513c5e51d894b3733056b8080634923'
  file: ArchanovaMigrator.sol
  lines:
  - 115
  - 136
  has: function transferERC20Tokens( address payable archanovaAccount, address payable etherspotAccount, address[]
    calldata erc20Tokens, uint256[] calldata erc20TokensAmounts, bytes calldata archanovaAccountDeviceSignature
    ) external
  says: transferERC20Tokens moves ERC20 tokens on the same device signature
  for:
  - what
- id: erc721-fn
  source: '0xaf628c207513c5e51d894b3733056b8080634923'
  file: ArchanovaMigrator.sol
  lines:
  - 168
  - 189
  has: function transferERC721Tokens( address payable archanovaAccount, address payable etherspotAccount, address[]
    calldata erc721Tokens, uint256[] calldata erc721TokensIds, bytes calldata archanovaAccountDeviceSignature )
    external
  says: transferERC721Tokens moves ERC721 tokens on the same device signature
  for:
  - what
- id: ens-fn
  source: '0xaf628c207513c5e51d894b3733056b8080634923'
  file: ArchanovaMigrator.sol
  lines:
  - 292
  - 311
  has: function transferENSNode( address payable archanovaAccount, address payable etherspotAccount, bytes32 ensNode,
    bytes calldata archanovaAccountDeviceSignature ) external
  says: transferENSNode moves an ENS name on the same device signature
  for:
  - what
- id: execute
  source: '0xaf628c207513c5e51d894b3733056b8080634923'
  file: ArchanovaMigrator.sol
  lines:
  - 563
  - 581
  has: ArchanovaAccount(archanovaAccount).executeTransaction( etherspotAccount, value, new bytes(0) );
  says: the migrator moves assets by calling executeTransaction on the Archanova account
  for:
  - what
- id: initialized
  call: '0xaf628c207513c5e51d894b3733056b8080634923'
  fn: isInitialized()(bool)
  is: true
  says: the migrator is initialized at the block
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaf628c207513c5e51d894b3733056b8080634923'
  is: '0'
  says: the migrator holds no ETH at the block
  for:
  - evidence-3
- id: live
  call: '0xaf628c207513c5e51d894b3733056b8080634923'
  data: '0x97b583b7000000000000000000000000a2f5bf5eb1b8894a514162ca7abe5f095a5371b1000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'ArchanovaMigrator: Invalid archanova account device signature'
  says: a transferBalance call with a dummy signature reaches the device check and reverts there
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xaf628c207513c5e51d894b3733056b8080634923'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the migrator's code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xaf628c207513c5e51d894b3733056b8080634923'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the migrator's code
  for:
  - what
- id: wallet-code
  code: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  is: contract
  bytes: 2584
  says: the Archanova account 0xa2f5 has 2,584 bytes of code
  for:
  - evidence-2
- id: owner-device
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  fn: devices(address)(bool,bool,bool)
  args:
  - '0xf23aede4a2a7d47704b66f3b4b351a20c0edda54'
  is:
  - true
  - true
  - true
  says: device 0xf23aede4 is an owner device of the Archanova account 0xa2f5
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-device
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  fn: devices(address)(bool,bool,bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is:
  - false
  - false
  - false
  says: address zero is not a device, so a failed recovery is refused
  for:
  - what
- id: migrator-device
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  fn: devices(address)(bool,bool,bool)
  args:
  - '0xaf628c207513c5e51d894b3733056b8080634923'
  is:
  - false
  - false
  - false
  says: the migrator is not an owner device of the Archanova account 0xa2f5
  for:
  - evidence-2
  - what
- id: code-device
  code: '0xf23aede4a2a7d47704b66f3b4b351a20c0edda54'
  is: empty
  says: device 0xf23aede4 has no code
  for:
  - notes
- id: nonce-device
  nonce: '0xf23aede4a2a7d47704b66f3b4b351a20c0edda54'
  is: 0
  says: device 0xf23aede4 has nonce 0
  for:
  - notes
- id: owner-add
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  data: '0x811d54dc000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf23aede4a2a7d47704b66f3b4b351a20c0edda54'
  is: 0x
  says: an owner device can call addDevice on the Archanova account
  for:
  - notes
- id: other-add
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  data: '0x811d54dc000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: a non-owner call to addDevice reverts
  for:
  - notes
- id: exec-sel
  selector: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  fn: executeTransaction(address,uint256,bytes)
  says: the Archanova account code has executeTransaction
  for:
  - evidence-2
  - what
- id: exec-owner
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  fn: executeTransaction(address,uint256,bytes)(bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 0x
  from: '0xf23aede4a2a7d47704b66f3b4b351a20c0edda54'
  is: 0x
  says: an owner device can call executeTransaction and send 1 wei from the account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-token
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  fn: executeTransaction(address,uint256,bytes)(bytes)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 0
  - '0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf23aede4a2a7d47704b66f3b4b351a20c0edda54'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an owner device can call executeTransaction to transfer WETH from the account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  fn: executeTransaction(address,uint256,bytes)(bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: a non-owner call to executeTransaction reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-migrator
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  fn: executeTransaction(address,uint256,bytes)(bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 0x
  from: '0xaf628c207513c5e51d894b3733056b8080634923'
  reverts: true
  says: the migrator is not an owner device, so its executeTransaction call reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-af628c20, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the migrator''s transfer functions call the account''s executeTransaction as msg.sender
    and the account requires the caller''s owner flag; the author''s own checks show 0xaf628c20 is not an owner
    device of the example account 0xa2f5 (migrator-device) and its executeTransaction call reverts (exec-migrator).
    The card should state that the migrator moves assets only for accounts that list it as an owner device, and
    not present 0xa2f5 as an example of the migrator in use.; what-1/evidence-2: no  (the card was edited after
    this answer)'
- who: reader-130, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to root issue signed-shortcut-lost (PQ-19, INFORMATIONAL): the Archanova migrator moves an
    account''s assets on an owner device''s signature, and a device whose account takes real code loses that signed
    path; an owner device can still transfer directly by executeTransaction on the account. The migrator only acts
    for accounts that list it as an owner device, and no check shows one does (the checked account 0xa2f5 does not
    list it, and its executeTransaction call reverts); the direct path is shown on 0xa2f5 for an owner device. No
    ERC-1271 path; recovery forwards all gas. Correction after refuter: what-1 overstated the migrator and evidence-2
    implied it operated on 0xa2f5; I corrected both, submitted until ACCEPTED, kept the first answer as refute-before-edit.json.
    Refuter''s objection resolved; no open questions.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: migrator recovers ECDSA and requires owner device on the Archanova account; device with real code loses signed path but owner device can transfer directly by executeTransaction; no ERC-1271."
  claims: "6462eaedf5ac4d52cd42cffbc0986cf8eb4b0c18677c6481a5a6c1269d188aab"
related: []
---

## What happens

The migrator moves an Archanova account's assets on an owner device's signature, only for an account listing it as a device; no check shows one does. It is initialized. Under EIP-8151 a device with real code stops recovering. An owner device can transfer directly by executeTransaction.

## Evidence

- The [verified source](https://etherscan.io/address/0xaf628c207513c5e51d894b3733056b8080634923#code) recovers each signature with ECDSA and requires the signer to be an owner device of the Archanova account.
- The Archanova account [0xa2f5…71b1](https://etherscan.io/address/0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1#code) runs executeTransaction for an owner device, transferring ETH and WETH; a non-owner call reverts, including this migrator, which is not an owner device there.
- At block 26,438,999 the [migrator](https://etherscan.io/address/0xaf628c207513c5e51d894b3733056b8080634923#code) is initialized, holds no ETH, and a call without a valid device signature reverts at the device check.

## Reviewer notes

### Mechanism

_verifyArchanovaAccountOwner hashes chainId, this address, the migration prefix, the Archanova account and the Etherspot account with the eth_sign prefix, recovers the signer with ECDSALib.recoverAddress (Solidity ecrecover), and requires devices(recovered) on the Archanova account to return exists and isOwner (lines 743-762). The transfer functions call it before calling executeTransaction on the Archanova account. The device keys are stored in the Archanova account's devices mapping; addDevice and removeDevice are declared there. Wallet 0xa2f5 (2,584 bytes, unverified) is an Archanova account: its devices(0xf23aede4) is (true,true,true), its executeTransaction runs for an owner-device caller (1 wei and a WETH transfer) and reverts for a non-owner; addDevice from the owner device succeeds. The migrator is not an owner device of 0xa2f5, so its executeTransaction call there reverts; an owner device can add it with addDevice. No ERC-1271 path: neither selector is in the migrator's code. The migrator is initialized, has no owner or pause, holds no ETH, and a transferBalance call with a dummy signature reaches the device check and reverts there, so the signed path is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a different root issue (rotate-signer-before-migrating): the account's owner devices can add and remove devices with addDevice/removeDevice (owner-add succeeds, other-add reverts), but the same transfers are open by a direct call to the account's executeTransaction, so signed-shortcut-lost is chosen first.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the migrator's code; the account's legacy isValidSignature is not called.
- Ruled out: a fixed gas amount: ECDSALib calls Solidity's ecrecover builtin, not an assembly call with a gas cap; the dossier has no replay.
- Ruled out: an unset or contract key: device 0xf23aede4 of account 0xa2f5 has no code and nonce 0, and devices(0xf23aede4) is (true,true,true).
- Ruled out: the path closed: the migrator is initialized, has no owner or pause; a transferBalance call with a dummy signature reaches the device check; an owner device can add the migrator as a device.
- Ruled out: the direct path: executeTransaction from the owner device runs a 1 wei transfer and a WETH transfer, from a non-owner reverts. The migrator is not an owner device of 0xa2f5, so its own executeTransaction call there reverts; whether any account lists it as a device was not read (needs a state scan or logs).
- Ruled out: the migrator in use on its own: it is not an implementation or a proxy, has one copy, and holds no ETH; the study's count is 0 calls in 90 days, so no recent use is shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
