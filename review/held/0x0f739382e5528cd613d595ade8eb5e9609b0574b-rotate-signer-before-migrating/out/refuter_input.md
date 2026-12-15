# The author proposes: not-affected

This address is retired YohToken implementation code, not in use. Nothing is set here: its owner, oracle key and NFT address are zero, its supply is 0 and it holds no ETH, so no key here is trusted. The one proxy that ran it, the Yoh Token proxy 0x88a07de49b1e97fdfeacf76b42463453d48c17cd, runs another implementation at the block.

# The author's checks, as run

- [ok] owner: no owner is set at this address
    {"call": "0x0f739382e5528cd613d595ade8eb5e9609b0574b", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] oracle: no oracle signing key is set at this address
    {"call": "0x0f739382e5528cd613d595ade8eb5e9609b0574b", "fn": "oracleVerification()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] yokai: no NFT collection is set, so nothing can have been staked here
    {"call": "0x0f739382e5528cd613d595ade8eb5e9609b0574b", "fn": "yokaiAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] supply: no YOH token is in circulation at this address
    {"call": "0x0f739382e5528cd613d595ade8eb5e9609b0574b", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0f739382e5528cd613d595ade8eb5e9609b0574b"], "is": 0}
    found: 0
- [ok] recover: the recovered address is compared with the stored oracleVerification key
    {"source": "0x0f739382e5528cd613d595ade8eb5e9609b0574b", "file": "contracts/YohToken.sol", "line": 148, "has": "require(verify(_message, _signature) == oracleVerification,"}
    found: /contracts/YohToken.sol lines 148-148: require(verify(_message, _signature) == oracleVerification, string(abi.encodePacked("claimAll: wrong message! ", _messag
- [ok] setter: only the owner can set the oracle key
    {"source": "0x0f739382e5528cd613d595ade8eb5e9609b0574b", "file": "contracts/YohToken.sol", "lines": [65, 67], "has": "function setOracleVerification(address _oracleVerification) public onlyOwner {"}
    found: /contracts/YohToken.sol lines 65-67: function setOracleVerification(address _oracleVerification) public onlyOwner { oracleVerification = _oracleVerification;
- [ok] proxy-now: the Yoh Token proxy runs another implementation at the block
    {"storage": "0x88a07de49b1e97fdfeacf76b42463453d48c17cd", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000004cd13c34ad0c5802b25c8e4a0d51d2953eb65d52"}
    found: 0x0000000000000000000000004cd13c34ad0c5802b25c8e4a0d51d2953eb65d52
- [ok] proxy-once: the Yoh Token proxy was upgraded to this address once, at block 14,597,099
    {"logs": "0x88a07de49b1e97fdfeacf76b42463453d48c17cd", "topic": "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b", "topics": ["0x0000000000000000000000000f739382e5528cd613d595ade8eb5e9609b0574b"], "from": 14597099, "to": 14597099, "count": 1}
    found: 1 logs in blocks 14,597,099 to 14,597,099, the last in block 14,597,099
