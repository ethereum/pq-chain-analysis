# The author proposes: not-affected

The only signature check (ecrecover in invest, line 291) runs behind icoIsActive, which requires now to fall between startDate and startDate + duration. Both are compile-time constants (1510658471 and 14 days, lines 220 and 222), so the window ended on 2017-11-28 and no function can move it; the block's timestamp at 26,438,999 is 1794969479, far past it. changeSigner can replace the signer, but nothing can reopen invest, so a signer moving to real code breaks nothing. The other signer-gated functions (investInBTC, wireInvestInUSD) check msg.sender directly, not a signature, and are behind the same closed window.

# The author's checks, as run

- [ok] ecrecover: invest recovers the signer of the price hash; this is the only ecrecover in the source
    {"source": "0x151c1a89471ebe9b39dc1fb3f625b7f6252d82e5", "file": "TokenboxToken.sol", "line": 291, "has": "require(ecrecover(hash, v, r, s) == signer);"}
    found: TokenboxToken.sol lines 291-291: require(ecrecover(hash, v, r, s) == signer);
- [ok] window: icoIsActive allows calls only between startDate and startDate + duration
    {"source": "0x151c1a89471ebe9b39dc1fb3f625b7f6252d82e5", "file": "TokenboxToken.sol", "lines": [266, 267], "has": "require(now >= startDate && now < startDate + duration);"}
    found: TokenboxToken.sol lines 266-267: modifier icoIsActive { require(now >= startDate && now < startDate + duration);
- [ok] start-const: startDate is a compile-time constant no function can change
    {"source": "0x151c1a89471ebe9b39dc1fb3f625b7f6252d82e5", "file": "TokenboxToken.sol", "line": 220, "has": "uint256 constant public startDate = 1510658471;"}
    found: TokenboxToken.sol lines 220-220: uint256 constant public startDate = 1510658471;
- [ok] duration-const: duration is a compile-time constant of 14 days
    {"source": "0x151c1a89471ebe9b39dc1fb3f625b7f6252d82e5", "file": "TokenboxToken.sol", "line": 222, "has": "uint256 constant public duration = 14 days;"}
    found: TokenboxToken.sol lines 222-222: uint256 constant public duration = 14 days;
- [ok] start-call: the deployed code returns startDate 1510658471 (2017-11-14)
    {"call": "0x151c1a89471ebe9b39dc1fb3f625b7f6252d82e5", "fn": "startDate()(uint256)", "args": [], "is": "1510658471"}
    found: 1510658471
- [ok] duration-call: the deployed code returns a duration of 1,209,600 seconds (14 days)
    {"call": "0x151c1a89471ebe9b39dc1fb3f625b7f6252d82e5", "fn": "duration()(uint256)", "args": [], "is": "1209600"}
    found: 1209600
- [ok] now: the timestamp at the block is 1794969479, long after startDate + duration (1511868071)
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getCurrentBlockTimestamp()(uint256)", "args": [], "is": "1794969479"}
    found: 1794969479
- [ok] btc-gate: investInBTC sits behind the same closed window
    {"source": "0x151c1a89471ebe9b39dc1fb3f625b7f6252d82e5", "file": "TokenboxToken.sol", "lines": [316, 319], "has": "icoIsActive"}
    found: TokenboxToken.sol lines 316-319: function investInBTC(address investor, uint256 tokenPriceInPicoUsd, uint256 investedInSatoshi, string btcAddress, uint25
- [ok] direct-caller: the other signer-gated functions check the caller directly, not a signature
    {"source": "0x151c1a89471ebe9b39dc1fb3f625b7f6252d82e5", "file": "TokenboxToken.sol", "line": 277, "has": "require((msg.sender == owner) || (msg.sender == signer));"}
    found: TokenboxToken.sol lines 277-277: require((msg.sender == owner) || (msg.sender == signer));
