# The author proposes: not-affected

The only signature recovery is the discount check in mintDate, which compares the ECDSA signer with owner(). Every date path (mintDate, mintDonatedDate, reserveDate, releaseDate) requires checkDateAvailability, which returns false for every string because the stored status enum has only Reserved and Minted and the check excludes both. Calls from the live owner to reserveDate, releaseDate and mintDonatedDate revert with "Date is unavailable", and mintDate has the same require before minting. The code has no upgrade function, so no mint can succeed and no key can reopen the path; EIP-8151 changes nothing here.

# The author's checks, as run

- [ok] ecdsa: the only signature recovery compares the ECDSA signer with owner()
    {"source": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "file": "SaveTheDate.sol", "lines": [2135, 2139], "has": "return (owner() == ECDSA.recover(hash, tokenDate.pass));"}
    found: SaveTheDate.sol lines 2135-2139: function _validateDiscount(DateToMint calldata tokenDate) internal view returns (bool) { if (tokenDate.pass.length > 0) 
- [ok] discount-call: mintDate calls the discount check only for a random date
    {"source": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "file": "SaveTheDate.sol", "line": 2042, "has": "if (tokenDate.isRandom && !_communityExempt && _validateDiscount(tokenDate)) {"}
    found: SaveTheDate.sol lines 2042-2042: if (tokenDate.isRandom && !_communityExempt && _validateDiscount(tokenDate)) {
- [ok] availability: checkDateAvailability excludes both enum values of the stored date status
    {"source": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "file": "SaveTheDate.sol", "lines": [1995, 1996], "has": "return (mintedDates[tokenDate] != DateStatus.Reserved && mintedDates[tokenDate] != DateStatus.Minted);"}
    found: SaveTheDate.sol lines 1995-1996: function checkDateAvailability(string memory tokenDate) public view returns (bool) { return (mintedDates[tokenDate] != D
- [ok] status-enum: the stored date status enum has only Reserved and Minted
    {"source": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "file": "SaveTheDate.sol", "lines": [1815, 1818], "has": "enum DateStatus { Reserved, Minted }"}
    found: SaveTheDate.sol lines 1815-1818: enum DateStatus { Reserved, Minted }
- [ok] mint-gate: mintDate requires checkDateAvailability before minting
    {"source": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "file": "SaveTheDate.sol", "line": 2057, "has": "require(checkDateAvailability(_tokenDate), \"Date is unavailable\");"}
    found: SaveTheDate.sol lines 2057-2057: require(checkDateAvailability(_tokenDate), "Date is unavailable");
- [ok] avail-false: checkDateAvailability returns false for a valid date at the block
    {"call": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "fn": "checkDateAvailability(string)(bool)", "args": ["20200202"], "is": "false"}
    found: False
- [ok] minted-zero: an unset date reads 0, the Reserved enum value
    {"call": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "fn": "mintedDates(string)(uint8)", "args": ["20200202"], "is": "0"}
    found: 0
- [ok] reserve-reverts: reserveDate called by the owner reverts with Date is unavailable
    {"call": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "fn": "reserveDate((uint256,uint256,uint256,bool,bytes))", "args": [[2020, 2, 2, false, "0x"]], "from": "0x610402fC768F179712aA567d3fb0B2C99C4Dd335", "reverts_with": "Date is unavailable"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Date is unavailable', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
- [ok] release-reverts: releaseDate called by the owner reverts with Date is unavailable
    {"call": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "fn": "releaseDate((uint256,uint256,uint256,bool,bytes))", "args": [[2020, 2, 2, false, "0x"]], "from": "0x610402fC768F179712aA567d3fb0B2C99C4Dd335", "reverts_with": "Date is unavailable"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Date is unavailable', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
- [ok] donate-reverts: mintDonatedDate called by the owner reverts with Date is unavailable
    {"call": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "fn": "mintDonatedDate((uint256,uint256,uint256,bool,bytes),address)", "args": [[2020, 2, 2, false, "0x"], "0x610402fC768F179712aA567d3fb0B2C99C4Dd335"], "from": "0x610402fC768F179712aA567d3fb0B2C99C4Dd335", "reverts_with": "Date is unavailable"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Date is unavailable', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
- [ok] no-upgrade: the runtime code has no upgradeTo selector
    {"selector": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] owner: the owner key that signs discount passes is 0x610402fc768f179712aa567d3fb0b2c99c4dd335
    {"call": "0x8831e1cd90a9cec85848fdf3f4dcc3ca168da504", "fn": "owner()(address)", "is": "0x610402fc768f179712aa567d3fb0b2c99c4dd335"}
    found: 0x610402fc768f179712aa567d3fb0b2c99c4dd335
- [ok] owner-eoa: the owner account has no code at the block
    {"code": "0x610402fc768f179712aa567d3fb0b2c99c4dd335", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner is a live key that has sent at least 76 transactions
    {"nonce": "0x610402fc768f179712aa567d3fb0b2c99c4dd335", "min": 76}
    found: 76
