# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
RedShilliz drop mints stop if its signer account takes real code

Contract: RedShillizDropsImplERC1155 0x2015dbe728c1c52be92929f7042bf45e9182da27
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2015dbe728c1c52be92929f7042bf45e9182da27#code)

Why this severity: Mints need the stored signer's ECDSA signature; the owner can replace that signer before it moves to real code.

What happens: This ERC-1155 drop mints only with an ECDSA signature from its stored signer. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is dormant: no signer, sale or supply cap is set and nothing was minted; its owner can set all three.

What the team can do: Replace the designated signer with setDesignatedSigner before that signer's account moves to real code.

Evidence:
- [_validateCall](https://etherscan.io/address/0x2015dbe728c1c52be92929f7042bf45e9182da27#code) reverts unless the recovered signer equals designatedSigner, which the owner sets with setDesignatedSigner.

# Sentences of What happens

- what-1: This ERC-1155 drop mints only with an ECDSA signature from its stored signer.  (checks: mint, validate, recover)
- what-2: A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.  (checks: validate, recover)
- what-3: It is dormant: no signer, sale or supply cap is set and nothing was minted; its owner can set all three.  (checks: signer-unset, no-groups, never-minted, rotate, sales, owner, owner-nonce, supply-guard, set-supply, supply-zero)

# Other parts and their checks

- evidence-1: checks validate, rotate
- justification: checks validate, recover, rotate, owner, owner-code, owner-nonce
- action: checks rotate, owner, owner-code, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] mint: mintTokens validates each mint's signed data before minting
    {"source": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "file": "utils/RedShillizDropsImplERC1155.sol", "line": 207, "has": "_validateCall(mintInfo, false);"}
    found: utils/RedShillizDropsImplERC1155.sol lines 207-207: _validateCall(mintInfo, false);
- [ok] validate: the recovered signer must equal the stored designatedSigner
    {"source": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "file": "utils/RedShillizDropsImplERC1155.sol", "line": 70, "has": "if (getSigner(signedData) != designatedSigner) revert InvalidSigner();"}
    found: utils/RedShillizDropsImplERC1155.sol lines 70-70: if (getSigner(signedData) != designatedSigner) revert InvalidSigner();
- [ok] recover: the signer is recovered with ECDSA
    {"source": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "file": "utils/RedShillizDropsImplERC1155.sol", "line": 381, "has": "return ECDSA.recover(digest, _signer.signature);"}
    found: utils/RedShillizDropsImplERC1155.sol lines 381-381: return ECDSA.recover(digest, _signer.signature);
- [ok] rotate: the owner replaces the designated signer
    {"source": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "file": "utils/RedShillizDropsImplERC1155.sol", "lines": [256, 258], "has": "function setDesignatedSigner(address _designatedSigner) external onlyOwner {"}
    found: utils/RedShillizDropsImplERC1155.sol lines 256-258: function setDesignatedSigner(address _designatedSigner) external onlyOwner { designatedSigner = _designatedSigner; }
- [ok] sales: the owner creates sale conditions
    {"source": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "file": "utils/RedShillizDropsImplERC1155.sol", "lines": [115, 117], "has": "function createSaleConditions("}
    found: utils/RedShillizDropsImplERC1155.sol lines 115-117: function createSaleConditions( SaleConditionInput[] memory saleConditionInput ) external onlyOwner {
- [ok] owner: the owner that can set the signer and sales
    {"call": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "fn": "owner()(address)", "is": "0xd57ffd8e60912b0370f192058c00dedfed106612"}
    found: 0xd57ffd8e60912b0370f192058c00dedfed106612
- [ok] owner-code: the owner is a plain account
    {"code": "0xd57ffd8e60912b0370f192058c00dedfed106612", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner key has sent 105 transactions, so it is live
    {"nonce": "0xd57ffd8e60912b0370f192058c00dedfed106612", "is": 105}
    found: 105
- [ok] signer-unset: no signer is set at the block
    {"call": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "fn": "designatedSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-groups: no sale conditions were ever created
    {"call": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "fn": "groupId()(uint8)", "is": 0}
    found: 0
- [ok] never-minted: no token id was ever minted
    {"call": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "fn": "getTotalUniqueTokenIds()(uint256)", "is": 0}
    found: 0
- [ok] supply-guard: mints beyond maxTokenIds revert before any signature is checked
    {"source": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "file": "utils/RedShillizDropsImplERC1155.sol", "lines": [197, 201], "has": "revert MaxSupplyReached();"}
    found: utils/RedShillizDropsImplERC1155.sol lines 197-201: if ( totalUniqueTokenIds + newUniqueTokenIds > supplySettings.maxTokenIds ) { revert MaxSupplyReached(); }
- [ok] set-supply: setMaxSupply is owner-only
    {"source": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "file": "utils/RedShillizDropsImplERC1155.sol", "lines": [241, 244], "has": "external onlyOwner {"}
    found: utils/RedShillizDropsImplERC1155.sol lines 241-244: function setMaxSupply( uint32 _maxTokenIds, uint32 _ownerSupply ) external onlyOwner {
- [ok] supply-zero: supplySettings (maxTokenIds) and groupId are all zero
    {"storage": "0x2015dbe728c1c52be92929f7042bf45e9182da27", "slot": 4, "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
