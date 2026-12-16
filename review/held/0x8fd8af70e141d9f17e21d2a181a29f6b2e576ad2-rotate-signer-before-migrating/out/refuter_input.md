# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
DHPTSwap: no oracle set; replace a later key before that account takes real code

Contract: DHPTSwap 0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#code)

Why this severity: Uninitialized and dormant; once set up, an oracle key whose account takes real code is refused until replaced.

What happens: DHPTSwap oracle trades accept ECDSA signatures from a stored oracle key the owner can replace. It is uninitialized: owner and oracle are unset, the oracle switches are off; anyone can call initialize. An oracle account with real code stops recovering until replaced; an EIP-7702 delegation works.

What the team can do: Call initialize, then replace the oracle key with setOracle before the oracle account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#code) recovers each oracle signature with ECDSA and accepts only the stored oracle key, with no ERC-1271 path.
- [setOracle](https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#code) is onlyOwner and replaces the oracle key; initialize is public and the contract was never initialized.
- At the block the [contract](https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#readContract) reports owner and oracle zero and both oracle switches false, and initialize succeeds from any caller.

# Sentences of What happens

- what-1: DHPTSwap oracle trades accept ECDSA signatures from a stored oracle key the owner can replace.  (checks: oracle-var, entry-buy, entry-sell, entry-from, entry-swap, sig-buy, sig-swap, ecrecover, setoracle, onlyowner, init-owner, init-open)
- what-2: It is uninitialized: owner and oracle are unset, the oracle switches are off; anyone can call initialize.  (checks: owner-zero, oracle-zero, buy-off, sell-off, init-open, init-fn, slot0, init-flag)
- what-3: An oracle account with real code stops recovering until replaced; an EIP-7702 delegation works.  (checks: sig-buy, sig-swap, ecrecover, signer-zero, setoracle, no-1271, no-1271-legacy, spec)

# Other parts and their checks

- evidence-1: checks entry-buy, entry-sell, entry-from, entry-swap, sig-buy, sig-swap, ecrecover, no-1271, no-1271-legacy
- evidence-2: checks setoracle, onlyowner, init-fn, init-open, slot0
- evidence-3: checks owner-zero, oracle-zero, buy-off, sell-off, init-open
- justification: checks sig-buy, sig-swap, ecrecover, signer-zero, setoracle, owner-zero, oracle-zero, init-open, spec
- action: checks init-open, init-fn, init-owner, init-set, setoracle, onlyowner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] code: the address holds the 19,262-byte DHPTSwap code
    {"code": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "is": "contract", "bytes": 19262}
    found: contract, 19,262 bytes
- [ok] eip1967: the EIP-1967 implementation slot is zero: this address is not a proxy
    {"storage": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgradeTo selector
    {"selector": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] slot0: the Initializable flag word at slot 0 is zero: initialize has never run
    {"storage": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "slot": 0, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-flag: Initializable keeps its initialized flag in storage
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 356, "has": "bool private initialized;"}
    found: DHPTSwap.sol lines 356-356: bool private initialized;
- [ok] init-open: initialize succeeds from an arbitrary caller at the block: the initializer is open
    {"call": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "fn": "initialize(address,address,address)()", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x0000000000000000000000000000000000000003"], "from": "0x0000000000000000000000000000000000000009", "is": []}
    found: 
- [ok] init-fn: initialize is public and guarded only by the initializer modifier
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 831, "has": "function initialize(IAddressResolver _addressResolver, address _factory, address _oracle) public initializer {"}
    found: DHPTSwap.sol lines 831-831: function initialize(IAddressResolver _addressResolver, address _factory, address _oracle) public initializer {
- [ok] init-set: initialize writes the stored oracle key from its argument
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "lines": [831, 843], "has": "oracle = _oracle;"}
    found: DHPTSwap.sol lines 831-843: function initialize(IAddressResolver _addressResolver, address _factory, address _oracle) public initializer { OwnableUp
- [ok] init-owner: the ownable initializer sets the caller as the owner
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "lines": [624, 631], "has": "_owner = msgSender;"}
    found: DHPTSwap.sol lines 624-631: function __Ownable_init_unchained() internal initializer { address msgSender = _msgSender(); _owner = msgSender; emit Ow
- [ok] owner-zero: owner() is the zero address at the block
    {"call": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] oracle-zero: oracle() is the zero address at the block
    {"call": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "fn": "oracle()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] buy-off: oracle buying is switched off at the block
    {"call": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "fn": "enableOracleBuy()(bool)", "is": false}
    found: False
- [ok] sell-off: oracle selling is switched off at the block
    {"call": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "fn": "enableOracleSell()(bool)", "is": false}
    found: False
- [ok] oracle-var: the oracle key is a storage variable in the contract
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 780, "has": "address public oracle;"}
    found: DHPTSwap.sol lines 780-780: address public oracle;
- [ok] entry-buy: oracleBuyDHPT requires a signature from the stored oracle key
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 983, "has": "require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature), \"signature invalid\");"}
    found: DHPTSwap.sol lines 983-983: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature), "signature inva
- [ok] entry-sell: oracleSellDHPT requires a signature from the stored oracle key
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 1023, "has": "require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature), \"signature invalid\");"}
    found: DHPTSwap.sol lines 1023-1023: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature), "signature inva
- [ok] entry-from: oracleBuyDHPTFrom requires a signature from the stored oracle key
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 1058, "has": "require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, susdAmount, signature), \"signature invalid\");"}
    found: DHPTSwap.sol lines 1058-1058: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, susdAmount, signature), "signature invalid");
- [ok] entry-swap: oracleSwapDHPT requires a signature from the stored oracle key
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 1103, "has": "require(_isOracleSwapSigValid(msg.sender, blockNumber, poolAddressA, poolPriceA, poolAmountA, poolAddressB, poolPriceB, signature), \"signature invalid\");"}
    found: DHPTSwap.sol lines 1103-1103: require(_isOracleSwapSigValid(msg.sender, blockNumber, poolAddressA, poolPriceA, poolAmountA, poolAddressB, poolPriceB, 
- [ok] sig-buy: the buy and sell signature helper accepts only a signature that recovers to the stored oracle key
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 1152, "has": "if (ECDSA.recover(ethHash, signature) == oracle) {"}
    found: DHPTSwap.sol lines 1152-1152: if (ECDSA.recover(ethHash, signature) == oracle) {
- [ok] sig-swap: the swap signature helper accepts only a signature that recovers to the stored oracle key
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 1167, "has": "if (ECDSA.recover(ethHash, signature) == oracle) {"}
    found: DHPTSwap.sol lines 1167-1167: if (ECDSA.recover(ethHash, signature) == oracle) {
- [ok] ecrecover: ECDSA.recover takes the signer from the ecrecover precompile
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 737, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: DHPTSwap.sol lines 737-737: address signer = ecrecover(hash, v, r, s);
- [ok] signer-zero: an empty recovery result makes the signature check revert
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 738, "has": "require(signer != address(0), \"ECDSA: invalid signature\");"}
    found: DHPTSwap.sol lines 738-738: require(signer != address(0), "ECDSA: invalid signature");
- [ok] setoracle: setOracle, onlyOwner, replaces the stored oracle key
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "lines": [1244, 1249], "has": "function setOracle(address _oracle)"}
    found: DHPTSwap.sol lines 1244-1249: function setOracle(address _oracle) public onlyOwner { oracle = _oracle; }
- [ok] onlyowner: onlyOwner accepts calls only from the stored owner
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "line": 645, "has": "require(_owner == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: DHPTSwap.sol lines 645-645: require(_owner == _msgSender(), "Ownable: caller is not the owner");
- [ok] enable-switches: enableBuySell, onlyOwner, sets the oracle buy and sell switches
    {"source": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "file": "DHPTSwap.sol", "lines": [1284, 1292], "has": "function enableBuySell(bool _enableBuy, bool _enableSell, bool _enableOracleBuy, bool _enableOracleSell)"}
    found: DHPTSwap.sol lines 1284-1292: function enableBuySell(bool _enableBuy, bool _enableSell, bool _enableOracleBuy, bool _enableOracleSell) public onlyOwne
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "has": "1626ba7e", "absent": true}
    found: absent in 19,262 bytes
- [ok] no-1271-legacy: the runtime code holds no legacy isValidSignature selector
    {"bytecode": "0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2", "has": "20c13b0b", "absent": true}
    found: absent in 19,262 bytes
- [skip] spec: the pinned EIP text returns empty output for an account with real code, except an EIP-7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
