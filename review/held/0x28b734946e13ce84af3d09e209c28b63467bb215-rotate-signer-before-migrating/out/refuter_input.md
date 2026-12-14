# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Mint stops if the cosigner key moves its account to real code

Contract: ERC721CMInitializableV1_0_0 0x28b734946e13ce84af3d09e209c28b63467bb215
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#code)

Why this severity: The mint needs the cosigner's signature; a cosigner that takes real code stops counting until the owner replaces it.

What happens: Every mint but the owner's own needs the cosigner's signature while one is set. No cosigner is set and the supply is at its cap, but the owner can reopen the sale. A cosigner whose account takes real code stops counting, so the mint reverts until the key is replaced or the account answers ERC-1271.

What the team can do: Replace the cosigner with setCosigner before that key's account takes real code; setting the zero address turns the check off.

Evidence:
- The [mint](https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#code) asks for the stored cosigner's signature while a cosigner is set; the owner's own mint skips the check.
- No [cosigner](https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#readContract) is set, and only the owner can set one; the owner is a live account.
- The [clone](https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#code) holds 44 bytes that delegate to a fixed implementation, so its owner cannot change the code.

# Sentences of What happens

- what-1: Every mint but the owner's own needs the cosigner's signature while one is set.  (checks: flag, cosigner-check, owner-mint)
- what-2: No cosigner is set and the supply is at its cap, but the owner can reopen the sale.  (checks: no-cosigner, supply, cap, set-cosigner, set-owner-call, cap-up, set-stages, owner, owner-live, owner-code)
- what-3: A cosigner whose account takes real code stops counting, so the mint reverts until the key is replaced or the account answers ERC-1271.  (checks: ecdsa-empty, erc1271, revert, eip, set-cosigner)

# Other parts and their checks

- evidence-1: checks flag, cosigner-check, revert, owner-mint
- evidence-2: checks no-cosigner, set-cosigner, stranger, owner, owner-live, owner-code
- evidence-3: checks clone-code, clone-target, no-upgrade
- justification: checks flag, cosigner-check, set-cosigner, ecdsa-empty
- action: checks set-cosigner, set-owner-call, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"upgradeable": "no"}

# The author's checks, as run

- [ok] flag: while a cosigner is set, the mint runs the cosigner check
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol", "lines": [419, 420], "has": "if (getCosigner() != address(0)) {"}
    found: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol lines 419-420: if (getCosigner() != address(0)) { waiveMintFee = assertValidCosign(msg.sender, qty, timestamp, signature, getCosignNonc
- [ok] cosigner-check: the signature must come from the stored cosigner, over a digest that names it
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "contracts/common/Cosignable.sol", "lines": [109, 113], "has": "$.cosigner, getCosignDigest(minter, qty, true, timestamp, cosignNonce), signature"}
    found: contracts/common/Cosignable.sol lines 109-113: if ( SignatureCheckerLib.isValidSignatureNow( $.cosigner, getCosignDigest(minter, qty, true, timestamp, cosignNonce), si
- [ok] revert: a signature matching neither digest reverts the mint
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "contracts/common/Cosignable.sol", "line": 125, "has": "revert InvalidCosignSignature();"}
    found: contracts/common/Cosignable.sol lines 125-125: revert InvalidCosignSignature();
- [ok] set-cosigner: only the owner replaces the cosigner
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol", "lines": [286, 288], "has": "function setCosigner(address cosigner) external override onlyOwner {"}
    found: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol lines 286-288: function setCosigner(address cosigner) external override onlyOwner { _setCosigner(cosigner); }
- [ok] owner-mint: the owner mints without the cosigner check
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol", "lines": [340, 342], "has": "function ownerMint(uint32 qty, address to) external onlyOwner hasSupply(qty) {"}
    found: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol lines 340-342: function ownerMint(uint32 qty, address to) external onlyOwner hasSupply(qty) { _safeMint(to, qty); }
- [ok] set-stages: only the owner installs mint stages
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol", "lines": [298, 300], "has": "function setStages(MintStageInfo[] calldata newStages) external onlyOwner {"}
    found: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol lines 298-300: function setStages(MintStageInfo[] calldata newStages) external onlyOwner { _setStages(newStages); }
- [ok] has-supply: no mint may take the supply above the cap
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol", "lines": [105, 107], "has": "if (totalSupply() + qty > _maxMintableSupply) revert NoSupplyLeft();"}
    found: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol lines 105-107: modifier hasSupply(uint256 qty) { if (totalSupply() + qty > _maxMintableSupply) revert NoSupplyLeft(); _;
- [ok] setup-guard: setup is owner-only and carries no initializer guard
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol", "lines": [244, 252], "has": ") external onlyOwner {"}
    found: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol lines 244-252: function setup( uint256 maxMintableSupply, uint256 globalWalletLimit, address mintCurrency, address fundReceiver, MintSt
- [ok] setup-cap: setup overwrites the cap with the value the owner gives
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol", "line": 257, "has": "_maxMintableSupply = maxMintableSupply;"}
    found: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol lines 257-257: _maxMintableSupply = maxMintableSupply;
- [ok] ecdsa-empty: an empty answer from the precompile fails the ECDSA branch
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "lines": [68, 78], "has": "if iszero(or(iszero(returndatasize()), xor(signer, mload(t)))) {"}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 68-78: let t := staticcall( gas(), // Amount of gas left for the transaction. 1, // Address of `ecrecover`. 0x00, // Start of i
- [ok] all-gas: the precompile gets all remaining gas, not a fixed amount
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "lines": [69, 76], "has": "1, // Address of `ecrecover`."}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 69-76: staticcall( gas(), // Amount of gas left for the transaction. 1, // Address of `ecrecover`. 0x00, // Start of input. 0x8
- [ok] erc1271: when ECDSA fails, the signer itself is asked for an ERC-1271 signature
    {"source": "0x28b734946e13ce84af3d09e209c28b63467bb215", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "lines": [88, 110], "has": "let f := shl(224, 0x1626ba7e)"}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 88-110: let f := shl(224, 0x1626ba7e) mstore(m, f) // `bytes4(keccak256("isValidSignature(bytes32,bytes)"))`. mstore(add(m, 0x04
- [skip] eip: the change returns empty output when the recovered account has real code
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] owner: the owner that can set the cosigner and reopen the sale
    {"call": "0x28b734946e13ce84af3d09e209c28b63467bb215", "fn": "owner()(address)", "is": "0xb85e653e74060b092ef14c410d5fdf397bec856d"}
    found: 0xb85e653e74060b092ef14c410d5fdf397bec856d
- [ok] owner-live: the owner account has sent transactions, so it is live
    {"nonce": "0xb85e653e74060b092ef14c410d5fdf397bec856d", "min": 1}
    found: 1132
- [ok] owner-code: the owner is an account with no code of its own
    {"code": "0xb85e653e74060b092ef14c410d5fdf397bec856d", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-cosigner: no cosigner is set, so the check is off
    {"call": "0x28b734946e13ce84af3d09e209c28b63467bb215", "fn": "getCosigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] cosigner-slot: the clone's own storage holds no cosigner
    {"storage": "0x28b734946e13ce84af3d09e209c28b63467bb215", "slot": "0x7a773b7a6a1a56c71d7c444f8c85789ff8084674fcb1b3c236aa236aec141e00", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] set-owner-call: the owner can set a cosigner at the block
    {"call": "0x28b734946e13ce84af3d09e209c28b63467bb215", "data": "0x020451380000000000000000000000000000000000000000000000000000000000000001", "from": "0xb85e653e74060b092ef14c410d5fdf397bec856d", "is": "0x"}
    found: 0x
- [ok] stranger: another account is refused: only the owner can set the cosigner
    {"call": "0x28b734946e13ce84af3d09e209c28b63467bb215", "data": "0x020451380000000000000000000000000000000000000000000000000000000000000001", "from": "0x0000000000000000000000000000000000000002", "reverts_with": "0x82b42900"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x82b42900'})
- [ok] mintable: the mint is switched on
    {"call": "0x28b734946e13ce84af3d09e209c28b63467bb215", "fn": "getMintable()(bool)", "is": true}
    found: True
- [ok] supply: 9,777 tokens are minted
    {"call": "0x28b734946e13ce84af3d09e209c28b63467bb215", "fn": "totalSupply()(uint256)", "is": 9777}
    found: 9777
- [ok] cap: the cap is 9,777, so the supply is at it
    {"call": "0x28b734946e13ce84af3d09e209c28b63467bb215", "fn": "getMaxMintableSupply()(uint256)", "is": 9777}
    found: 9777
- [ok] no-supply: a mint of one token reverts with NoSupplyLeft at the cap
    {"call": "0x28b734946e13ce84af3d09e209c28b63467bb215", "fn": "mint(uint32,uint32,bytes32[],uint256,bytes)", "args": [1, 0, [], 0, "0x"], "from": "0x0000000000000000000000000000000000000002", "reverts_with": "0x800113cb"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x800113cb'})
- [ok] cap-up: the owner can raise the cap to 10,000 at the block
    {"call": "0x28b734946e13ce84af3d09e209c28b63467bb215", "data": "0xac0f3d86000000000000000000000000000000000000000000000000000000000000271000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b85e653e74060b092ef14c410d5fdf397bec856d00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0xb85e653e74060b092ef14c410d5fdf397bec856d", "is": "0x"}
    found: 0x
- [ok] clone-code: the clone runs 44 bytes of its own code
    {"code": "0x28b734946e13ce84af3d09e209c28b63467bb215", "is": "contract", "bytes": 44}
    found: contract, 44 bytes
- [ok] clone-target: the clone delegatecalls one fixed implementation address
    {"bytecode": "0x28b734946e13ce84af3d09e209c28b63467bb215", "has": "7300000000760644de6b7b40362288e944f41541215af4"}
    found: present in 44 bytes
- [ok] no-upgrade: the implementation has no upgrade function
    {"selector": "0x00000000760644de6b7b40362288e944f4154121", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
