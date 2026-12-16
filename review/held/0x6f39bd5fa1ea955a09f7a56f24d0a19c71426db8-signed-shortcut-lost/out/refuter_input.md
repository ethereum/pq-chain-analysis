# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Kite holders whose accounts take real code lose permit, not approve

Contract: Kite 0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8#code)

Why this severity: Only the signed permit stops for a holder that moves to real code; approve still sets the allowance.

What happens: Kite's permit sets an allowance when an ECDSA signature recovers to the holder; approve does the same by a direct call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No KITE exists at the block: the owner has not yet minted the supply.

What the team can do: Tell holders to use approve instead of permit before they move their accounts to real code.

Evidence:
- [permit](https://etherscan.io/address/0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.
- [totalSupply](https://etherscan.io/address/0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8#readContract) is zero: initialize, which mints the supply to the owner, has not run.

# Sentences of What happens

- what-1: Kite's permit sets an allowance when an ECDSA signature recovers to the holder; approve does the same by a direct call.  (checks: permit-recover, permit-owner, approve)
- what-2: A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.  (checks: precompile, approve)
- what-3: No KITE exists at the block: the owner has not yet minted the supply.  (checks: supply0, init, init-flag, owner)

# Other parts and their checks

- evidence-1: checks permit-recover, permit-owner, approve
- evidence-2: checks supply0, init, init-flag
- justification: checks permit-recover, approve
- action: checks permit-recover, approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-recover: permit recovers the signer of the EIP-712 hash with ECDSA
    {"source": "0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8", "file": "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol", "line": 59, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol lines 59-59: address signer = ECDSA.recover(hash, v, r, s);
- [ok] permit-owner: permit reverts unless the recovered signer is the owner, then sets the owner's allowance
    {"source": "0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8", "file": "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol", "lines": [60, 64], "has": "_approve(owner, spender, value);"}
    found: @openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol lines 60-64: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value);
- [ok] precompile: the recovery is the ecrecover precompile, with no ERC-1271 branch
    {"source": "0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] approve: approve sets the caller's allowance by a direct call with no signature
    {"source": "0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8", "file": "@openzeppelin/contracts/token/ERC20/ERC20.sol", "lines": [120, 124], "has": "address owner = _msgSender();"}
    found: @openzeppelin/contracts/token/ERC20/ERC20.sol lines 120-124: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] supply0: no KITE exists at the block
    {"call": "0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8", "fn": "totalSupply()(uint256)", "args": [], "is": 0}
    found: 0
- [ok] init: initialize, callable once by the owner, mints the whole supply to the owner
    {"source": "0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8", "file": "contracts/Kite.sol", "lines": [20, 24], "has": "_mint(msg.sender, TOTAL_SUPPLY);"}
    found: contracts/Kite.sol lines 20-24: function initialize() external onlyOwner { if (_isInitialized) revert AlreadyInitialized(); _isInitialized = true; _mint
- [ok] init-flag: slot 8 holds the owner with the paused and _isInitialized bytes both zero: initialize has not run
    {"storage": "0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8", "slot": "0x8", "is": "0x0000000000000000000000725e318e181d7e1bb26c0d77ddc58ff6ba463fd800"}
    found: 0x0000000000000000000000725e318e181d7e1bb26c0d77ddc58ff6ba463fd800
- [ok] owner: the owner that can call initialize
    {"call": "0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8", "fn": "owner()(address)", "args": [], "is": "0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8"}
    found: 0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8
- [ok] owner-live: the owner is a live multisig contract with a threshold of 4
    {"call": "0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8", "fn": "getThreshold()(uint256)", "args": [], "is": 4}
    found: 4
- [ok] not-paused: the token is not paused
    {"call": "0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8", "fn": "paused()(bool)", "args": [], "is": false}
    found: False
- [ok] no-pause: the code has no pause function
    {"selector": "0x6f39bd5fa1ea955a09f7a56f24d0a19c71426db8", "fn": "pause()", "absent": true}
    found: 0x8456cb59 absent
