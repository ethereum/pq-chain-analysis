---
id: manychainmultisig-b747c148-rotate-signer-before-migrating
format: 2
title: Multisig signers must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless all four signers move to real code; the owner can replace them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb747c1486d8aca1d13018b574701f325f497d198'
  name:
  code: bytecode
  code_url: https://etherscan.io/address/0xb747c1486d8aca1d13018b574701f325f497d198#code
  copies: 78
  family: "0x09aae7037f3f02378ff8b36c4e90c76fdde9b4e0fa3372182f47d0d9a2f8745e"
  upgradeable: 'no'
  admin: '0x266990f0f49d42ef854db7319c1b5ebb9b347178'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace any signer key with setConfig, through the owner contract, before that signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: ecdsa
  source: "0x195e3bdc1f3359e70a10caddc44b0dc8196f5795"
  file: src/ManyChainMultiSig.sol
  line: 220
  has: address signerAddress = ECDSA.recover(signedHash, sig.v, sig.r, sig.s);
  says: setRoot recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: "0x195e3bdc1f3359e70a10caddc44b0dc8196f5795"
  file: src/ManyChainMultiSig.sol
  lines:
  - 228
  - 231
  has: signer = s_signers[signerAddress]; if (signer.addr != signerAddress) { revert InvalidSigner();
  says: setRoot reverts unless the recovered address is a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: "0x195e3bdc1f3359e70a10caddc44b0dc8196f5795"
  file: src/ManyChainMultiSig.sol
  lines:
  - 253
  - 256
  has: if (groupVoteCounts[0] < s_config.groupQuorums[0]) { revert InsufficientSigners();
  says: the root group must reach its quorum
  for:
  - what
- id: zero
  source: "0x195e3bdc1f3359e70a10caddc44b0dc8196f5795"
  file: openzeppelin-contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, so recover reverts
  for:
  - justification
  - what
- id: exec
  source: "0x195e3bdc1f3359e70a10caddc44b0dc8196f5795"
  file: src/ManyChainMultiSig.sol
  lines:
  - 364
  - 367
  has: if (!MerkleProof.verify(proof, currentExpiringRootAndOpCount.root, hashedLeaf)) { revert ProofCannotBeVerified();
  says: execute runs only operations proven against the root stored by setRoot
  for:
  - what
- id: setconfig
  source: "0x195e3bdc1f3359e70a10caddc44b0dc8196f5795"
  file: src/ManyChainMultiSig.sol
  lines:
  - 393
  - 399
  has: function setConfig( address[] calldata signerAddresses, uint8[] calldata signerGroups, uint8[NUM_GROUPS]
    calldata groupQuorums, uint8[NUM_GROUPS] calldata groupParents, bool clearRoot ) external onlyOwner {
  says: the owner replaces the signer set with setConfig
  for:
  - action
  - evidence-2
  - justification
- id: replace
  source: "0x195e3bdc1f3359e70a10caddc44b0dc8196f5795"
  file: src/ManyChainMultiSig.sol
  lines:
  - 444
  - 467
  has: delete s_signers[oldSignerAddress];
  says: setConfig deletes the old signers before storing the new ones
  for:
  - action
  - evidence-2
- id: owner
  call: '0xb747c1486d8aca1d13018b574701f325f497d198'
  fn: owner()(address)
  is: '0x266990f0f49d42ef854db7319c1b5ebb9b347178'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: pending
  call: '0xb747c1486d8aca1d13018b574701f325f497d198'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: ownercode
  code: '0x266990f0f49d42ef854db7319c1b5ebb9b347178'
  is: contract
  says: the owner is a contract
  for:
  - action
  - evidence-2
- id: canceller
  call: '0x266990f0f49d42ef854db7319c1b5ebb9b347178'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783'
  - '0xb747c1486d8aca1d13018b574701f325f497d198'
  is: true
  says: the owner contract grants this multisig its CANCELLER_ROLE (keccak of the name)
  for:
  - evidence-2
- id: config
  call: '0xb747c1486d8aca1d13018b574701f325f497d198'
  data: '0xc3f909d4'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000050e7f4afa0da3ad28999cc3a988f70edd95820a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000657607b69a40863205083cea1db8744c1e3b35c700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000950cf96cd15601265a2130f639cc76de17a5449300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d00ebf27be58ed8961e2ee5170b92f9793d8e12800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000'
  says: 'getConfig: four signers, all in group 0, whose quorum is 1'
  for:
  - justification
  - what
- id: root
  call: '0xb747c1486d8aca1d13018b574701f325f497d198'
  fn: getRoot()(bytes32,uint32)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  says: no root is stored
  for:
  - what
- id: opcount
  call: '0xb747c1486d8aca1d13018b574701f325f497d198'
  fn: getOpCount()(uint40)
  is: 0
  says: no operation has been executed
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb747c1486d8aca1d13018b574701f325f497d198'
  is: 0
  says: the multisig holds no ETH
  for:
  - notes
- id: s1
  code: '0x50e7f4afa0da3ad28999cc3a988f70edd95820a4'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: s2
  code: '0x657607b69a40863205083cea1db8744c1e3b35c7'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: s3
  code: '0x950cf96cd15601265a2130f639cc76de17a54493'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: s4
  code: '0xd00ebf27be58ed8961e2ee5170b92f9793d8e128'
  is: empty
  says: signer 4 has no code
  for:
  - what
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000b747c1486d8aca1d13018b574701f325f497d198"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x09aae7037f3f02378ff8b36c4e90c76fdde9b4e0fa3372182f47d0d9a2f8745e"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, evidence-2, justification, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000195e3bdc1f3359e70a10caddc44b0dc8196f5795"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x09aae7037f3f02378ff8b36c4e90c76fdde9b4e0fa3372182f47d0d9a2f8745e"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, evidence-2, justification, what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-b747c148, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ManyChainMultiSig: setRoot accepts only ECDSA signatures (OpenZeppelin ECDSA.recover, reverts
    on a signer with code, no ERC-1271) from the stored signers: four keys without code in one group of quorum 1.
    The owner timelock (bypasser and proposer multisigs, 2 of the same 4 keys) can replace them with setConfig first.
    Set up but unused: no root, op count 0, no ETH. Re-rated LOW to INFORMATIONAL, PQ-17; whose empty. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setRoot ECDSA.recover against stored signers (lines 220-231), no 1271; setConfig onlyOwner; state stated: no root, op count 0 (set up, unused)"
  claims: "7faf9be86de1c3b178bfe1db0dab81f85514c58d55da88f955f99a32b3f60c6f"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts match the node (Similar Match: bytecode, no name). Both codes hash to 0x09aae703, so the twin's source lines hold. Owner contract can setConfig; four signers have no code."
  claims: "12e31e8cce1d3792ada346e696e0a1345058243df99da3929d702f3fcb583bf8"
related: []
---

## What happens

This multisig runs operations only from a root that setRoot accepts with ECDSA signatures of stored signers. It lists four signers, any one of whom suffices; it holds no root and has run no operation. A signer whose account moves to real code can no longer sign; an EIP-7702 delegation still works.

## Evidence

- [setRoot](https://etherscan.io/address/0x195e3bdc1f3359e70a10caddc44b0dc8196f5795#code), read at a contract with the same code, recovers each signature with ECDSA and reverts unless the recovered address is a stored signer.
- The [owner](https://etherscan.io/address/0x266990f0f49d42ef854db7319c1b5ebb9b347178), a contract, can replace the signers with setConfig; it grants this multisig its CANCELLER_ROLE.

## Reviewer notes

### Mechanism

setRoot (lines 195-307) hashes (root, validUntil), recovers each signature with OpenZeppelin ECDSA.recover (line 220), requires strictly increasing recovered addresses, requires each to be a stored signer (lines 228-231) and counts votes up the group tree until group 0 reaches its quorum (lines 233-256). ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol 139-141, 151-153), so one signature from a signer with real code reverts the whole call; the relayer must leave it out. execute (lines 340-374) runs only operations proven against the stored root. setConfig (lines 393-485, onlyOwner) deletes the old signers and stores a new set. At block 26,438,999 the config holds four signers in group 0 with quorum 1, no root is stored, the op count is 0, the owner is a 16,847-byte contract with role getters that lists this multisig as a CANCELLER_ROLE member, and no ownership transfer is pending. The four signers have no code and nonce 0.

### Checks

- Etherscan shows source for 0xb747c1486d8aca1d13018b574701f325f497d198 only as a Similar Match of 0x195e3bdc1f3359e70a10caddc44b0dc8196f5795, which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Header facts: this address alone, at block 26,438,999; 78 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: setRoot has none (lines 218-247).
- Ruled out: a fixed gas amount: the recovery goes through ecrecover in Solidity with all gas forwarded; the family's replay 0x703055d96d2bf66c80b2023d6aaecb977ea2345a06b4be50aec179a7cef11cca succeeds under EIP-8151 alone and reverts only with code at its signer, on another address of this code.
- Ruled out: the family's replay 0x7286983870e3046b452c2eb76c9477e18e8d7fa609dbf28ba57f146e88d6d056 runs out of gas under EIP-8151 on its sender's limit; it is another address of this code (0x42e83f35e8f32056884311c07cb195547785efa9), not this one, and sender gas limits are a separate row of this address.
- Ruled out: a direct path without signatures: the owner cannot run operations; it can only replace the signers with setConfig.
- Ruled out: unused address: two of the three transactions in 90 days set the config and started the ownership transfer; at the block the owner is the contract and no transfer is pending. The multisig is configured and owned, though it has not set a root.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. The family is now the code hash its list (#5810) is named by; nothing else changes.
