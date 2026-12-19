---
id: gnosissafel2-27a6ed9d-signed-shortcut-lost
format: 2
title: Safe owner's ECDSA signatures stop counting once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it can still approve on-chain, and the owners
  can swap it out.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  name: GnosisSafeL2
  code: verified
  code_url: https://etherscan.io/address/0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3#code
  proxy_of: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  copies: 2
  family: 43b163769f23c66dd224cf64eeae06f9
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have an owner approve on-chain with approveHash, or swap it out with swapOwner, before its account takes
  real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  slot: '0x0'
  is: '0x000000000000000000000000e4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  says: slot 0 of the proxy holds the GnosisSafeL2 singleton 0xe4aaaab5
  for:
  - evidence-1
- id: version
  call: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  fn: VERSION()(string)
  is: 1.3.0
  says: the code that runs here answers Safe version 1.3.0
  for:
  - evidence-1
- id: delegate
  source: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  file: contracts/GnosisSafeProxy.sol
  line: 36
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  for:
  - evidence-1
- id: ecdsa
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/GnosisSafe.sol
  line: 309
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: the default branch recovers the owner from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: ethsign
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/GnosisSafe.sol
  lines:
  - 297
  - 305
  has: else if (v > 30) {
  says: the eth_sign branch (v > 30) recovers the owner with ecrecover
  for:
  - evidence-1
  - what
- id: ownercheck
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/GnosisSafe.sol
  line: 312
  has: owners[currentOwner] != address(0)
  says: each signer must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/GnosisSafe.sol
  line: 288
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a v=0 entry asks the owner contract through isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - justification
  - what
- id: legacy-magic
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value asked is the legacy ERC-1271 one, 0x20c13b0b
  for:
  - evidence-1
- id: no-final
  bytecode: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is absent from the singleton
  for:
  - notes
- id: approved
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/GnosisSafe.sol
  line: 296
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved its hash on chain
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/GnosisSafe.sol
  lines:
  - 346
  - 349
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash records an owner's hash approval by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swap
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/base/OwnerManager.sol
  line: 93
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner replaces an owner and is restricted to a call from the Safe itself
  for:
  - action
  - evidence-3
  - justification
- id: swapwrite
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/base/OwnerManager.sol
  lines:
  - 101
  - 103
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and clears the old owner
  for:
  - evidence-3
- id: selfauth
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized functions run only as a call from the Safe itself
  for:
  - action
  - evidence-3
  - justification
- id: setup-src
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/GnosisSafe.sol
  line: 93
  has: setupOwners(_owners, _threshold);
  says: setup installs owners and threshold through setupOwners
  for:
  - what
- id: setup-once
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/base/OwnerManager.sol
  line: 25
  has: require(threshold == 0, "GS200");
  says: setupOwners runs only while threshold is 0, so setup is one-time
  for:
  - evidence-2
  - what
- id: setup-writes
  source: '0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3'
  file: contracts/base/OwnerManager.sol
  lines:
  - 44
  - 46
  has: threshold = _threshold;
  says: setupOwners writes the owner count and threshold
  for:
  - what
- id: threshold
  call: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  fn: getThreshold()(uint256)
  is: 0
  says: the Safe's threshold is 0, so setup has not been called
  for:
  - evidence-2
  - what
- id: nonce
  call: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  fn: nonce()(uint256)
  is: 0
  says: the Safe's transaction nonce is 0
  for:
  - evidence-2
  - what
- id: ownerslot
  storage: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  slot: '0x3'
  is: 0
  says: 'storage slot 3, the owner count, is 0: no owners are recorded'
  for:
  - evidence-2
  - what
- id: owners-empty
  call: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  fn: getOwners()(address[])
  reverts_with: '0x4e487b71'
  says: 'getOwners reverts with an out-of-bounds panic: no owner list is set'
  for:
  - evidence-2
  - what
- id: setup-open
  call: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  fn: setup(address[],uint256,address,bytes,address,address,uint256,address)()
  args:
  - - '0x000000000000000000000000000000000000dead'
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 0x
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: ''
  says: 'setup succeeds for an arbitrary caller at the block: anyone can set owners and threshold'
  for:
  - evidence-2
  - what
- id: exec-reverts
  call: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0x
  reverts_with: GS001
  says: execTransaction reverts with GS001 while the threshold is 0
  for:
  - notes
- id: modules
  call: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000000'
  says: no module is enabled and the module list is uninitialised
  for:
  - notes
- id: guard
  storage: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: no transaction guard is set
  for:
  - notes
- id: fallback
  storage: '0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d'
  slot: '0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5'
  is: 0
  says: no fallback handler is set
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for real code; a 7702 delegation still recovers
  for:
  - justification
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
- who: r-27a6ed9d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: This address is a Safe proxy that was never set up: it has no owners and threshold 0, and setup
    is callable by any address at the block, so the signed path is dormant rather than closed. The row therefore
    moves from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19), because a Safe owner whose account
    takes real code loses only its off-chain ECDSA signature and can still approve on-chain with approveHash or
    by sending the transaction. The refuter agreed on every part, confirming the uninitialized state, the open setup
    and the direct approval path. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the Safe is unset with setup open, and an owner with real code keeps approveHash and swapOwner while its ECDSA signature stops counting."
  claims: "f06577ca1eae4550e4fc378684e0f510a987c40bdcf65063af62131373093243"
related: []
---

## What happens

This Safe was never set up: no owners, threshold 0, nonce 0; anyone can still call setup. Once set up, owners approve with ECDSA signatures, or on chain by sending the transaction or approveHash. An owner whose account takes real code loses its ECDSA signature; an EIP-7702 delegation still works.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3#code) recovers owners with ecrecover and also accepts on-chain approval, the sender, or a contract signature through isValidSignature.
- [The Safe](https://etherscan.io/address/0x27a6ed9dd4d12a9eaee4ed0e41d84dcce4b7178d#readContract) has no owners and a threshold of 0; setup can still be called by anyone.
- [swapOwner](https://etherscan.io/address/0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3#code) replaces an owner through a transaction the Safe itself runs.

## Reviewer notes

### Mechanism

The address is a Safe proxy: slot 0 holds the GnosisSafeL2 1.3.0 singleton 0xe4aaaab5cb80311b503e187dd6fa32a8ecf6b6a3. At block 26,438,999 threshold is 0, ownerCount 0 and nonce 0, no module, guard or fallback handler: it was never set up. setup is open to any caller because setupOwners requires threshold == 0 (OwnerManager.sol line 25) and writes owners and threshold (lines 41-46). execTransaction calls checkSignatures, which requires threshold signatures; checkNSignatures reads each 65-byte entry: v == 0 calls ISignatureValidator(owner).isValidSignature(data, contractSignature) for the legacy magic 0x20c13b0b (GnosisSafe.sol line 288; ISignatureValidator.sol line 6); v == 1 accepts msg.sender == owner or approvedHashes[owner][dataHash] != 0 (line 296); v > 30 recovers the eth_sign hash with ecrecover (line 300); otherwise ecrecover(dataHash, v, r, s) (line 309). The result must be a stored owner in ascending order (line 312). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so its off-chain signature fails with GS026; it still counts by sending the transaction or calling approveHash (lines 346-348), or through ERC-1271 if its code answers. Owner changes (swapOwner, OwnerManager.sol line 93; addOwnerWithThreshold; removeOwner; changeThreshold) are authorized: a call from the Safe itself (SelfAuthorized.sol line 8), so they need a Safe transaction at the current threshold. The direct on-chain approval makes this PQ-19, not PQ-17.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Closed for good: setup succeeds for an arbitrary caller while threshold is 0, and setupOwners writes owners and threshold, so the path is dormant, not closed.
- Ruled out: A signer with real code counted by the ECDSA branches: they do not check code size; v == 0 asks legacy isValidSignature(bytes,bytes), v == 1 takes the sender or an approved hash, and 0x1626ba7e is absent.
- Ruled out: An owner already affected: none exists at the block; threshold 0, ownerCount 0, and getOwners reverts with an out-of-bounds panic.
- Ruled out: A module or guard path that skips owner signatures: getModulesPaginated returns no module and the module sentinel is unset; the guard and fallback handler slots are zero.
- Ruled out: A replay or sender-gas-limits finding: the dossier holds no replays or leads for this row, so none is cited.
- Ruled out: A rated wallet-owner-keys issue on this address: no owner keys exist at the block to forge; that lead applies only once owners are set.
- Ruled out: Other addresses that run this proxy code have their own state; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
