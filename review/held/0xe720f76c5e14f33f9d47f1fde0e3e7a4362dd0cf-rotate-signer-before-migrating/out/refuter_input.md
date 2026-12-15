# The author proposes: not-affected

No stored key gates anything here. relaySwapRouter, the only path that reads the signer list, requires the caller to be the diamond owner, and relaySig passes when that owner sends no signatures (its loop runs zero times and 0 == 0), so a signer moving to real code blocks nothing. verifySigs compares against signers the caller supplies (the stored-set check is commented out). At this address the facet is also unused on its own: its diamond owner slot and its signer list are empty at the block, so nobody but the zero address can call relaySwapRouter or setSigner.

Questions:
- Which Plexus diamond (if any) routes relaySwapRouter to this facet? No dossier lead names one and logs cannot be read here; the disproof above does not depend on it, since the owner can pass an empty signature list in any diamond.

# The author's checks, as run

- [ok] owner-read: relaySwapRouter reads the diamond owner
    {"source": "0xe720f76c5e14f33f9d47f1fde0e3e7a4362dd0cf", "file": "contracts/Facets/SwapFacet.sol", "line": 95, "has": "address owner = LibDiamond.contractOwner();"}
    found: contracts/Facets/SwapFacet.sol lines 95-95: address owner = LibDiamond.contractOwner();
- [ok] owner-only: only the diamond owner can call relaySwapRouter
    {"source": "0xe720f76c5e14f33f9d47f1fde0e3e7a4362dd0cf", "file": "contracts/Facets/SwapFacet.sol", "line": 97, "has": "require(msg.sender == owner);"}
    found: contracts/Facets/SwapFacet.sol lines 97-97: require(msg.sender == owner);
- [ok] setsigner: setSigner is callable by the diamond owner only
    {"source": "0xe720f76c5e14f33f9d47f1fde0e3e7a4362dd0cf", "file": "contracts/Facets/SwapFacet.sol", "line": 82, "has": "require(msg.sender == LibDiamond.contractOwner());"}
    found: contracts/Facets/SwapFacet.sol lines 82-82: require(msg.sender == LibDiamond.contractOwner());
- [ok] loop: relaySig loops once per signature the caller passes
    {"source": "0xe720f76c5e14f33f9d47f1fde0e3e7a4362dd0cf", "file": "contracts/Helpers/VerifySigEIP712.sol", "line": 43, "has": "for (uint256 i = 0; i < signature.length; i++) {"}
    found: contracts/Helpers/VerifySigEIP712.sol lines 43-43: for (uint256 i = 0; i < signature.length; i++) {
- [ok] count: relaySig passes when the matches equal the number passed, so an empty list passes
    {"source": "0xe720f76c5e14f33f9d47f1fde0e3e7a4362dd0cf", "file": "contracts/Helpers/VerifySigEIP712.sol", "line": 62, "has": "if (CheckCount == signature.length) return true;"}
    found: contracts/Helpers/VerifySigEIP712.sol lines 62-62: if (CheckCount == signature.length) return true;
- [ok] nostored: verifySigs does not compare the caller's signer set with a stored one
    {"source": "0xe720f76c5e14f33f9d47f1fde0e3e7a4362dd0cf", "file": "contracts/Helpers/Signers.sol", "line": 24, "has": "// require(ssHash == h, \"Mismatch current signers\");"}
    found: contracts/Helpers/Signers.sol lines 24-24: // require(ssHash == h, "Mismatch current signers");
- [ok] ownerslot: the diamond owner (diamond storage position + 4) is unset at this address
    {"storage": "0xe720f76c5e14f33f9d47f1fde0e3e7a4362dd0cf", "slot": "0xc8fcad8db84d3cc18b4c41d551ea0ee66dd599cde068d998e57d5e09332c1320", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] ownercall: the facet's own diamond owner is the zero address
    {"call": "0xe720f76c5e14f33f9d47f1fde0e3e7a4362dd0cf", "fn": "contractOwnerAddress()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signerlen: the signer list at this address is empty
    {"storage": "0xe720f76c5e14f33f9d47f1fde0e3e7a4362dd0cf", "slot": "0x8ec2c27450c5d1efc995f67ff23d10639d0488011697803310e3cf8813714239", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
