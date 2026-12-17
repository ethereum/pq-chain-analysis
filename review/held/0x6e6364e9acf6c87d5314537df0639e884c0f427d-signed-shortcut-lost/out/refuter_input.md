# The author proposes: not-affected

This address is the Tomi token implementation that the TOMI token proxy 0x4385328cc4d643ca98dfea734360c0f596c83449 ran from block 24,275,491 to block 24,289,774, when the proxy upgraded to 0x8af388839433f5360490ee5b877b154ba28a102d. At block 26,438,999 the proxy's implementation slot reads that later implementation, and the study's scan lists no proxy, clone or delegated account running this code at the block. This address is not used on its own: it is not a proxy, holds no ETH, has an account nonce of 1 and its own total supply is 0, so no holder has tokens here whose permit or signed delegation could be lost. The token in use is the proxy 0x4385328cc4d643ca98dfea734360c0f596c83449: it answers name 'tomi Token' and symbol TOMI and holds the whole supply in its own storage, and it is a row of its own. Not affected here.

# The author's checks, as run

- [ok] code-here: this address holds the 16,358-byte Tomi token contract code
    {"code": "0x6e6364e9acf6c87d5314537df0639e884c0f427d", "is": "contract", "bytes": 16358}
    found: contract, 16,358 bytes
- [ok] not-proxy: this address is not a proxy: its EIP-1967 implementation slot is empty
    {"storage": "0x6e6364e9acf6c87d5314537df0639e884c0f427d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] supply-here: no token exists at this address: its own total supply is 0
    {"call": "0x6e6364e9acf6c87d5314537df0639e884c0f427d", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] eth-here: this address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6e6364e9acf6c87d5314537df0639e884c0f427d"], "is": 0}
    found: 0
- [ok] nonce-here: its account nonce is 1: it has created no contract
    {"nonce": "0x6e6364e9acf6c87d5314537df0639e884c0f427d", "is": 1}
    found: 1
- [ok] proxy-erc1967: the proxy's code holds the EIP-1967 implementation-slot constant
    {"bytecode": "0x4385328cc4d643ca98dfea734360c0f596c83449", "has": "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: present in 2,112 bytes
- [ok] proxy-impl: at the block the TOMI token proxy's implementation slot reads 0x8af388…, not this address
    {"storage": "0x4385328cc4d643ca98dfea734360c0f596c83449", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000008af388839433f5360490ee5b877b154ba28a102d"}
    found: 0x0000000000000000000000008af388839433f5360490ee5b877b154ba28a102d
- [ok] proxy-name: the live token at the proxy is named tomi Token
    {"call": "0x4385328cc4d643ca98dfea734360c0f596c83449", "fn": "name()(string)", "is": "tomi Token"}
    found: tomi Token
- [ok] proxy-symbol: the live token's symbol at the proxy is TOMI
    {"call": "0x4385328cc4d643ca98dfea734360c0f596c83449", "fn": "symbol()(string)", "is": "TOMI"}
    found: TOMI
- [ok] proxy-supply: the live token's whole supply sits in the proxy's storage, not at this address
    {"call": "0x4385328cc4d643ca98dfea734360c0f596c83449", "fn": "totalSupply()(uint256)", "is": 6304745306862730861836918320917936950634918}
    found: 6304745306862730861836918320917936950634918
- [ok] upgraded-to-here: the proxy's Upgraded event in block 24,275,491 names this address as its implementation
    {"logs": "0x4385328cc4d643ca98dfea734360c0f596c83449", "topic": "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b", "topics": ["0x0000000000000000000000006e6364e9acf6c87d5314537df0639e884c0f427d"], "from": 24275000, "to": 24276000, "count": 1}
    found: 1 logs in blocks 24,275,000 to 24,276,000, the last in block 24,275,491
- [ok] upgraded-away: the proxy's next Upgraded event, in block 24,289,774, names 0x8af388… as its implementation
    {"logs": "0x4385328cc4d643ca98dfea734360c0f596c83449", "topic": "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b", "topics": ["0x0000000000000000000000008af388839433f5360490ee5b877b154ba28a102d"], "from": 24289000, "to": 24290000, "count": 1}
    found: 1 logs in blocks 24,289,000 to 24,290,000, the last in block 24,289,774
- [ok] permit-recover: permit in this code recovers the signer with ECDSA, the signed path this row is about
    {"source": "0x6e6364e9acf6c87d5314537df0639e884c0f427d", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 71, "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 71-71: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
- [ok] bysig-recover: delegateBySig in this code recovers the signer with ECDSA, the signed path this row is about
    {"source": "0x6e6364e9acf6c87d5314537df0639e884c0f427d", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol", "line": 182, "has": "address signer = ECDSAUpgradeable.recover("}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol lines 182-182: address signer = ECDSAUpgradeable.recover(
