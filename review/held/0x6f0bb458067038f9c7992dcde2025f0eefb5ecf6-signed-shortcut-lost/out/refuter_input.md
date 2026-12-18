# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
DDF holders whose accounts take real code lose signed delegated transfers

Contract: DDFImplementationV2 0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6#code)

Why this severity: Nothing breaks unless a holder moves to real code; the direct transfer path needs no signature.

What happens: DDF lets a whitelisted delegate move a holder's tokens on an ECDSA signature. A holder whose account takes real code loses it but can still call transfer; an EIP-7702 delegation works. The signed path is not active at the block: the token is paused, and its owner can unpause and set a whitelister.

What the team can do: Tell holders that signed transfers stop once their account takes real code; have them call transfer directly (it is paused at the block).

Evidence:
- [betaDelegatedTransfer](https://etherscan.io/address/0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6#code) recovers the payer with ecrecover and reverts when it comes back empty; only whitelisted delegates may submit it.
- [transfer](https://etherscan.io/address/0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6#code) moves the caller's own tokens with no signature; the token reads paused at the block.
- The [owner](https://etherscan.io/address/0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1) is a live account that can call unpause and setBetaDelegateWhitelister.

# Sentences of What happens

- what-1: DDF lets a whitelisted delegate move a holder's tokens on an ECDSA signature.  (checks: ecdsa, debit, whitelist, symbol)
- what-2: A holder whose account takes real code loses it but can still call transfer; an EIP-7702 delegation works.  (checks: ecdsa, nonzero, transfer)
- what-3: The signed path is not active at the block: the token is paused, and its owner can unpause and set a whitelister.  (checks: paused, whennotpaused, signed-now, owner, owner-code, owner-nonce, unpause, unpause-call, setwl, setwl-call)

# Other parts and their checks

- evidence-1: checks ecdsa, nonzero, debit, whitelist
- evidence-2: checks transfer, paused, symbol
- evidence-3: checks owner, owner-code, owner-nonce, unpause, unpause-call, setwl, setwl-call
- justification: checks ecdsa, nonzero, transfer
- action: checks transfer, unpause, setwl, owner-nonce, owner-code
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the signed transfer takes its payer from an ECDSA recovery
    {"source": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "file": "DDFImplementationV2.sol", "line": 564, "has": "address _from = ecrecover(hash, v, r, s);"}
    found: DDFImplementationV2.sol lines 564-564: address _from = ecrecover(hash, v, r, s);
- [ok] nonzero: an empty recovery reverts the signed transfer
    {"source": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "file": "DDFImplementationV2.sol", "line": 566, "has": "require(_from != address(0), \"error determining from address from signature\");"}
    found: DDFImplementationV2.sol lines 566-566: require(_from != address(0), "error determining from address from signature");
- [ok] debit: the signed transfer debits the recovered holder's balance
    {"source": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "file": "DDFImplementationV2.sol", "line": 573, "has": "balances[_from] = balances[_from].sub(value.add(fee));"}
    found: DDFImplementationV2.sol lines 573-573: balances[_from] = balances[_from].sub(value.add(fee));
- [ok] whitelist: only a whitelisted delegate may submit a signed transfer
    {"source": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "file": "DDFImplementationV2.sol", "line": 552, "has": "require(betaDelegateWhitelist[msg.sender], \"Beta feature only accepts whitelisted delegates\");"}
    found: DDFImplementationV2.sol lines 552-552: require(betaDelegateWhitelist[msg.sender], "Beta feature only accepts whitelisted delegates");
- [ok] whennotpaused: the signed transfer is whenNotPaused
    {"source": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "file": "DDFImplementationV2.sol", "lines": [549, 552], "has": "internal whenNotPaused"}
    found: DDFImplementationV2.sol lines 549-552: function _betaDelegatedTransfer( bytes32 r, bytes32 s, uint8 v, address to, uint256 value, uint256 fee, uint256 seq, uin
- [ok] paused: the token is paused at the block
    {"call": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "fn": "paused()(bool)", "is": true}
    found: True
- [ok] signed-now: a signed transfer reverts on the pause at the block
    {"call": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "fn": "betaDelegatedTransfer(bytes,address,uint256,uint256,uint256,uint256)(bool)", "args": ["0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b", "0x0000000000000000000000000000000000000002", "1", "0", "0", "99999999"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "whenNotPaused"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: whenNotPaused', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] transfer: transfer moves the caller's own tokens with no signature
    {"source": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "file": "DDFImplementationV2.sol", "lines": [223, 231], "has": "balances[msg.sender] = balances[msg.sender].sub(_value);"}
    found: DDFImplementationV2.sol lines 223-231: function transfer(address _to, uint256 _value) public whenNotPaused returns (bool) { require(_to != address(0), "cannot 
- [ok] owner: the owner at the block
    {"call": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "fn": "owner()(address)", "is": "0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1"}
    found: 0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1
- [ok] owner-code: the owner has no code at the block
    {"code": "0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner is a live account with nonce 6
    {"nonce": "0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1", "is": 6}
    found: 6
- [ok] unpause: the owner can unpause the token
    {"source": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "file": "DDFImplementationV2.sol", "line": 380, "has": "function unpause() public onlyOwner {"}
    found: DDFImplementationV2.sol lines 380-380: function unpause() public onlyOwner {
- [ok] unpause-call: unpause() called by the owner succeeds at the block
    {"call": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "data": "0x3f4ba83a", "from": "0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1", "is": ""}
    found: 0x
- [ok] setwl: the owner can set a delegate whitelister
    {"source": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "file": "DDFImplementationV2.sol", "lines": [627, 629], "has": "require(msg.sender == betaDelegateWhitelister || msg.sender == owner, \"only Whitelister or Owner\");"}
    found: DDFImplementationV2.sol lines 627-629: function setBetaDelegateWhitelister(address _newWhitelister) public { require(msg.sender == betaDelegateWhitelister || m
- [ok] setwl-call: setBetaDelegateWhitelister called by the owner succeeds at the block
    {"call": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "data": "0x97d60d5600000000000000000000000027e47d3e991e8705b5d76fe5d26dda1fd7aa92b1", "from": "0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1", "is": ""}
    found: 0x
- [ok] wlfn: the whitelister can whitelist delegates
    {"source": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "file": "DDFImplementationV2.sol", "line": 642, "has": "function whitelistBetaDelegate(address _addr) public onlyBetaDelegateWhitelister {"}
    found: DDFImplementationV2.sol lines 642-642: function whitelistBetaDelegate(address _addr) public onlyBetaDelegateWhitelister {
- [ok] symbol: the token symbol is DDF
    {"call": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "fn": "symbol()(string)", "is": "DDF"}
    found: DDF
- [ok] supply: the total supply at the block
    {"call": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "fn": "totalSupply()(uint256)", "is": "1000000000000000000000000000"}
    found: 1000000000000000000000000000
- [ok] bal-owner: the owner holds the whole supply at the block
    {"call": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "fn": "balanceOf(address)(uint256)", "args": ["0x27e47d3e991e8705b5d76fe5d26dda1fd7aa92b1"], "is": "1000000000000000000000000000"}
    found: 1000000000000000000000000000
- [ok] bal-self: the contract holds no DDF of its own at the block
    {"call": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "fn": "balanceOf(address)(uint256)", "args": ["0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6"], "is": "0"}
    found: 0
- [ok] no1271: the contract has no ERC-1271 function
    {"selector": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-proxy: the address is not an EIP-1967 proxy
    {"storage": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-proxy-zos: the address is not a ZeppelinOS proxy
    {"storage": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "slot": "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] mint-tx: the increaseSupply transaction at this address succeeded
    {"tx": "0x70ded3b26cbf15418146213517324d5ef806d565b5532b11c2b5741dadc62174", "to": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "ok": true}
    found: block 10,722,186, to 0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6, succeeded
- [ok] pause-log: the Pause event is emitted in the creation block
    {"logs": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "topic": "0x6985a02210a168e66602d3235cb6db0e70f92b3ba4d376a33c0f3d9434bff625", "from": 10722044, "to": 10722044, "count": 1}
    found: 1 logs in blocks 10,722,044 to 10,722,044, the last in block 10,722,044
- [ok] ctor: the constructor pauses the token
    {"source": "0x6f0bb458067038f9c7992dcde2025f0eefb5ecf6", "file": "DDFImplementationV2.sol", "lines": [188, 193], "has": "pause();"}
    found: DDFImplementationV2.sol lines 188-193: constructor() public { initialize(); pause(); // Added in V2 initializeDomainSeparator(); }
