# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
DHPTSwap oracle signatures stop working if the oracle takes real code

Contract: DHPTSwap 0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#code)

Why this severity: The oracle's signatures stop if its account takes real code, and the owner can replace the key first.

What happens: DHPTSwap's oracle trades accept a price signed by the oracle key stored in the contract. The oracle key is unset and both oracle switches are off; the owner can set a key and enable them. If the oracle account takes real code its signatures stop recovering; an EIP-7702 delegation still works.

What the team can do: Set a new oracle key with setOracle before the oracle account takes real code; keep oracle trades off until then.

Evidence:
- The [verified source](https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#code) recovers each oracle price signature with ECDSA and accepts only the stored oracle key.
- [setOracle](https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#code) lets the owner, an account without code that sends transactions, set a new oracle key.
- The [oracle key](https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#readContract) is unset and both oracle switches read false.

# Sentences of What happens

- what-1: DHPTSwap's oracle trades accept a price signed by the oracle key stored in the contract.  (checks: oracle-var, sig1, sig2, entry-buy, entry-sell, entry-from, entry-swap)
- what-2: The oracle key is unset and both oracle switches are off; the owner can set a key and enable them.  (checks: oracle, buy-off, sell-off, owner, owner-eoa, owner-live, setoracle, enable)
- what-3: If the oracle account takes real code its signatures stop recovering; an EIP-7702 delegation still works.  (checks: sig1, sig2, ecrecover, signer-zero, spec)

# Other parts and their checks

- evidence-1: checks oracle-var, sig1, sig2, entry-buy, entry-sell, entry-from, entry-swap
- evidence-2: checks setoracle, onlyowner, owner, owner-eoa, owner-live
- evidence-3: checks oracle, buy-off, sell-off
- justification: checks sig1, ecrecover, signer-zero, spec, setoracle, owner, owner-eoa, owner-live
- action: checks setoracle, enable, owner, owner-eoa, owner-live, oracle, buy-off, sell-off
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] oracle-var: the oracle key is a storage variable in the contract
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "line": 743, "has": "address public oracle;"}
    found: DHPTSwap.sol lines 743-743: address public oracle;
- [ok] sig1: the buy and sell helpers accept only a signature that recovers to the stored oracle key
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "line": 1115, "has": "if (ECDSA.recover(ethHash, signature) == oracle) {"}
    found: DHPTSwap.sol lines 1115-1115: if (ECDSA.recover(ethHash, signature) == oracle) {
- [ok] sig2: the swap helper accepts only a signature that recovers to the stored oracle key
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "line": 1130, "has": "if (ECDSA.recover(ethHash, signature) == oracle) {"}
    found: DHPTSwap.sol lines 1130-1130: if (ECDSA.recover(ethHash, signature) == oracle) {
- [ok] entry-buy: oracleBuyDHPT requires a signature from the stored oracle key
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "line": 946, "has": "require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature), \"signature invalid\");"}
    found: DHPTSwap.sol lines 946-946: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature), "signature inva
- [ok] entry-sell: oracleSellDHPT requires a signature from the stored oracle key
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "line": 986, "has": "require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature), \"signature invalid\");"}
    found: DHPTSwap.sol lines 986-986: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature), "signature inva
- [ok] entry-from: oracleBuyDHPTFrom requires a signature from the stored oracle key
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "line": 1021, "has": "require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, susdAmount, signature), \"signature invalid\");"}
    found: DHPTSwap.sol lines 1021-1021: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, susdAmount, signature), "signature invalid");
- [ok] entry-swap: oracleSwapDHPT requires a signature from the stored oracle key
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "line": 1066, "has": "require(_isOracleSwapSigValid(msg.sender, blockNumber, poolAddressA, poolPriceA, poolAmountA, poolAddressB, poolPriceB, signature), \"signature invalid\");"}
    found: DHPTSwap.sol lines 1066-1066: require(_isOracleSwapSigValid(msg.sender, blockNumber, poolAddressA, poolPriceA, poolAmountA, poolAddressB, poolPriceB, 
- [ok] ecrecover: ECDSA.recover takes the signer from the ecrecover precompile
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "line": 700, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: DHPTSwap.sol lines 700-700: address signer = ecrecover(hash, v, r, s);
- [ok] signer-zero: an empty recovery result makes the signature check revert
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "line": 701, "has": "require(signer != address(0), \"ECDSA: invalid signature\");"}
    found: DHPTSwap.sol lines 701-701: require(signer != address(0), "ECDSA: invalid signature");
- [skip] spec: the pinned EIP text returns empty output for an account with real code, except an EIP-7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] setoracle: setOracle, onlyOwner, replaces the stored oracle key
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "lines": [1207, 1212], "has": "function setOracle(address _oracle)"}
    found: DHPTSwap.sol lines 1207-1212: function setOracle(address _oracle) public onlyOwner { oracle = _oracle; }
- [ok] enable: enableBuySell, onlyOwner, sets the oracle buy and sell switches
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "lines": [1247, 1255], "has": "function enableBuySell(bool _enableBuy, bool _enableSell, bool _enableOracleBuy, bool _enableOracleSell)"}
    found: DHPTSwap.sol lines 1247-1255: function enableBuySell(bool _enableBuy, bool _enableSell, bool _enableOracleBuy, bool _enableOracleSell) public onlyOwne
- [ok] onlyowner: onlyOwner accepts calls only from the stored owner
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "line": 608, "has": "require(_owner == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: DHPTSwap.sol lines 608-608: require(_owner == _msgSender(), "Ownable: caller is not the owner");
- [ok] oracle-disabled: each oracle trade function reverts while its switch is off
    {"source": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "file": "DHPTSwap.sol", "line": 1102, "has": "require(enableOracle, \"oracle disabled\");"}
    found: DHPTSwap.sol lines 1102-1102: require(enableOracle, "oracle disabled");
- [ok] oracle: the stored oracle key is unset at the block
    {"call": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "fn": "oracle()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] buy-off: oracle buying is switched off at the block
    {"call": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "fn": "enableOracleBuy()(bool)", "is": false}
    found: False
- [ok] sell-off: oracle selling is switched off at the block
    {"call": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "fn": "enableOracleSell()(bool)", "is": false}
    found: False
- [ok] owner: the owner that can call setOracle and enableBuySell
    {"call": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "fn": "owner()(address)", "is": "0x4f9dfef24e6c5109a7869981f3ffdd865c8546a5"}
    found: 0x4f9dfef24e6c5109a7869981f3ffdd865c8546a5
- [ok] owner-eoa: the owner account has no code at the block
    {"code": "0x4f9dfef24e6c5109a7869981f3ffdd865c8546a5", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-live: the owner account is live and can send transactions
    {"nonce": "0x4f9dfef24e6c5109a7869981f3ffdd865c8546a5", "min": 100}
    found: 719
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "has": "1626ba7e", "absent": true}
    found: absent in 19,374 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9", "has": "20c13b0b", "absent": true}
    found: absent in 19,374 bytes
