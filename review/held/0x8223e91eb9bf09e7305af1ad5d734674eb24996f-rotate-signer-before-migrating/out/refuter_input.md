# The author proposes: not-affected

This address is an implementation contract that was never initialized at its own address: admin() is the zero address, initialized() is false, saleStatus() is 0 and it holds no ETH. initialize, setAuth, setSaleStatus and transferOwnership all require msg.sender == admin, which the zero admin makes impossible, so no authorised signer can ever be set and the sale can never open. whitelistMint, which recovers a signer through isValidSignature and checks auth[signer_], reverts "wl is not active" at this address and can never accept a signature here. The code runs at the proxy 0xe05b7f16e5a8b5fbbf9998214616783909ee578e, whose implementation slot names this address; that proxy is its own row.

# The author's checks, as run

- [ok] code: the address holds contract code, 20,832 bytes
    {"code": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "is": "contract", "bytes": 20832}
    found: contract, 20,832 bytes
- [ok] admin-zero: admin is the zero address
    {"call": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "fn": "admin()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] init-false: the contract was never initialized
    {"call": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "fn": "initialized()(bool)", "is": false}
    found: False
- [ok] sale-zero: the sale status is 0, so the whitelist sale is not active
    {"call": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "fn": "saleStatus()(uint8)", "is": 0}
    found: 0
- [ok] eth-zero: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8223e91eb9bf09e7305af1ad5d734674eb24996f"], "is": 0}
    found: 0
- [ok] init-revert: a caller other than the zero admin cannot initialize
    {"call": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "fn": "initialize(address,address,address)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x0000000000000000000000000000000000000003"], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "not admin"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: not admin', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000)
- [ok] setauth-revert: a caller other than the zero admin cannot add an authorised signer
    {"call": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "fn": "setAuth(address,bool)", "args": ["0x1111111111111111111111111111111111111111", true], "from": "0x1111111111111111111111111111111111111111", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] setsale-revert: a caller other than the zero admin cannot open the sale
    {"call": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "fn": "setSaleStatus(uint8)", "args": [1], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "not admin"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: not admin', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000)
- [ok] wl-revert: whitelistMint reverts before the signature check because the sale is not active
    {"call": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "fn": "whitelistMint(uint8,bytes)", "args": [1, "0x"], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "wl is not active"}
    found: reverted (eth_call: {'message': 'execution reverted: wl is not active', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000)
- [ok] src-init: initialize is gated on msg.sender == admin
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "line": 1640, "has": "require(msg.sender == admin, \"not admin\");"}
    found: Commoners.sol lines 1640-1640: require(msg.sender == admin, "not admin");
- [ok] src-auth-init: initialize is one of the two writers of auth
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "line": 1649, "has": "auth[msg.sender] = true;"}
    found: Commoners.sol lines 1649-1649: auth[msg.sender] = true;
- [ok] src-setauth: setAuth writes auth only after requiring msg.sender == admin
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [1736, 1738], "has": "function setAuth(address add, bool isAuth) external { require(msg.sender == admin); auth[add] = isAuth;"}
    found: Commoners.sol lines 1736-1738: function setAuth(address add, bool isAuth) external { require(msg.sender == admin); auth[add] = isAuth;
- [ok] src-owner: only the admin can replace the admin
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [1741, 1744], "has": "function transferOwnership(address newOwner) external { require(msg.sender == admin); admin = newOwner; }"}
    found: Commoners.sol lines 1741-1744: function transferOwnership(address newOwner) external { require(msg.sender == admin); admin = newOwner; }
- [ok] src-sale: only the admin can change the sale status
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [1696, 1698], "has": "function setSaleStatus(uint8 status_) public { require(msg.sender == admin, \"not admin\"); saleStatus = status_;"}
    found: Commoners.sol lines 1696-1698: function setSaleStatus(uint8 status_) public { require(msg.sender == admin, "not admin"); saleStatus = status_;
- [ok] src-wl: whitelistMint requires an active sale and a valid signature
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [1778, 1781], "has": "function whitelistMint(uint8 quantity_, bytes memory signature) external payable noCheaters { require(saleStatus == 1, \"wl is not active\"); require(quantity_ > 0, \"empty quantity\"); require(isValidSignature(msg.sender, signature), \"invalid signature\");"}
    found: Commoners.sol lines 1778-1781: function whitelistMint(uint8 quantity_, bytes memory signature) external payable noCheaters { require(saleStatus == 1, "
- [ok] src-isvalid: the signature check recovers an ECDSA signer and returns whether auth[signer_] is set
    {"source": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f", "file": "Commoners.sol", "lines": [1790, 1793], "has": "function isValidSignature(address user, bytes memory signature) internal view returns (bool) { bytes32 hash = keccak256(abi.encodePacked(\"whitelist\", user)); address signer_ = hash.toEthSignedMessageHash().recover(signature); return auth[signer_];"}
    found: Commoners.sol lines 1790-1793: function isValidSignature(address user, bytes memory signature) internal view returns (bool) { bytes32 hash = keccak256(
- [ok] copy-slot: the proxy 0xe05b7f16e5a8b5fbbf9998214616783909ee578e holds this address in its implementation slot: it runs this code with its own state
    {"storage": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "slot": "0x0", "is": "0x0000000000000000000000008223e91eb9bf09e7305af1ad5d734674eb24996f"}
    found: 0x0000000000000000000000008223e91eb9bf09e7305af1ad5d734674eb24996f
- [ok] copy-impl: the proxy's implementation() returns this address
    {"call": "0xe05b7f16e5a8b5fbbf9998214616783909ee578e", "fn": "implementation()(address)", "is": "0x8223e91eb9bf09e7305af1ad5d734674eb24996f"}
    found: 0x8223e91eb9bf09e7305af1ad5d734674eb24996f
