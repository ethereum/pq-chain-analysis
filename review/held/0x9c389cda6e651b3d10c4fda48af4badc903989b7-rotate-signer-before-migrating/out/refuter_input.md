# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Replace the wallet owner before the owner's account takes real code

Contract: Wallet 0x9c389cda6e651b3d10c4fda48af4badc903989b7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code)

Why this severity: Works until the owner's account takes real code; the owner can set a new owner with changeOwner first.

What happens: This ERC-4337 wallet runs calls and token transfers from its stored EntryPoint after an ECDSA recovery equals the owner. If the owner's account takes real code, signatures stop recovering and user operations fail; an EIP-7702 delegation still works. The owner can call changeOwner first.

What the team can do: Call changeOwner to set a new owner before moving the current owner's account to real code.

Evidence:
- [validateUserOp](https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code) recovers the user operation signature with ECDSA and accepts it only when it equals the stored owner.
- [changeOwner](https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code) lets the current owner set a new owner; the owner is an account without code that has sent transactions.
- [execute](https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code) and transferToken accept calls only from the stored EntryPoint.

# Sentences of What happens

- what-1: This ERC-4337 wallet runs calls and token transfers from its stored EntryPoint after an ECDSA recovery equals the owner.  (checks: iaccount, iaccount-import, gate, recover, compare, exec-gate, transfer-gate, entrypoint)
- what-2: If the owner's account takes real code, signatures stop recovering and user operations fail; an EIP-7702 delegation still works.  (checks: recover, ecdsa-zero, eip)
- what-3: The owner can call changeOwner first.  (checks: change-owner, change-owner-ok, owner, owner-code, owner-nonce)

# Other parts and their checks

- evidence-1: checks gate, recover, compare
- evidence-2: checks change-owner, change-owner-ok, owner, owner-code, owner-nonce
- evidence-3: checks exec-gate, transfer-gate, entrypoint
- justification: checks recover, compare, ecdsa-zero, change-owner, change-owner-ok, owner-code, owner-nonce
- action: checks change-owner, change-owner-ok, owner, owner-code, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] wallet-code: this address is a 6,479-byte contract, not an EIP-7702 delegation
    {"code": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "is": "contract", "bytes": 6479}
    found: contract, 6,479 bytes
- [ok] iaccount: the contract is an ERC-4337 account implementing IAccount
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "line": 2626, "has": "contract Wallet is IAccount, ReentrancyGuard {"}
    found: Wallet.sol lines 2626-2626: contract Wallet is IAccount, ReentrancyGuard {
- [ok] iaccount-import: the verified source includes the ERC-4337 v0.6 IAccount interface
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "line": 765, "has": "// File @account-abstraction/contracts/interfaces/IAccount.sol@v0.6.0"}
    found: Wallet.sol lines 765-765: // File @account-abstraction/contracts/interfaces/IAccount.sol@v0.6.0
- [ok] owner: the stored owner at the block is 0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c
    {"call": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "fn": "owner()(address)", "is": "0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c"}
    found: 0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c
- [ok] owner-code: the owner's account has no code at the block
    {"code": "0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner is a live key that has sent 83 transactions
    {"nonce": "0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c", "is": 83}
    found: 83
- [ok] entrypoint: the wallet stores the EntryPoint address 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789
    {"call": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "fn": "entryPoint()(address)", "is": "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"}
    found: 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789
- [ok] entrypoint-code: the stored EntryPoint address holds contract code
    {"code": "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789", "is": "contract"}
    found: contract, 23,689 bytes
- [ok] gate: validateUserOp accepts calls only from the stored EntryPoint
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "line": 2671, "has": "require(msg.sender == entryPoint, \"Only EntryPoint can call\");"}
    found: Wallet.sol lines 2671-2671: require(msg.sender == entryPoint, "Only EntryPoint can call");
- [ok] recover: validateUserOp recovers the user operation signature with OpenZeppelin ECDSA
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "line": 2672, "has": "address recovered = ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), userOp.signature);"}
    found: Wallet.sol lines 2672-2672: address recovered = ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), userOp.signature);
- [ok] compare: the recovered address must equal the stored owner for validation to return 0
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "line": 2673, "has": "return owner == recovered ? 0 : 1;"}
    found: Wallet.sol lines 2673-2673: return owner == recovered ? 0 : 1; // 소유자 검증 실패 시 1 반환
- [ok] ecdsa-zero: the ECDSA library reverts when ecrecover returns no address
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "lines": [2323, 2324], "has": "address signer = ecrecover(hash, v, r, s); require(signer != address(0), \"ECDSA: invalid signature\");"}
    found: Wallet.sol lines 2323-2324: address signer = ecrecover(hash, v, r, s); require(signer != address(0), "ECDSA: invalid signature");
- [ok] ecrecover-line: the library calls the ecrecover builtin directly, with no gas argument or capped call
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "line": 2323, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: Wallet.sol lines 2323-2323: address signer = ecrecover(hash, v, r, s);
- [ok] exec-gate: execute requires the caller to be the stored EntryPoint
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "lines": [2716, 2717], "has": "function execute(address to, uint256 value, bytes calldata data) external nonReentrant { require(msg.sender == entryPoint, \"Not authorized\");"}
    found: Wallet.sol lines 2716-2717: function execute(address to, uint256 value, bytes calldata data) external nonReentrant { require(msg.sender == entryPoin
- [ok] transfer-gate: transferToken requires the caller to be the stored EntryPoint
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "lines": [2689, 2690], "has": "function transferToken(address recipient, uint256 amount) external nonReentrant { require(msg.sender == entryPoint, \"Not authorized\");"}
    found: Wallet.sol lines 2689-2690: function transferToken(address recipient, uint256 amount) external nonReentrant { require(msg.sender == entryPoint, "Not
- [ok] approve-gate: approveToken requires the caller to be the stored EntryPoint
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "lines": [2676, 2677], "has": "function approveToken(address spender, uint256 amount) external nonReentrant { require(msg.sender == entryPoint, \"Not authorized\");"}
    found: Wallet.sol lines 2676-2677: function approveToken(address spender, uint256 amount) external nonReentrant { require(msg.sender == entryPoint, "Not au
- [ok] lockup-gate: transferToLockUp requires the caller to be the stored EntryPoint
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "lines": [2700, 2701], "has": "function transferToLockUp(address lockupContract) external nonReentrant { require(msg.sender == entryPoint, \"Not authorized\");"}
    found: Wallet.sol lines 2700-2701: function transferToLockUp(address lockupContract) external nonReentrant { require(msg.sender == entryPoint, "Not authori
- [ok] batch-gate: executeBatch requires the caller to be the stored EntryPoint
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "lines": [2726, 2731], "has": "require(msg.sender == entryPoint, \"Not authorized\");"}
    found: Wallet.sol lines 2726-2731: function executeBatch( address[] calldata targets, uint256[] calldata values, bytes[] calldata datas ) external nonReent
- [ok] change-owner: changeOwner lets the current owner set a new owner
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "lines": [2642, 2645], "has": "function changeOwner(address newOwner) external { require(msg.sender == owner, \"Not authorized\"); require(newOwner != address(0), \"Invalid address\"); owner = newOwner;"}
    found: Wallet.sol lines 2642-2645: function changeOwner(address newOwner) external { require(msg.sender == owner, "Not authorized"); require(newOwner != ad
- [ok] change-owner-ok: a direct call from the owner to changeOwner succeeds
    {"call": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "fn": "changeOwner(address)()", "args": ["0x000000000000000000000000000000000000dead"], "from": "0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c", "is": "0x", "reverts": false}
    found: 
- [ok] change-owner-guard: another account calling changeOwner reverts Not authorized
    {"call": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "fn": "changeOwner(address)()", "args": ["0x000000000000000000000000000000000000dead"], "from": "0x000000000000000000000000000000000000dead", "reverts_with": "Not authorized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Not authorized', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000)
- [ok] update-ep: updateEntryPoint lets the owner replace the stored EntryPoint
    {"source": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "file": "Wallet.sol", "lines": [2648, 2649], "has": "function updateEntryPoint(address newEntryPoint) external { require(msg.sender == owner, \"Not authorized\");"}
    found: Wallet.sol lines 2648-2649: function updateEntryPoint(address newEntryPoint) external { require(msg.sender == owner, "Not authorized");
- [ok] no-1271: the runtime code has no ERC-1271 isValidSignature selector
    {"bytecode": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "has": "1626ba7e", "absent": true}
    found: absent in 6,479 bytes
- [ok] no-1271-legacy: the runtime code has no legacy isValidSignature selector
    {"bytecode": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "has": "20c13b0b", "absent": true}
    found: absent in 6,479 bytes
- [ok] created: a transaction to the EntryPoint in block 21,893,442 succeeded
    {"tx": "0xf20276e593132217b3b76401f718e6ce2f4583fa6fb00c48fa59db82055bb345", "to": "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789", "ok": true}
    found: block 21,893,442, to 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, succeeded
- [ok] executed: the wallet emitted Executed in block 21,893,442
    {"logs": "0x9c389cda6e651b3d10c4fda48af4badc903989b7", "topic": "0xcaf938de11c367272220bfd1d2baa99ca46665e7bc4d85f00adb51b90fe1fa9f", "from": 21893442, "to": 21893442, "count": 1}
    found: 1 logs in blocks 21,893,442 to 21,893,442, the last in block 21,893,442
- [ok] eth-balance: the wallet holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9c389cda6e651b3d10c4fda48af4badc903989b7"], "is": 0}
    found: 0
- [skip] eip: EIP-8151 makes ecrecover return nothing for an account with real code
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
