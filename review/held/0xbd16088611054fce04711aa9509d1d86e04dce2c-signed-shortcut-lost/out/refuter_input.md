# The author proposes: not-affected

The factory at this address never verifies a signature. Its functions deploy a vault's NegativeYieldToken and PerpetualYieldToken pair with CREATE2, compute the pairs' addresses, let its owner set the protocol fee, and pass ownership. The permit functions the claim names are part of the token contracts this factory deploys, each running at its own address; none of that code is in this contract.

Questions:
- The token pairs this factory has deployed run the source file's token code, with the permit, at their own addresses; whether the study flagged any of those token addresses under the permit issues, I could not see from this row.

# The author's checks, as run

- [ok] inherit: the deployed contract inherits only the ownership base, so the token and permit code of the same source file is not part of this contract
    {"source": "0xbd16088611054fce04711aa9509d1d86e04dce2c", "file": "Factory.sol", "line": 2577, "has": "contract Factory is BoringOwnable {"}
    found: Factory.sol lines 2577-2577: contract Factory is BoringOwnable {
- [ok] actions: the factory's one user action creates a vault's two token contracts with CREATE2 and emits an event; it recovers no address
    {"source": "0xbd16088611054fce04711aa9509d1d86e04dce2c", "file": "Factory.sol", "lines": [2639, 2651], "has": "nyt = new NegativeYieldToken{salt: bytes32(0)}(gate, vault); pyt = new PerpetualYieldToken{salt: bytes32(0)}(gate, vault);"}
    found: Factory.sol lines 2639-2651: function deployYieldTokenPair(Gate gate, address vault) public virtual returns (NegativeYieldToken nyt, PerpetualYieldTo
- [ok] feesetter: the only other state-changing function sets the protocol fee, and only the contract's owner can call it
    {"source": "0xbd16088611054fce04711aa9509d1d86e04dce2c", "file": "Factory.sol", "lines": [2694, 2697], "has": "external virtual onlyOwner"}
    found: Factory.sol lines 2694-2697: function ownerSetProtocolFee(ProtocolFeeInfo calldata protocolFeeInfo_) external virtual onlyOwner
- [ok] permit-home: the permit the claim names sits inside the source file's ERC20 base contract, not in the Factory: it recovers a signer with ecrecover
    {"source": "0xbd16088611054fce04711aa9509d1d86e04dce2c", "file": "Factory.sol", "lines": [81, 203], "has": "address recoveredAddress = ecrecover("}
    found: Factory.sol lines 81-203: abstract contract ERC20 { /*////////////////////////////////////////////////////////////// EVENTS //////////////////////
- [ok] permit-base: the token contracts' shared base inherits the ERC20 contract that holds the permit
    {"source": "0xbd16088611054fce04711aa9509d1d86e04dce2c", "file": "Factory.sol", "line": 1008, "has": "contract BaseERC20 is ERC20 {"}
    found: Factory.sol lines 1008-1008: contract BaseERC20 is ERC20 {
- [ok] token-inherit: both token contracts the factory deploys inherit that base, so the permit runs at the tokens' addresses, not here
    {"source": "0xbd16088611054fce04711aa9509d1d86e04dce2c", "file": "Factory.sol", "lines": [1060, 1078], "has": "contract PerpetualYieldToken is BaseERC20 {"}
    found: Factory.sol lines 1060-1078: contract NegativeYieldToken is BaseERC20 { /// ----------------------------------------------------------------------- /
- [ok] code: contract code of 14,815 bytes runs at the address
    {"code": "0xbd16088611054fce04711aa9509d1d86e04dce2c", "is": "contract", "bytes": 14815}
    found: contract, 14,815 bytes
- [ok] feeinfo: the deployed code is this factory: its own fee getter answers with the stored fee and recipient
    {"call": "0xbd16088611054fce04711aa9509d1d86e04dce2c", "fn": "protocolFeeInfo()(uint8,address)", "is": [100, "0x9a8fee232dcf73060af348a1b62cdb0a19852d13"]}
    found: 100, 0x9a8fee232dcf73060af348a1b62cdb0a19852d13
- [ok] owner-call: the owner that can call the fee setter is set at the block: 0x9a8fee232dcf73060af348a1b62cdb0a19852d13
    {"call": "0xbd16088611054fce04711aa9509d1d86e04dce2c", "fn": "owner()(address)", "is": "0x9a8fee232dcf73060af348a1b62cdb0a19852d13"}
    found: 0x9a8fee232dcf73060af348a1b62cdb0a19852d13
- [ok] deployed-pairs: the factory has itself created contracts (a contract's nonce grows by one for each contract it creates): the token pairs with the permits exist at their own addresses
    {"nonce": "0xbd16088611054fce04711aa9509d1d86e04dce2c", "min": 2}
    found: 31
