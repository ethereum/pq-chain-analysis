# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
reformcoin holders whose accounts take real code lose permit

Contract: reformcoin 0x69d628a107470a11aefdfd45ddd8205ea97dba27
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#code)

Why this severity: A holder loses only the signed way, and only by moving its own account to real code; the direct call still works.

What happens: The reformcoin token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has 1,000,000,000,000 RSC in supply, and transfers are not paused.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#code) recovers the signer with ECDSA and requires it to equal the holder named in the call; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#readContract) has 1,000,000,000,000 RSC in supply and transfers are not paused.

# Sentences of What happens

- what-1: The reformcoin token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: permit-fn, permit-body, recover, match, allowance, permit-live, approve-fn, approve-body)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: recover, match, no-1271, no-1271-legacy, permit-live, permit-wrong-owner, delegation)
- what-3: The token has 1,000,000,000,000 RSC in supply, and transfers are not paused.  (checks: supply, symbol, paused)

# Other parts and their checks

- evidence-1: checks permit-body, recover, match, allowance, no-1271, no-1271-legacy
- evidence-2: checks approve-fn, approve-body, allowance-write
- evidence-3: checks supply, symbol, paused
- justification: checks recover, match, approve-body, delegation
- action: checks match, approve-body
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-fn: the code has the permit function
    {"selector": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve
    {"selector": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-body: permit is defined here
    {"source": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "file": "reformcoin.sol", "line": 1956, "has": "function permit("}
    found: reformcoin.sol lines 1956-1956: function permit(
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "file": "reformcoin.sol", "line": 1971, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: reformcoin.sol lines 1971-1971: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match: permit reverts unless the recovered address equals the holder named in the call
    {"source": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "file": "reformcoin.sol", "line": 1972, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: reformcoin.sol lines 1972-1972: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] allowance: on a match, permit sets that holder's allowance for the spender
    {"source": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "file": "reformcoin.sol", "line": 1974, "has": "_approve(owner, spender, value);"}
    found: reformcoin.sol lines 1974-1974: _approve(owner, spender, value);
- [ok] approve-body: approve sets the caller's own allowance with no signature
    {"source": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "file": "reformcoin.sol", "lines": [1641, 1643], "has": "address owner = _msgSender();"}
    found: reformcoin.sol lines 1641-1643: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
- [ok] allowance-write: the shared allowance write stores the amount for the owner and spender
    {"source": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "file": "reformcoin.sol", "line": 1837, "has": "_allowances[owner][spender] = amount;"}
    found: reformcoin.sol lines 1837-1837: _allowances[owner][spender] = amount;
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"selector": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the code holds no legacy ERC-1271 selector
    {"selector": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] no-delegatebysig: the code has no delegateBySig function
    {"selector": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)", "absent": true}
    found: 0xc3cda520 absent
- [ok] permit-live: a permit signed by the holder succeeds at the block from another caller
    {"call": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "data": "0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000003c44cdddb6a900fa2b585dd299e03d12fa4293bc0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be93fb6e1ed4599c246b1dea8e476715839d58132650e14023a6d89f70277d49c7c479580ea718ec0f1dd91f592f5490db7b86b92b6e8259d26f142c0fa1d84f7", "from": "0x0000000000000000000000000000000000000001", "is": "0x"}
    found: 0x
- [ok] permit-wrong-owner: a permit whose signature recovers another address reverts with the invalid-signature error
    {"call": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "data": "0xd505accf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000003c44cdddb6a900fa2b585dd299e03d12fa4293bc0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be93fb6e1ed4599c246b1dea8e476715839d58132650e14023a6d89f70277d49c7c479580ea718ec0f1dd91f592f5490db7b86b92b6e8259d26f142c0fa1d84f7", "from": "0x0000000000000000000000000000000000000001", "reverts_with": "ERC20Permit: invalid signature"}
    found: reverted (eth_call: {'message': 'execution reverted: ERC20Permit: invalid signature', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
- [ok] supply: the token has a supply at this address at the block
    {"call": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "fn": "totalSupply()(uint256)", "is": "1000000000000000000000000000000"}
    found: 1000000000000000000000000000000
- [ok] symbol: the token's symbol is RSC
    {"call": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "fn": "symbol()(string)", "is": "RSC"}
    found: RSC
- [ok] paused: transfers are not paused at the block
    {"call": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "fn": "paused()(bool)", "is": false}
    found: False
- [skip] delegation: the study's description of the change: the precompile still answers a 7702 delegation
    {"ref": "https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28"}
    found: a written record, not re-run
- [ok] permit-header: permit's function header carries no pause or role modifier
    {"source": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "file": "reformcoin.sol", "line": 1964, "has": ") public virtual override {"}
    found: reformcoin.sol lines 1964-1964: ) public virtual override {
- [ok] approve-header: approve's function header carries no pause or role modifier
    {"source": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "file": "reformcoin.sol", "line": 1641, "has": "function approve(address spender, uint256 amount) public virtual override returns (bool) {"}
    found: reformcoin.sol lines 1641-1641: function approve(address spender, uint256 amount) public virtual override returns (bool) {
- [ok] pause-gate: whenNotPaused sits on the _beforeTokenTransfer transfer hook
    {"source": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "file": "reformcoin.sol", "lines": [2090, 2093], "has": "whenNotPaused"}
    found: reformcoin.sol lines 2090-2093: function _beforeTokenTransfer(address from, address to, uint256 amount) internal whenNotPaused override
- [ok] recover-gas: the runtime code's static call forwards all remaining gas to the recovery
    {"bytecode": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "has": "5afa"}
    found: present in 14,690 bytes
- [ok] ecrecover-line: the ECDSA library calls the ecrecover builtin
    {"source": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "file": "reformcoin.sol", "line": 743, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: reformcoin.sol lines 743-743: address signer = ecrecover(hash, v, r, s);
- [ok] not-proxy: this address is not a proxy: its implementation slot is empty
    {"storage": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] code-size: this address holds 14,690 bytes of verified contract code
    {"code": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "is": "contract", "bytes": 14690}
    found: contract, 14,690 bytes
- [ok] holder-balance: one account holds almost all of the token supply at the block
    {"call": "0x69d628a107470a11aefdfd45ddd8205ea97dba27", "fn": "balanceOf(address)(uint256)", "args": ["0x3ffbe23afe2be3b00e65d83daad903e3f2f57be6"], "is": "999999999999999999995612569390"}
    found: 999999999999999999995612569390
- [ok] holder-code: the largest holder's account holds an EIP-7702 delegation at the block
    {"code": "0x3ffbe23afe2be3b00e65d83daad903e3f2f57be6", "is": "delegation", "bytes": 23, "target": "0x0727ca41efc85f75cef26ee48f825893b4836786"}
    found: delegation, 23 bytes, delegated to 0x0727ca41efc85f75cef26ee48f825893b4836786
