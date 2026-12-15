# The author proposes: not-affected

This address is the bare implementation of a UUPS contract and is not usable on its own. Its constructor runs the initializer modifier, so the initialized flag is 1 and initialize() reverts; its owner is the zero address. A bid is accepted only if the recovered signer equals owner() and is not zero, so no bid can settle here, and the owner-only setters (transferOwnership, upgrades) cannot be called because no sender is the zero address; upgradeTo also refuses a direct call. Proxies that delegate to this code keep their own owner and would each be their own row; none is named in the dossier, and finding them needs logs.

Questions:
- Which proxies, if any, point their EIP-1967 implementation slot at 0x17e9d98c3f3301e7869d2d6fbdd37dc6e605f245 at block 26,438,999 (Upgraded events naming it)? Each such proxy is in use with its own owner and would be its own row.

# The author's checks, as run

- [ok] owner: the owner at this address is the zero address
    {"call": "0x17e9d98c3f3301e7869d2d6fbdd37dc6e605f245", "fn": "owner()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] slot-owner: the Ownable owner slot (51) is empty
    {"storage": "0x17e9d98c3f3301e7869d2d6fbdd37dc6e605f245", "slot": "0x33", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-flag: the initialized flag is 1, set by the constructor
    {"storage": "0x17e9d98c3f3301e7869d2d6fbdd37dc6e605f245", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] init-reverts: nobody can initialize this address and set an owner
    {"call": "0x17e9d98c3f3301e7869d2d6fbdd37dc6e605f245", "fn": "initialize(address)()", "args": ["0x000000000000000000000000000000000000dEaD"], "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] ctor: the constructor locks the initializer without setting an owner
    {"source": "0x17e9d98c3f3301e7869d2d6fbdd37dc6e605f245", "file": "src/core/SimpleSettlement.sol", "line": 64, "has": "constructor(address _meCash, address _mePhysical) initializer {"}
    found: src/core/SimpleSettlement.sol lines 64-64: constructor(address _meCash, address _mePhysical) initializer {
- [ok] bid-check: a bid needs a non-zero recovered signer equal to the owner
    {"source": "0x17e9d98c3f3301e7869d2d6fbdd37dc6e605f245", "file": "src/core/SimpleSettlement.sol", "line": 526, "has": "if (recoveredAddress == address(0) || recoveredAddress != owner()) revert Unauthorized();"}
    found: src/core/SimpleSettlement.sol lines 526-526: if (recoveredAddress == address(0) || recoveredAddress != owner()) revert Unauthorized();
- [ok] checkowner: owner-only functions, including upgrade authorisation, need the sender to be the owner
    {"source": "0x17e9d98c3f3301e7869d2d6fbdd37dc6e605f245", "file": "src/core/SimpleSettlement.sol", "line": 561, "has": "if (owner() != _msgSender()) revert Unauthorized();"}
    found: src/core/SimpleSettlement.sol lines 561-561: if (owner() != _msgSender()) revert Unauthorized();
- [ok] upgrade-direct: the implementation cannot be upgraded by a direct call
    {"call": "0x17e9d98c3f3301e7869d2d6fbdd37dc6e605f245", "fn": "upgradeTo(address)()", "args": ["0x000000000000000000000000000000000000dEaD"], "reverts_with": "Function must be called through delegatecall"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Function must be called through delegatecall', 'data': '0x08c379a00000000000000000000000000000000000000000)
- [ok] transfer-reverts: ownership cannot be handed over by a non-owner sender
    {"call": "0x17e9d98c3f3301e7869d2d6fbdd37dc6e605f245", "fn": "transferOwnership(address)()", "args": ["0x000000000000000000000000000000000000dEaD"], "from": "0x000000000000000000000000000000000000dEaD", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x82b42900', 'code': 3})
