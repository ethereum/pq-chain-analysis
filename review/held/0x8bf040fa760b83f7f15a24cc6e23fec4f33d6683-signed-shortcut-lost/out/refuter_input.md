# The author proposes: not-affected

This address is implementation code that the proxy 0xb146031f9000159f12c4a992c0d0e49b76c3bc9b runs as the NotAnArtistStrategy token: the proxy's implementation slot holds this address, and the proxy is an initialized token with a non-zero total supply. The implementation itself was never initialized: its own name is empty, its total supply is zero, its owner and its collection are unset, and a call to initialize on it reverts, so nobody can make this address the running token later. The permit beside approve that the study flagged is the token's signed approval; holders act against the token at the proxy, so the proxy is the copy in use and gets its own row.

Questions:
- The study's tables group four addresses in this family; this row was read only for its own address and the proxy named in the disproof. A second NotAnArtistStrategy token was seen at 0x5babbf88369081dd2a5b67a9cbb87bab4f534c72, its implementation slot holding 0x976c6b16b2a0fbe01024c4a637ebf796555efe55: that pair was not reviewed in this row and needs its own rows.

# The author's checks, as run

- [ok] impl-code: the address holds the strategy's runtime code, not empty and not a delegation
    {"code": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "is": "contract", "bytes": 17917}
    found: contract, 17,917 bytes
- [ok] proxy-slot: the EIP-1967 implementation slot of proxy 0xb146031f9000159f12c4a992c0d0e49b76c3bc9b names this address as the code that runs
    {"storage": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683"}
    found: 0x0000000000000000000000008bf040fa760b83f7f15a24cc6e23fec4f33d6683
- [ok] proxy-name: the proxy is an initialized ERC20 token named NotAnArtistStrategy
    {"call": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "fn": "name()(string)", "is": "NotAnArtistStrategy"}
    found: NotAnArtistStrategy
- [ok] proxy-supply: the proxy's token has a minted, non-zero total supply
    {"call": "0xb146031f9000159f12c4a992c0d0e49b76c3bc9b", "fn": "totalSupply()(uint256)", "is": "1000000000000000000000000000"}
    found: 1000000000000000000000000000
- [ok] impl-name: the implementation's own name is empty: it was never initialized
    {"call": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "fn": "name()(string)", "is": ""}
    found: 
- [ok] impl-supply: no token exists at this address: there is no supply here for a holder to permit against
    {"call": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-owner: the implementation's owner is unset
    {"call": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-collection: the implementation's NFT collection is unset
    {"call": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "fn": "collection()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-init: initialize on the implementation reverts (InvalidInitialization: its constructor disabled initializers), so this address can never become the running token later
    {"call": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "fn": "initialize(address,address,string,string,uint256,address)", "args": ["0xa235fDC4A0Fd2F1908CE912b01a292dF6DF803a6", "0xa235fDC4A0Fd2F1908CE912b01a292dF6DF803a6", "NAASTR", "NAASTR", "1000000000000", "0xa235fDC4A0Fd2F1908CE912b01a292dF6DF803a6"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf92ee8a9'})
- [ok] permit-src: the code's token has a signed approval function (permit), whose recovered address must equal the permitting owner
    {"source": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "file": "ERC20.sol", "lines": [389, 390], "has": "function permit("}
    found: lib/solady/src/tokens/ERC20.sol lines 389-390: function permit( address owner,
- [ok] approve-src: the same act stays open by a direct call: approve
    {"source": "0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683", "file": "ERC20.sol", "line": 186, "has": "function approve(address spender, uint256 amount) public virtual returns (bool)"}
    found: lib/solady/src/tokens/ERC20.sol lines 186-186: function approve(address spender, uint256 amount) public virtual returns (bool) {
- [ok] other-proxy: a second NotAnArtistStrategy token exists at another address
    {"call": "0x5babbf88369081dd2a5b67a9cbb87bab4f534c72", "fn": "name()(string)", "is": "NotAnArtistStrategy"}
    found: NotAnArtistStrategy
- [ok] other-impl: that second token's proxy runs a different deployment of the strategy code, not this address
    {"storage": "0x5babbf88369081dd2a5b67a9cbb87bab4f534c72", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x976c6b16b2a0fbe01024c4a637ebf796555efe55"}
    found: 0x000000000000000000000000976c6b16b2a0fbe01024c4a637ebf796555efe55
