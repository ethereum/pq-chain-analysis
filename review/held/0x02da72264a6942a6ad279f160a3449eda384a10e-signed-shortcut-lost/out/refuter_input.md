# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Stablecoin permit fails for holders whose accounts take real code

Contract: Stablecoin 0x02da72264a6942a6ad279f160a3449eda384a10e
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code)

Why this severity: A way of signing is lost for holders whose accounts take real code; approve by direct call remains, nothing is locked.

What happens: A holder sets a spender allowance by signed permit or by calling approve. Permit recovers the holder's address with ecrecover, which returns nothing for accounts with real code, so those holders cannot use permit; approve still works. Nothing is minted at the block (supply 0); the owner can mint.

What the team can do: Tell holders that a permit call fails once their account takes real code; approve by direct call still works.

Evidence:
- The [permit function](https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code) recovers the holder's address with ecrecover and requires it to equal the holder argument.
- approve sets an allowance for the calling account with no signature ([verified source](https://etherscan.io/address/0x5680d0dba7a8f8ad218d8290d9890809c308174f#code)).
- At the block [totalSupply](https://etherscan.io/address/0x02da72264a6942a6ad279f160a3449eda384a10e#readContract) reads 0 and the token is not paused.

# Sentences of What happens

- what-1: A holder sets a spender allowance by signed permit or by calling approve.  (checks: permit, approve)
- what-2: Permit recovers the holder's address with ecrecover, which returns nothing for accounts with real code, so those holders cannot use permit; approve still works.  (checks: permit, signercheck, approve)
- what-3: Nothing is minted at the block (supply 0); the owner can mint.  (checks: supply, mint, owner)

# Other parts and their checks

- evidence-1: checks permit, signercheck
- evidence-2: checks approve
- evidence-3: checks supply, paused
- justification: checks permit, approve
- action: checks permit, approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit: permit recovers the signer with ecrecover
    {"source": "0x5680d0dba7a8f8ad218d8290d9890809c308174f", "file": "draft-ERC20PermitUpgradeable.sol", "line": 71, "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol lines 71-71: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
- [ok] signercheck: permit requires the recovered address to equal the holder argument
    {"source": "0x5680d0dba7a8f8ad218d8290d9890809c308174f", "file": "draft-ERC20PermitUpgradeable.sol", "line": 72, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol lines 72-72: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] approve: approve sets the allowance for the caller, with no signature
    {"source": "0x5680d0dba7a8f8ad218d8290d9890809c308174f", "file": "ERC20Upgradeable.sol", "lines": [141, 142], "has": "function approve(address spender, uint256 amount) public virtual override returns (bool)"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol lines 141-142: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
- [ok] supply: no token exists at the block
    {"call": "0x02da72264a6942a6ad279f160a3449eda384a10e", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] mint: minting is owner-only
    {"source": "0x5680d0dba7a8f8ad218d8290d9890809c308174f", "file": "Stablecoin.sol", "line": 99, "has": "function mint(uint256 amount) external onlyOwner returns (bool)"}
    found: src/Stablecoin.sol lines 99-99: function mint(uint256 amount) external onlyOwner returns (bool) {
- [ok] owner: the owner that can mint and pause
    {"call": "0x02da72264a6942a6ad279f160a3449eda384a10e", "fn": "owner()(address)", "is": "0x98a85524370aff7226e541f24702ec05456df2e3"}
    found: 0x98a85524370aff7226e541f24702ec05456df2e3
- [ok] paused: the token is not paused at the block
    {"call": "0x02da72264a6942a6ad279f160a3449eda384a10e", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] bridge: the bridge mint and burn sequence is still 0
    {"call": "0x02da72264a6942a6ad279f160a3449eda384a10e", "fn": "nonce()(uint256)", "is": 0}
    found: 0
