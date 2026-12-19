---
id: ethvaultensregistrar-1bd84370-signed-shortcut-lost
format: 2
title: Ethvault name owners whose accounts take real code lose signed release
status: confirmed
severity: INFORMATIONAL
justification: Only the signed release stops, and only for an owner whose account takes real code; the owner keeps
  a direct ENS call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  name: EthvaultENSRegistrar
  code: verified
  code_url: https://etherscan.io/address/0x1bd8437054ab40573816f965d95b359ca2534fd1#code
  copies: 2
  family: fec07e09fade09f2f816fc7980c76edd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell name owners to clear their names directly in the ENS registry before moving their accounts to real
  code.
evidence_level: source
checks:
- id: ens
  call: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  fn: ens()(address)
  is: '0x314159265dd8dbb310642f98f50c066173c1259b'
  says: the registrar reads ENS records from registry 0x3141...259b
  for:
  - evidence-2
- id: root
  call: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  fn: rootNode()(bytes32)
  is: '0x9cf26cb6c48342af8482135f0ea9d35d6e90e93366e24b7e891b92e73ee92908'
  says: the root node the registrar releases subnames under
  for:
  - evidence-2
- id: rootname
  source: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  file: EthvaultENSRegistrar.sol
  line: 88
  has: The node corresponding to ethvault.xyz
  says: the source names the root node ethvault.xyz
  for:
  - evidence-2
- id: rootowner
  call: '0x314159265dd8dbb310642f98f50c066173c1259b'
  fn: owner(bytes32)(address)
  args:
  - '0x9cf26cb6c48342af8482135f0ea9d35d6e90e93366e24b7e891b92e73ee92908'
  is: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  says: the ENS registry records this contract as owner of the root node
  for:
  - evidence-2
- id: subowner
  call: '0x314159265dd8dbb310642f98f50c066173c1259b'
  fn: owner(bytes32)(address)
  args:
  - '0xf52b42ab9025a29ff3415a8957519a872c3f4750fd27651b81eadcbf7df4d594'
  is: '0x6394ff74cea25d3a6f778885bc0980b93da1e21a'
  says: a subname registered under the root node is still owned
  for:
  - evidence-2
- id: ownercode
  code: '0x6394ff74cea25d3a6f778885bc0980b93da1e21a'
  is: empty
  says: that subname owner has no code and no delegation
  for:
  - evidence-2
- id: release
  source: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  file: EthvaultENSRegistrar.sol
  line: 201
  has: function release(bytes32 label, uint256 expirationTimestamp, bytes calldata signature) external {
  says: release takes a label, an expiry and a signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  file: EthvaultENSRegistrar.sol
  line: 173
  has: return ecrecover(_hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: ownerread
  source: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  file: EthvaultENSRegistrar.sol
  line: 204
  has: address currentOwner = ens.owner(subnode);
  says: release reads the subnode's current ENS owner
  for:
  - what
- id: ownercheck
  source: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  file: EthvaultENSRegistrar.sol
  lines:
  - 220
  - 222
  has: revert("signature is not from current owner");
  says: a signer other than the current owner reverts
  for:
  - evidence-1
  - justification
  - what
- id: zerocheck
  source: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  file: EthvaultENSRegistrar.sol
  lines:
  - 216
  - 218
  has: revert("invalid signature");
  says: a zero recovered signer reverts the release
  for:
  - evidence-1
  - justification
  - what
- id: clear
  source: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  file: EthvaultENSRegistrar.sol
  line: 228
  has: ens.setSubnodeOwner(rootNode, label, address(0));
  says: release clears the subnode owner in ENS
  for:
  - action
  - what
- id: no1271a
  selector: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 signature check exists in the code
  for:
  - notes
- id: no1271b
  selector: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 signature check either
  for:
  - notes
- id: regselector
  selector: '0x314159265dd8dbb310642f98f50c066173c1259b'
  fn: setOwner(bytes32,address)
  says: the ENS registry has a setOwner function
  for:
  - action
  - evidence-3
  - what
- id: direct
  call: '0x314159265dd8dbb310642f98f50c066173c1259b'
  data: '0x5b0fc9c3f52b42ab9025a29ff3415a8957519a872c3f4750fd27651b81eadcbf7df4d5940000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6394ff74cea25d3a6f778885bc0980b93da1e21a'
  is: 0x
  says: the subname owner can call setOwner to clear the subnode
  for:
  - action
  - evidence-3
  - justification
  - what
- id: directother
  call: '0x314159265dd8dbb310642f98f50c066173c1259b'
  data: '0x5b0fc9c3f52b42ab9025a29ff3415a8957519a872c3f4750fd27651b81eadcbf7df4d5940000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another account cannot clear the subnode
  for:
  - evidence-3
  - what
- id: ownerslot
  storage: '0x314159265dd8dbb310642f98f50c066173c1259b'
  slot: '0xf52b42ab9025a29ff3415a8957519a872c3f4750fd27651b81eadcbf7df4d5b4'
  is: '0x6394ff74cea25d3a6f778885bc0980b93da1e21a'
  says: the ENS registry stores that subnode owner in the slot owner() reads
  for:
  - notes
- id: claimant
  call: '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  fn: isClaimant(address)(bool)
  args:
  - '0xa34203df6244140d93f0925c415b089ff9aef20b'
  is: true
  says: an account is still a claimant able to register subnames
  for:
  - notes
- id: claimantcode
  code: '0xa34203df6244140d93f0925c415b089ff9aef20b'
  is: empty
  says: that claimant has no code and no delegation
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1bd8437054ab40573816f965d95b359ca2534fd1'
  is: 0
  says: the registrar holds no ETH at the block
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
- who: r-1bd84370, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthvaultENSRegistrar: release(label, expiry, signature) recovers the signer with ecrecover and
    requires it to equal the ENS owner of the subnode (EthvaultENSRegistrar.sol 201-229); a zero recovery reverts.
    LOW -> INFORMATIONAL PQ-19, liveness: an owner whose account takes real code loses only the signed release and
    can clear the subnode directly with ens.setOwner(subnode, 0). The registrar still owns the ethvault.xyz root
    node; a 2019 subname is held by an account without code. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EthvaultENSRegistrar.sol 201-229 recovers release with ecrecover and requires the subname's ENS owner, reverting on a zero recovery, with no ERC-1271 branch; the ENS owner can call setOwner(subnode, 0) directly; the PQ-19 migration notice holds."
  claims: "16e813467ce734ca42f956bfec6e3e48f865065323290219befe1d3ecd6acb0f"
related: []
---

## What happens

A subname is released by its owner's signature; release recovers the signer with ECDSA and requires it to equal the ENS owner. For an owner whose account takes real code (not an EIP-7702 delegation), recovery returns nothing and release reverts. The owner can still clear the subnode directly in ENS.

## Evidence

- [release](https://etherscan.io/address/0x1bd8437054ab40573816f965d95b359ca2534fd1#code) recovers the signer with ECDSA, requires the subname's ENS owner, and reverts when recovery returns nothing.
- The [ENS registry](https://etherscan.io/address/0x314159265dd8dbb310642f98f50c066173c1259b#code) records this contract as owner of the ethvault.xyz root node; a subname's owner has no code.
- The subname's owner can clear it by calling [setOwner](https://etherscan.io/address/0x314159265dd8dbb310642f98f50c066173c1259b#code) on the ENS registry; another account cannot.

## Reviewer notes

### Mechanism

release(label, expirationTimestamp, signature) (EthvaultENSRegistrar.sol lines 201-229) computes subnode = keccak256(rootNode, label), reads currentOwner = ens.owner(subnode) from the ENS registry stored in slot 0 (0x314159...259b), and sets signer = ecrecover(toEthSignedMessageHash(keccak256(label, expirationTimestamp)), v, r, s). If signer is address(0) it reverts "invalid signature"; if signer != currentOwner it reverts "signature is not from current owner"; an expired timestamp reverts. Otherwise it calls ens.setSubnodeOwner(rootNode, label, address(0)). Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so the owner's signed release stops; the same owner can clear the subnode with ens.setOwner(subnode, 0) directly. At the block the ENS registry records this contract as owner of the root node, and a subname registered in 2019 (label 0x4e03..., subnode 0xf52b...) is still owned by 0x6394..., an account with no code. No ERC-1271 function exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: both isValidSignature selectors are absent from the runtime code; recover only calls the ecrecover precompile.
- Ruled out: Direct path: a call from the subname's owner 0x6394... to the ENS registry setOwner(subnode, 0) succeeds at the block, while the same call from 0x...dead reverts; the registry stores that owner at slot subnode+0x20, the slot owner() reads.
- Ruled out: Path open: the ENS registry records this contract as owner of the root node, the subname remains owned by 0x6394..., and 0xa342... is still a claimant with no code, so the registrar can register and release names.
- Ruled out: Key state: the subname owner 0x6394... and the claimant 0xa342... have no code and no delegation; the contract holds no ETH at the block and the tool reads $0 in priced tokens.
- Ruled out: No fixed gas and no replay: release forwards all remaining gas to ecrecover and the dossier lists no replay; nothing fails without a signer migrating.
- Ruled out: Dormancy: the explorer lists 13 transactions for this address, all in 2019, the last on 2019-08-01; the registrar still owns the root node and the subnames remain, so the path is not closed.
- Ruled out: Copies: the dossier lists no copies; the row's family table lists two addresses sharing this code; this card is about this address alone.
- Ruled out: Not a proxy and not upgradeable: the EIP-1967 slots are empty and the code has no upgrade function (dossier facts).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
