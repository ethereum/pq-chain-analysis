# The author proposes: not-affected

This address is Unlock's KeyManager implementation code and is not used on its own. Its constructor disabled initializers (slot 0 is 0xff and initialize reverts), so its owner is zero for good and owner-only addLocksmith can never add a locksmith here: transfer, which accepts only a locksmith's signature, can never succeed at this address. It holds no ETH. The code is in use behind Unlock's mainnet KeyManager proxy 0x9a1f43090307034dbfbe2ba20320ce815ff046d4, whose EIP-1967 implementation slot points here and which has its own owner and locksmiths; that proxy is a separate row.

# The author's checks, as run

- [ok] disable: the constructor disables initializers at the implementation address
    {"source": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "file": "contracts/KeyManager.sol", "lines": [25, 27], "has": "_disableInitializers();"}
    found: contracts/KeyManager.sol lines 25-27: constructor() { _disableInitializers(); }
- [ok] slot0: the initializer flag is 255: initializers are disabled for good at this address
    {"storage": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "slot": "0x0", "is": "0x00000000000000000000000000000000000000000000000000000000000000ff"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] initflag: _disableInitializers sets the flag to 255, which no initializer can pass
    {"source": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "lines": [131, 135], "has": "_initialized = type(uint8).max;"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 131-135: function _disableInitializers() internal virtual { require(!_initializing, "Initializable: contract is initializing"); i
- [ok] initreverts: nobody can initialize this address and become its owner
    {"call": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "fn": "initialize()()", "from": "0x5555555555555555555555555555555555555555", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] owner: the implementation has no owner
    {"call": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] ownerslot: the Ownable owner slot is empty
    {"storage": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "slot": "0x33", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] addlocksmith: only the owner can add a locksmith
    {"source": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "file": "contracts/KeyManager.sol", "lines": [75, 77], "has": "function addLocksmith(address _locksmith) public onlyOwner {"}
    found: contracts/KeyManager.sol lines 75-77: function addLocksmith(address _locksmith) public onlyOwner { locksmiths[_locksmith] = true; emit LocksmithAdded(_locksmi
- [ok] recover: transfer accepts a recovered signer only if it is a locksmith
    {"source": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "file": "contracts/KeyManager.sol", "lines": [63, 67], "has": "if (!locksmiths[signer]) {"}
    found: contracts/KeyManager.sol lines 63-67: address signer = ECDSAUpgradeable.recover(hash, transferCode); if (!locksmiths[signer]) { revert NOT_AUTHORIZED(signer);
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1d135f35fbae00f943b893627ee6440658c91ed9"], "is": "0"}
    found: 0
- [ok] proxyimpl: the proxy 0x9a1f…46d4 runs this code as its EIP-1967 implementation
    {"storage": "0x9a1f43090307034dbfbe2ba20320ce815ff046d4", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000001d135f35fbae00f943b893627ee6440658c91ed9"}
    found: 0x0000000000000000000000001d135f35fbae00f943b893627ee6440658c91ed9
- [ok] proxyowner: the proxy has its own owner, so the code is in use there with its own state
    {"call": "0x9a1f43090307034dbfbe2ba20320ce815ff046d4", "fn": "owner()(address)", "is": "0xa39b44c4AFfbb56b76a1BF1d19Eb93a5DfC2EBA9"}
    found: 0xa39b44c4affbb56b76a1bf1d19eb93a5dfc2eba9
- [skip] unlockcfg: Unlock's network config names 0x9A1f…46D4 its mainnet KeyManager
    {"ref": "https://github.com/unlock-protocol/unlock/blob/f32a39927177220a0ee06af7e569559462b5a21b/packages/networks/src/networks/mainnet.ts#L58"}
    found: a written record, not re-run
