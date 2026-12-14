# The author proposes: not-affected

This address is a fund adaptor, not a token: it inherits only BaseAdaptor and AaveV3AccountHelper and has no permit. Its runtime code (hash 0x3180f617…ffc82, matching the dossier) holds no permit or DOMAIN_SEPARATOR selector and no 0x1901 typed-data prefix, so no signature is checked here; the solmate ERC20 in its sources is used only as a token interface. The account extension it deploys has no signature check either.

# The author's checks, as run

- [ok] inherits: the contract inherits only the adaptor base and the account helper, not a token
    {"source": "0x39393b14a595e1dcf54838be6de9b3994dbe703f", "file": "src/modules/adaptors/Aave/V3/AaveV3ATokenManagerAdaptor.sol", "line": 41, "has": "contract AaveV3ATokenManagerAdaptor is BaseAdaptor, AaveV3AccountHelper {"}
    found: src/modules/adaptors/Aave/V3/AaveV3ATokenManagerAdaptor.sol lines 41-41: contract AaveV3ATokenManagerAdaptor is BaseAdaptor, AaveV3AccountHelper {
- [ok] codehash: the address holds the 13,093-byte runtime code whose hash the dossier records
    {"code": "0x39393b14a595e1dcf54838be6de9b3994dbe703f", "is": "contract", "bytes": 13093}
    found: contract, 13,093 bytes
- [ok] nopermit: the runtime code has no permit function
    {"selector": "0x39393b14a595e1dcf54838be6de9b3994dbe703f", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "absent": true}
    found: 0xd505accf absent
- [ok] nodomain: the runtime code has no DOMAIN_SEPARATOR function
    {"selector": "0x39393b14a595e1dcf54838be6de9b3994dbe703f", "fn": "DOMAIN_SEPARATOR()", "absent": true}
    found: 0x3644e515 absent
- [ok] noprefix: the runtime code, embedded creation code included, holds no 0x1901 typed-data prefix that a signed message would hash
    {"bytecode": "0x39393b14a595e1dcf54838be6de9b3994dbe703f", "has": "1901", "absent": true}
    found: absent in 13,093 bytes
- [ok] extension: the account extension the adaptor deploys inherits nothing, so no token code with permit
    {"source": "0x39393b14a595e1dcf54838be6de9b3994dbe703f", "file": "src/modules/adaptors/Aave/V3/AaveV3AccountExtension.sol", "line": 43, "has": "contract AaveV3AccountExtension {"}
    found: src/modules/adaptors/Aave/V3/AaveV3AccountExtension.sol lines 43-43: contract AaveV3AccountExtension {
- [ok] creation: the only contract the adaptor deploys is the account extension
    {"source": "0x39393b14a595e1dcf54838be6de9b3994dbe703f", "file": "src/modules/adaptors/Aave/V3/AaveV3AccountHelper.sol", "line": 136, "has": "type(AaveV3AccountExtension).creationCode"}
    found: src/modules/adaptors/Aave/V3/AaveV3AccountHelper.sol lines 136-136: return abi.encodePacked(type(AaveV3AccountExtension).creationCode, constructorArgs);
