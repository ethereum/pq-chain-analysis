# The author proposes: not-affected

This address is EnigmaNFT1155 implementation code that was never initialized: its constructor marked it initialized (slot 0 is 1) so initialize reverts, owner() is the zero address, and newItemId is 0, so it never minted. The signed mint compares the recovered address with owner(), and no stored key exists to rotate: the owner-only setters (transferOwnership, setTransferGatekeeper) need a zero owner as caller, and nothing can set an owner. The key the old card speaks of does not exist here. The study's table records no proxy or copy running this code (proxies_here 0, run_by_proxy 0); I could not confirm that without log scans, see questions.

Questions:
- Do any proxies delegate to 0xe95236fe93cc33da0b37d57f1ad0dfbd441d6a22 (EIP-1967 Upgraded events naming it, or TransparentUpgradeableProxy deployments by the same deployer)? The study's runs table lists none (proxies_here 0, run_by_proxy 0), but I could not read logs; each proxy in use would be its own row with its own owner.

# The author's checks, as run

- [ok] owner-zero: the owner the signed mint compares with is the zero address
    {"call": "0xe95236fe93cc33da0b37d57f1ad0dfbd441d6a22", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] never-minted: the token counter was never set by initialize nor raised by a mint
    {"call": "0xe95236fe93cc33da0b37d57f1ad0dfbd441d6a22", "fn": "newItemId()(uint256)", "is": 0}
    found: 0
- [ok] init-flag: Initializable's _initialized flag is set (by the constructor)
    {"storage": "0xe95236fe93cc33da0b37d57f1ad0dfbd441d6a22", "slot": 0, "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] init-reverts: nobody can initialize this address and become its owner
    {"call": "0xe95236fe93cc33da0b37d57f1ad0dfbd441d6a22", "fn": "initialize(string,string,string)()", "args": ["a", "b", "c"], "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] ctor: the constructor locks initialization of the implementation
    {"source": "0xe95236fe93cc33da0b37d57f1ad0dfbd441d6a22", "file": "contracts/ERC1155/EnigmaNFT1155.sol", "line": 20, "has": "constructor() initializer {}"}
    found: contracts/ERC1155/EnigmaNFT1155.sol lines 20-20: constructor() initializer {}
- [ok] init-guard: initialize is refused once _initialized is set
    {"source": "0xe95236fe93cc33da0b37d57f1ad0dfbd441d6a22", "file": "@openzeppelin/contracts-upgradeable/proxy/Initializable.sol", "line": 36, "has": "!_initialized, \"Initializable: contract is already initialized\""}
    found: @openzeppelin/contracts-upgradeable/proxy/Initializable.sol lines 36-36: require(_initializing || _isConstructor() || !_initialized, "Initializable: contract is already initialized");
- [ok] compare-owner: the recovered address is compared with owner(), not with a separate stored signer
    {"source": "0xe95236fe93cc33da0b37d57f1ad0dfbd441d6a22", "file": "contracts/ERC1155/EnigmaNFT1155.sol", "lines": [30, 38], "has": "owner() =="}
    found: contracts/ERC1155/EnigmaNFT1155.sol lines 30-38: require( owner() == ecrecover( keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign_.v, sign_.r, 
- [ok] only-owner: owner-only functions need the zero owner as caller, which no account is
    {"source": "0xe95236fe93cc33da0b37d57f1ad0dfbd441d6a22", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "line": 49, "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 49-49: require(owner() == _msgSender(), "Ownable: caller is not the owner");
