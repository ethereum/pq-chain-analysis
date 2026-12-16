# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Farm's signed staking boost stops if its owner account takes real code

Contract: MagicFarmStaking 0x83960386c8700e9cca269537130d816608e5a58e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xba06e62183cbfcd139048407cc5a58c9cdc6f86a#code)

Why this severity: Nothing breaks until the owner account takes real code; the owner can transfer ownership first.

What happens: The farm counts six stakers and holds MNRY. A signed stake grants a boost when a signature recovers to the owner. If the owner has real code, recovery returns nothing and that path stops; an EIP-7702 delegation still works. The owner can transfer ownership first; direct staking and withdrawals work.

What the team can do: Have the owner transfer ownership to a new EOA with transferOwnership before that account takes real code.

Evidence:
- [verified source](https://etherscan.io/address/0xba06e62183cbfcd139048407cc5a58c9cdc6f86a#code) recovers each signed stake with ECDSA and compares the signer with owner().
- The [owner](https://etherscan.io/address/0xd1f016cd55f44865d287070f82614a87be19dd45) account has no code today; transferOwnership lets it hand ownership to a new account first.

# Sentences of What happens

- what-1: The farm counts six stakers and holds MNRY.  (checks: participants, staked, token, symbol, balance)
- what-2: A signed stake grants a boost when a signature recovers to the owner.  (checks: stake-sig, boost, recover, owner-now)
- what-3: If the owner has real code, recovery returns nothing and that path stops; an EIP-7702 delegation still works.  (checks: recover, stake-sig, owner-eoa)
- what-4: The owner can transfer ownership first; direct staking and withdrawals work.  (checks: rotate, owner-slot, stake-direct, request-unstake, unstake)

# Other parts and their checks

- evidence-1: checks stake-sig, recover
- evidence-2: checks owner-now, owner-eoa, rotate, owner-slot
- justification: checks recover, owner-eoa, owner-now, rotate, owner-slot
- action: checks rotate, owner-slot, owner-now
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] owner-now: the stored owner is 0xd1f016cd55f44865d287070f82614a87be19dd45
    {"call": "0x83960386c8700e9cca269537130d816608e5a58e", "fn": "owner()(address)", "is": "0xd1f016cd55f44865d287070f82614a87be19dd45"}
    found: 0xd1f016cd55f44865d287070f82614a87be19dd45
- [ok] owner-eoa: the owner account has no code at the block
    {"code": "0xd1f016cd55f44865d287070f82614a87be19dd45", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent 24 transactions
    {"nonce": "0xd1f016cd55f44865d287070f82614a87be19dd45", "is": 24}
    found: 24
- [ok] recover: verifySignature recovers the signer with ECDSA and compares it with owner()
    {"source": "0xba06e62183cbfcd139048407cc5a58c9cdc6f86a", "file": "MagicFarmStaking.sol", "lines": [2893, 2906], "has": "address recover = messageHash.toEthSignedMessageHash().recover( signature ); return recover == owner();"}
    found: MagicFarmStaking.sol lines 2893-2906: function verifySignature( uint256 _amount, uint256 _boostAmount, string memory transactionId, bytes memory signature ) p
- [ok] stake-sig: stakeSig requires verifySignature before crediting a stake
    {"source": "0xba06e62183cbfcd139048407cc5a58c9cdc6f86a", "file": "MagicFarmStaking.sol", "lines": [2658, 2674], "has": "verifySignature( _amount, _boostAmount, transactionId, signature ), \"Invalid signature\""}
    found: MagicFarmStaking.sol lines 2658-2674: function stakeSig(uint256 _amount, uint256 _boostAmount, string memory transactionId, bytes memory signature) external n
- [ok] boost: stakeSig adds the signed boost to the user's effective stake
    {"source": "0xba06e62183cbfcd139048407cc5a58c9cdc6f86a", "file": "MagicFarmStaking.sol", "lines": [2694, 2697], "has": "user.amountEffective = user.amountEffective + received + _boostAmount;"}
    found: MagicFarmStaking.sol lines 2694-2697: user.amount = user.amount + received; user.amountEffective = user.amountEffective + received + _boostAmount; totalStaked
- [ok] rotate: only the current owner can transfer ownership to a new account
    {"source": "0xba06e62183cbfcd139048407cc5a58c9cdc6f86a", "file": "MagicFarmStaking.sol", "lines": [622, 625], "has": "function transferOwnership(address newOwner) public virtual onlyOwner {"}
    found: MagicFarmStaking.sol lines 622-625: function transferOwnership(address newOwner) public virtual onlyOwner { require(newOwner != address(0), "Ownable: new ow
- [ok] owner-slot: transferOwnership writes the stored owner
    {"source": "0xba06e62183cbfcd139048407cc5a58c9cdc6f86a", "file": "MagicFarmStaking.sol", "lines": [631, 634], "has": "_owner = newOwner;"}
    found: MagicFarmStaking.sol lines 631-634: function _transferOwnership(address newOwner) internal virtual { address oldOwner = _owner; _owner = newOwner; emit Owne
- [ok] upgrade: the upgrade hook is restricted to the owner
    {"source": "0xba06e62183cbfcd139048407cc5a58c9cdc6f86a", "file": "MagicFarmStaking.sol", "lines": [2912, 2916], "has": "function _authorizeUpgrade(address newImplementation)"}
    found: MagicFarmStaking.sol lines 2912-2916: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
- [ok] stake-direct: stake stakes directly without a signature
    {"source": "0xba06e62183cbfcd139048407cc5a58c9cdc6f86a", "file": "MagicFarmStaking.sol", "lines": [2708, 2711], "has": "function stake(uint256 _amount) public nonReentrant {"}
    found: MagicFarmStaking.sol lines 2708-2711: function stake(uint256 _amount) public nonReentrant { require(_amount > 0, "Cannot stake 0"); updatePool(); UserInfo sto
- [ok] request-unstake: requestUnstake uses the caller's own record and no signature
    {"source": "0xba06e62183cbfcd139048407cc5a58c9cdc6f86a", "file": "MagicFarmStaking.sol", "lines": [2742, 2748], "has": "function requestUnstake() external nonReentrant {"}
    found: MagicFarmStaking.sol lines 2742-2748: function requestUnstake() external nonReentrant { UserInfo storage user = users[msg.sender]; require(user.amount > 0, "N
- [ok] unstake: unstake withdraws the caller's stake after the cooldown with no signature
    {"source": "0xba06e62183cbfcd139048407cc5a58c9cdc6f86a", "file": "MagicFarmStaking.sol", "lines": [2754, 2758], "has": "function unstake() external nonReentrant {"}
    found: MagicFarmStaking.sol lines 2754-2758: function unstake() external nonReentrant { UserInfo storage user = users[msg.sender]; require(user.amount > 0, "No stake
- [ok] participants: the farm counts six participants
    {"call": "0x83960386c8700e9cca269537130d816608e5a58e", "fn": "totalParticipants()(uint256)", "is": 6}
    found: 6
- [ok] staked: users have MNRY staked
    {"call": "0x83960386c8700e9cca269537130d816608e5a58e", "fn": "totalStaked()(uint256)", "is": "60971430526000000000000"}
    found: 60971430526000000000000
- [ok] token: the staking token is MNRY
    {"call": "0x83960386c8700e9cca269537130d816608e5a58e", "fn": "stakingToken()(address)", "is": "0x06904a21f2db805487fcbdc3b3fe9607daaa5d54"}
    found: 0x06904a21f2db805487fcbdc3b3fe9607daaa5d54
- [ok] symbol: the staked token's symbol is MNRY
    {"call": "0x06904a21f2db805487fcbdc3b3fe9607daaa5d54", "fn": "symbol()(string)", "is": "MNRY"}
    found: MNRY
- [ok] balance: the farm holds MNRY
    {"call": "0x06904a21f2db805487fcbdc3b3fe9607daaa5d54", "fn": "balanceOf(address)(uint256)", "args": ["0x83960386c8700e9cca269537130d816608e5a58e"], "is": "76462163514852309122943"}
    found: 76462163514852309122943
