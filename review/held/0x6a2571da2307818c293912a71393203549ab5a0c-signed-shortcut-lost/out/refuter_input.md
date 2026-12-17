# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Shit holders whose accounts take real code lose relayed calls

Contract: Shit 0x6a2571da2307818c293912a71393203549ab5a0c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code)

Why this severity: A holder loses only the relayed way, and only by moving its account to real code; direct calls still work.

What happens: Shit relays a holder's call: a holder signs and the call runs as that holder. Minting is closed at the block: 100 tokens minted of a cap of 100. An account that takes real code loses only the signed route; the holder's own transfer and approve calls still work, and an EIP-7702 delegation keeps it.

What the team can do: Tell holders to make their calls from their own account, or keep an EIP-7702 delegation, before that account takes real code.

Evidence:
- [NativeMetaTransaction](https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code) recovers the signer with ecrecover and requires it to be the user named in the call.
- [The relay](https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code) appends the user's address to the call and reads it as the caller, so the call runs as that user.
- [approve](https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code) and transferFrom act for the caller: relayed, they act for the signer; called by the account, they do the same.

# Sentences of What happens

- what-1: Shit relays a holder's call: a holder signs and the call runs as that holder.  (checks: exec, exec-sel, require-verify, ecrecover, typehash, append, ctx-self, wired)
- what-2: Minting is closed at the block: 100 tokens minted of a cap of 100.  (checks: supply, max-supply, mint-cap)
- what-3: An account that takes real code loses only the signed route; the holder's own transfer and approve calls still work, and an EIP-7702 delegation keeps it.  (checks: ecrecover, no-1271, no-1271-legacy, ctx-direct, approve-src, transfer-src, owner-or-approved, direct, relay-ok, relay-bad)

# Other parts and their checks

- evidence-1: checks ecrecover, require-verify, typehash, exec
- evidence-2: checks append, ctx-self, wired
- evidence-3: checks approve-src, transfer-src, owner-or-approved, ctx-direct, relay-ok, relay-no-owner, direct
- justification: checks ecrecover, no-1271, no-1271-legacy, ctx-direct, direct, approve-src, transfer-src, owner-or-approved
- action: checks ctx-direct, approve-src, transfer-src, owner-or-approved, direct, ecrecover
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] code-here: the code runs at this address; it is not a proxy
    {"code": "0x6a2571da2307818c293912a71393203549ab5a0c", "is": "contract", "bytes": 17583}
    found: contract, 17,583 bytes
- [ok] exec-sel: the relayed-call entry point is in the runtime code
    {"selector": "0x6a2571da2307818c293912a71393203549ab5a0c", "fn": "executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)"}
    found: 0x0c53c51c present
- [ok] exec: the relay entry point takes a user, calldata and an ECDSA signature
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "contracts/common/meta-transactions/NativeMetaTransaction.sol", "line": 33, "has": "function executeMetaTransaction("}
    found: contracts/common/meta-transactions/NativeMetaTransaction.sol lines 33-33: function executeMetaTransaction(
- [ok] require-verify: the relay runs only if the signature verifies for the named user
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "contracts/common/meta-transactions/NativeMetaTransaction.sol", "lines": [46, 49], "has": "verify(userAddress, metaTx, sigR, sigS, sigV)"}
    found: contracts/common/meta-transactions/NativeMetaTransaction.sol lines 46-49: require( verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match" );
- [ok] typehash: the signed message names the user, so a relayer cannot substitute another address
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "contracts/common/meta-transactions/NativeMetaTransaction.sol", "lines": [10, 14], "has": "MetaTransaction(uint256 nonce,address from,bytes functionSignature)"}
    found: contracts/common/meta-transactions/NativeMetaTransaction.sol lines 10-14: bytes32 private constant META_TRANSACTION_TYPEHASH = keccak256( bytes( "MetaTransaction(uint256 nonce,address from,bytes
- [ok] ecrecover: verify recovers the signer with ecrecover and requires it to be the named user
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "contracts/common/meta-transactions/NativeMetaTransaction.sol", "lines": [97, 104], "has": "signer == ecrecover("}
    found: contracts/common/meta-transactions/NativeMetaTransaction.sol lines 97-104: return signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS );
- [ok] append: the relay calls the contract itself with the user's address appended
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "contracts/common/meta-transactions/NativeMetaTransaction.sol", "lines": [61, 63], "has": "abi.encodePacked(functionSignature, userAddress)"}
    found: contracts/common/meta-transactions/NativeMetaTransaction.sol lines 61-63: (bool success, bytes memory returnData) = address(this).call( abi.encodePacked(functionSignature, userAddress) );
- [ok] ctx-self: in that self-call the contract takes the caller from the last 20 bytes of calldata
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "contracts/common/meta-transactions/ContentMixin.sol", "lines": [11, 20], "has": "sender := and( mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff )"}
    found: contracts/common/meta-transactions/ContentMixin.sol lines 11-20: if (msg.sender == address(this)) { bytes memory array = msg.data; uint256 index = msg.data.length; assembly { // Load th
- [ok] ctx-direct: a direct call uses the caller as the sender
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "contracts/common/meta-transactions/ContentMixin.sol", "line": 22, "has": "sender = payable(msg.sender);"}
    found: contracts/common/meta-transactions/ContentMixin.sol lines 22-22: sender = payable(msg.sender);
- [ok] wired: the token reads its caller through that branch, so its functions act for the address in the call
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "contracts/ERC721Tradable.sol", "lines": [87, 94], "has": "return ContextMixin.msgSender();"}
    found: contracts/ERC721Tradable.sol lines 87-94: function _msgSender() internal override view returns (address sender) { return ContextMixin.msgSender(); }
- [ok] approve-src: approve lets the token's owner approve a spender, checked on _msgSender
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "openzeppelin-solidity/contracts/token/ERC721/ERC721.sol", "lines": [111, 121], "has": "_msgSender() == owner || isApprovedForAll(owner, _msgSender())"}
    found: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol lines 111-121: function approve(address to, uint256 tokenId) public virtual override { address owner = ERC721.ownerOf(tokenId); require
- [ok] transfer-src: transferFrom acts for _msgSender, which is the signer in a relayed call
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "openzeppelin-solidity/contracts/token/ERC721/ERC721.sol", "line": 158, "has": "require(_isApprovedOrOwner(_msgSender(), tokenId)"}
    found: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol lines 158-158: require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");
- [ok] owner-or-approved: transferFrom accepts the token's owner before any approval lookup
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "openzeppelin-solidity/contracts/token/ERC721/ERC721.sol", "lines": [234, 238], "has": "spender == owner || getApproved(tokenId) == spender || isApprovedForAll(owner, spender)"}
    found: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol lines 234-238: function _isApprovedOrOwner(address spender, uint256 tokenId) internal view virtual returns (bool) { require(_exists(tok
- [ok] no-1271: no ERC-1271 check stands beside the recovery
    {"selector": "0x6a2571da2307818c293912a71393203549ab5a0c", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the legacy ERC-1271 interface is absent too
    {"selector": "0x6a2571da2307818c293912a71393203549ab5a0c", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] supply: 100 tokens are minted, so the collection is in use
    {"call": "0x6a2571da2307818c293912a71393203549ab5a0c", "fn": "totalSupply()(uint256)", "is": "100"}
    found: 100
- [ok] max-supply: the supply cap is 100
    {"call": "0x6a2571da2307818c293912a71393203549ab5a0c", "fn": "maxSupply()(uint256)", "is": "100"}
    found: 100
- [ok] mint-cap: mint refuses once the supply reaches the cap
    {"source": "0x6a2571da2307818c293912a71393203549ab5a0c", "file": "contracts/Shit.sol", "lines": [31, 34], "has": "require(totalSupply() < maxSupply(), \"Reached max supply.\")"}
    found: contracts/Shit.sol lines 31-34: function mint(uint256 _hash) public payable { require(msg.value >= 0.04 ether, "Price is 0.04 ETH.") ; require(totalSupp
- [ok] relay-ok: a relayed approve with a fresh account's signature succeeds when that account owns the token
    {"call": "0x6a2571da2307818c293912a71393203549ab5a0c", "data": "0x0c53c51c000000000000000000000000c7e4ce58aa7bddef0a68bc2496c161883f3791eb00000000000000000000000000000000000000000000000000000000000000a09f0b0b334c8035bcc3dcbda3a43b993c3abc48d2aa7329828dff35260946007165e52969334f236fa63f5e7802442c060e8ff29fa560ff3e7c70b5acc3736271000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000", "from": "0x1111111111111111111111111111111111111111", "override": {"0x6a2571da2307818c293912a71393203549ab5a0c": {"stateDiff": {"0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0": "0x000000000000000000000000c7e4ce58aa7bddef0a68bc2496c161883f3791eb"}}}, "is": "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000
- [ok] relay-bad: the same relayed call with another user address reverts
    {"call": "0x6a2571da2307818c293912a71393203549ab5a0c", "data": "0x0c53c51c000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000a09f0b0b334c8035bcc3dcbda3a43b993c3abc48d2aa7329828dff35260946007165e52969334f236fa63f5e7802442c060e8ff29fa560ff3e7c70b5acc3736271000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000", "from": "0x1111111111111111111111111111111111111111", "override": {"0x6a2571da2307818c293912a71393203549ab5a0c": {"stateDiff": {"0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0": "0x000000000000000000000000c7e4ce58aa7bddef0a68bc2496c161883f3791eb"}}}, "reverts_with": "Signer and signature do not match"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Signer and signature do not match', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000)
- [ok] relay-no-owner: without owning the token, the signer's relayed approve fails, so the call acts for the signer
    {"call": "0x6a2571da2307818c293912a71393203549ab5a0c", "data": "0x0c53c51c000000000000000000000000c7e4ce58aa7bddef0a68bc2496c161883f3791eb00000000000000000000000000000000000000000000000000000000000000a09f0b0b334c8035bcc3dcbda3a43b993c3abc48d2aa7329828dff35260946007165e52969334f236fa63f5e7802442c060e8ff29fa560ff3e7c70b5acc3736271000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000", "from": "0x1111111111111111111111111111111111111111", "reverts_with": "Function call not successful"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001c46)
- [ok] direct: called by the account itself, the same approve succeeds with no signature
    {"call": "0x6a2571da2307818c293912a71393203549ab5a0c", "data": "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001", "from": "0xc7e4CE58Aa7BddEf0a68BC2496c161883F3791eB", "override": {"0x6a2571da2307818c293912a71393203549ab5a0c": {"stateDiff": {"0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0": "0x000000000000000000000000c7e4ce58aa7bddef0a68bc2496c161883f3791eb"}}}, "is": "0x"}
    found: 0x
