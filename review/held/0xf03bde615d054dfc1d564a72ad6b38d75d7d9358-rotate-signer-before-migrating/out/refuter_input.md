# The author proposes: not-affected

This address is PropsERC721AClaim implementation code that was never initialized: its initializer flag is 0, it has no admin, its maximum supply is 0 and its signer is unset (zero). The signed mint paths compare the recovered address with that zero signer, and ECDSA recovery reverts on a zero result, so no signature is accepted here and no key holder can lose anything by migrating. No proxy or clone running this code was found (no EIP-1967 slot here, no copies in the study's tables); proxies that use it would be rows of their own.

Questions:
- Which proxies or EIP-1167 clones run this implementation (Props deployments)? None could be found without a wide log or code scan; each one in use would be its own row.

# The author's checks, as run

- [ok] sv: the signer the signed paths compare with is unset
    {"call": "0xf03bde615d054dfc1d564a72ad6b38d75d7d9358", "fn": "signatureVerifier()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] init: the Initializable flag (slot 0) is 0: initialize was never called at this address
    {"storage": "0xf03bde615d054dfc1d564a72ad6b38d75d7d9358", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admins: no account holds the default admin role
    {"call": "0xf03bde615d054dfc1d564a72ad6b38d75d7d9358", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": "0"}
    found: 0
- [ok] maxsupply: the maximum supply was never set, so no mint can pass here
    {"call": "0xf03bde615d054dfc1d564a72ad6b38d75d7d9358", "fn": "MAX_SUPPLY()(uint256)", "is": "0"}
    found: 0
- [ok] cmp: the recovered address must equal the stored signer
    {"source": "0xf03bde615d054dfc1d564a72ad6b38d75d7d9358", "file": "contracts/adhoc/PropsERC721AClaim/PropsERC721AClaim.sol", "line": 384, "has": "if (recoveredAddress != signatureVerifier) revert InvalidSignature();"}
    found: contracts/adhoc/PropsERC721AClaim/PropsERC721AClaim.sol lines 384-384: if (recoveredAddress != signatureVerifier) revert InvalidSignature();
- [ok] set: the signer is set by initialize
    {"source": "0xf03bde615d054dfc1d564a72ad6b38d75d7d9358", "file": "contracts/adhoc/PropsERC721AClaim/PropsERC721AClaim.sol", "line": 130, "has": "signatureVerifier = args._sigVerifier;"}
    found: contracts/adhoc/PropsERC721AClaim/PropsERC721AClaim.sol lines 130-130: signatureVerifier = args._sigVerifier;
- [ok] zero: a recovery that yields zero is an error, which recover turns into a revert
    {"source": "0xf03bde615d054dfc1d564a72ad6b38d75d7d9358", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [140, 141], "has": "return (address(0), RecoverError.InvalidSignature);"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 140-141: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xf03bde615d054dfc1d564a72ad6b38d75d7d9358"], "is": "0"}
    found: 0
