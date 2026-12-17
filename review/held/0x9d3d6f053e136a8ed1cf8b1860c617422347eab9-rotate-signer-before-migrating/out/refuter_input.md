# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Rotate the CRD airdrop admin key before its account takes real code

Contract: CRDNetworkAirdropV3 0x9d3d6f053e136a8ed1cf8b1860c617422347eab9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code)

Why this severity: Works until the admin account takes real code; the owner can rotate the key first.

What happens: CRDNetworkAirdropV3 holds 33,093,000 CRD and pays each address once 3,000 CRD when its stored admin key signs the claim with ECDSA. The owner can replace the admin key with resetAdmin. If the admin account takes real code first, claimReward rejects every signature until a new admin is set.

What the team can do: Call resetAdmin from the owner account to replace the admin key before that signer's account takes real code.

Evidence:
- [Verified source](https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code) recovers the claim signature with ecrecover and requires it to equal the stored admin.
- [resetAdmin](https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code) lets the owner replace the admin key; at the block the owner and admin accounts have no code.
- The [verified source](https://etherscan.io/address/0x9d3d6f053e136a8ed1cf8b1860c617422347eab9#code) pays 3,000 CRD per claim from a pool of 33,093,000 CRD.

# Sentences of What happens

- what-1: CRDNetworkAirdropV3 holds 33,093,000 CRD and pays each address once 3,000 CRD when its stored admin key signs the claim with ECDSA.  (checks: entry, transfer, once, recover, compare, reward, pool)
- what-2: The owner can replace the admin key with resetAdmin.  (checks: rotate, onlyowner, owner, owner-eoa, owner-live)
- what-3: If the admin account takes real code first, claimReward rejects every signature until a new admin is set.  (checks: recover, compare, rotate)

# Other parts and their checks

- evidence-1: checks recover, compare
- evidence-2: checks rotate, owner, owner-eoa, admin-eoa
- evidence-3: checks reward, pool, transfer
- justification: checks recover, compare, rotate, owner, owner-live
- action: checks rotate, onlyowner, owner, owner-live
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] code: this address holds its own contract code of 4,603 bytes
    {"code": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "is": "contract", "bytes": 4603}
    found: contract, 4,603 bytes
- [ok] entry: claimReward takes a signature and pays the reward to the caller
    {"source": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "file": "AIRDROP_V2/Airdrop.sol", "lines": [24, 30], "has": "function claimReward(bytes calldata signature"}
    found: AIRDROP_V2/Airdrop.sol lines 24-30: function claimReward(bytes calldata signature ) public { bytes32 message = prefixed(keccak256(abi.encodePacked(msg.sende
- [ok] transfer: a valid claim transfers reward tokens to the caller
    {"source": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "file": "AIRDROP_V2/Airdrop.sol", "line": 28, "has": "IERC20(token).transfer(msg.sender, reward);"}
    found: AIRDROP_V2/Airdrop.sol lines 28-28: IERC20(token).transfer(msg.sender, reward);
- [ok] once: each address can claim once
    {"source": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "file": "AIRDROP_V2/Airdrop.sol", "line": 27, "has": "require (processedRewards[msg.sender] == false, 'Reward already processed');"}
    found: AIRDROP_V2/Airdrop.sol lines 27-27: require (processedRewards[msg.sender] == false, 'Reward already processed');
- [ok] recover: the claim signature is recovered with ecrecover
    {"source": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "file": "AIRDROP_V2/Airdrop.sol", "line": 42, "has": "return ecrecover(message, v, r, s);"}
    found: AIRDROP_V2/Airdrop.sol lines 42-42: return ecrecover(message, v, r, s);
- [ok] compare: the recovered address must equal the stored admin, else the claim reverts
    {"source": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "file": "AIRDROP_V2/Airdrop.sol", "line": 26, "has": "require (recoverSigner(message, signature) == admin , 'Wrong signature');"}
    found: AIRDROP_V2/Airdrop.sol lines 26-26: require (recoverSigner(message, signature) == admin , 'Wrong signature');
- [ok] rotate: the owner can replace the stored admin with resetAdmin
    {"source": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "file": "AIRDROP_V2/Airdrop.sol", "lines": [71, 73], "has": "function resetAdmin(address _admin) public onlyOwner"}
    found: AIRDROP_V2/Airdrop.sol lines 71-73: function resetAdmin(address _admin) public onlyOwner { admin = _admin; }
- [ok] onlyowner: only the owner passes the onlyOwner check
    {"source": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "file": "AIRDROP_V2/Ownable.sol", "lines": [41, 44], "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: AIRDROP_V2/Ownable.sol lines 41-44: modifier onlyOwner() { require(owner() == _msgSender(), "Ownable: caller is not the owner"); _; }
- [ok] withdraw: the owner-only withdraw can move tokens out of the contract
    {"source": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "file": "AIRDROP_V2/Airdrop.sol", "line": 76, "has": "IERC20(_token).transfer(msg.sender, _amount);"}
    found: AIRDROP_V2/Airdrop.sol lines 76-76: IERC20(_token).transfer(msg.sender, _amount);
- [ok] owner: the owner at the block is 0xde78d3e8e46d0184841874da003928ecd89533a9
    {"call": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "fn": "owner()(address)", "is": "0xde78d3e8e46d0184841874da003928ecd89533a9"}
    found: 0xde78d3e8e46d0184841874da003928ecd89533a9
- [ok] owner-eoa: the owner account has no code at the block
    {"code": "0xde78d3e8e46d0184841874da003928ecd89533a9", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-live: the owner account is live and can send resetAdmin
    {"nonce": "0xde78d3e8e46d0184841874da003928ecd89533a9", "min": 1}
    found: 420
- [ok] admin-slot: the stored admin signer at the block is 0x776ebe0b1097eb9d7b6d1e36397040dd67a0cf33
    {"storage": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "slot": "0x1", "is": "0x000000000000000000000000776ebe0b1097eb9d7b6d1e36397040dd67a0cf33"}
    found: 0x000000000000000000000000776ebe0b1097eb9d7b6d1e36397040dd67a0cf33
- [ok] admin-eoa: the admin signer account has no code at the block
    {"code": "0x776ebe0b1097eb9d7b6d1e36397040dd67a0cf33", "is": "empty"}
    found: empty, 0 bytes
- [ok] reward: the reward per claim is 3,000 CRD
    {"call": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "fn": "reward()(uint256)", "is": 3000000000000000000000}
    found: 3000000000000000000000
- [ok] token: the reward token contract is 0xcaaa93712bdac37f736c323c93d4d5fdefcc31cc
    {"call": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "fn": "token()(address)", "is": "0xcaaa93712bdac37f736c323c93d4d5fdefcc31cc"}
    found: 0xcaaa93712bdac37f736c323c93d4d5fdefcc31cc
- [ok] symbol: the reward token's symbol is CRD
    {"call": "0xcaaa93712bdac37f736c323c93d4d5fdefcc31cc", "fn": "symbol()(string)", "is": "CRD"}
    found: CRD
- [ok] pool: the contract holds 33,093,000 CRD at the block
    {"call": "0xcaaa93712bdac37f736c323c93d4d5fdefcc31cc", "fn": "balanceOf(address)(uint256)", "args": ["0x9d3d6f053e136a8ed1cf8b1860c617422347eab9"], "is": 33093000000000000000000000}
    found: 33093000000000000000000000
- [ok] no-1271: the code has no ERC-1271 isValidSignature selector
    {"bytecode": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "has": "1626ba7e", "absent": true}
    found: absent in 4,603 bytes
- [ok] no-1271-legacy: the code has no legacy isValidSignature selector
    {"bytecode": "0x9d3d6f053e136a8ed1cf8b1860c617422347eab9", "has": "20c13b0b", "absent": true}
    found: absent in 4,603 bytes
