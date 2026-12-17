# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Commoners whitelist signatures fail once a signer's account takes real code

Contract: Proxy 0xe05b7f16e5a8b5fbbf9998214616783909ee578e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x8223e91eb9bf09e7305af1ad5d734674eb24996f#code)

Why this severity: Signatures from a signer whose account takes real code fail; the admin can replace that signer with setAuth.

What happens: The proxy runs Commoners; whitelist mint checks signatures from stored signers. It is uninitialized with whitelist mint off; the admin can initialize, open minting and replace them with setAuth. A signer whose account takes real code stops working until replaced; an EIP-7702 delegation still works.

What the team can do: Call setAuth to replace any authorized signer before moving that signer's account to real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x8223e91eb9bf09e7305af1ad5d734674eb24996f#code) requires saleStatus 1 and a signature that recovers to an address in the stored auth set.
- [setAuth](https://etherscan.io/address/0x8223e91eb9bf09e7305af1ad5d734674eb24996f#code) is admin-only and sets any address in the signer set; the admin account has no code and has sent transactions.
- The [proxy](https://etherscan.io/address/0xe05b7f16e5a8b5fbbf9998214616783909ee578e#code) delegates to Commoners; it is uninitialized and whitelist minting reverts at this block.

# Sentences of What happens

- what-1: The proxy runs Commoners; whitelist mint checks signatures from stored signers.  (checks: impl, delegate, fallback, contract-name, whitelist, sig-check)
- what-2: It is uninitialized with whitelist mint off; the admin can initialize, open minting and replace them with setAuth.  (checks: admin, admin-code, admin-nonce, auth-set, init, init-auth, sale-set, init-off, sale-off, wl-off, sale-guard)
- what-3: A signer whose account takes real code stops working until replaced; an EIP-7702 delegation still works.  (checks: whitelist, sig-check, ecdsa, recover-revert, throw-error, auth-set)

# Other parts and their checks

- evidence-1: checks sale-guard, whitelist, sig-check
- evidence-2: checks auth-set, admin, admin-code, admin-nonce
- evidence-3: checks impl, delegate, fallback, init-off, sale-off, wl-off
- justification: checks whitelist, sig-check, ecdsa, recover-revert, throw-error, auth-set, admin, admin-code, admin-nonce
- action: checks auth-set, admin, admin-code, admin-nonce, sig-check
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"proxy_of": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "upgradeable": "yes"}

# The author's checks, as run

- [ok] impl: implementation() returns the Commoners implementation 0x8223e91e
    {"call": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "fn": "implementation()(address)", "is": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f"}
    found: 0x8223e91eb9bf09e7305af1ad5d734674eb24996f
- [ok] delegate: the proxy delegatecalls the implementation with the caller's calldata
    {"source": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "file": "Proxy.sol", "lines": [41, 50], "has": "let result := delegatecall(gas(), implementation__, 0, calldatasize(), 0, 0)"}
    found: Proxy.sol lines 41-50: function _delegate(address implementation__) internal virtual { assembly { // Copy msg.data. We take full control of mem
- [ok] fallback: the fallback sends every other call to the implementation
    {"source": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "file": "Proxy.sol", "lines": [79, 81], "has": "fallback() external payable virtual { _delegate(_implementation()); }"}
    found: Proxy.sol lines 79-81: fallback() external payable virtual { _delegate(_implementation()); }
- [ok] set-impl: the admin can replace the implementation
    {"source": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "file": "Proxy.sol", "lines": [27, 30], "has": "function setImplementation(address newImpl) public { require(msg.sender == admin); implementation_ = newImpl; }"}
    found: Proxy.sol lines 27-30: function setImplementation(address newImpl) public { require(msg.sender == admin); implementation_ = newImpl; }
- [ok] admin: admin() is the account 0x77e4f140 at this block
    {"call": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "fn": "admin()(address)", "is": "0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9"}
    found: 0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9
- [ok] admin-code: the admin account holds no code
    {"code": "0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin-nonce: the admin account has sent 340 transactions
    {"nonce": "0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9", "is": 340}
    found: 340
- [ok] slot-admin: slot 1 holds the admin address
    {"storage": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "slot": "0x1", "is": "0x00000000000000000000000077e4f140c21c50efdd763a9c0da17785ec9ddeb9"}
    found: 0x00000000000000000000000077e4f140c21c50efdd763a9c0da17785ec9ddeb9
- [ok] erc721a-slots: ERC721A declares implementation_ and admin in slots 0 and 1
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [936, 937], "has": "address implementation_; address public admin; //Lame requirement from opensea"}
    found: Commoners.sol lines 936-937: address implementation_; address public admin; //Lame requirement from opensea
- [ok] contract-name: the implementation is the Commoners contract
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "line": 1550, "has": "contract Commoners is ERC721A {"}
    found: Commoners.sol lines 1550-1550: contract Commoners is ERC721A {
- [ok] sale-guard: whitelistMint only runs while saleStatus is 1
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "line": 1779, "has": "require(saleStatus == 1, \"wl is not active\");"}
    found: Commoners.sol lines 1779-1779: require(saleStatus == 1, "wl is not active");
- [ok] whitelist: whitelistMint requires a signature that isValidSignature accepts
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "line": 1781, "has": "require(isValidSignature(msg.sender, signature), \"invalid signature\");"}
    found: Commoners.sol lines 1781-1781: require(isValidSignature(msg.sender, signature), "invalid signature");
- [ok] sig-check: isValidSignature recovers an ECDSA signer and checks the stored auth set
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [1790, 1794], "has": "address signer_ = hash.toEthSignedMessageHash().recover(signature); return auth[signer_];"}
    found: Commoners.sol lines 1790-1794: function isValidSignature(address user, bytes memory signature) internal view returns (bool) { bytes32 hash = keccak256(
- [ok] ecdsa: recovery calls ecrecover and treats an empty result as an invalid signature
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [376, 379], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: Commoners.sol lines 376-379: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] recover-revert: ECDSA.recover reverts when recovery returns an invalid signature
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [305, 309], "has": "(address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered;"}
    found: Commoners.sol lines 305-309: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverErro
- [ok] throw-error: an empty recovery reverts with ECDSA: invalid signature
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [229, 230], "has": "} else if (error == RecoverError.InvalidSignature) { revert(\"ECDSA: invalid signature\");"}
    found: Commoners.sol lines 229-230: } else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");
- [ok] auth-set: setAuth lets the admin add or remove any signer
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [1736, 1739], "has": "function setAuth(address add, bool isAuth) external { require(msg.sender == admin); auth[add] = isAuth; }"}
    found: Commoners.sol lines 1736-1739: function setAuth(address add, bool isAuth) external { require(msg.sender == admin); auth[add] = isAuth; }
- [ok] init: initialize is admin-only and runs once
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [1639, 1642], "has": "function initialize(address dogewood_, address treat_, address vrf_) public { require(msg.sender == admin, \"not admin\"); require(initialized == false, \"already initialized\"); initialized = true;"}
    found: Commoners.sol lines 1639-1642: function initialize(address dogewood_, address treat_, address vrf_) public { require(msg.sender == admin, "not admin");
- [ok] init-auth: initialize adds the admin to the signer set
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "line": 1649, "has": "auth[msg.sender] = true;"}
    found: Commoners.sol lines 1649-1649: auth[msg.sender] = true;
- [ok] sale-set: the admin can change the sale status
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [1696, 1699], "has": "function setSaleStatus(uint8 status_) public { require(msg.sender == admin, \"not admin\"); saleStatus = status_; }"}
    found: Commoners.sol lines 1696-1699: function setSaleStatus(uint8 status_) public { require(msg.sender == admin, "not admin"); saleStatus = status_; }
- [ok] init-off: the contract is not initialized at this block
    {"call": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "fn": "initialized()(bool)", "is": false}
    found: False
- [ok] sale-off: saleStatus is 0 at this block
    {"call": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "fn": "saleStatus()(uint8)", "is": 0}
    found: 0
- [ok] wl-off: whitelistMint reverts with wl is not active at this block
    {"call": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "fn": "whitelistMint(uint8,bytes)", "args": [1, "0x"], "reverts_with": "wl is not active"}
    found: reverted (eth_call: {'message': 'execution reverted: wl is not active', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000)
- [ok] auth-admin: the admin is not in the stored signer set at this block
    {"call": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "fn": "auth(address)(bool)", "args": ["0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9"], "is": false}
    found: False
- [ok] no-1271: the ERC-1271 selector 0x1626ba7e is absent from the implementation code
    {"bytecode": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "has": "1626ba7e", "absent": true}
    found: absent in 20,832 bytes
