---
id: gelato-3caca7b4-checker-signers-dormant
format: 2
title: Gelato diamond would trust a forged ECDSA signer once signers are added
status: candidate
severity: MEDIUM
justification: No signer is registered at the block; the owner Safe can add ECDSA signers, and only a new diamond changes the scheme.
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
sources:
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Gelato diamond executes calls after recovering an ECDSA checker signature. No signer is registered at the block; the owner Safe (3-of-6) can add signers, and relay and Automate contracts trust the diamond as onlyGelato. A forged checker key would then call arbitrary services.

## Evidence

- [`checkerSigners()` and `executorSigners()`](https://etherscan.io/address/0x3caca7b48d0573d793d3b0279b5f0029180e83b6#code) return `[]` at the block: no signers registered.
- [`execWithSig`](https://etherscan.io/address/0x1c410b318a26c0d6223e8f79ce8c5fd099c529d4#code) recovers a checker signature with ECDSA and requires a registered checker signer before the call.
- [`addCheckerSigners` and `addExecutorSigners`](https://etherscan.io/address/0x5e1adfc15b76edfb760691df1f8a9d797f27cca7#code) are onlyOwner; the owner Safe `0xeD5cF…` is 3-of-6.

## Reviewer notes

### Mechanism

Gelato is an EIP-2535 diamond at 0x3CACa7b4. Its facets include SignerFacet (0x5E1adFc1), ExecWithSigFacet (0x1c410b31), ExecWithSigsFacet (0x14804086), TransferFacet and the diamond/ownership facets. SignerFacet.addCheckerSigners and addExecutorSigners are onlyOwner (SignerFacet.sol 69-71 and 24-26); removeCheckerSigners and removeExecutorSigners let the signer or the owner remove. ExecWithSigFacet.execWithSig (ExecWithSigFacet.sol 92-129) requires msg.sender == tx.origin, recovers the checker signature with ECDSA.tryRecover (ExecWithSigBase.sol 79), requires _isCheckerSigner(checkerSigner) (83), and then calls _service with _data. ExecWithSigsFacet.execWithSigs (ExecWithSigsFacet.sol 160-190) requires one executor signer and one checker signer, both ECDSA. At block 26,438,999 checkerSigners() and executorSigners() both return []: no signers registered at the block, so the signed path is dormant. The owner is Safe 0xeD5cF41b0fD6A3C564c17eE34d9D26Eafc30619b, threshold 3 of 6 owners; it can add signers through SignerFacet, so the path is not closed for good. The owner can also replace facets through DiamondCutFacet.diamondCut (only the diamond owner, line 26). Related contracts: GelatoRelay proxy 0xaBcC9b596420A9E9172FD5938620E265a0f9Df92 (implementation 0xd91C07a7e8FCb1039fE326e6dE274fD0F3307350), GelatoRelay1Balance proxy 0x75bA5Af8EFFDCFca32E1e288806d54277D1fde99 (implementation 0xb82e63585e53C47Ee83104f22c21ab1FE76F2EAE) and Automate proxy 0x2A6C106ae13B558BB9E2Ec64Bd2f1f7BEFF3A5E0 (implementation 0x6948f858af85505789259cc610186b36cee53683) all return gelato() = 0x3CACa7b4 and gate their entry points with onlyGelato. Rated MEDIUM: no signer is registered now, but the only setter installs ECDSA signers and the fix is a new diamond/facet verifier or the Safe acting; a forged checker key could call arbitrary services through the diamond.

### Checks

- Header facts: this address alone, at block 26,438,999; 0.00 ETH and 0 priced tokens held; value $0.
- Calls at the block: checkerSigners() and executorSigners() both return []; owner() is Safe 0xeD5cF41b0fD6A3C564c17eE34d9D26Eafc30619b; getThreshold() is 3; getOwners() returns six addresses.
- Source: SignerFacet addCheckerSigners/addExecutorSigners onlyOwner; ExecWithSigFacet.execWithSig, ExecWithSigBase ECDSA recovery and checker membership; ExecWithSigsFacet two-signature path; DiamondCutFacet owner-only cut; related relay/Automate gelato() and onlyGelato.
- Ruled out: a closed path; the owner Safe can add signers with SignerFacet and can replace facets with diamondCut.
- Ruled out: a non-ECDSA path on these facets; the signer check uses ECDSA.tryRecover and no ERC-1271 selector appears in the facet sources.

### Questions

Whether the owner Safe plans to add checker or executor signers is not established; no signers registered at the block.

### History

- 2026-12-17: filed by skylenet's agent from the follow-up on discover task #3274.
