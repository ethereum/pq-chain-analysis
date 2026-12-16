# The author proposes: not-affected

HeartV7 at this address is a retired implementation contract that was never set up at its own address. Its constructor carries the initializer modifier, so the initializer flag is already set and initialize reverts as already initialized; owner() and heartGarden() are the zero address and the private signer slot (0x7a) is zero. isValidSignature compares the ECDSA recovery with signer: with signer zero a valid signature returns no magic value, and ECDSA.recover reverts on a zero recovery. The only function that writes signer is the keeper-only bondAssetBySig, which sets it to the contributor for the duration of the call and clears it afterwards; setHeartConfigParam writes only tradeSlippage and minAmounts. The controller's Heart proxy 0x51e6775b7be2ea1d20ca02cfeeb04453366e72c8 used this address at block 15,021,969 and runs a different implementation (0xb0d57b1ee0c852092e7c2dcae4dbb108262776a9) at the block, and this address holds no ETH or priced tokens. The study's runs table lists no proxy, copy, delegate or 7702 account running this code at the block. No stored signer key exists here and the code is not in use on its own, so not affected.

# The author's checks, as run

- [ok] code: the address holds the 24,559-byte HeartV7 contract code at the block
    {"code": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "is": "contract", "bytes": 24559}
    found: contract, 24,559 bytes
- [ok] init-slot: the Initializable flags in slot 0 hold _initialized true (set by the constructor) and _initializing false
    {"storage": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "slot": "0x0", "is": "0x1"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] init-reverts: initialize reverts as already initialized, so owner and the initial settings cannot be set here
    {"call": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "fn": "initialize(uint256[])", "args": [[1000000000000000000]], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] owner-zero: owner() is the zero address at the block
    {"call": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] heartgarden-zero: heartGarden() is the zero address at the block
    {"call": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "fn": "heartGarden()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer-zero: the private EIP-1271 signer slot (0x7a, read by isValidSignature in the runtime code) is zero at the block
    {"storage": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "slot": "0x7a", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] sig-invalid: a valid ECDSA signature from another address returns no magic value because signer is zero
    {"call": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000001", "0x6673ffad2147741f04772b6f921f0ba6af0c1e77fc439e65c36dedf4092e88984c1a971652e0ada880120ef8025e709fff2080c4a39aae068d12eed009b68c891c"], "is": "0x00000000"}
    found: 0x00000000
- [ok] eth-zero: the address holds 0 ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x90bdbb48597bf9f66fe4469904387e2fdb821fe2"], "is": 0}
    found: 0
- [ok] babl-zero: the address holds 0 BABL at the block
    {"call": "0xF4Dc48D260C93ad6a96c5Ce563E70CA578987c74", "fn": "balanceOf(address)(uint256)", "args": ["0x90bdbb48597bf9f66fe4469904387e2fdb821fe2"], "is": 0}
    found: 0
- [ok] weth-zero: the address holds 0 WETH at the block
    {"call": "0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2", "fn": "balanceOf(address)(uint256)", "args": ["0x90bdbb48597bf9f66fe4469904387e2fdb821fe2"], "is": 0}
    found: 0
- [ok] dai-zero: the address holds 0 DAI at the block
    {"call": "0x6B175474E89094C44Da98b954EedeAC495271d0F", "fn": "balanceOf(address)(uint256)", "args": ["0x90bdbb48597bf9f66fe4469904387e2fdb821fe2"], "is": 0}
    found: 0
- [ok] source-ctor: the constructor carries the one-time initializer modifier
    {"source": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "file": "contracts/Heart.sol", "line": 198, "has": "constructor(IBabController _controller, IGovernor _governor) initializer {"}
    found: contracts/Heart.sol lines 198-198: constructor(IBabController _controller, IGovernor _governor) initializer {
- [ok] source-init-flag: the initializer modifier sets the initialized flag when it runs in the constructor
    {"source": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "file": "@openzeppelin/contracts-upgradeable/proxy/Initializable.sol", "line": 41, "has": "_initialized = true;"}
    found: @openzeppelin/contracts-upgradeable/proxy/Initializable.sol lines 41-41: _initialized = true;
- [ok] source-init-require: once the flag is set, the initializer modifier reverts outside the constructor
    {"source": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "file": "@openzeppelin/contracts-upgradeable/proxy/Initializable.sol", "line": 36, "has": "require(_initializing || _isConstructor() || !_initialized, \"Initializable: contract is already initialized\");"}
    found: @openzeppelin/contracts-upgradeable/proxy/Initializable.sol lines 36-36: require(_initializing || _isConstructor() || !_initialized, "Initializable: contract is already initialized");
- [ok] source-isvalid: isValidSignature returns the magic value only when the ECDSA recovery equals the stored signer
    {"source": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "file": "contracts/Heart.sol", "lines": [709, 712], "has": "return recovered == signer && recovered != address(0) ? this.isValidSignature.selector : bytes4(0);"}
    found: contracts/Heart.sol lines 709-712: function isValidSignature(bytes32 _hash, bytes memory _signature) public view override returns (bytes4 magicValue) { add
- [ok] source-ecdsa-zero: a recovery of the zero address reverts, so a zero signer can never match
    {"source": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "file": "@openzeppelin/contracts/cryptography/ECDSA.sol", "line": 68, "has": "require(signer != address(0), \"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/cryptography/ECDSA.sol lines 68-68: require(signer != address(0), "ECDSA: invalid signature");
- [ok] source-signer-set: bondAssetBySig sets signer to the contributor before calling the garden
    {"source": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "file": "contracts/Heart.sol", "line": 590, "has": "signer = _contributor;"}
    found: contracts/Heart.sol lines 590-590: signer = _contributor;
- [ok] source-signer-clear: bondAssetBySig clears signer before it returns
    {"source": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "file": "contracts/Heart.sol", "line": 607, "has": "signer = address(0);"}
    found: contracts/Heart.sol lines 607-607: signer = address(0);
- [ok] source-keeper: bondAssetBySig is restricted to a keeper of the controller
    {"source": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "file": "contracts/Heart.sol", "line": 566, "has": "_onlyKeeper();"}
    found: contracts/Heart.sol lines 566-566: _onlyKeeper();
- [ok] source-setconfig: setHeartConfigParam writes tradeSlippage and minAmounts, not signer
    {"source": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "file": "contracts/Heart.sol", "lines": [400, 410], "has": "minAmounts[_addressParam] = _param;"}
    found: contracts/Heart.sol lines 400-410: function setHeartConfigParam( uint8 _index, uint256 _param, address _addressParam ) external override { controller.onlyG
- [ok] controller-heart: the BabController's Heart is the proxy 0x51e6775b7be2ea1d20ca02cfeeb04453366e72c8
    {"call": "0xd4a5b5fcb561daf3adf86f8477555b92fba43b5f", "fn": "heart()(address)", "is": "0x51e6775b7be2ea1d20ca02cfeeb04453366e72c8"}
    found: 0x51e6775b7be2ea1d20ca02cfeeb04453366e72c8
- [ok] proxy-impl: the Heart proxy runs a different implementation at the block
    {"storage": "0x51e6775b7be2ea1d20ca02cfeeb04453366e72c8", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000b0d57b1ee0c852092e7c2dcae4dbb108262776a9"}
    found: 0x000000000000000000000000b0d57b1ee0c852092e7c2dcae4dbb108262776a9
- [ok] proxy-impl-then: the Heart proxy pointed to this address at block 15,021,969: it is a retired implementation
    {"storage": "0x51e6775b7be2ea1d20ca02cfeeb04453366e72c8", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 15021969, "is": "0x00000000000000000000000090bdbb48597bf9f66fe4469904387e2fdb821fe2"}
    found: 0x00000000000000000000000090bdbb48597bf9f66fe4469904387e2fdb821fe2
- [ok] controller-immutable: the runtime code embeds the BabController 0xd4a5b5fcb561daf3adf86f8477555b92fba43b5f as an immutable
    {"bytecode": "0x90bdbb48597bf9f66fe4469904387e2fdb821fe2", "has": "000000000000000000000000d4a5b5fcb561daf3adf86f8477555b92fba43b5f"}
    found: present in 24,559 bytes
