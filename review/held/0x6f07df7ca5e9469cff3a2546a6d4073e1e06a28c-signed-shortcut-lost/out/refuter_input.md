# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Uninitialized ERC-1155 token drops relayed calls for accounts with real code

Contract: ChildMintableERC1155 0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code)

Why this severity: A user loses only the relayed path, by moving its account to real code; direct calls still work.

What happens: This ERC-1155 token lets a user act through a relayed call signed with ECDSA, and never asks the account itself. It was never set up: no account holds a role, so nothing can be minted until someone calls initialize. An account with real code loses the relayed path; direct calls still work.

What the team can do: (left empty)

Evidence:
- [executeMetaTransaction](https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code) recovers the signer with ECDSA, requires the user named in the call, then runs it as that user.
- [setApprovalForAll](https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code) and safeTransferFrom act on the caller with no signature; an account with code calls them directly.
- [initialize](https://etherscan.io/address/0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c#code) never ran here: no account holds a role, mint is refused, and anyone can still call it.

# Sentences of What happens

- what-1: This ERC-1155 token lets a user act through a relayed call signed with ECDSA, and never asks the account itself.  (checks: ecdsa, relay, override, exec-ok, exec-code)
- what-2: It was never set up: no account holds a role, so nothing can be minted until someone calls initialize.  (checks: init-slot, init-src, admin-count, depositor-count, mint-revert, init-open)
- what-3: An account with real code loses the relayed path; direct calls still work.  (checks: ecdsa, direct-approve, eip)

# Other parts and their checks

- evidence-1: checks ecdsa, relay, msgsender, exec-ok, exec-wrong
- evidence-2: checks direct-src, transfer-src, direct-approve, mc-code
- evidence-3: checks init-slot, admin-count, depositor-count, mint-revert, init-open
- justification: checks ecdsa, direct-src, direct-approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: verify accepts only when ecrecover of the typed hash equals the user named in the call
    {"source": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "file": "contracts/common/NativeMetaTransaction.sol", "line": 78, "has": "signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);"}
    found: contracts/common/NativeMetaTransaction.sol lines 78-78: signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
- [ok] relay: executeMetaTransaction calls the token itself with the signer's address appended
    {"source": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "file": "contracts/common/NativeMetaTransaction.sol", "line": 47, "has": "address(this).call(abi.encodePacked(functionSignature, userAddress));"}
    found: contracts/common/NativeMetaTransaction.sol lines 47-47: address(this).call(abi.encodePacked(functionSignature, userAddress));
- [ok] msgsender: the sender is msg.sender unless the call comes from the token itself, then the appended address
    {"source": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "file": "contracts/common/ContextMixin.sol", "lines": [5, 13], "has": "sender = msg.sender;"}
    found: contracts/common/ContextMixin.sol lines 5-13: if (msg.sender == address(this)) { bytes memory array = msg.data; uint256 index = msg.data.length; assembly { // Load th
- [ok] override: _msgSender, used by the transfer, approval, burn and role checks, is that relay-aware sender
    {"source": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "file": "contracts/child/ChildMintableERC1155.sol", "line": 142, "has": "return ContextMixin.msgSender();"}
    found: contracts/child/ChildMintableERC1155.sol lines 142-142: return ContextMixin.msgSender();
- [ok] direct-src: setApprovalForAll acts on the caller with no signature
    {"source": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "file": "contracts/lib/ERC1155Upgradeable.sol", "line": 152, "has": "_operatorApprovals[_msgSender()][operator] = approved;"}
    found: contracts/lib/ERC1155Upgradeable.sol lines 152-152: _operatorApprovals[_msgSender()][operator] = approved;
- [ok] transfer-src: safeTransferFrom lets the holder or its operator move tokens by a direct call
    {"source": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "file": "contracts/lib/ERC1155Upgradeable.sol", "line": 181, "has": "from == _msgSender() || isApprovedForAll(from, _msgSender()),"}
    found: contracts/lib/ERC1155Upgradeable.sol lines 181-181: from == _msgSender() || isApprovedForAll(from, _msgSender()),
- [ok] exec-ok: a valid relayed setApprovalForAll signed by a fresh key is accepted at the block
    {"call": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "data": "0x0c53c51c000000000000000000000000a20943fc405b912e10c0462a48bc7d442fda5a8500000000000000000000000000000000000000000000000000000000000000a063c7cdf066d447bc49af9a72ff0234f216f4840d7a314b997112f6008c67281554f3b3825947e8929e9dcb0f564ce1ab79dd22925a388592e426ca1b5660b674000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000", "is": "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000
- [ok] exec-wrong: the same signature naming another user is refused
    {"call": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "data": "0x0c53c51c000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000a063c7cdf066d447bc49af9a72ff0234f216f4840d7a314b997112f6008c67281554f3b3825947e8929e9dcb0f564ce1ab79dd22925a388592e426ca1b5660b674000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000", "reverts_with": "Signer and signature do not match"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Signer and signature do not match', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000)
- [ok] exec-code: the relayed call is accepted today with ERC-1271-answering code at the signer, so the token never asks the account
    {"call": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "data": "0x0c53c51c000000000000000000000000a20943fc405b912e10c0462a48bc7d442fda5a8500000000000000000000000000000000000000000000000000000000000000a063c7cdf066d447bc49af9a72ff0234f216f4840d7a314b997112f6008c67281554f3b3825947e8929e9dcb0f564ce1ab79dd22925a388592e426ca1b5660b674000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000", "override": {"0xa20943fc405b912e10c0462a48bc7d442fda5a85": {"code": "0x631626ba7e60e01b5f5260205ff3"}}, "is": "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000
- [ok] direct-approve: an account that has code sets an approval by calling the token directly
    {"call": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "fn": "setApprovalForAll(address,bool)()", "args": ["0x1111111111111111111111111111111111111111", true], "from": "0xca11bde05977b3631167028862be2a173976ca11", "is": null}
    found: 
- [ok] mc-code: the caller used for the direct call has contract code
    {"code": "0xca11bde05977b3631167028862be2a173976ca11", "is": "contract", "bytes": 3808}
    found: contract, 3,808 bytes
- [ok] init-slot: the initializer's flag in slot 0 is unset: initialize has never run here
    {"storage": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "slot": "0x0", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-src: initialize grants the admin and depositor roles
    {"source": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "file": "contracts/child/ChildMintableERC1155.sol", "lines": [43, 44], "has": "_setupRole(DEPOSITOR_ROLE, childChainManager);"}
    found: contracts/child/ChildMintableERC1155.sol lines 43-44: _setupRole(DEFAULT_ADMIN_ROLE, owner_); _setupRole(DEPOSITOR_ROLE, childChainManager);
- [ok] admin-count: no account holds the admin role
    {"call": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": 0}
    found: 0
- [ok] depositor-count: no account holds the depositor role
    {"call": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x8f4f2da22e8ac8f11e15f9fc141cddbb5deea8800186560abb6e68c5496619a9"], "is": 0}
    found: 0
- [ok] mint-revert: mint is refused to an account without the admin role
    {"call": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "fn": "mint(address,uint256,uint256,bytes)()", "args": ["0x3333333333333333333333333333333333333333", 1, 1, "0x"], "from": "0x3333333333333333333333333333333333333333", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ', 'data': '0x08c379a00000)
- [ok] init-open: initialize can still be called at the block by any account
    {"call": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "fn": "initialize(string,string,address,address)()", "args": ["x", "x", "0x3333333333333333333333333333333333333333", "0x3333333333333333333333333333333333333333"], "from": "0x3333333333333333333333333333333333333333", "is": null}
    found: 
- [ok] name: the collection has no name: it was never set up
    {"call": "0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c", "fn": "name()(string)", "is": ""}
    found: 
- [ok] eth: the token holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c"], "is": 0}
    found: 0
- [skip] eip: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
    {"ref": "https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
