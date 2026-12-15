# The author proposes: not-affected

PropertyNFT at this address is upgradeable implementation code that was never initialized: its Initializable flag (slot 0) is zero, its signer slot (467) is zero, owner() is the zero address, no account holds the admin role, totalSupply() is 0, the presale is closed and it holds no ETH. So no signer key is in use here and nobody relies on a signature it checks. The earlier claim that grantRole or revokeRole replace the signer is also wrong: signerAddress is written only in the one-time initializer (line 115), with no setter. No proxy or copy running this code was found: the study's tables (review/data/runs.tsv.gz) list none pointing here (proxies_here, run_by_proxy, run_by_delegate and run_by_7702 all 0), and copies_at_block.tsv.gz has no runner for it. Anyone could still call the open initializer, but that would set up a new contract with that caller's own key, not this team's.

Questions:
- No proxy was found that runs this implementation; the scan's tables list none, but a reader with log access could confirm that no EIP-1967 Upgraded event names 0xe8e0a026be04b27eeeee130678bef299a6f116ed as implementation. If one exists, that proxy needs its own row, and its signer (set only in the initializer, no setter) would make it a fixed-signer issue rather than rotate-signer-before-migrating.

# The author's checks, as run

- [ok] init: the Initializable flags (_initialized, _initializing, slot 0 by the compiler's storage layout) are unset: the initializer never ran at this address
    {"storage": "0xe8e0a026be04b27eeeee130678bef299a6f116ed", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] signer-slot: signerAddress (slot 467 by the compiler's storage layout) is unset
    {"storage": "0xe8e0a026be04b27eeeee130678bef299a6f116ed", "slot": "0x1d3", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner: the contract has no owner
    {"call": "0xe8e0a026be04b27eeeee130678bef299a6f116ed", "fn": "owner()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] admins: no account holds DEFAULT_ADMIN_ROLE
    {"call": "0xe8e0a026be04b27eeeee130678bef299a6f116ed", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": "0"}
    found: 0
- [ok] supply: no token was ever minted here
    {"call": "0xe8e0a026be04b27eeeee130678bef299a6f116ed", "fn": "totalSupply()(uint256)", "args": [], "is": "0"}
    found: 0
- [ok] presale: the signed presale and partner mints are closed (both start and end times are 0)
    {"call": "0xe8e0a026be04b27eeeee130678bef299a6f116ed", "fn": "isPresaleOpen()(bool)", "args": [], "is": "false"}
    found: False
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe8e0a026be04b27eeeee130678bef299a6f116ed"], "is": "0"}
    found: 0
- [ok] set-only: the signer is written here, inside the initializer; no other line of the source writes signerAddress
    {"source": "0xe8e0a026be04b27eeeee130678bef299a6f116ed", "file": "contracts/PropertyNFT.sol", "line": 115, "has": "signerAddress = _signerAddress;"}
    found: contracts/PropertyNFT.sol lines 115-115: signerAddress = _signerAddress;
- [ok] init-fn: __PropertyNFT_init is the one-time initializer that sets the owner, admins, sale times and signer
    {"source": "0xe8e0a026be04b27eeeee130678bef299a6f116ed", "file": "contracts/PropertyNFT.sol", "lines": [88, 99], "has": ") public initializer {"}
    found: contracts/PropertyNFT.sol lines 88-99: function __PropertyNFT_init( string memory _notRevealedUri, address _owner, address _treasury, uint256 _privateSaleStart
