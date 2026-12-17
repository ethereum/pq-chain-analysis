# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Payroll owner must rotate its key before that account takes real code

Contract: Payroll 0x9989c0c19db60f6243c1009371612233aa4711d1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9989c0c19db60f6243c1009371612233aa4711d1#code)

Why this severity: Nothing breaks unless the owner's account takes real code, and transferOwnership can replace the key first.

What happens: Payroll approves relayed calls only when an ECDSA signature recovers to its owner, which transferOwnership can replace. If the owner's account takes real code, recovery returns nothing and relayed calls are refused; an EIP-7702 delegation still works. No salary exists yet; direct calls still work.

What the team can do: Call transferOwnership to move ownership to a new key before the owner account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [The verified source](https://etherscan.io/address/0x9989c0c19db60f6243c1009371612233aa4711d1#code) recovers the approval signature with ECDSA and approves a relayed call only when it equals the stored owner.
- [The owner](https://etherscan.io/address/0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8) is an active account with no code; transferOwnership replaces it and other callers are refused.
- [The contract](https://etherscan.io/address/0x9989c0c19db60f6243c1009371612233aa4711d1#code) has no salary yet (nextSalaryId is 1) and holds no ETH at the block.

# Sentences of What happens

- what-1: Payroll approves relayed calls only when an ECDSA signature recovers to its owner, which transferOwnership can replace.  (checks: compare-src, ecdsa-src, owner-read, owner-slot, owner-probe, nonowner-probe, rotate-src, owner-write, rotate-ok)
- what-2: If the owner's account takes real code, recovery returns nothing and relayed calls are refused; an EIP-7702 delegation still works.  (checks: compare-src, ecdsa-src, reject-src, owner-probe, owner-code)
- what-3: No salary exists yet; direct calls still work.  (checks: next-salary, init-src, create-src, direct-src, cancel-src, create-open-src)

# Other parts and their checks

- evidence-1: checks compare-src, ecdsa-src, owner-probe, nonowner-probe
- evidence-2: checks owner, owner-code, owner-nonce, rotate-src, owner-write, rotate-guard, rotate-ok
- evidence-3: checks next-salary, init-src, create-src, eth-balance
- justification: checks compare-src, ecdsa-src, owner-probe, owner-code, rotate-src, owner-write, rotate-ok
- action: checks rotate-src, owner-write, rotate-ok, rotate-guard, owner, owner-code, owner-nonce, compare-src
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] compare-src: acceptRelayedCall approves only when the approval signature recovers with ECDSA to owner()
    {"source": "0x9989c0c19db60f6243c1009371612233aa4711d1", "file": "Payroll.sol", "line": 2491, "has": "if (keccak256(blob).toEthSignedMessageHash().recover(approvalData) == owner()) {"}
    found: Payroll.sol lines 2491-2491: if (keccak256(blob).toEthSignedMessageHash().recover(approvalData) == owner()) {
- [ok] reject-src: any other recovered address is rejected with code 11 (INVALID_SIGNER)
    {"source": "0x9989c0c19db60f6243c1009371612233aa4711d1", "file": "Payroll.sol", "line": 2494, "has": "return _rejectRelayedCall(uint256(GSNBouncerSignatureErrorCodes.INVALID_SIGNER));"}
    found: Payroll.sol lines 2494-2494: return _rejectRelayedCall(uint256(GSNBouncerSignatureErrorCodes.INVALID_SIGNER));
- [ok] ecdsa-src: ECDSA.recover returns the ecrecover precompile result directly
    {"source": "0x9989c0c19db60f6243c1009371612233aa4711d1", "file": "Payroll.sol", "line": 247, "has": "return ecrecover(hash, v, r, s);"}
    found: Payroll.sol lines 247-247: return ecrecover(hash, v, r, s);
- [ok] owner-read: owner() returns the stored owner address
    {"source": "0x9989c0c19db60f6243c1009371612233aa4711d1", "file": "Payroll.sol", "line": 1139, "has": "return _owner;"}
    found: Payroll.sol lines 1139-1139: return _owner;
- [ok] rotate-src: transferOwnership is onlyOwner and calls _transferOwnership
    {"source": "0x9989c0c19db60f6243c1009371612233aa4711d1", "file": "Payroll.sol", "lines": [1161, 1163], "has": "function transferOwnership(address newOwner) public onlyOwner { _transferOwnership(newOwner); }"}
    found: Payroll.sol lines 1161-1163: function transferOwnership(address newOwner) public onlyOwner { _transferOwnership(newOwner); }
- [ok] owner-write: transferOwnership writes the new owner into storage
    {"source": "0x9989c0c19db60f6243c1009371612233aa4711d1", "file": "Payroll.sol", "line": 1172, "has": "_owner = newOwner;"}
    found: Payroll.sol lines 1172-1172: _owner = newOwner;
- [ok] init-src: initialize starts nextSalaryId at 1
    {"source": "0x9989c0c19db60f6243c1009371612233aa4711d1", "file": "Payroll.sol", "line": 2415, "has": "nextSalaryId = 1;"}
    found: Payroll.sol lines 2415-2415: nextSalaryId = 1;
- [ok] create-src: each createSalary increments nextSalaryId
    {"source": "0x9989c0c19db60f6243c1009371612233aa4711d1", "file": "Payroll.sol", "line": 2559, "has": "(vars.mathErr, nextSalaryId) = addUInt(nextSalaryId, uint256(1));"}
    found: Payroll.sol lines 2559-2559: (vars.mathErr, nextSalaryId) = addUInt(nextSalaryId, uint256(1));
- [ok] direct-src: withdrawFromSalary authorizes the caller's address, not an owner signature
    {"source": "0x9989c0c19db60f6243c1009371612233aa4711d1", "file": "Payroll.sol", "lines": [2382, 2389], "has": "_msgSender() == employee || relayers[_msgSender()][salaryId],"}
    found: Payroll.sol lines 2382-2389: modifier onlyEmployeeOrRelayer(uint256 salaryId) { Salary memory salary = salaries[salaryId]; (, address employee, , , ,
- [ok] cancel-src: cancelSalary authorizes the caller's address, not an owner signature
    {"source": "0x9989c0c19db60f6243c1009371612233aa4711d1", "file": "Payroll.sol", "lines": [2369, 2376], "has": "_msgSender() == salary.company || _msgSender() == employee,"}
    found: Payroll.sol lines 2369-2376: modifier onlyCompanyOrEmployee(uint256 salaryId) { Salary memory salary = salaries[salaryId]; (, address employee, , , ,
- [ok] create-open-src: createSalary is external with no access modifier, open to any caller
    {"source": "0x9989c0c19db60f6243c1009371612233aa4711d1", "file": "Payroll.sol", "lines": [2542, 2545], "has": "external returns (uint256 salaryId)"}
    found: Payroll.sol lines 2542-2545: function createSalary(address employee, uint256 salary, address tokenAddress, uint256 startTime, uint256 stopTime) exter
- [ok] owner: owner() at the block is 0x0492...fbb8
    {"call": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "owner()(address)", "is": "0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8"}
    found: 0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8
- [ok] owner-code: the owner account holds no code at the block
    {"code": "0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent 938 transactions, so its key is live
    {"nonce": "0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8", "is": 938}
    found: 938
- [ok] rotate-guard: transferOwnership from a non-owner reverts
    {"call": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "transferOwnership(address)", "args": ["0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"], "from": "0x0000000000000000000000000000000000000002", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] rotate-ok: transferOwnership from the owner succeeds, so the owner can replace the key
    {"call": "0x9989c0c19db60f6243c1009371612233aa4711d1", "from": "0x0492b9170ec01d91f3aa721ff8ada42dd33fbbb8", "reverts": false, "data": "0xf2fde38b0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "is": "0x"}
    found: 0x
- [ok] owner-slot: storage slot 51 holds the owner address
    {"storage": "0x9989c0c19db60f6243c1009371612233aa4711d1", "slot": "0x0000000000000000000000000000000000000000000000000000000000000033", "is": "0x0000000000000000000000000492b9170ec01d91f3aa721ff8ada42dd33fbbb8"}
    found: 0x0000000000000000000000000492b9170ec01d91f3aa721ff8ada42dd33fbbb8
- [ok] owner-slot-probe: with slot 51 replaced, owner() returns the replacement, confirming it is the owner slot
    {"call": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "owner()(address)", "override": {"0x9989c0c19db60f6243c1009371612233aa4711d1": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000033": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}}}, "is": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"}
    found: 0x7e5f4552091a69125d5dfcb7b8c2659029395bdf
- [ok] nonowner-probe: a valid signature of a non-owner key is rejected with code 11
    {"call": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x12345678", 0, 0, 100000, 7, "0xef4dabb8f482047371900593fb1dd82879a2e94780165b5f0a7b50a021d1860106cd87e70f50bc27bf7785f24fbdc73cd90cdfd9b616a050a8daee99f8063f151c", 0], "is": [11, "0x"]}
    found: 11, 0x
- [ok] owner-probe: with the owner slot set to the test key, that key's signature is approved (0)
    {"call": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x12345678", 0, 0, 100000, 7, "0xef4dabb8f482047371900593fb1dd82879a2e94780165b5f0a7b50a021d1860106cd87e70f50bc27bf7785f24fbdc73cd90cdfd9b616a050a8daee99f8063f151c", 0], "override": {"0x9989c0c19db60f6243c1009371612233aa4711d1": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000033": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}}}, "is": [0, "0x"]}
    found: 0, 0x
- [ok] trusted-slot: the trusted-signer slot written at initialization holds the same address as the owner
    {"storage": "0x9989c0c19db60f6243c1009371612233aa4711d1", "slot": "0xe7b237a4017a399d277819456dce32c2356236bbc518a6d84a9a8d1cfdf1e9c5", "is": "0x0000000000000000000000000492b9170ec01d91f3aa721ff8ada42dd33fbbb8"}
    found: 0x0000000000000000000000000492b9170ec01d91f3aa721ff8ada42dd33fbbb8
- [ok] trusted-probe: stubbing the trusted-signer slot changes nothing, so acceptRelayedCall does not read it
    {"call": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x12345678", 0, 0, 100000, 7, "0xef4dabb8f482047371900593fb1dd82879a2e94780165b5f0a7b50a021d1860106cd87e70f50bc27bf7785f24fbdc73cd90cdfd9b616a050a8daee99f8063f151c", 0], "override": {"0x9989c0c19db60f6243c1009371612233aa4711d1": {"stateDiff": {"0xe7b237a4017a399d277819456dce32c2356236bbc518a6d84a9a8d1cfdf1e9c5": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}}}, "is": [11, "0x"]}
    found: 11, 0x
- [ok] init-revert: the contract is already initialized and initialize cannot run again
    {"call": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "initialize(address,address,address)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x0000000000000000000000000000000000000003"], "from": "0x0000000000000000000000000000000000000004", "reverts_with": "Contract instance has already been initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Contract instance has already been initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] next-salary: nextSalaryId is 1: no salary has been created through this contract
    {"call": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "nextSalaryId()(uint256)", "is": 1}
    found: 1
- [ok] eth-balance: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9989c0c19db60f6243c1009371612233aa4711d1"], "is": 0}
    found: 0
- [ok] no-erc1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x9989c0c19db60f6243c1009371612233aa4711d1", "has": "0x1626ba7e", "absent": true}
    found: absent in 10,281 bytes
- [ok] no-erc1271-legacy: the runtime code holds no legacy isValidSignature selector
    {"bytecode": "0x9989c0c19db60f6243c1009371612233aa4711d1", "has": "0x20c13b0b", "absent": true}
    found: absent in 10,281 bytes
- [ok] no-proxy: the EIP-1967 implementation slot is empty, so the address is not a proxy
    {"storage": "0x9989c0c19db60f6243c1009371612233aa4711d1", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the runtime code has no upgradeTo function
    {"selector": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] accept-selector: the runtime code carries acceptRelayedCall's selector
    {"selector": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)"}
    found: 0x83947ea0 present
- [ok] hub: the contract's RelayHub is 0xd216...f494, the deployed GSN hub
    {"call": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "getHubAddr()(address)", "is": "0xd216153c06e857cd7f72665e0af1d7d82172f494"}
    found: 0xd216153c06e857cd7f72665e0af1d7d82172f494
- [ok] hub-selector: the hub's runtime code references acceptRelayedCall's selector
    {"bytecode": "0xd216153c06e857cd7f72665e0af1d7d82172f494", "has": "0x83947ea0"}
    found: present in 15,132 bytes
- [ok] sablier: the stored Sablier contract is 0xe46a...2b30
    {"call": "0x9989c0c19db60f6243c1009371612233aa4711d1", "fn": "sablier()(address)", "is": "0xe46ae47f2a81a571e234c0acb5717d0653f22b30"}
    found: 0xe46ae47f2a81a571e234c0acb5717d0653f22b30
