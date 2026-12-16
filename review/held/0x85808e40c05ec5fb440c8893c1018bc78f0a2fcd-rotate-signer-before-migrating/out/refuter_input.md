# The author proposes: not-affected

The only read of verifiedSigner is the comparison in _validSignature, which is called from mintFree; mintFree is internal and mint calls it only while the free-mint zone is open. At block 26,438,999 the zone is closed: totalSupply is 1,159 and reservedSupply is 0, so their difference is 1,159 against a FREE_RESERVE of 1,111. The two counters are only ever incremented (mint adds to totalSupply; reserveTurtles adds one to each; the only function with burn in its name only sets a flag), and the code has no burn(uint256) function, so the difference cannot fall below 1,111 again. setVerifiedSigner can still replace the key, but no reachable code reads it.

# The author's checks, as run

- [ok] zone: the free-mint zone is closed at block 26,438,999
    {"call": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "fn": "freebiesAvailable()(bool)", "is": false}
    found: False
- [ok] supply: totalSupply is 1,159 at the block
    {"call": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "fn": "totalSupply()(uint256)", "is": 1159}
    found: 1159
- [ok] reserved: reservedSupply is 0 at the block
    {"call": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "fn": "reservedSupply()(uint256)", "is": 0}
    found: 0
- [ok] reserve-const: FREE_RESERVE is 1,111
    {"call": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "fn": "FREE_RESERVE()(uint256)", "is": 1111}
    found: 1111
- [ok] zone-rule: the free-mint zone is open only while totalSupply minus reservedSupply is below 1,111
    {"source": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "file": "contracts/TurtleVerse.sol", "lines": [225, 227], "has": "return (totalSupply - reservedSupply) < FREE_RESERVE;"}
    found: contracts/TurtleVerse.sol lines 225-227: function _freebieZone() internal view returns (bool) { return (totalSupply - reservedSupply) < FREE_RESERVE; }
- [ok] mint-branch: mint calls the signed path only inside the free-mint zone; otherwise it sells at cost without a signature
    {"source": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "file": "contracts/TurtleVerse.sol", "lines": [116, 123], "has": "if (_freebieZone()) { mintFree(turtles, signature); } else { mintAtCost(turtles); }"}
    found: contracts/TurtleVerse.sol lines 116-123: function mint(uint256 turtles, bytes calldata signature) external payable nonReentrant { _notPausedOrTerminated(); if (_
- [ok] mintfree: mintFree is internal and its only call site is mint
    {"source": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "file": "contracts/TurtleVerse.sol", "lines": [125, 132], "has": "function mintFree(uint256 turtles, bytes calldata signature) internal"}
    found: contracts/TurtleVerse.sol lines 125-132: function mintFree(uint256 turtles, bytes calldata signature) internal { require(turtles >= 1 && turtles <= PURCHASE_LIMI
- [ok] signed: the recovered address is compared with the stored verifiedSigner
    {"source": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "file": "contracts/TurtleVerse.sol", "lines": [238, 252], "has": "hash.recover(signature) == verifiedSigner"}
    found: contracts/TurtleVerse.sol lines 238-252: function _validSignature(address account, bytes calldata signature) internal view { bytes32 hash = keccak256( abi.encode
- [ok] increments: the only writes to totalSupply and reservedSupply are increments: mint adds to totalSupply and reserveTurtles adds one to each
    {"source": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "file": "contracts/TurtleVerse.sol", "lines": [211, 223], "has": "totalSupply += qt; } function _mintOwner(address to) internal { reservedSupply += 1; totalSupply += 1;"}
    found: contracts/TurtleVerse.sol lines 211-223: function _mintPublic(address to, uint256 qt) internal { for (uint256 t = 0; t < qt; t++) { _safeMint(to, PRIVATE_RESERVE
- [ok] no-burn: the code has no external burn function
    {"selector": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "fn": "burn(uint256)", "absent": true}
    found: 0x42966c68 absent
- [ok] burnunminted: burnUnminted only sets the terminated flag and changes no supply counter
    {"source": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "file": "contracts/TurtleVerse.sol", "lines": [80, 84], "has": "function burnUnminted() external { requireOnlyOwner(); terminated = true;"}
    found: contracts/TurtleVerse.sol lines 80-84: function burnUnminted() external { requireOnlyOwner(); terminated = true; emit UnmintedTurtlesBurned(); }
- [ok] setter: the owner can still replace verifiedSigner through setVerifiedSigner
    {"source": "0x85808e40c05ec5fb440c8893c1018bc78f0a2fcd", "file": "contracts/TurtleVerse.sol", "lines": [67, 71], "has": "verifiedSigner = signer;"}
    found: contracts/TurtleVerse.sol lines 67-71: function setVerifiedSigner(address signer) external { requireOnlyOwner(); require(signer != address(0), "Cannot set zero
