# The author proposes: not-affected

This address is the implementation of the weETHs standardized-yield token PendleWEEthsSY, not a token anyone uses on its own. The proxy 0x9e8f10574acc2c62c6e5d19500ced39163da37a9 names this address in its implementation slot, while the token at this address is uninitialized: it has no name and zero supply, so no holder's signed permit is at stake here. The live copy runs behind that proxy — which is added as a row of its own — whose token carries its own name and minted supply. The code's signed path is the token's permit, checked with plain ECDSA; beside it a holder can set the allowance by a direct approve. A holder of the proxy's token whose account takes real code loses the permit there and keeps approve, so the proxy takes that notice as its own row; nothing is affected at this address.

# The author's checks, as run

- [ok] impl-code: this address holds the token's code, 18,994 bytes of contract code, and is not a delegation
    {"code": "0x772079c143d9ef931a6df44963bfc37190b3400a", "is": "contract", "bytes": 18994}
    found: contract, 18,994 bytes
- [ok] impl-uninit-name: the token at this address has no name set: its state was never initialized
    {"call": "0x772079c143d9ef931a6df44963bfc37190b3400a", "fn": "name()(string)", "is": ""}
    found: 
- [ok] impl-uninit-supply: nothing was ever minted on the token at this address, so no holder exists there and no holder's permit is at stake
    {"call": "0x772079c143d9ef931a6df44963bfc37190b3400a", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] proxy-impl-slot: the proxy's implementation slot names this address: this code serves that proxy's holders, not users at this address
    {"storage": "0x9e8f10574acc2c62c6e5d19500ced39163da37a9", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000772079c143d9ef931a6df44963bfc37190b3400a"}
    found: 0x000000000000000000000000772079c143d9ef931a6df44963bfc37190b3400a
- [ok] proxy-name: the live token behind the proxy has its own name and state
    {"call": "0x9e8f10574acc2c62c6e5d19500ced39163da37a9", "fn": "name()(string)", "is": "SY Super Symbiotic LRT"}
    found: SY Super Symbiotic LRT
- [ok] proxy-supply: the proxy's token has minted supply, so holders use it there
    {"call": "0x9e8f10574acc2c62c6e5d19500ced39163da37a9", "fn": "totalSupply()(uint256)", "is": 8911412962089722229}
    found: 8911412962089722229
- [ok] permit-ecdsa: permit recovers the owner named in the call with plain ECDSA and requires the signer to be that owner
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "PendleERC20PermitUpg.sol", "lines": [51, 52], "has": "ECDSA.recover(hash, v, r, s);"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol lines 51-52: address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");
- [ok] approve-direct: approve sets the allowance by a direct call from the holder's own address, beside the permit
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "PendleERC20Upg.sol", "lines": [144, 148], "has": "function approve(address spender, uint256 amount)"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol lines 144-148: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(
