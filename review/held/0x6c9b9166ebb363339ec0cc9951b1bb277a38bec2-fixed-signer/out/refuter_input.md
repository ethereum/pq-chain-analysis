# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Withdrawals stop if the fixed signing key's account takes real code

Contract: EEEMoney 0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2
Found by: ecrecover-caller-census · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2#code)

Why this severity: Nothing breaks until the key's account takes real code; the key is fixed in the contract and users cannot make it vouch.

Not fixed by the amended EIP-8151: no-vouch

What happens: Registered users withdraw with a signature that recovers to the stored key, set in the constructor and never replaced. If the key's account takes real code, withdrawals fail: callers cannot make the key vouch; warming does not help. It is locked with no ETH at the block; the owner can unlock.

What the team can do: (left empty)

Evidence:
- The [verified source](https://etherscan.io/address/0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2#code) compares the recovered address with the stored key (lines 242-245) and requires a registered caller (line 247).
- The [same source](https://etherscan.io/address/0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2#code) sets the key in the constructor (line 87); no other function assigns it. An EIP-7702 delegation still works.
- The [key's address](https://etherscan.io/address/0x979330F7aaFd4e757066a70c4DbFAAC8423cF8b0) has no code at the block and is not a registered user here or in the old contract, so a registered user sends the call.

# Sentences of What happens

- what-1: Registered users withdraw with a signature that recovers to the stored key, set in the constructor and never replaced.  (checks: ecrecover, sigcall, ctor, nosetter, caller)
- what-2: If the key's account takes real code, withdrawals fail: callers cannot make the key vouch; warming does not help.  (checks: ecrecover, signer-code, caller, signer-nouser, signer-sync)
- what-3: It is locked with no ETH at the block; the owner can unlock.  (checks: lock, eth, owner, owner-code, owner-nonce, unlock)

# Other parts and their checks

- evidence-1: checks ecrecover, caller
- evidence-2: checks ctor, nosetter
- evidence-3: checks signer-code, signer-nouser, signer-sync, caller
- justification: checks ecrecover, ctor, caller, signer-code, signer-nouser, signer-sync, nosetter
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"admin": "0xcc24bcc6d6139224a9bff8d8832091074ffe2716"}

# The author's checks, as run

- [ok] ecrecover: shareWithdraw recovers the signature and compares it with the stored key
    {"source": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "file": "EEEMoney.sol", "lines": [242, 245], "has": "ecrecover(_mrs[0], _v, _mrs[1], _mrs[2]) == signature,"}
    found: EEEMoney.sol lines 242-245 (the run's source cache): require( ecrecover(_mrs[0], _v, _mrs[1], _mrs[2]) == signature, "signature verification failed" );
- [ok] ctor: the signing key is set in the constructor
    {"source": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "file": "EEEMoney.sol", "line": 87, "has": "signature = _signature;"}
    found: EEEMoney.sol lines 87-87 (the run's source cache): signature = _signature;
- [ok] caller: the withdrawal call requires the sender to be a registered user
    {"source": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "file": "EEEMoney.sol", "line": 247, "has": "require(users[msg.sender].isExist || syncIsExist(msg.sender),\"User not exist\");"}
    found: EEEMoney.sol lines 247-247 (the run's source cache): require(users[msg.sender].isExist || syncIsExist(msg.sender),"User not exist");
- [ok] sigcall: the stored signing key at the block is 0x979330f7aafd4e757066a70c4dbfaac8423cf8b0
    {"call": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "fn": "signature()(address)", "is": "0x979330f7aafd4e757066a70c4dbfaac8423cf8b0"}
    found: 0x979330f7aafd4e757066a70c4dbfaac8423cf8b0
- [ok] signer-code: the signing key's account has no code at the block
    {"code": "0x979330f7aafd4e757066a70c4dbfaac8423cf8b0", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nouser: the signing key is not a registered user in this contract
    {"call": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "fn": "users(address)(bool)", "args": ["0x979330f7aafd4e757066a70c4dbfaac8423cf8b0"], "is": false}
    found: False
- [ok] signer-sync: the signing key is not a registered user in the predecessor contract
    {"call": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "fn": "syncIsExist(address)(bool)", "args": ["0x979330f7aafd4e757066a70c4dbfaac8423cf8b0"], "is": false}
    found: False
- [ok] lock: the contract is locked at the block
    {"call": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "fn": "lockStatus()(bool)", "is": true}
    found: True
- [ok] eth: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2"], "is": 0}
    found: 0
- [ok] owner: the owner wallet at the block is 0xcc24bcc6d6139224a9bff8d8832091074ffe2716
    {"call": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "fn": "ownerWallet()(address)", "is": "0xcc24bcc6d6139224a9bff8d8832091074ffe2716"}
    found: 0xcc24bcc6d6139224a9bff8d8832091074ffe2716
- [ok] owner-code: the owner wallet is an EOA at the block
    {"code": "0xcc24bcc6d6139224a9bff8d8832091074ffe2716", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner wallet has sent transactions
    {"nonce": "0xcc24bcc6d6139224a9bff8d8832091074ffe2716", "min": 1}
    found: 15
- [ok] owner-user: the owner wallet is a registered user
    {"call": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "fn": "users(address)(bool)", "args": ["0xcc24bcc6d6139224a9bff8d8832091074ffe2716"], "is": true}
    found: True
- [ok] unlock: the owner can lock and unlock the contract
    {"source": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "file": "EEEMoney.sol", "line": 325, "has": "require(msg.sender == ownerWallet, \"Invalid ownerWallet\");"}
    found: EEEMoney.sol lines 325-325 (the run's source cache): require(msg.sender == ownerWallet, "Invalid ownerWallet");
- [ok] failsafe: the owner can withdraw the contract's ETH
    {"source": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "file": "EEEMoney.sol", "line": 312, "has": "require(msg.sender == ownerWallet, \"Only Owner Wallet\");"}
    found: EEEMoney.sol lines 312-312 (the run's source cache): require(msg.sender == ownerWallet, "Only Owner Wallet");
- [ok] nosetter: the runtime code has no PUSH1 2 SSTORE sequence
    {"bytecode": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "has": "600255", "absent": true}
    found: absent in 9,367 bytes
- [ok] no1271: no ERC-1271 signature check in the runtime code
    {"selector": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] pool: poolMoney accounting is 2.875 ETH at the block
    {"call": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "fn": "poolMoney()(uint256)", "is": 2875000000000000000}
    found: 2875000000000000000
- [ok] curr: 389 user ids are assigned at the block
    {"call": "0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2", "fn": "currUserID()(uint256)", "is": 389}
    found: 389
