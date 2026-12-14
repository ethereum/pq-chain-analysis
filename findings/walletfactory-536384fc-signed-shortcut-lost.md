---
id: walletfactory-536384fc-signed-shortcut-lost
format: 2
title: Managers lose signed wallet creations once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A manager with real code can no longer sign a creation, but it still creates wallets by calling the
  factory itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  name: WalletFactory
  project: argent
  label: 'Argent: Wallet Factory'
  code: verified
  code_url: https://etherscan.io/address/0x536384fcd25b576265b6775f383d5ac408ff9db7#code
  copies: 2
  family: 51b88864f169fe94204cce191ff392b5
  admin: '0xa5c603e1c27a96171487aea0649b01c56248d2e8'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 91
impact: liveness
action: Tell the manager key holder to create wallets by calling the factory itself, not by signing, once its account
  takes real code.
evidence_level: source
checks:
- id: entry
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  line: 99
  has: validateAuthorisedCreation(wallet, _managerSignature);
  says: createCounterfactualWallet checks the manager signature before it configures the new wallet
  for:
  - what
- id: recover
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  line: 219
  has: manager = Utils.recoverSigner(signedHash, _managerSignature, 0);
  says: a 65-byte manager signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: hash
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  line: 218
  has: bytes32 signedHash = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", bytes32(uint256(uint160(_wallet)))));
  says: the signature is over the new wallet's address
  for:
  - what
- id: match
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  line: 221
  has: 'require(managers[manager], "WF: unauthorised wallet creation");'
  says: the recovered address must be in the manager set
  for:
  - evidence-1
  - what
- id: direct
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  lines:
  - 215
  - 216
  has: if(_managerSignature.length != 65) { manager = msg.sender;
  says: when the signature is not 65 bytes the caller itself is taken as the manager
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/modules/common/Utils.sol
  line: 56
  has: address recoveredAddress = ecrecover(_signedHash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - justification
  - what
- id: zero
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/modules/common/Utils.sol
  line: 57
  has: 'require(recoveredAddress != address(0), "Utils: ecrecover returned 0");'
  says: a recovery that returns no address reverts the whole creation
  for:
  - justification
  - what
- id: set
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/base/Managed.sol
  line: 29
  has: mapping (address => bool) public managers;
  says: the managers are a set kept in storage
  for:
  - notes
- id: add
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/base/Managed.sol
  line: 46
  has: function addManager(address _manager) external onlyOwner {
  says: only the owner adds a manager
  for:
  - evidence-3
- id: onlyowner
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/base/Owned.sol
  line: 35
  has: require(msg.sender == owner, "Must be owner");
  says: onlyOwner compares the caller with the stored owner
  for:
  - evidence-3
- id: norevoke
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  lines:
  - 65
  - 67
  has: 'revert("WF: managers can''t be revoked");'
  says: the factory refuses to remove a manager from the set
  for:
  - evidence-3
- id: manager
  call: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  fn: managers(address)(bool)
  args:
  - '0xf7f8bbb310df9cf0a99b2121c27a9f891507fedb'
  is: true
  says: 0xf7f8bbb310df9cf0a99b2121c27a9f891507fedb is a manager at the block
  for:
  - action
  - justification
- id: manager-code
  code: '0xf7f8bbb310df9cf0a99b2121c27a9f891507fedb'
  is: empty
  says: that manager's account holds no code, so its key can sign today
  for:
  - action
  - justification
- id: direct-ok
  call: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  fn: createCounterfactualWallet(address,address[],address,bytes20,uint256,address,bytes,bytes)(address)
  args:
  - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  - - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  - '0x8107c6465785a37c57421f051130bd698c526a0c'
  - '0x1111111111111111111111111111111111111111'
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0x
  - 0x
  from: '0xf7f8bbb310df9cf0a99b2121c27a9f891507fedb'
  is: '0xef041b4e9b1e3d80c227061ba67ec9d60690fee7'
  says: a manager calling the factory itself creates a wallet, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signed-ok
  call: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  fn: createCounterfactualWallet(address,address[],address,bytes20,uint256,address,bytes,bytes)(address)
  args:
  - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  - - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  - '0x8107c6465785a37c57421f051130bd698c526a0c'
  - '0x1111111111111111111111111111111111111111'
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0x
  - '0xe3119a1caee7a5896cf49a110e15df4d9f40bd2fc54ca5e7977c0dff388e5ddf362a160f4657985b4f004aea736f7f5c32c6f90167f9645ddb42d12d6c0edf091b'
  from: '0x1111111111111111111111111111111111111111'
  is: '0xef041b4e9b1e3d80c227061ba67ec9d60690fee7'
  override:
    '0x536384fcd25b576265b6775f383d5ac408ff9db7':
      stateDiff:
        '0x2c0d60eaf6a82aa1e62101632099c0bd5f8925b2c44f63974c70f6edd1eefbf6': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the recovered address in the manager set, its 65-byte signature creates the same wallet
  for:
  - evidence-2
  - what
- id: signed-refused
  call: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  fn: createCounterfactualWallet(address,address[],address,bytes20,uint256,address,bytes,bytes)(address)
  args:
  - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  - - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  - '0x8107c6465785a37c57421f051130bd698c526a0c'
  - '0x1111111111111111111111111111111111111111'
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0x
  - '0xe3119a1caee7a5896cf49a110e15df4d9f40bd2fc54ca5e7977c0dff388e5ddf362a160f4657985b4f004aea736f7f5c32c6f90167f9645ddb42d12d6c0edf091b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'WF: unauthorised wallet creation'
  says: a 65-byte signature that recovers to no manager is refused
  for:
  - notes
- id: sig-recovers
  call: '0x0000000000000000000000000000000000000001'
  data: '0xc6693db93f7cef01596f5d18ec5f1723a4b1cba382851f496431d0abcc161cd2000000000000000000000000000000000000000000000000000000000000001be3119a1caee7a5896cf49a110e15df4d9f40bd2fc54ca5e7977c0dff388e5ddf362a160f4657985b4f004aea736f7f5c32c6f90167f9645ddb42d12d6c0edf091b'
  is: '0x0000000000000000000000002cece551e40d5765fa40670331459b11cf2b1af4'
  says: the signature used recovers to 0x2cece551e40d5765fa40670331459b11cf2b1af4
  for:
  - notes
- id: owner
  call: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  fn: owner()(address)
  is: '0xa5c603e1c27a96171487aea0649b01c56248d2e8'
  says: the owner that can add a manager is 0xa5c603e1c27a96171487aea0649b01c56248d2e8
  for:
  - notes
- id: owner-code
  code: '0xa5c603e1c27a96171487aea0649b01c56248d2e8'
  is: contract
  says: the owner is a contract, a multisig with a threshold of 2
  for:
  - notes
- id: owner-nonce
  nonce: '0xa5c603e1c27a96171487aea0649b01c56248d2e8'
  min: 1
  says: the owner has sent transactions, so it can still call addManager
  for:
  - notes
- id: no-1271
  bytecode: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: team
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  line: 1
  has: Argent Labs Ltd.
  says: the verified source names Argent Labs
  for:
  - project
- id: creation-tx
  tx: '0xc38ed09d3d59590aa0042f25badc988b76b8cfaa1cafd02a50c3c0b2e378d153'
  to: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  ok: true
  says: a wallet creation succeeded at block 26,369,884
  for:
  - notes
- id: replay-eip8151
  replay: '0xc38ed09d3d59590aa0042f25badc988b76b8cfaa1cafd02a50c3c0b2e378d153'
  run: eip8151
  ok: true
  says: the change alone does not break the creation
  for:
  - notes
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the spec: a recovery returns no address for an account with real code, a 7702 delegation still recovers'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-536384fc-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WalletFactory''s manager authorisation is a signed shortcut, not a key to rotate: a manager''s 65-byte
    signature over the new wallet''s address creates a wallet, and a manager calling the factory itself creates
    the same wallet with no signature. The recovery is ECDSA (Utils.recoverSigner, reverting on zero), the manager
    set is addManager (onlyOwner, no revoke), and the owner is a live 2-of-N contract. The row moves from rotate-signer-before-migrating
    to signed-shortcut-lost (PQ-19, INFORMATIONAL), confirmed from source; the sibling PQ-16 refund card is separate
    (the replay''s signer with code is the owner, not a manager). Refuter agreed; no corrections. Checked with verify_card.py
    (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a manager's 65-byte signature is one way to create a wallet, and a manager calling the factory itself creates the same wallet; the recovery is ECDSA and reverts on zero; addManager is onlyOwner and no revoke"
  claims: "80193837bf26b3e2394e6cd25c69f0c9c15f3b4c970c6549db19c005337f5b81"
related: []
---

## What happens

WalletFactory creates a wallet when a manager calls it, or when anyone carries a manager's 65-byte signature for the new wallet. A manager whose account takes real code cannot sign a creation, but can still create the same wallet by calling the factory itself. An EIP-7702 delegation still works.

## Evidence

- [createCounterfactualWallet](https://etherscan.io/address/0x536384fcd25b576265b6775f383d5ac408ff9db7#code) recovers a 65-byte signature and accepts only a manager address; it never asks that account.
- [validateAuthorisedCreation](https://etherscan.io/address/0x536384fcd25b576265b6775f383d5ac408ff9db7#code) takes the caller as the manager when the signature is not 65 bytes, so the act stays open.
- [addManager](https://etherscan.io/address/0x536384fcd25b576265b6775f383d5ac408ff9db7#code) adds a manager key, only the owner can call it, and no function removes one.

## Reviewer notes

### Mechanism

validateAuthorisedCreation (WalletFactory.sol lines 213-222) takes the caller as the manager when the manager signature is not 65 bytes (lines 215-216); with 65 bytes it hashes the new wallet's address under the Ethereum signed-message prefix (line 218), recovers the signer with Utils.recoverSigner (line 219) and requires managers[recovered] (line 221). Utils.recoverSigner (Utils.sol lines 41-59) calls ecrecover (line 56) and reverts when it returns the zero address (line 57), so under EIP-8151 a manager whose account has real code makes the whole creation revert. The set is a mapping (Managed.sol line 29) that addManager writes (line 46, onlyOwner) and that revokeManager cannot remove (WalletFactory.sol lines 65-67 revert). The owner at the block is 0xa5c603e1..., a 3,862-byte contract with threshold() 2 and nonce() 161. A creation carrying a manager's 65-byte signature and a manager calling the factory itself both return the same wallet address for the same arguments. The five creations read (one from 2021 and four in the study's window) carry an empty manager signature and a manager as the caller. The dossier's replay varies the owner's refund signature (0xbd65e493), not a manager's, so it backs the sibling card.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a manager with code: neither isValidSignature selector is in the code, and only the managers mapping is compared (lines 215-221).
- Ruled out: a stored-key notice (PQ-17): the same creation stays open to a manager by a direct call (lines 215-216), so the key does not have to be rotated; addManager could also add a new one.
- Ruled out: the owner's refund signature (line 245): it is recovered and paid in the same call, and it is the separate card on this address, walletfactory-536384fc-own-signature-only-exit.
- Ruled out: the dossier's replay 0xc38ed09d: its eip8151_signer_code run puts code at the owner whose refund signature it recovers, not at a manager, so it is not cited.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (Utils.sol line 56) and the study's replay of the creation under EIP-8151 alone succeeds (339,602 gas against 336,502).
- Ruled out: closed for good: a manager key is live (no code, 30,198 transactions sent) and the owner is a contract with nonce() 161 that can add a manager, so the signed path can be replaced.
- Ruled out: the other address that runs this code: this card is this address's own, and this address is in use (91 transactions in 90 days).
- Ruled out: what it holds: about $2 at the block, so nothing is locked; a manager with real code loses only the relayed creation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
