# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
KannaSale claim managers lose signed claims if their accounts take real code

Contract: KannaSale 0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code)

Why this severity: A claim manager loses the signed claim only if its account takes real code; it can still release tokens directly.

What happens: KannaSale pays locked KNN to a recipient on a claim manager's ECDSA signature. If the claim manager's account takes real code, its signature is refused; an EIP-7702 delegation keeps working. The holder can still release tokens with direct unlockSupply and claim calls. It holds 69.49 KNN, all locked.

What the team can do: Replace a claim manager moving to real code with removeClaimManager and addClaimManager, or tell it to call unlockSupply and claim.

Evidence:
- [claimLocked](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) recovers the signer with ECDSA and requires an account holding the claim manager role; no ERC-1271 path exists.
- [claim](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) and [unlockSupply](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) are role-gated direct calls that release the same locked tokens.
- The [contract](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) holds 69.49 KNN, all locked, and its sale has no available supply; its owner is a contract that can add or remove claim managers.

# Sentences of What happens

- what-1: KannaSale pays locked KNN to a recipient on a claim manager's ECDSA signature.  (checks: recover, role, lockcheck, claimpay)
- what-2: If the claim manager's account takes real code, its signature is refused; an EIP-7702 delegation keeps working.  (checks: recover, role, no1271, no1271old)
- what-3: The holder can still release tokens with direct unlockSupply and claim calls.  (checks: unlockfn, unlockdec, claimfn, claimpay, unlock-direct, claim-direct)
- what-4: It holds 69.49 KNN, all locked.  (checks: balance, locked, avail)

# Other parts and their checks

- evidence-1: checks recover, role, no1271, no1271old
- evidence-2: checks claimfn, unlockfn, unlockdec, claimpay, unlock-direct, claim-direct
- evidence-3: checks balance, locked, avail, owner, ownercode, addowner, removeowner
- justification: checks recover, role, unlockfn, claimfn
- action: checks addfn, remfn, owner, unlockfn, claimfn
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: claimLocked recovers the signer with ECDSA
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "contracts/KannaSale.sol", "line": 190, "has": "address signer = ECDSA.recover(signedMessage, signature);"}
    found: contracts/KannaSale.sol lines 190-190: address signer = ECDSA.recover(signedMessage, signature);
- [ok] role: the recovered signer must hold the claim manager role
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "contracts/KannaSale.sol", "line": 192, "has": "_checkRole(CLAIM_MANAGER_ROLE, signer);"}
    found: contracts/KannaSale.sol lines 192-192: _checkRole(CLAIM_MANAGER_ROLE, signer);
- [ok] lockcheck: claimLocked releases only tokens in the locked supply
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "contracts/KannaSale.sol", "line": 184, "has": "require(knnLocked >= amountInKNN, \"Insufficient locked amount\");"}
    found: contracts/KannaSale.sol lines 184-184: require(knnLocked >= amountInKNN, "Insufficient locked amount");
- [ok] claimpay: the claim transfers the claimed KNN to the recipient
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "contracts/KannaSale.sol", "lines": [251, 259], "has": "knnToken.transfer(recipient, amountInKNN);"}
    found: contracts/KannaSale.sol lines 251-259: function _claim(address recipient, uint256 amountInKNN, uint256 ref) internal virtual positiveAmount(amountInKNN) { requ
- [ok] unlockfn: unlockSupply is callable only by a holder of the claim manager role
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "contracts/KannaSale.sol", "lines": [139, 142], "has": "function unlockSupply("}
    found: contracts/KannaSale.sol lines 139-142: function unlockSupply( uint256 amountInKNN, uint256 ref ) external onlyRole(CLAIM_MANAGER_ROLE) positiveAmount(amountInK
- [ok] unlockdec: unlockSupply lowers the locked supply
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "contracts/KannaSale.sol", "line": 145, "has": "knnLocked -= amountInKNN;"}
    found: contracts/KannaSale.sol lines 145-145: knnLocked -= amountInKNN;
- [ok] claimfn: claim is a direct call open only to a claim manager
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "contracts/KannaSale.sol", "lines": [153, 157], "has": "function claim(address recipient, uint256 amountInKNN, uint256 ref) external onlyRole(CLAIM_MANAGER_ROLE) {"}
    found: contracts/KannaSale.sol lines 153-157: function claim(address recipient, uint256 amountInKNN, uint256 ref) external onlyRole(CLAIM_MANAGER_ROLE) { require(avai
- [ok] addfn: the owner can grant the claim manager role
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "contracts/KannaSale.sol", "lines": [84, 86], "has": "function addClaimManager(address claimManager) external onlyOwner {"}
    found: contracts/KannaSale.sol lines 84-86: function addClaimManager(address claimManager) external onlyOwner { _grantRole(CLAIM_MANAGER_ROLE, claimManager); }
- [ok] remfn: the owner can revoke the claim manager role
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "contracts/KannaSale.sol", "lines": [99, 101], "has": "function removeClaimManager(address claimManager) external onlyOwner {"}
    found: contracts/KannaSale.sol lines 99-101: function removeClaimManager(address claimManager) external onlyOwner { _revokeRole(CLAIM_MANAGER_ROLE, claimManager); }
- [ok] endfn: end transfers only the available supply, leaving locked tokens
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "contracts/KannaSale.sol", "lines": [204, 207], "has": "uint256 leftover = availableSupply();"}
    found: contracts/KannaSale.sol lines 204-207: function end(address leftoverRecipient) external onlyOwner { uint256 leftover = availableSupply(); if (leftover > 0) knn
- [ok] availfn: available supply is the token balance minus the locked supply
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "contracts/KannaSale.sol", "lines": [116, 118], "has": "return knnToken.balanceOf(address(this)) - knnLocked;"}
    found: contracts/KannaSale.sol lines 116-118: function availableSupply() public view returns (uint256) { return knnToken.balanceOf(address(this)) - knnLocked; }
- [ok] ecdsa-gas: ECDSA.recover uses the ecrecover built-in with no gas limit
    {"source": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] no1271: the code has no ERC-1271 isValidSignature selector
    {"bytecode": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "has": "1626ba7e", "absent": true}
    found: absent in 14,276 bytes
- [ok] no1271old: the code has no legacy ERC-1271 selector
    {"bytecode": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "has": "20c13b0b", "absent": true}
    found: absent in 14,276 bytes
- [ok] owner: the owner at the block is 0x51f9298d8c9dad2105c99cee8429430a15381c3e
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "owner()(address)", "is": "0x51f9298d8c9dad2105c99cee8429430a15381c3e"}
    found: 0x51f9298d8c9dad2105c99cee8429430a15381c3e
- [ok] ownercode: the owner is a contract account
    {"code": "0x51f9298d8c9dad2105c99cee8429430a15381c3e", "is": "contract", "bytes": 171}
    found: contract, 171 bytes
- [ok] safesingleton: the owner proxy runs the Safe 1.3.0 singleton
    {"storage": "0x51f9298d8c9dad2105c99cee8429430a15381c3e", "slot": "0x0", "is": "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"}
    found: 0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552
- [ok] safenonce: the owner Safe has made 98 transactions
    {"call": "0x51f9298d8c9dad2105c99cee8429430a15381c3e", "fn": "nonce()(uint256)", "is": 98}
    found: 98
- [ok] ownerrole: the owner does not hold the claim manager role
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xeca77a5bbbcf8baa6d8f93054311a3e6672f982247f67ba40cb896ecf1992aec", "0x51f9298d8c9dad2105c99cee8429430a15381c3e"], "is": false}
    found: False
- [ok] addowner: the owner can add a claim manager at the block
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "addClaimManager(address)()", "args": ["0x000000000000000000000000000000000000dead"], "from": "0x51f9298d8c9dad2105c99cee8429430a15381c3e", "is": "0x"}
    found: 
- [ok] removeowner: the owner can remove a claim manager at the block
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "removeClaimManager(address)()", "args": ["0x000000000000000000000000000000000000dead"], "from": "0x51f9298d8c9dad2105c99cee8429430a15381c3e", "is": "0x"}
    found: 
- [ok] addother: another caller cannot add a claim manager
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "addClaimManager(address)()", "args": ["0x000000000000000000000000000000000000dead"], "from": "0x000000000000000000000000000000000000beef", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] claimother: a caller without the role cannot claim directly
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "claim(address,uint256,uint256)()", "args": ["0x000000000000000000000000000000000000dead", 1, 1], "from": "0x000000000000000000000000000000000000beef", "reverts_with": "is missing role"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: AccessControl: account 0x000000000000000000000000000000000000beef is missing role 0xeca77a5bbbcf8baa6d8f93)
- [ok] unlock-direct: with the role set in override, unlockSupply succeeds directly
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "unlockSupply(uint256,uint256)()", "args": [1, 1], "from": "0x000000000000000000000000000000000000beef", "is": "0x", "override": {"0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52": {"stateDiff": {"0xaad5a00c04085d51e68bff5dc525cd7ecff6bd8874601d2afcd7ce10864a0c31": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}}
    found: 
- [ok] claim-direct: with the role set and one wei unlocked, claim succeeds directly
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "claim(address,uint256,uint256)()", "args": ["0x000000000000000000000000000000000000dead", 1, 1], "from": "0x000000000000000000000000000000000000beef", "is": "0x", "override": {"0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52": {"stateDiff": {"0xaad5a00c04085d51e68bff5dc525cd7ecff6bd8874601d2afcd7ce10864a0c31": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000002": "0x000000000000000000000000000000000000000000000003c46d16275f5bf186"}}}}
    found: 
- [ok] claimlock-ok: with the signer's role set in override, claimLocked accepts its ECDSA signature
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "claimLocked(address,uint256,uint256,bytes,uint256)()", "args": ["0x000000000000000000000000000000000000dead", 1, 1, "0x96a7eeba8f4dc2338c993284055072b065713f841deeaa29f2162bb96c72dc465f2fe28f43c024befde88e5b82caeab8a2886d382a87072f03456f852828e5e81c", 0], "from": "0x000000000000000000000000000000000000beef", "is": "0x", "override": {"0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52": {"stateDiff": {"0x43b9db2cf8d8b2be634401f623b0c3b81ad37b5706ae1ea19c63a4a7ca5b9582": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}}
    found: 
- [ok] balance: the contract holds 69.49 KNN at the block
    {"call": "0x19b67be378a5a66c641d15aeb46f2e94974a8a61", "fn": "balanceOf(address)(uint256)", "args": ["0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52"], "is": 69494225783383388551}
    found: 69494225783383388551
- [ok] locked: the locked supply equals the whole KNN balance
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "knnLocked()(uint256)", "is": 69494225783383388551}
    found: 69494225783383388551
- [ok] avail: no unlocked supply is available to the sale
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "availableSupply()(uint256)", "is": 0}
    found: 0
- [ok] eth: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52"], "is": 0}
    found: 0
- [ok] role-grants: the claim manager role was granted twice in the log up to the block, both at block 16829802
    {"logs": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "topic": "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d", "topics": ["0xeca77a5bbbcf8baa6d8f93054311a3e6672f982247f67ba40cb896ecf1992aec"], "from": 16829296, "to": 26438999, "count": 2}
    found: 2 logs in blocks 16,829,296 to 26,438,999, the last in block 16,829,802
- [ok] role-revokes: no RoleRevoked log for the claim manager role exists up to the block
    {"logs": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "topic": "0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b", "topics": ["0xeca77a5bbbcf8baa6d8f93054311a3e6672f982247f67ba40cb896ecf1992aec"], "from": 16829296, "to": 26438999, "count": 0}
    found: 0 logs in blocks 16,829,296 to 26,438,999
- [ok] holder1: 0xe3e4f1d53f7bae0665abab8d7833bab388a2029b holds the claim manager role at the block
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xeca77a5bbbcf8baa6d8f93054311a3e6672f982247f67ba40cb896ecf1992aec", "0xe3e4f1d53f7bae0665abab8d7833bab388a2029b"], "is": true}
    found: True
- [ok] holder2: 0xf6561f1417408742dcb703d5e93881a5284fd4bc holds the claim manager role at the block
    {"call": "0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xeca77a5bbbcf8baa6d8f93054311a3e6672f982247f67ba40cb896ecf1992aec", "0xf6561f1417408742dcb703d5e93881a5284fd4bc"], "is": true}
    found: True
- [ok] holder1-code: the first claim manager account has no code at the block
    {"code": "0xe3e4f1d53f7bae0665abab8d7833bab388a2029b", "is": "empty"}
    found: empty, 0 bytes
- [ok] holder2-code: the second claim manager account has no code at the block
    {"code": "0xf6561f1417408742dcb703d5e93881a5284fd4bc", "is": "empty"}
    found: empty, 0 bytes
- [ok] holder1-nonce: the first claim manager account has never sent a transaction (presumed live)
    {"nonce": "0xe3e4f1d53f7bae0665abab8d7833bab388a2029b", "is": 0}
    found: 0
- [ok] holder2-nonce: the second claim manager account has sent 73 transactions (live)
    {"nonce": "0xf6561f1417408742dcb703d5e93881a5284fd4bc", "is": 73}
    found: 73
