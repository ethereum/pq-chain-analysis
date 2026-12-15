# The author proposes: not-affected

This address is WithdrawalManager implementation code that was never initialized: its constructor disables initializers (the initialized version is 2^64-1 at the block) and its EIP-712 name, set only by initialize, is empty. Roles are granted only inside initialize, so no account holds PERMIT_SIGNER_ROLE or DEFAULT_ADMIN_ROLE here, and userWithdraw cannot accept any permit at this address; nothing can open it again. The code is in use only where proxies run it with their own state.

# The author's checks, as run

- [ok] ctor: the constructor disables initializers at this address
    {"source": "0x1107b96914861f5f51e801ccdafaf973806f217d", "file": "project/contracts/WithdrawalManager.sol", "lines": [98, 100], "has": "_disableInitializers();"}
    found: project/contracts/WithdrawalManager.sol lines 98-100: constructor() { _disableInitializers(); }
- [ok] initslot: the Initializable version is 2^64-1: initializers are disabled and initialize can never run here
    {"storage": "0x1107b96914861f5f51e801ccdafaf973806f217d", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] domain: the EIP-712 name and version that initialize sets are empty: initialize never ran
    {"call": "0x1107b96914861f5f51e801ccdafaf973806f217d", "fn": "eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])", "is": ["0x0f", "", "", 1, "0x1107b96914861f5f51e801ccdafaf973806f217d", "0x0000000000000000000000000000000000000000000000000000000000000000", []]}
    found: 0x0f, , , 1, 0x1107b96914861f5f51e801ccdafaf973806f217d, 0x0000000000000000000000000000000000000000000000000000000000000000, ()
- [ok] grants: roles, the permit signer and the role admin included, are granted only inside initialize
    {"source": "0x1107b96914861f5f51e801ccdafaf973806f217d", "file": "project/contracts/WithdrawalManager.sol", "lines": [121, 124], "has": "_grantRole(PERMIT_SIGNER_ROLE, permitSigner);"}
    found: project/contracts/WithdrawalManager.sol lines 121-124: _grantRole(DEFAULT_ADMIN_ROLE, defaultAdmin); _grantRole(RECOVERY_ROLE, recoveryAdmin); _grantRole(ADMIN_ROLE, admin); _
- [ok] recover: userWithdraw accepts a permit only from a holder of PERMIT_SIGNER_ROLE
    {"source": "0x1107b96914861f5f51e801ccdafaf973806f217d", "file": "project/contracts/WithdrawalManager.sol", "lines": [180, 186], "has": "if (!hasRole(PERMIT_SIGNER_ROLE, signer)) {"}
    found: project/contracts/WithdrawalManager.sol lines 180-186: address signer = ECDSA.recover( hashWithdrawalPermit(withdrawalRequestId, msg.sender, tokenAddress, amount, deadline), s
- [ok] notproxy: the address holds the 7,303-byte WithdrawalManager code itself
    {"code": "0x1107b96914861f5f51e801ccdafaf973806f217d", "is": "contract", "bytes": 7303}
    found: contract, 7,303 bytes
