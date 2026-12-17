# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MultisigIssuer owner keys must rotate before their accounts take real code

Contract: MultisigIssuer 0x9169942befcea98d355aebbdfda9d6d1f532da7e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16#code)

Why this severity: Nothing breaks until an owner's account takes real code, and the other owners can replace that key first.

What happens: A minimal proxy of a RuBa mint issuer: signatures must recover by plain ECDSA to stored owners. Two of its three owners must sign; an owner whose account takes real code loses its signature until the others swap in a fresh key. Its burn allowance shows signed mints have already run.

What the team can do: Replace any owner key with addOwner and removeOwner before that account takes real code; a 7702 delegation keeps working.

Evidence:
- The [verified source](https://etherscan.io/address/0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16#code) recovers each signature with plain ECDSA and reverts unless it matches a stored owner.
- `addOwner` and `removeOwner` let the current owners swap a key by signed call ([code](https://etherscan.io/address/0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16#code)).
- Its three owner accounts hold no code today ([proxy](https://etherscan.io/address/0x9169942befcea98d355aebbdfda9d6d1f532da7e)).

# Sentences of What happens

- what-1: A minimal proxy of a RuBa mint issuer: signatures must recover by plain ECDSA to stored owners.  (checks: clone, clone-target, recover, match-owners, owners)
- what-2: Two of its three owners must sign; an owner whose account takes real code loses its signature until the others swap in a fresh key.  (checks: threshold, nsignatures, owners, recover, empty-recovery, add-owner, remove-owner)
- what-3: Its burn allowance shows signed mints have already run.  (checks: mints-ran)

# Other parts and their checks

- evidence-1: checks recover, match-owners
- evidence-2: checks add-owner, remove-owner
- evidence-3: checks owners, owner-a-code, owner-b-code, owner-c-code
- justification: checks recover, empty-recovery, add-owner, remove-owner, threshold, owner-a-code, owner-b-code, owner-c-code
- action: checks add-owner, remove-owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] clone: 45 bytes of proxy code: a minimal proxy that delegates every call to the address fixed in it
    {"code": "0x9169942befcea98d355aebbdfda9d6d1f532da7e", "is": "contract", "bytes": 45}
    found: contract, 45 bytes
- [ok] clone-target: the proxy's code names the shared MultisigIssuer implementation it delegates to
    {"bytecode": "0x9169942befcea98d355aebbdfda9d6d1f532da7e", "has": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16"}
    found: present in 45 bytes
- [ok] owners: the clone's stored owner set: three addresses
    {"call": "0x9169942befcea98d355aebbdfda9d6d1f532da7e", "fn": "getOwners()(address[])", "is": ["0x0346d6d0b6c5cbf35c6eb3b37684366974dcf4aa", "0x21103289e2ba37e27c110303963454bfd057cff1", "0x4fc62805c39ea44086fd8a06954efec6ffceb340"]}
    found: ('0x0346d6d0b6c5cbf35c6eb3b37684366974dcf4aa', '0x21103289e2ba37e27c110303963454bfd057cff1', '0x4fc62805c39ea44086fd8a06954efec6ffceb340')
- [ok] threshold: two owner signatures are required
    {"call": "0x9169942befcea98d355aebbdfda9d6d1f532da7e", "fn": "getThreshold()(uint256)", "is": 2}
    found: 2
- [ok] recover: each signature is recovered with plain ECDSA
    {"source": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16", "file": "project/contracts/multisigs/baseUpgradeable/MultisigLogic.sol", "line": 108, "has": "address currentSigner = ECDSA.recover(dataHash, signatures[i]);"}
    found: project/contracts/multisigs/baseUpgradeable/MultisigLogic.sol lines 108-108: address currentSigner = ECDSA.recover(dataHash, signatures[i]);
- [ok] match-owners: a recovered address outside the stored owner set reverts the call
    {"source": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16", "file": "project/contracts/multisigs/baseUpgradeable/MultisigLogic.sol", "lines": [112, 114], "has": "revert NotOwner(currentSigner);"}
    found: project/contracts/multisigs/baseUpgradeable/MultisigLogic.sol lines 112-114: if (_owners[currentSigner] == address(0)) { revert NotOwner(currentSigner); }
- [ok] nsignatures: a call with fewer signatures than the stored threshold reverts
    {"source": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16", "file": "project/contracts/multisigs/baseUpgradeable/MultisigLogic.sol", "lines": [124, 127], "has": "if (len < _threshold) {"}
    found: project/contracts/multisigs/baseUpgradeable/MultisigLogic.sol lines 124-127: function _checkNSignatures(uint256 len) internal view virtual { if (len < _threshold) { revert InvalidNSignatures(len, _
- [ok] empty-recovery: the library reverts when the precompile recovers nothing, so a migrated owner's signature fails the whole call
    {"source": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16", "file": "npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol", "lines": [148, 151], "has": "if (signer == address(0)) {"}
    found: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol lines 148-151: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] add-owner: a signed call from the current owners can add a replacement key
    {"source": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16", "file": "project/contracts/multisigs/baseUpgradeable/OwnerManager.sol", "lines": [37, 44], "has": "function addOwner(bytes[] calldata signatures, AddOwnerData calldata data) external virtual {"}
    found: project/contracts/multisigs/baseUpgradeable/OwnerManager.sol lines 37-44: function addOwner(bytes[] calldata signatures, AddOwnerData calldata data) external virtual { bytes32 hashTypedData = ge
- [ok] remove-owner: a signed call from the current owners can remove an owner key
    {"source": "0x21359f2e107d2cd1d0a1c4be2cc07bb532e13b16", "file": "project/contracts/multisigs/baseUpgradeable/OwnerManager.sol", "lines": [54, 64], "has": "function removeOwner(bytes[] calldata signatures, DelOwnerData calldata data) external virtual {"}
    found: project/contracts/multisigs/baseUpgradeable/OwnerManager.sol lines 54-64: function removeOwner(bytes[] calldata signatures, DelOwnerData calldata data) external virtual { bytes32 hashTypedData =
- [ok] owner-a-code: the first owner's account holds no code
    {"code": "0x0346d6d0b6c5cbf35c6eb3b37684366974dcf4aa", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-b-code: the second owner's account holds no code
    {"code": "0x21103289e2ba37e27c110303963454bfd057cff1", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-c-code: the third owner's account holds no code
    {"code": "0x4fc62805c39ea44086fd8a06954efec6ffceb340", "is": "empty"}
    found: empty, 0 bytes
- [ok] mints-ran: a positive burn allowance, which only a signed mint raises: the signed path has run
    {"call": "0x9169942befcea98d355aebbdfda9d6d1f532da7e", "fn": "burnAllowance()(uint256)", "is": "699000000000000000000000"}
    found: 699000000000000000000000
