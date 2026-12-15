# The author proposes: not-affected

This address is Quirkies Season 2 quest implementation code that is not used on its own. At the block its owner and signer are zero, so the signature checks in batchUnstake and batchClaim match no signer and the owner-only setSigner has no owner to call it. The Item and Quirkies contracts refuse this address's claim and setStaked calls, so nothing trusts it. The proxy 0x32955b1023b45cea1ea7eae895df53dd78c25f35 that once ran this code now runs implementation 0x0cc25e291735179cba35be3e84330b10c1bfca7d with its own state, and has its own row.

# The author's checks, as run

- [ok] owner: the address has no owner
    {"call": "0x15dde7151f3e5c38beb219dd081b67839c10e4a5", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer-slot: the signer field (keccak256("quirkies.quest.season2.storage") + 6) is unset
    {"storage": "0x15dde7151f3e5c38beb219dd081b67839c10e4a5", "slot": "0x5c96d1192cc61632da45f840d9d82a249939e2c3b52db93f174dca963cec250b", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] cmp: batchUnstake compares the recovered address with the stored signer
    {"source": "0x15dde7151f3e5c38beb219dd081b67839c10e4a5", "file": "src/QuestSeason2ImplementationV1.sol", "line": 235, "has": "hash.toEthSignedMessageHash().recover(signatures[i]) != QuestSeason2Storage.layout().signer"}
    found: src/QuestSeason2ImplementationV1.sol lines 235-235: if (hash.toEthSignedMessageHash().recover(signatures[i]) != QuestSeason2Storage.layout().signer) {
- [ok] setter: only the owner can set the signer
    {"source": "0x15dde7151f3e5c38beb219dd081b67839c10e4a5", "file": "src/QuestSeason2ImplementationV1.sol", "lines": [401, 403], "has": "function setSigner(address signer_) external onlyOwner"}
    found: src/QuestSeason2ImplementationV1.sol lines 401-403: function setSigner(address signer_) external onlyOwner { QuestSeason2Storage.layout().signer = signer_; }
- [ok] item-refuses: the Item contract this code calls refuses a claim sent from this address
    {"call": "0x0ddc0fdb37604faaa713a387e95d9b9ca69284a9", "fn": "claim(address,uint8)()", "args": ["0x000000000000000000000000000000000000dEaD", 0], "from": "0x15dde7151f3e5c38beb219dd081b67839c10e4a5", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: I\x16\x11\x10', 'data': '0)
- [ok] quirkies-refuses: the Quirkies contract this code calls refuses setStaked from this address
    {"call": "0xd4b7d9bb20fa20ddada9ecef8a7355ca983cccb1", "fn": "setStaked(uint256,bool)()", "args": [1, false], "from": "0x15dde7151f3e5c38beb219dd081b67839c10e4a5", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x698228ec', 'code': 3})
- [ok] proxy-moved: the proxy that once ran this code now runs another implementation
    {"storage": "0x32955b1023b45cea1ea7eae895df53dd78c25f35", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000cc25e291735179cba35be3e84330b10c1bfca7d"}
    found: 0x0000000000000000000000000cc25e291735179cba35be3e84330b10c1bfca7d
