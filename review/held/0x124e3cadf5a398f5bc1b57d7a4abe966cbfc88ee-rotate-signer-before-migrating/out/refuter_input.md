# The author proposes: not-affected

The only signature check is in mintWhitelist, which requires the block time to fall in the whitelist window. That window ends at 1662256800 (2022-09-04), a value fixed as immutable at deployment; the block time at 26,438,999 is 1794969479, and the contract is not upgradeable, so no function or key can reopen the signed path.

# The author's checks, as run

- [ok] ecrecover: mintWhitelist is the function that recovers a signature and compares it with cSigner
    {"source": "0x124e3cadf5a398f5bc1b57d7a4abe966cbfc88ee", "file": "contracts/Yokai.sol", "lines": [126, 154], "has": "ecrecover("}
    found: contracts/Yokai.sol lines 126-154: function mintWhitelist( bytes32 r, bytes32 s, uint8 v, uint256 maxAmount, uint256 n ) public payable isCorrectPayment(wh
- [ok] window: mintWhitelist's modifier requires the block time to be no later than whitelistEndTime
    {"source": "0x124e3cadf5a398f5bc1b57d7a4abe966cbfc88ee", "file": "contracts/Yokai.sol", "lines": [92, 98], "has": "block.timestamp <= whitelistEndTime"}
    found: contracts/Yokai.sol lines 92-98: modifier checkWhitelistTime() { require( block.timestamp >= whitelistStartTime && block.timestamp <= whitelistEndTime, "
- [ok] endtime-immutable: the whitelist end time is immutable, set at deployment with no setter
    {"source": "0x124e3cadf5a398f5bc1b57d7a4abe966cbfc88ee", "file": "contracts/Yokai.sol", "line": 31, "has": "uint256 public immutable whitelistEndTime = 1662256800;"}
    found: contracts/Yokai.sol lines 31-31: uint256 public immutable whitelistEndTime = 1662256800; // 2022-09-04 10:00:00 GMT+8
- [ok] endtime: the whitelist window ended at 1662256800 (2022-09-04)
    {"call": "0x124e3cadf5a398f5bc1b57d7a4abe966cbfc88ee", "fn": "whitelistEndTime()(uint256)", "is": "1662256800"}
    found: 1662256800
- [ok] now: the block time at the pinned block is long past the whitelist end
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getCurrentBlockTimestamp()(uint256)", "is": "1794969479"}
    found: 1794969479
