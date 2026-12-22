---
id: credibleaccountmodule-6c32cc10-rotate-signer-before-migrating
format: 2
title: A resource-lock session key stops validating once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when a session key's account takes real code; the wallet can enable a new key
  first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x6c32cc106de33bc97acdca72897d26eb30edada4'
  name: CredibleAccountModule
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6c32cc106de33bc97acdca72897d26eb30edada4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Enable a new session key on each wallet before an old session key's account takes real code.
evidence_level: source
sources:
- who: skylenet:T-01a29136-bee6-748f-af52-d3fa5856667e
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: no-vouch
checks:
- id: recover
  source: '0x6c32cc106de33bc97acdca72897d26eb30edada4'
  file: CredibleAccountModuleEstimation.sol
  lines:
  - 422
  - 429
  has: address sessionKeySigner = ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), sig);
  says: validation recovers the session signature with plain ECDSA and accepts only the stored session
    key
  for:
  - what
  - evidence-1
  - justification
- id: enable
  source: '0x6c32cc106de33bc97acdca72897d26eb30edada4'
  file: CredibleAccountModuleEstimation.sol
  lines:
  - 189
  - 208
  has: function enableSessionKey(bytes calldata _resourceLock) external {
  says: the wallet enables a session key by its own call, so it can add a fresh key before an old one
    migrates
  for:
  - justification
  - action
- id: validate-entry
  selector: '0x6c32cc106de33bc97acdca72897d26eb30edada4'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
---
## What happens

Resource-lock wallets install this module to let a session key act within a scoped policy. Validation recovers the operation's signature with plain ECDSA and accepts only the session key stored for the calling wallet. Once that key's account takes real code, the wallet's session-key operations stop.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x6c32cc106de33bc97acdca72897d26eb30edada4#code) recovers the signature with plain ECDSA and accepts only the key stored for the calling account.

## Reviewer notes

### Mechanism

The deployed contract is the module's estimation build (the verified file names CredibleAccountModule, with
console2 logging compiled in). Its validateUserOp recovers `toEthSignedMessageHash(userOpHash)` with Solady
`ECDSA.recover` (the precompile, no ERC-1271 branch) and requires the recovered address to equal the stored session
key (lines 422–429). The wallet enables a new session key any time by its own call (line 189); removing a key is
gated until the lock's tokens are claimed or the key expires (lines 259–275), but adding a fresh key first is
enough, and the old key lapses at its `validUntil`. The check runs where the key's code cannot have run first, so
no vouch helps (`unfixed: no-vouch`). Related cards cover other deployed builds of this module
(credibleaccountmodule-566f9d69, credibleaccountmodule-c34d2e2d); this address runs its own estimation build, so it
is carded on its own.

### Checks

- eth_getCode at block 26,660,000: 21,632 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x6c32cc106de33bc97acdca72897d26eb30edada4: verified, name CredibleAccountModule
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- ruled out: an ERC-1271 path for the session key in validation; the recovery is the plain precompile call

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 2 accounts by the block,
  XATU logs).
