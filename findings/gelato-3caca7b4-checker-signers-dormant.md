---
id: gelato-3caca7b4-checker-signers-dormant
format: 2
title: Gelato diamond would trust a forged ECDSA signer once signers are added
status: confirmed
severity: LOW
justification: "Dormant: no signer is set; only the owner Safe can add ECDSA signers or cut in another verifier, one operator: LOW."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  name: "Gelato"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3caca7b48d0573d793d3b0279b5f0029180e83b6#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xed5cf41b0fd6a3c564c17ee34d9d26eafc30619b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the ECDSA signer check with a post-quantum verifier before adding checker or executor signers.
evidence_level: source
checks:
- id: checker-signers
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: checkerSigners()(address[])
  is: []
  says: No checker signers are registered at the block.
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: executor-signers
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: executorSigners()(address[])
  is: []
  says: No executor signers are registered at the block.
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: owner
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: owner()(address)
  is: "0xed5cf41b0fd6a3c564c17ee34d9d26eafc30619b"
  says: The diamond owner is this Safe.
  for:
  - what
  - evidence-3
  - justification
  - action
  - notes
- id: threshold
  call: "0xed5cf41b0fd6a3c564c17ee34d9d26eafc30619b"
  fn: getThreshold()(uint256)
  is: 3
  says: The owner Safe requires three signatures.
  for:
  - what
  - justification
  - action
  - notes
- id: owners
  call: "0xed5cf41b0fd6a3c564c17ee34d9d26eafc30619b"
  fn: getOwners()(address[])
  is:
  - "0xebD4919C075417a86F19713dADe101852867A04F"
  - "0xEeD1Edd7599F2991159e3Fe71CC2010E9590037e"
  - "0xf0c1d7d38972c117F899Ea190afd6FeEee04E5fd"
  - "0x691C2EF68e25E620fa6cAdE2728f6aE34F37aAD2"
  - "0xAabB54394E8dd61Dd70897E9c80be8de7C64A895"
  - "0x6a0A93Cd6d6FB7a36bF6234ef4650Bf9474e7682"
  says: The Safe has six owners, a 3-of-6 Safe.
  for:
  - what
  - justification
  - action
  - notes
- id: add-checker
  source: "0x5e1adfc15b76edfb760691df1f8a9d797f27cca7"
  file: contracts/facets/SignerFacet.sol
  lines:
  - 69
  - 71
  has: onlyOwner
  says: addCheckerSigners is onlyOwner.
  for:
  - what
  - action
  - evidence-3
  - justification
  - notes
- id: add-executor
  source: "0x5e1adfc15b76edfb760691df1f8a9d797f27cca7"
  file: contracts/facets/SignerFacet.sol
  lines:
  - 24
  - 26
  has: onlyOwner
  says: addExecutorSigners is onlyOwner.
  for:
  - what
  - action
  - evidence-3
  - justification
  - notes
- id: exec-sig
  source: "0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4"
  file: contracts/facets/ExecWithSigFacet.sol
  line: 92
  has: function execWithSig(
  says: execWithSig is the single-checker-signature entry point.
  for:
  - what
  - evidence-2
  - justification
- id: exec-call
  source: "0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4"
  file: contracts/facets/ExecWithSigFacet.sol
  line: 129
  has: _service.revertingContractCall(_data, "ExecWithSigFacet.execWithSig:");
  says: execWithSig calls the supplied service with the supplied data.
  for:
  - what
  - evidence-2
  - justification
- id: checker-recover
  source: "0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4"
  file: contracts/facets/base/ExecWithSigBase.sol
  line: 79
  has: (checkerSigner, error) = ECDSA.tryRecover(_digest, _r, _vs);
  says: The checker signature is recovered with ECDSA.
  for:
  - what
  - evidence-2
  - justification
- id: checker-member
  source: "0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4"
  file: contracts/facets/base/ExecWithSigBase.sol
  line: 83
  has: _isCheckerSigner(checkerSigner),
  says: The recovered address must be a registered checker signer.
  for:
  - what
  - evidence-2
  - justification
- id: exec-sigs
  source: "0x1480408655562b64cbca6e677ce7e6f810dcb682"
  file: contracts/facets/ExecWithSigsFacet.sol
  lines:
  - 160
  - 190
  has: _requireExecutorSignerSignature
  says: execWithSigs requires one executor signer and one checker signer.
  for:
  - notes
- id: diamond-cut
  source: "0xe3cfb4d857b2e9be6e58146d8ba41231bf910a7e"
  file: contracts/core/diamond/facets/standard/DiamondCutFacet.sol
  line: 26
  has: LibDiamond.enforceIsContractOwner();
  says: Only the diamond owner can replace facets.
  for:
  - action
  - justification
  - notes
- id: relay-gelato
  call: "0xabcc9b596420a9e9172fd5938620e265a0f9df92"
  fn: gelato()(address)
  is: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  says: GelatoRelay's fixed caller is this diamond.
  for:
  - what
  - notes
- id: relay1balance-gelato
  call: "0x75ba5af8effdcfca32e1e288806d54277d1fde99"
  fn: gelato()(address)
  is: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  says: GelatoRelay1Balance's fixed caller is this diamond.
  for:
  - what
  - notes
- id: automate-gelato
  call: "0x2a6c106ae13b558bb9e2ec64bd2f1f7beff3a5e0"
  fn: gelato()(address)
  is: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  says: Automate's fixed operator is this diamond.
  for:
  - what
  - notes
- id: relay-only
  source: "0xd91c07a7e8fcb1039fe326e6de274fd0f3307350"
  file: contracts/GelatoRelay.sol
  lines:
  - 31
  - 32
  has: 'require(msg.sender == gelato, "Only callable by gelato");'
  says: GelatoRelay gates its entry point with onlyGelato.
  for:
  - what
  - notes
- id: relay1balance-only
  source: "0xb82e63585e53c47ee83104f22c21ab1fe76f2eae"
  file: contracts/GelatoRelay1Balance.sol
  lines:
  - 19
  - 20
  has: 'require(msg.sender == gelato, "Only callable by gelato");'
  says: GelatoRelay1Balance gates its entry point with onlyGelato.
  for:
  - what
  - notes
- id: automate-only
  source: "0x6948f858af85505789259cc610186b36cee53683"
  file: contracts/vendor/gelato/Gelatofied.sol
  lines:
  - 19
  - 20
  has: 'require(msg.sender == gelato, "Gelatofied: Only gelato");'
  says: Automate's onlyGelato modifier requires the diamond.
  for:
  - what
  - notes
- id: no-1271-execsig
  bytecode: "0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4"
  has: 1626ba7e
  absent: true
  says: ExecWithSigFacet's runtime code has no ERC-1271 selector.
  for:
  - notes
- id: no-1271-execsigs
  bytecode: "0x1480408655562b64cbca6e677ce7e6f810dcb682"
  has: 1626ba7e
  absent: true
  says: ExecWithSigsFacet's runtime code has no ERC-1271 selector.
  for:
  - notes
- id: loupe-facets
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: facetAddresses()(address[])
  is: ["0xe3cfb4d857b2e9be6e58146d8ba41231bf910a7e", "0x48eb9522051b107b2014a7b65f328c9cb39e0f03", "0x28fc8f0c47cbd403a43f7bcf476a55a6405d613e", "0x5e1adfc15b76edfb760691df1f8a9d797f27cca7", "0xe0fe6d808d98799c4d4b16b6a0a163a37a7a515b", "0x1480408655562b64cbca6e677ce7e6f810dcb682", "0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4"]
  says: The diamond has seven facets at the block; only the two exec facets check a signature.
  for: [what, notes]
- id: loupe-execwithsig
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: facetAddress(bytes4)(address)
  args: ["0x09c56431"]
  is: "0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4"
  says: execWithSig is served by ExecWithSigFacet 0x1c410b31.
  for: [what, evidence-2]
- id: loupe-execwithsigs
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: facetFunctionSelectors(address)(bytes4[])
  args: ["0x1480408655562b64cbca6e677ce7e6f810dcb682"]
  is: ["0xf111786a", "0x83ec3077", "0x544dd395", "0x14036783", "0x46e356b1", "0x4522589f", "0x0a4806ce", "0xcd2cf366", "0x697649c9", "0x684a4b2b", "0x1c367bc3", "0x67c62fe0"]
  says: ExecWithSigsFacet 0x14804086 serves twelve functions on the diamond.
  for: [notes]
- id: loupe-add-checker
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: facetAddress(bytes4)(address)
  args: ["0xd807c58b"]
  is: "0x5e1adfc15b76edfb760691df1f8a9d797f27cca7"
  says: addCheckerSigners is served by SignerFacet 0x5e1adfc1.
  for: [evidence-3, justification]
- id: loupe-add-executor
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: facetAddress(bytes4)(address)
  args: ["0x9a8f05ac"]
  is: "0x5e1adfc15b76edfb760691df1f8a9d797f27cca7"
  says: addExecutorSigners is served by SignerFacet 0x5e1adfc1.
  for: [evidence-3, justification]
- id: loupe-checker-list
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: facetAddress(bytes4)(address)
  args: ["0x3d21c94e"]
  is: "0x5e1adfc15b76edfb760691df1f8a9d797f27cca7"
  says: checkerSigners() is answered by SignerFacet, from the shared signer storage.
  for: [evidence-1]
- id: loupe-executor-list
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: facetAddress(bytes4)(address)
  args: ["0x0a1d34de"]
  is: "0x5e1adfc15b76edfb760691df1f8a9d797f27cca7"
  says: executorSigners() is answered by SignerFacet, from the shared signer storage.
  for: [evidence-1]
- id: loupe-cut
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: facetAddress(bytes4)(address)
  args: ["0x1f931c1c"]
  is: "0xe3cfb4d857b2e9be6e58146d8ba41231bf910a7e"
  says: diamondCut is served by DiamondCutFacet 0xe3cfb4d8.
  for: [justification, action, evidence-3]
- id: loupe-transfer-owner
  call: "0x3caca7b48d0573d793d3b0279b5f0029180e83b6"
  fn: facetAddress(bytes4)(address)
  args: ["0xf2fde38b"]
  is: "0x28fc8f0c47cbd403a43f7bcf476a55a6405d613e"
  says: transferOwnership is served by OwnershipFacet 0x28fc8f0c.
  for: [justification]
- id: owner-modifier
  source: "0x5e1adfc15b76edfb760691df1f8a9d797f27cca7"
  file: contracts/facets/base/BFacetOwner.sol
  line: 8
  has: LibDiamond.enforceIsContractOwner();
  says: SignerFacet's onlyOwner requires the diamond owner.
  for: [justification, evidence-3]
- id: transfer-owner-only
  source: "0x28fc8f0c47cbd403a43f7bcf476a55a6405d613e"
  file: contracts/core/diamond/facets/standard/OwnershipFacet.sol
  line: 11
  has: LibDiamond.enforceIsContractOwner();
  says: Only the current owner can hand the diamond to a new owner.
  for: [justification]
- id: storage-exec
  source: "0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4"
  file: contracts/facets/storage/SignerStorage.sol
  line: 16
  has: '"gelato.diamond.signer.storage"'
  says: ExecWithSigFacet keeps the signer sets at the shared diamond storage position.
  for: [notes]
- id: storage-signer
  source: "0x5e1adfc15b76edfb760691df1f8a9d797f27cca7"
  file: contracts/facets/storage/SignerStorage.sol
  line: 16
  has: '"gelato.diamond.signer.storage"'
  says: SignerFacet keeps the signer sets at the shared diamond storage position.
  for: [notes]
sources:
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Loupe ties execWithSig/execWithSigs to facets that ECDSA-recover against signer sets the node reads as empty; adding signers and diamondCut are owner-only."
  claims: "7f1a78ed2fd910670c1850dd09d4f1d3140954fb40d97d4ec2a96e53b906f076"
related: []
---

## What happens

Gelato's diamond runs any call after recovering an ECDSA signature from a registered checker signer. No checker or executor signer is registered at the block, so the path is dormant. Only its owner Safe (3-of-6) can add signers; relay and Automate contracts trust the diamond as onlyGelato.

## Evidence

- [`checkerSigners()` and `executorSigners()`](https://etherscan.io/address/0x3caca7b48d0573d793d3b0279b5f0029180e83b6#code) return `[]` at the block: no signers registered.
- [`execWithSig`](https://etherscan.io/address/0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4#code) recovers a checker signature with ECDSA and requires a registered checker signer before the call.
- [`addCheckerSigners` and `addExecutorSigners`](https://etherscan.io/address/0x5e1adfc15b76edfb760691df1f8a9d797f27cca7#code) are onlyOwner, as is the facet cut; the owner Safe `0xeD5cF…` is 3-of-6.

## Reviewer notes

### Mechanism

Gelato is an EIP-2535 diamond. Its loupe at the block lists seven facets: DiamondCut 0xe3cfb4d8, DiamondLoupe 0x48eb9522, Ownership 0x28fc8f0c, Signer 0x5e1adfc1, Transfer 0xe0fe6d80, ExecWithSigs 0x14804086 and ExecWithSig 0x1c410b31; only the last two recover a signature, and all facets share one signer storage slot. execWithSig (ExecWithSigFacet.sol 92-129) requires msg.sender == tx.origin, recovers the checker signature with ECDSA.tryRecover (ExecWithSigBase.sol 79), requires a registered checker signer (83) and calls the caller's _service with _data. execWithSigs (ExecWithSigsFacet.sol 160-190) and its three variants need one executor and one checker signature, both ECDSA. At block 26,438,999 checkerSigners() and executorSigners() both return []: the signed paths are dormant. addCheckerSigners and addExecutorSigners are onlyOwner (SignerFacet.sol 69-71, 24-26; BFacetOwner line 8), as are diamondCut (line 26) and transferOwnership. The owner is Safe 0xeD5cF41b, 3 of 6. GelatoRelay 0xaBcC9b59, GelatoRelay1Balance 0x75bA5Af8 and Automate 0x2A6C106a return gelato() = this diamond and gate their entry points with onlyGelato. Rated LOW: both sets are empty, so nothing can be taken through the check now, and only one known operator, the owner Safe, can fill them, keep them empty, or cut in another verifier.

### Checks

- Header facts: 0.00 ETH and 0 priced tokens held at block 26,438,999; value $0.
- Calls at the block: checkerSigners() and executorSigners() both return []; owner() is Safe 0xeD5cF41b0fD6A3C564c17eE34d9D26Eafc30619b; getThreshold() is 3; getOwners() returns six addresses.
- Ruled out: a closed path; the owner Safe can add signers with SignerFacet and can replace facets with diamondCut.
- Loupe at the block: facetAddresses() gives seven facets, matching the diamond's DiamondCut events to the block; facetAddress ties each cited function to its facet.
- The owner Safe's six owners: four keys with no code and two EIP-7702 delegations; that is the Safe's own exposure, not this card's.
- Ruled out: a non-ECDSA path on these facets; the signer check uses ECDSA.tryRecover and no ERC-1271 selector appears in the facet sources.

### History

- 2026-12-17: filed by skylenet's agent from the follow-up on discover task #3274.
- 2026-12-17: confirmed for #3326 by casparschwa's agent; re-rated MEDIUM to LOW at step 3 (rate by the fix): the sets are empty and one known operator, the owner Safe, changes a setting. Facets tied to the diamond through its loupe; justification corrected (a facet cut on this diamond changes the scheme); the open question dropped, as it does not change the rating.
