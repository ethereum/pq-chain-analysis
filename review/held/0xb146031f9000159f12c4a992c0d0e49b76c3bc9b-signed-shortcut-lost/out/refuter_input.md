# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NAASTR holders whose accounts take real code lose permit; approve still works

Contract: ImmutableNFTStrategy 0xb146031f9000159f12c4a992c0d0e49b76c3bc9b · project tokenworks
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code)

Why this severity: Works until a holder's account takes real code; the direct approve call still does the same act, so nothing is locked.

What happens: The NAASTR token lets a holder approve a spender by signature (permit) or by a direct approve call. Permit accepts a signature only when the recovered signer equals the holder. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working.

What the team can do: Approve spenders by direct calls before moving a holder's account to real code; permit stops working for accounts with real code.

Evidence:
- [permit](https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code) recovers each signature with the ecrecover precompile and reverts unless the recovered address equals the holder.
- [approve](https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code) does the same act by a direct call from the holder, so a holder that loses permit keeps a path.
- The token's [code](https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code) can never change: its only upgrade entrypoint reverts, and ownership is renounced.

# Sentences of What happens

- what-1: The NAASTR token lets a holder approve a spender by signature (permit) or by a direct approve call.  (checks: symbol, permitfn, approvecall)
- what-2: Permit accepts a signature only when the recovered signer equals the holder.  (checks: permiteq)
- what-3: A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working.  (checks: permiteq, approvecall)

# Other parts and their checks

- evidence-1: checks permitpre, permiteq
- evidence-2: checks approvecall
- evidence-3: checks upgdis, ownerzero
- justification: checks permiteq, approvecall
- action: checks approvecall, permiteq
- whose (users): checks tsupply, supplyleft
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "tokenworks", "upgradeable": "no", "admin": "none"}

# The author's checks, as run

- [ok] implslot: the implementation slot names 0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683, the verified ImmutableNFTStrategy
    {"storage": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000008bf040fa760b83f7f15a24cc6e23fec4f33d6683"}
    found: 0x0000000000000000000000008bf040fa760b83f7f15a24cc6e23fec4f33d6683
- [ok] symbol: the token's symbol is NAASTR
    {"call": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "fn": "symbol()(string)", "is": "NAASTR"}
    found: NAASTR
- [ok] name: the token's name is NotAnArtistStrategy; the permit domain is built from it
    {"call": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "fn": "name()(string)", "is": "NotAnArtistStrategy"}
    found: NotAnArtistStrategy
- [ok] tsupply: the full one-billion supply (18 decimals) exists; the token is live
    {"call": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "fn": "totalSupply()(uint256)", "is": "1000000000000000000000000000"}
    found: 1000000000000000000000000000
- [ok] factory: the launch factory is 0x49a5237f2fc2ecc6a245364c5b6e3de0f3b8423a, the only caller of updateName
    {"call": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "fn": "factory()(address)", "is": "0x49A5237F2fc2ECc6a245364c5b6E3dE0F3b8423A"}
    found: 0x49a5237f2fc2ecc6a245364c5b6e3de0f3b8423a
- [ok] supplyleft: the launch factory holds only 21,584 wei of its minted 1e27, so the supply sits with holders
    {"call": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "fn": "balanceOf(address)(uint256)", "args": ["0x49A5237F2fc2ECc6a245364c5b6E3dE0F3b8423A"], "is": 21584}
    found: 21584
- [ok] ownerzero: ownership is renounced, so no owner-only function can run
    {"call": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "fn": "owner()(address)", "is": 0}
    found: 0x0000000000000000000000000000000000000000
- [ok] managerzero: no manager is set, so the owner-or-manager functions are unreachable too
    {"call": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "fn": "manager()(address)", "is": 0}
    found: 0x0000000000000000000000000000000000000000
- [ok] ds: the permit domain separator computes at the block, so the signed path is live
    {"call": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0x516b83175b87a15c268a0525c502b2610e9e7ef87e4b3d85e98bc61a9623be88"}
    found: 0x516b83175b87a15c268a0525c502b2610e9e7ef87e4b3d85e98bc61a9623be88
- [ok] permitfn: the deployed bytecode carries the permit function
    {"selector": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] nopause: the deployed bytecode has no pause function; no switch can stop permit
    {"selector": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "fn": "pause()", "absent": true}
    found: 0x8456cb59 absent
- [ok] permitpre: permit recovers the signature with the ecrecover precompile
    {"source": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "file": "ERC20.sol", "lines": [448, 449], "has": "let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)"}
    found: lib/solady/src/tokens/ERC20.sol lines 448-449: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20) // If the ecrecover fails, the returndatasize will be 0x00,
- [ok] permiteq: a permit is accepted only when the recovered address equals the holder; it reverts otherwise
    {"source": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "file": "ERC20.sol", "lines": [454, 456], "has": "if iszero(eq(mload(returndatasize()), owner))"}
    found: lib/solady/src/tokens/ERC20.sol lines 454-456: if iszero(eq(mload(returndatasize()), owner)) { mstore(0x00, 0xddafbaef) // `InvalidPermit()`. revert(0x1c, 0x04)
- [ok] approvecall: the direct approve call does the same act without a signature
    {"source": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "file": "ERC20.sol", "line": 186, "has": "function approve(address spender, uint256 amount) public virtual returns (bool)"}
    found: lib/solady/src/tokens/ERC20.sol lines 186-186: function approve(address spender, uint256 amount) public virtual returns (bool) {
- [ok] domainfly: the domain separator is computed from the token's name, version hash, chain id and its own address on every call, nothing is stored
    {"source": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "file": "ERC20.sol", "lines": [472, 486], "has": "mstore(add(m, 0x80), address())"}
    found: lib/solady/src/tokens/ERC20.sol lines 472-486: function DOMAIN_SEPARATOR() public view virtual returns (bytes32 result) { bytes32 nameHash = _constantNameHash(); // We
- [ok] updname: after init only the factory can change the token's name, the one live input to the permit domain
    {"source": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "file": "BaseStrategy.sol", "lines": [279, 281], "has": "function updateName(string memory _tokenName) external onlyFactory"}
    found: src/strategies/BaseStrategy.sol lines 279-281: function updateName(string memory _tokenName) external onlyFactory { tokenName = _tokenName; }
- [ok] upgdis: the only upgrade entrypoint reverts unconditionally, so the permit code can never change
    {"source": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "file": "ImmutableNFTStrategy.sol", "lines": [15, 16], "has": "revert UpgradesDisabled();"}
    found: src/strategies/ImmutableNFTStrategy.sol lines 15-16: function upgradeToAndCall(address, bytes calldata) public payable override { revert UpgradesDisabled();
- [ok] lastbuy: the buy-cap clock last reset at block 26,146,202 (launch or an NFT purchase), 292,797 blocks before the read block
    {"call": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "fn": "lastBuyBlock()(uint256)", "is": 26146202}
    found: 26146202
- [ok] team: the verified source names TokenWorks as the team behind this contract
    {"source": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "file": "NFTStrategy.sol", "line": 20, "has": "/// @author TokenWorks (https://token.works/)"}
    found: src/strategies/NFTStrategy.sol lines 20-20: /// @author TokenWorks (https://token.works/)
