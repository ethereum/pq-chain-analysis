# The author proposes: not-affected

0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b is not used on its own: it is the first implementation behind the escrow proxy 0xD02d6eC21851092A9cca8a8eb388fdF66bA96F9B, which ran this code from its deployment at block 17,741,140 until block 17,974,516, when the proxy was upgraded to implementation 0x8fd96f12e4ca0752af07f8d2ab9de30e09b05679. At block 26,438,999 the proxy's implementation slot reads 0x8fd9…5679, and no other address is listed as running this code. This address itself has no users' state: total locked and total boosted are both 0, its total supply is 0, its supply checkpoint array is empty (no lock or unlock was ever recorded here), and it holds no VSP and no ETH. Its position NFT contract 0x6aFf1846413Bf15a8D7E72C799b96Bf37E424b13 names the proxy 0xD02d…6F9B as its esVSP; a mint or a burn called from this address reverts with 'not-esvsp', and even the NFT's governor cannot set esVSP again ('already-initialized'), so no position can be created or burned here. Its one-time initialize has already been used, and a call to it now reverts. The signed shortcut this row is about, delegateBySig beside the direct delegate, exists in the code, but with no locked or boosted balance it moves no voting power. The address in use is the escrow proxy 0xD02d6eC21851092A9cca8a8eb388fdF66bA96F9B, which runs implementation 0x8fd96f12e4ca0752af07f8d2ab9de30e09b05679; the reader may add a row for the proxy.

Questions:
- The escrow's address in use is the proxy 0xD02d6eC21851092A9cca8a8eb388fdF66bA96F9B, which now runs implementation 0x8fd96f12e4ca0752af07f8d2ab9de30e09b05679; the reader may confirm the proxy has a row of its own.

# The author's checks, as run

- [ok] code-here: this address holds the 13,319-byte ESVSP escrow code
    {"code": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "is": "contract", "bytes": 13319}
    found: contract, 13,319 bytes
- [ok] impl-before: right after deployment the escrow proxy 0xD02d ran this address as its implementation
    {"storage": "0xd02d6ec21851092a9cca8a8eb388fdf66ba96f9b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 17741150, "is": "0x0000000000000000000000006a507c08574ea9fdfbd2fe55acf42ad9995ae54b"}
    found: 0x0000000000000000000000006a507c08574ea9fdfbd2fe55acf42ad9995ae54b
- [ok] impl-now: at the block the escrow proxy runs implementation 0x8fd9, not this address
    {"storage": "0xd02d6ec21851092a9cca8a8eb388fdf66ba96f9b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000008fd96f12e4ca0752af07f8d2ab9de30e09b05679"}
    found: 0x0000000000000000000000008fd96f12e4ca0752af07f8d2ab9de30e09b05679
- [ok] upgraded: the proxy's Upgraded event at block 17,974,516 names implementation 0x8fd9
    {"logs": "0xd02d6ec21851092a9cca8a8eb388fdf66ba96f9b", "topic": "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b", "from": 17974516, "to": 17974516, "count": 1, "has": "0x0000000000000000000000008fd96f12e4ca0752af07f8d2ab9de30e09b05679"}
    found: 1 logs in blocks 17,974,516 to 17,974,516, the last in block 17,974,516
- [ok] total-locked: no VSP is locked at this address
    {"call": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "fn": "totalLocked()(uint256)", "is": 0}
    found: 0
- [ok] total-boosted: no boosted VSP balance exists at this address
    {"call": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "fn": "totalBoosted()(uint256)", "is": 0}
    found: 0
- [ok] total-supply: the escrow's voting supply at this address is 0
    {"call": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] vsp-balance: this address holds no VSP
    {"call": "0x1b40183EFB4Dd766f11bDa7A7c3AD8982e998421", "fn": "balanceOf(address)(uint256)", "args": ["0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b"], "is": 0}
    found: 0
- [ok] eth-balance: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b"], "is": 0}
    found: 0
- [ok] checkpoints-empty: the total-supply checkpoint array is empty: no lock or unlock was ever recorded at this address
    {"storage": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "slot": "0x10", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] nft-address: this contract points to the position NFT contract 0x6aFf
    {"call": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "fn": "esVSP721()(address)", "is": "0x6aFf1846413Bf15a8D7E72C799b96Bf37E424b13"}
    found: 0x6aff1846413bf15a8d7e72c799b96bf37e424b13
- [ok] nft-escrow: the position NFT contract names the escrow proxy 0xD02d as its esVSP, not this address
    {"call": "0x6aFf1846413Bf15a8D7E72C799b96Bf37E424b13", "fn": "esVSP()(address)", "is": "0xD02d6eC21851092A9cca8a8eb388fdF66bA96F9B"}
    found: 0xd02d6ec21851092a9cca8a8eb388fdf66ba96f9b
- [ok] mint-reverts: a mint called from this address reverts: the NFT contract refuses it as not its esVSP
    {"call": "0x6aFf1846413Bf15a8D7E72C799b96Bf37E424b13", "fn": "mint(address)(uint256)", "args": ["0xA7D3FFAde41d5B4995895CEc3945c58da1C45a5e"], "from": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "reverts_with": "not-esvsp"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: not-esvsp', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000)
- [ok] burn-reverts: a burn called from this address reverts: the NFT contract refuses it as not its esVSP
    {"call": "0x6aFf1846413Bf15a8D7E72C799b96Bf37E424b13", "fn": "burn(uint256)", "args": [390], "from": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "reverts_with": "not-esvsp"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: not-esvsp', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000)
- [ok] nft-setter-reverts: even the NFT contract's governor cannot set esVSP again: the call reverts already-initialized
    {"call": "0x6aFf1846413Bf15a8D7E72C799b96Bf37E424b13", "fn": "initializeESVSP(address)", "args": ["0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b"], "from": "0xdf826ff6518e609E4cEE86299d40611C148099d5", "reverts_with": "already-initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: already-initialized', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
- [ok] init-reverts: a call to initialize reverts: the one-time initializer has already been used at this address
    {"call": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "fn": "initialize(string,string,uint8,address,address)", "args": ["X", "Y", 18, "0x6aFf1846413Bf15a8D7E72C799b96Bf37E424b13", "0x9520b477Aa81180E6DdC006Fc09Fb6d3eb4e807A"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] delegate-by-sig: the code carries the signed delegation shortcut this row is about
    {"source": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "file": "contracts/GovernanceToken.sol", "line": 124, "has": "function delegateBySig(address delegatee, uint256 nonce, uint256 expiry, uint8 v, bytes32 r, bytes32 s) external {"}
    found: contracts/GovernanceToken.sol lines 124-124: function delegateBySig(address delegatee, uint256 nonce, uint256 expiry, uint8 v, bytes32 r, bytes32 s) external {
- [ok] ecrecover: delegateBySig recovers the signatory with ECDSA
    {"source": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "file": "contracts/GovernanceToken.sol", "line": 133, "has": "address signatory = ecrecover(digest, v, r, s);"}
    found: contracts/GovernanceToken.sol lines 133-133: address signatory = ecrecover(digest, v, r, s);
- [ok] delegate-direct: the same act is open by a direct call, delegate
    {"source": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "file": "contracts/GovernanceToken.sol", "lines": [111, 113], "has": "function delegate(address delegatee) external {"}
    found: contracts/GovernanceToken.sol lines 111-113: function delegate(address delegatee) external { _delegate(msg.sender, delegatee); }
- [ok] balance: voting power is the account's locked plus boosted amount, both zero here
    {"source": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "file": "contracts/ESVSP.sol", "lines": [66, 68], "has": "return locked[account_] + boosted[account_];"}
    found: contracts/ESVSP.sol lines 66-68: function balanceOf(address account_) public view override returns (uint256) { return locked[account_] + boosted[account_
- [ok] delegate-body: delegating moves the delegator's locked plus boosted balance as voting power
    {"source": "0x6a507c08574ea9fdfbd2fe55acf42ad9995ae54b", "file": "contracts/ESVSP.sol", "lines": [230, 236], "has": "_moveVotingPower(currentDelegate, delegatee, balanceOf(delegator));"}
    found: contracts/ESVSP.sol lines 230-236: function _delegate(address delegator, address delegatee) internal override { address currentDelegate = _delegates[delega
