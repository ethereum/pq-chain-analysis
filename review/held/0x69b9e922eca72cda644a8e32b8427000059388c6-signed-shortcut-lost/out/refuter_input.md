# The author proposes: not-affected

This address is the verified UniswapPairOracle_USDT_WETH contract, a fixed-window Uniswap V2 price oracle. Its wrapper adds only a constructor; the UniswapPairOracle contract it inherits is owner- or timelock-gated setters for its owner, timelock, period, consult leniency and stale-consult flag, a public update() that records the pair's cumulative prices, a view consult() and public getters. No function takes a signature or recovers an address: the verified contract body has no ecrecover call and declares only these functions; the runtime code carries the oracle's update, consult, setOwner and pair selectors and none for permit, either ERC-1271 form or Governance's castVoteBySig; calls with those or an unknown selector revert. EIP-8151 changes only ecrecover's behaviour and cost, so nothing here changes. At block 26,438,999 the oracle reads the Uniswap V2 USDC/WETH pair 0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc (token0 USDC, token1 WETH), with PERIOD 3600, CONSULT_LENIENCY 120 and blockTimestampLast 1635725018 (2021-11-01).

# The author's checks, as run

- [ok] code: this address holds the verified oracle's runtime code, 4,963 bytes
    {"code": "0x69b9e922eca72cda644a8e32b8427000059388c6", "is": "contract", "bytes": 4963}
    found: contract, 4,963 bytes
- [ok] wrapper: the deployed contract is the oracle wrapper and adds only a constructor
    {"source": "0x69b9e922eca72cda644a8e32b8427000059388c6", "file": "UniswapPairOracle_USDT_WETH.sol", "lines": [8, 12], "has": "contract UniswapPairOracle_USDT_WETH is UniswapPairOracle { constructor(address factory, address tokenA, address tokenB, address owner_address, address timelock_address) UniswapPairOracle(factory, tokenA, tokenB, owner_address, timelock_address) public {} }"}
    found: UniswapPairOracle_USDT_WETH.sol lines 8-12: contract UniswapPairOracle_USDT_WETH is UniswapPairOracle { constructor(address factory, address tokenA, address tokenB,
- [ok] oracle-body: the whole verified contract is the oracle's setters, update, consult and getters, with no signature check
    {"source": "0x69b9e922eca72cda644a8e32b8427000059388c6", "file": "UniswapPairOracle.sol", "lines": [13, 114], "has": "contract UniswapPairOracle { using FixedPoint for *; address owner_address; address timelock_address; uint public PERIOD = 3600; // 1 hour TWAP (time-weighted average price) uint public CONSULT_LENIENCY = 120; // Used for being able to consult past the period end bool public ALLOW_STALE_CONSULTS = false; // If false, consult() will fail if the TWAP is stale IUniswapV2Pair public immutable pair; address public immutable token0; address public immutable token1; uint public price0CumulativeLast; uint public price1CumulativeLast; uint32 public blockTimestampLast; FixedPoint.uq112x112 public price0Average; FixedPoint.uq112x112 public price1Average; modifier onlyByOwnerOrGovernance() { require(msg.sender == owner_address || msg.sender == timelock_address, \"You are not an owner or the governance timelock\"); _; } constructor(address factory, address tokenA, address tokenB, address _owner_address, address _timelock_address) public { IUniswapV2Pair _pair = IUniswapV2Pair(UniswapV2Library.pairFor(factory, tokenA, tokenB)); pair = _pair; token0 = _pair.token0(); token1 = _pair.token1(); price0CumulativeLast = _pair.price0CumulativeLast(); // Fetch the current accumulated price value (1 / 0) price1CumulativeLast = _pair.price1CumulativeLast(); // Fetch the current accumulated price value (0 / 1) uint112 reserve0; uint112 reserve1; (reserve0, reserve1, blockTimestampLast) = _pair.getReserves(); require(reserve0 != 0 && reserve1 != 0, 'UniswapPairOracle: NO_RESERVES'); // Ensure that there's liquidity in the pair owner_address = _owner_address; timelock_address = _timelock_address; } function setOwner(address _owner_address) external onlyByOwnerOrGovernance { owner_address = _owner_address; } function setTimelock(address _timelock_address) external onlyByOwnerOrGovernance { timelock_address = _timelock_address; } function setPeriod(uint _period) external onlyByOwnerOrGovernance { PERIOD = _period; } function setConsultLeniency(uint _consult_leniency) external onlyByOwnerOrGovernance { CONSULT_LENIENCY = _consult_leniency; } function setAllowStaleConsults(bool _allow_stale_consults) external onlyByOwnerOrGovernance { ALLOW_STALE_CONSULTS = _allow_stale_consults; } // Check if update() can be called instead of wasting gas calling it function canUpdate() public view returns (bool) { uint32 blockTimestamp = UniswapV2OracleLibrary.currentBlockTimestamp(); uint32 timeElapsed = blockTimestamp - blockTimestampLast; // Overflow is desired return (timeElapsed >= PERIOD); } function update() external { (uint price0Cumulative, uint price1Cumulative, uint32 blockTimestamp) = UniswapV2OracleLibrary.currentCumulativePrices(address(pair)); uint32 timeElapsed = blockTimestamp - blockTimestampLast; // Overflow is desired // Ensure that at least one full period has passed since the last update require(timeElapsed >= PERIOD, 'UniswapPairOracle: PERIOD_NOT_ELAPSED'); // Overflow is desired, casting never truncates // Cumulative price is in (uq112x112 price * seconds) units so we simply wrap it after division by time elapsed price0Average = FixedPoint.uq112x112(uint224((price0Cumulative - price0CumulativeLast) / timeElapsed)); price1Average = FixedPoint.uq112x112(uint224((price1Cumulative - price1CumulativeLast) / timeElapsed)); price0CumulativeLast = price0Cumulative; price1CumulativeLast = price1Cumulative; blockTimestampLast = blockTimestamp; } // Note this will always return 0 before update has been called successfully for the first time. function consult(address token, uint amountIn) external view returns (uint amountOut) { uint32 blockTimestamp = UniswapV2OracleLibrary.currentBlockTimestamp(); uint32 timeElapsed = blockTimestamp - blockTimestampLast; // Overflow is desired // Ensure that the price is not stale require((timeElapsed < (PERIOD + CONSULT_LENIENCY)) || ALLOW_STALE_CONSULTS, 'UniswapPairOracle: PRICE_IS_STALE_NEED_TO_CALL_UPDATE'); if (token == token0) { amountOut = price0Average.mul(amountIn).decode144(); } else { require(token == token1, 'UniswapPairOracle: INVALID_TOKEN'); amountOut = price1Average.mul(amountIn).decode144(); } } }"}
    found: UniswapPairOracle.sol lines 13-114: contract UniswapPairOracle { using FixedPoint for *; address owner_address; address timelock_address; uint public PERIOD
- [ok] modifier: the setters are gated by msg.sender against the stored owner and timelock, not by a signature
    {"source": "0x69b9e922eca72cda644a8e32b8427000059388c6", "file": "UniswapPairOracle.sol", "lines": [33, 36], "has": "modifier onlyByOwnerOrGovernance() { require(msg.sender == owner_address || msg.sender == timelock_address, \"You are not an owner or the governance timelock\"); _; }"}
    found: UniswapPairOracle.sol lines 33-36: modifier onlyByOwnerOrGovernance() { require(msg.sender == owner_address || msg.sender == timelock_address, "You are not
- [ok] setters: the five setters change only the owner, timelock, period, leniency and stale flag
    {"source": "0x69b9e922eca72cda644a8e32b8427000059388c6", "file": "UniswapPairOracle.sol", "lines": [54, 72], "has": "function setOwner(address _owner_address) external onlyByOwnerOrGovernance { owner_address = _owner_address; } function setTimelock(address _timelock_address) external onlyByOwnerOrGovernance { timelock_address = _timelock_address; } function setPeriod(uint _period) external onlyByOwnerOrGovernance { PERIOD = _period; } function setConsultLeniency(uint _consult_leniency) external onlyByOwnerOrGovernance { CONSULT_LENIENCY = _consult_leniency; } function setAllowStaleConsults(bool _allow_stale_consults) external onlyByOwnerOrGovernance { ALLOW_STALE_CONSULTS = _allow_stale_consults; }"}
    found: UniswapPairOracle.sol lines 54-72: function setOwner(address _owner_address) external onlyByOwnerOrGovernance { owner_address = _owner_address; } function 
- [ok] update: update() takes no arguments and writes the pair's cumulative prices and averages
    {"source": "0x69b9e922eca72cda644a8e32b8427000059388c6", "file": "UniswapPairOracle.sol", "lines": [81, 97], "has": "function update() external { (uint price0Cumulative, uint price1Cumulative, uint32 blockTimestamp) = UniswapV2OracleLibrary.currentCumulativePrices(address(pair)); uint32 timeElapsed = blockTimestamp - blockTimestampLast; // Overflow is desired // Ensure that at least one full period has passed since the last update require(timeElapsed >= PERIOD, 'UniswapPairOracle: PERIOD_NOT_ELAPSED'); // Overflow is desired, casting never truncates // Cumulative price is in (uq112x112 price * seconds) units so we simply wrap it after division by time elapsed price0Average = FixedPoint.uq112x112(uint224((price0Cumulative - price0CumulativeLast) / timeElapsed)); price1Average = FixedPoint.uq112x112(uint224((price1Cumulative - price1CumulativeLast) / timeElapsed)); price0CumulativeLast = price0Cumulative; price1CumulativeLast = price1Cumulative; blockTimestampLast = blockTimestamp; }"}
    found: UniswapPairOracle.sol lines 81-97: function update() external { (uint price0Cumulative, uint price1Cumulative, uint32 blockTimestamp) = UniswapV2OracleLibr
- [ok] consult: consult(token, amountIn) is a view returning the stored average price
    {"source": "0x69b9e922eca72cda644a8e32b8427000059388c6", "file": "UniswapPairOracle.sol", "lines": [100, 113], "has": "function consult(address token, uint amountIn) external view returns (uint amountOut) { uint32 blockTimestamp = UniswapV2OracleLibrary.currentBlockTimestamp(); uint32 timeElapsed = blockTimestamp - blockTimestampLast; // Overflow is desired // Ensure that the price is not stale require((timeElapsed < (PERIOD + CONSULT_LENIENCY)) || ALLOW_STALE_CONSULTS, 'UniswapPairOracle: PRICE_IS_STALE_NEED_TO_CALL_UPDATE'); if (token == token0) { amountOut = price0Average.mul(amountIn).decode144(); } else { require(token == token1, 'UniswapPairOracle: INVALID_TOKEN'); amountOut = price1Average.mul(amountIn).decode144(); } }"}
    found: UniswapPairOracle.sol lines 100-113: function consult(address token, uint amountIn) external view returns (uint amountOut) { uint32 blockTimestamp = UniswapV
- [ok] oracle-lib: update's external calls are the pair's price0CumulativeLast, price1CumulativeLast and getReserves
    {"source": "0x69b9e922eca72cda644a8e32b8427000059388c6", "file": "UniswapV2OracleLibrary.sol", "lines": [17, 35], "has": "function currentCumulativePrices( address pair ) internal view returns (uint price0Cumulative, uint price1Cumulative, uint32 blockTimestamp) { blockTimestamp = currentBlockTimestamp(); price0Cumulative = IUniswapV2Pair(pair).price0CumulativeLast(); price1Cumulative = IUniswapV2Pair(pair).price1CumulativeLast(); // if time has elapsed since the last update on the pair, mock the accumulated price values (uint112 reserve0, uint112 reserve1, uint32 blockTimestampLast) = IUniswapV2Pair(pair).getReserves(); if (blockTimestampLast != blockTimestamp) { // subtraction overflow is desired uint32 timeElapsed = blockTimestamp - blockTimestampLast; // addition overflow is desired // counterfactual price0Cumulative += uint(FixedPoint.fraction(reserve1, reserve0)._x) * timeElapsed; // counterfactual price1Cumulative += uint(FixedPoint.fraction(reserve0, reserve1)._x) * timeElapsed; } }"}
    found: UniswapV2OracleLibrary.sol lines 17-35: function currentCumulativePrices( address pair ) internal view returns (uint price0Cumulative, uint price1Cumulative, ui
- [ok] pair: the oracle reads the Uniswap V2 USDC/WETH pair
    {"call": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "pair()(address)", "is": "0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc"}
    found: 0xb4e16d0168e52d35cacd2c6185b44281ec28c9dc
- [ok] token0: the oracle's token0 is USDC
    {"call": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "token0()(address)", "is": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"}
    found: 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
- [ok] token1: the oracle's token1 is WETH
    {"call": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "token1()(address)", "is": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"}
    found: 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2
- [ok] period: the oracle's window at the block is 3,600 seconds
    {"call": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "PERIOD()(uint256)", "is": 3600}
    found: 3600
- [ok] leniency: the oracle's consult leniency at the block is 120 seconds
    {"call": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "CONSULT_LENIENCY()(uint256)", "is": 120}
    found: 120
- [ok] lastupdate: the oracle's last recorded update timestamp is 1635725018
    {"call": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "blockTimestampLast()(uint32)", "is": 1635725018}
    found: 1635725018
- [ok] update-selector: the runtime code carries update(), the oracle's public price update
    {"selector": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "update()"}
    found: 0xa2e62045 present
- [ok] consult-selector: the runtime code carries consult(address,uint256), the oracle's price read
    {"selector": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "consult(address,uint256)"}
    found: 0x3ddac953 present
- [ok] setowner-selector: the runtime code carries setOwner(address), the owner setter
    {"selector": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "setOwner(address)"}
    found: 0x13af4035 present
- [ok] pair-selector: the runtime code carries pair(), the pair getter
    {"selector": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "pair()"}
    found: 0xa8aa1b31 present
- [ok] permit-selector: the EIP-2612 permit selector is absent from the runtime code
    {"selector": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "absent": true}
    found: 0xd505accf absent
- [ok] erc1271-selector: the ERC-1271 selector is absent from the runtime code
    {"selector": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] erc1271-legacy-selector: the legacy ERC-1271 selector is absent from the runtime code
    {"selector": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] castvote-selector: the Governance castVoteBySig selector is absent from the runtime code
    {"selector": "0x69b9e922eca72cda644a8e32b8427000059388c6", "fn": "castVoteBySig(uint256,bool,uint8,bytes32,bytes32)", "absent": true}
    found: 0x4634c61f absent
- [ok] permit-reverts: a call with permit's selector reverts: there is no signed entry point
    {"call": "0x69b9e922eca72cda644a8e32b8427000059388c6", "data": "0xd505accf", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] erc1271-reverts: a call with the ERC-1271 selector reverts: there is no signature check
    {"call": "0x69b9e922eca72cda644a8e32b8427000059388c6", "data": "0x1626ba7e", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] erc1271-legacy-reverts: a call with the legacy ERC-1271 selector reverts too
    {"call": "0x69b9e922eca72cda644a8e32b8427000059388c6", "data": "0x20c13b0b", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] castvote-reverts: a call with Governance's castVoteBySig selector reverts
    {"call": "0x69b9e922eca72cda644a8e32b8427000059388c6", "data": "0x4634c61f", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] unknown-reverts: the dispatcher has no fallback: an unknown selector reverts
    {"call": "0x69b9e922eca72cda644a8e32b8427000059388c6", "data": "0xdeadbeef", "reverts": true}
    found: reverted (eth_call: {'data': '0x', 'code': 3, 'message': 'execution reverted'})
