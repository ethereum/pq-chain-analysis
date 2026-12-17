# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wrapped ETC bridge validator must rotate its key before moving to real code

Contract: EternalStorageProxy 0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0#code)

Why this severity: Nothing breaks unless the validator's account takes real code; the owner can add another validator first.

What happens: The bridge mints Wrapped ETC for a 104-byte message signed with ECDSA by its validator contract's validators. The sole validator is also the owner, an EOA; if it takes real code, signed transfers revert until another validator is added; an EIP-7702 delegation keeps working. The WETC supply is zero.

What the team can do: Add a new validator, then remove the old one, before the validator account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- The [bridge](https://etherscan.io/address/0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0#code) recovers 104-byte message signatures with ecrecover and checks each signer with its validator contract.
- The [validator contract](https://etherscan.io/address/0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1#code) holds one validator, the owner, an EOA; only the owner can add or remove validators.
- The bridge holds no ETH or [WETC](https://etherscan.io/address/0xAe2dc7508767a8ee157d97D81261CeB8A7FCf62a#code) and the WETC supply is zero; a test message signed by a fresh key executes once that key is a validator.

# Sentences of What happens

- what-1: The bridge mints Wrapped ETC for a 104-byte message signed with ECDSA by its validator contract's validators.  (checks: proxy-impl, proxy-slot, impl-code, exec-sel, msg-prefix, msg-104, ecrecover-call, isval-sel, validator-contract, v-src-isval, probe-ok, probe-no-validator, probe-wrong-signer, mint-sel, wetc-token, wetc-name, wetc-symbol, wetc-owner, probe-token-revert, probe-wrong-contract, probe-short, probe-real-token)
- what-2: The sole validator is also the owner, an EOA; if it takes real code, signed transfers revert until another validator is added; an EIP-7702 delegation keeps working.  (checks: v-count, v-list, v-isval-owner, v-required, v-owner, bridge-owner, proxy-owner, owner-eoa, owner-nonce, ecrecover-call, isval-sel, v-src-isval, probe-ok, probe-no-validator, v-src-add, v-src-only, add-guard, add-ok, remove-now, v-src-remguard)
- what-3: The WETC supply is zero.  (checks: wetc-token, wetc-supply)

# Other parts and their checks

- evidence-1: checks proxy-impl, proxy-slot, exec-sel, msg-prefix, msg-104, ecrecover-call, isval-sel, validator-contract, v-src-isval, probe-ok, probe-no-validator, probe-wrong-signer, probe-real-token
- evidence-2: checks validator-contract, v-impl, v-slot, v-owner, v-count, v-list, v-isval-owner, v-required, owner-eoa, owner-nonce, v-src-isval, v-src-add, v-src-remove, v-src-only, add-guard, add-ok
- evidence-3: checks wetc-token, wetc-name, wetc-symbol, wetc-owner, wetc-supply, wetc-mint-open, bridge-wetc, bridge-eth, probe-ok, probe-no-validator, probe-wrong-signer, probe-token-revert, mint-sel, probe-real-token
- justification: checks owner-eoa, owner-nonce, v-owner, bridge-owner, v-src-add, v-src-only, add-guard, add-ok, remove-now, v-src-remguard, probe-ok
- action: checks v-src-add, v-src-remove, v-src-only, add-ok, add-guard, remove-now, v-src-remguard, owner-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level executed
- facts the author states beside the tool's: {"proxy_of": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "upgradeable": "yes"}

# The author's checks, as run

- [ok] proxy-code: the address holds 1,137 bytes of contract code
    {"code": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "is": "contract", "bytes": 1137}
    found: contract, 1,137 bytes
- [ok] proxy-impl: the proxy implementation() returns 0x98233b9a48ee2caa87d1f7755e728e704ba0805c
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "implementation()(address)", "is": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c"}
    found: 0x98233b9a48ee2caa87d1f7755e728e704ba0805c
- [ok] proxy-slot: the proxy slot 2 holds the implementation address
    {"storage": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "slot": "0x2", "is": "0x00000000000000000000000098233b9a48ee2caa87d1f7755e728e704ba0805c"}
    found: 0x00000000000000000000000098233b9a48ee2caa87d1f7755e728e704ba0805c
- [ok] proxy-delegate: the proxy code contains a DELEGATECALL and returns its data
    {"bytecode": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "has": "5af43d82016040523d6000833e"}
    found: present in 1,137 bytes
- [ok] impl-code: the implementation address holds 14,771 bytes of contract code
    {"code": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "is": "contract", "bytes": 14771}
    found: contract, 14,771 bytes
- [ok] proxy-owner: the proxy owner is 0x131c608ee32e18430edb439296d1d40819b509e9
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "proxyOwner()(address)", "is": "0x131c608ee32e18430edb439296d1d40819b509e9"}
    found: 0x131c608ee32e18430edb439296d1d40819b509e9
- [ok] bridge-owner: the bridge owner is the same address 0x131c608ee32e18430edb439296d1d40819b509e9
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "owner()(address)", "is": "0x131c608ee32e18430edb439296d1d40819b509e9"}
    found: 0x131c608ee32e18430edb439296d1d40819b509e9
- [ok] upgrade-src: the proxy source makes upgradeTo callable only by its proxy owner
    {"source": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "file": "EternalStorageProxy.sol", "line": 252, "has": "function upgradeTo(uint256 version, address implementation) public onlyProxyOwner {"}
    found: EternalStorageProxy.sol lines 252-252: function upgradeTo(uint256 version, address implementation) public onlyProxyOwner {
- [ok] owner-eoa: the owner and validator account holds no code at the block
    {"code": "0x131c608ee32e18430edb439296d1d40819b509e9", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner and validator account has sent transactions
    {"nonce": "0x131c608ee32e18430edb439296d1d40819b509e9", "min": 1}
    found: 72
- [ok] validator-contract: the bridge names 0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1 as its validator contract
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "validatorContract()(address)", "is": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1"}
    found: 0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1
- [ok] v-impl: the validator proxy implementation() returns 0x79789942fd638efcbb42dfb2873002097bc700fa
    {"call": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "fn": "implementation()(address)", "is": "0x79789942fd638efcbb42dfb2873002097bc700fa"}
    found: 0x79789942fd638efcbb42dfb2873002097bc700fa
- [ok] v-slot: the validator proxy slot 2 holds its implementation address
    {"storage": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "slot": "0x2", "is": "0x00000000000000000000000079789942fd638efcbb42dfb2873002097bc700fa"}
    found: 0x00000000000000000000000079789942fd638efcbb42dfb2873002097bc700fa
- [ok] v-owner: the validator contract owner is the same 0x131c608ee32e18430edb439296d1d40819b509e9
    {"call": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "fn": "owner()(address)", "is": "0x131c608ee32e18430edb439296d1d40819b509e9"}
    found: 0x131c608ee32e18430edb439296d1d40819b509e9
- [ok] v-proxy-owner: the validator proxy owner is the same address
    {"call": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "fn": "proxyOwner()(address)", "is": "0x131c608ee32e18430edb439296d1d40819b509e9"}
    found: 0x131c608ee32e18430edb439296d1d40819b509e9
- [ok] v-required: the validator contract requires one signature
    {"call": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "fn": "requiredSignatures()(uint256)", "is": 1}
    found: 1
- [ok] v-count: the validator contract has one validator
    {"call": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "fn": "validatorCount()(uint256)", "is": 1}
    found: 1
- [ok] v-list: the validator list holds only 0x131c608ee32e18430edb439296d1d40819b509e9
    {"call": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "fn": "validatorList()(address[])", "is": ["0x131c608ee32e18430edb439296d1d40819b509e9"]}
    found: ('0x131c608ee32e18430edb439296d1d40819b509e9',)
- [ok] v-isval-owner: the validator contract accepts the owner address as a validator
    {"call": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "fn": "isValidator(address)(bool)", "args": ["0x131c608ee32e18430edb439296d1d40819b509e9"], "is": true}
    found: True
- [ok] v-isval-test: a fresh test key is not a validator at the block
    {"call": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "fn": "isValidator(address)(bool)", "args": ["0x70997970c51812dc3a010c7d01b50e0d17dc79c8"], "is": false}
    found: False
- [ok] req: the bridge returns one required signature
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "requiredSignatures()(uint256)", "is": 1}
    found: 1
- [ok] bridge-req-slot: the bridge's own requiredSignatures storage slot is zero
    {"storage": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "slot": "0x8a247e09a5673bd4d93a4e76d8fb9553523aa0d77f51f3d576e7421f5295b9bc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] v-req-slot: the validator contract's requiredSignatures storage slot holds one
    {"storage": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "slot": "0x8a247e09a5673bd4d93a4e76d8fb9553523aa0d77f51f3d576e7421f5295b9bc", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] req-override: overriding the validator contract's requiredSignatures slot to two makes the bridge return two
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "requiredSignatures()(uint256)", "is": 2, "override": {"0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1": {"stateDiff": {"0x8a247e09a5673bd4d93a4e76d8fb9553523aa0d77f51f3d576e7421f5295b9bc": "0x0000000000000000000000000000000000000000000000000000000000000002"}}}}
    found: 2
- [ok] exec-sel: the implementation has the executeSignatures selector
    {"selector": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "executeSignatures(uint8[],bytes32[],bytes32[],bytes)"}
    found: 0x232a2c1d present
- [ok] msg-prefix: the implementation holds the signed-message prefix
    {"bytecode": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "has": "19457468657265756d205369676e6564204d6573736167653a0a"}
    found: present in 14,771 bytes
- [ok] msg-104: the implementation pushes the message length 104
    {"bytecode": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "has": "7f313034"}
    found: present in 14,771 bytes
- [ok] ecrecover-call: the signature loop calls precompile 1 with a 128-byte input and reads a 32-byte address
    {"bytecode": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "has": "6001848a848151811015156122ec57fe5b906020019060200201518a8581518110151561230457fe5b906020019060200201518a8681518110151561231c57fe5b60209081029091018101516040805160008082528185018084529790975260ff9095168582015260608501939093526080840152905160a0808401949293601f19830193908390039091019190865af1"}
    found: present in 14,771 bytes
- [ok] isval-sel: the implementation contains the isValidator selector
    {"selector": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "isValidator(address)"}
    found: 0xfacd743b present
- [ok] mint-sel: the implementation contains the token mint selector
    {"selector": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "fn": "mint(address,uint256)"}
    found: 0x40c10f19 present
- [ok] no-1271: the implementation has no ERC-1271 signature selector
    {"bytecode": "0x98233b9a48ee2caa87d1f7755e728e704ba0805c", "has": "1626ba7e", "absent": true}
    found: absent in 14,771 bytes
- [ok] v-src-isval: the verified validator implementation defines isValidator on its validator list
    {"source": "0x79789942fd638efcbb42dfb2873002097bc700fa", "file": ".sol", "lines": [184, 185], "has": "function isValidator(address _validator) public view returns (bool)"}
    found: .sol lines 184-185: function isValidator(address _validator) public view returns (bool) { return _validator != F_ADDR && getNextValidator(_v
- [ok] v-src-add: addValidator is onlyOwner in the verified validator implementation
    {"source": "0x79789942fd638efcbb42dfb2873002097bc700fa", "file": ".sol", "line": 270, "has": "function addValidator(address _validator, address _reward) external onlyOwner {"}
    found: .sol lines 270-270: function addValidator(address _validator, address _reward) external onlyOwner {
- [ok] v-src-remove: removeValidator is onlyOwner in the verified validator implementation
    {"source": "0x79789942fd638efcbb42dfb2873002097bc700fa", "file": ".sol", "line": 277, "has": "function removeValidator(address _validator) external onlyOwner {"}
    found: .sol lines 277-277: function removeValidator(address _validator) external onlyOwner {
- [ok] v-src-only: the onlyOwner modifier requires the caller to equal owner()
    {"source": "0x79789942fd638efcbb42dfb2873002097bc700fa", "file": ".sol", "lines": [85, 88], "has": "require(msg.sender == owner());"}
    found: .sol lines 85-88: modifier onlyOwner() { require(msg.sender == owner()); _; }
- [ok] v-src-remguard: removing a validator requires more validators than required signatures
    {"source": "0x79789942fd638efcbb42dfb2873002097bc700fa", "file": ".sol", "lines": [154, 156], "has": "require(validatorCount() > requiredSignatures());"}
    found: .sol lines 154-156: function _removeValidator(address _validator) internal { require(validatorCount() > requiredSignatures()); require(isVal
- [ok] add-guard: addValidator reverts for a caller that is not the owner
    {"call": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "data": "0xb1819c2b00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8", "from": "0x0000000000000000000000000000000000000001", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] add-ok: the owner's addValidator call passes
    {"call": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "data": "0xb1819c2b00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8", "from": "0x131c608ee32e18430edb439296d1d40819b509e9", "reverts": false, "is": "0x"}
    found: 0x
- [ok] remove-now: removing the last validator reverts while the count equals requiredSignatures
    {"call": "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1", "data": "0x40a141ff000000000000000000000000131c608ee32e18430edb439296d1d40819b509e9", "from": "0x131c608ee32e18430edb439296d1d40819b509e9", "reverts": true}
    found: reverted (eth_call: {'data': '0x', 'code': 3, 'message': 'execution reverted'})
- [ok] probe-ok: a 104-byte message signed by a test key executes once that key is a validator, calling token mint
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "data": "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000018302b323cabb924c80bfb302e9dd414fbf7a5482637e215a4bb44e9d65e21f20000000000000000000000000000000000000000000000000000000000000000104c559caf83583463a5a4c8bedcc29e7c4a9619768f52eaeb2d93927a7bc29e1000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000000001", "override": {"0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1": {"stateDiff": {"0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}, "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a": {"code": "0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd"}}, "reverts": false, "is": "0x"}
    found: 0x
- [ok] probe-real-token: the same message executes with the real WETC token once the test key is a validator
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "data": "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000018302b323cabb924c80bfb302e9dd414fbf7a5482637e215a4bb44e9d65e21f20000000000000000000000000000000000000000000000000000000000000000104c559caf83583463a5a4c8bedcc29e7c4a9619768f52eaeb2d93927a7bc29e1000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000000001", "override": {"0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1": {"stateDiff": {"0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}}, "reverts": false, "is": "0x"}
    found: 0x
- [ok] probe-no-validator: the same message reverts when the signer is not a validator
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "data": "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000018302b323cabb924c80bfb302e9dd414fbf7a5482637e215a4bb44e9d65e21f20000000000000000000000000000000000000000000000000000000000000000104c559caf83583463a5a4c8bedcc29e7c4a9619768f52eaeb2d93927a7bc29e1000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000000001", "override": {"0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a": {"code": "0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd"}}, "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] probe-wrong-signer: a signature from another key reverts
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "data": "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000001e24cfb130c84d0a237b04051ef3b8a403435d08af2fd0e9b954404186a71e037000000000000000000000000000000000000000000000000000000000000000163c0ff4e4deaff31cec2cbfbcb117455417b61ff3abbe50663b7ced39a88b803000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000000001", "override": {"0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1": {"stateDiff": {"0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}, "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a": {"code": "0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd"}}, "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] probe-token-revert: the call reverts when the token mint reverts
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "data": "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000018302b323cabb924c80bfb302e9dd414fbf7a5482637e215a4bb44e9d65e21f20000000000000000000000000000000000000000000000000000000000000000104c559caf83583463a5a4c8bedcc29e7c4a9619768f52eaeb2d93927a7bc29e1000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000000001", "override": {"0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1": {"stateDiff": {"0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}, "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a": {"code": "0x60006000fd"}}, "reverts": true}
    found: reverted (eth_call: {'data': '0x', 'code': 3, 'message': 'execution reverted'})
- [ok] probe-wrong-contract: a message naming another contract address reverts
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "data": "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000104e5a8e76fa730806ed8037c63814f55d9060da56bf9c7c3c89b941c9f2387de00000000000000000000000000000000000000000000000000000000000000016b10284957cf18e39e4fa35a42ea56332a93002dcfeb45647d931a0de3b425e8000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeef3c44cdddb6a900fa2b585dd299e03d12fa4293bc000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000000001", "override": {"0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1": {"stateDiff": {"0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}, "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a": {"code": "0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd"}}, "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] probe-short: a message shorter than 104 bytes reverts
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "data": "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000001413f002e76c34670e2592b0299b6417c308da6e5a482ed354d5174c96f2ae1da0000000000000000000000000000000000000000000000000000000000000001531df96aa3c21b4f3c3a68a18abfb07c6258c0ddf23f49dd5e59adc24aed1307000000000000000000000000000000000000000000000000000000000000006770997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e400000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000000001", "override": {"0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1": {"stateDiff": {"0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}, "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a": {"code": "0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd"}}, "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] wetc-token: the bridge names 0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a as its token
    {"call": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0", "fn": "erc677token()(address)", "is": "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a"}
    found: 0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a
- [ok] wetc-name: the token name is WrappedETC
    {"call": "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a", "fn": "name()(string)", "is": "WrappedETC"}
    found: WrappedETC
- [ok] wetc-symbol: the token symbol is WETC
    {"call": "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a", "fn": "symbol()(string)", "is": "WETC"}
    found: WETC
- [ok] wetc-owner: the bridge is the token owner and can mint
    {"call": "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a", "fn": "owner()(address)", "is": "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"}
    found: 0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0
- [ok] wetc-supply: the WETC total supply is zero at the block
    {"call": "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] bridge-wetc: the bridge holds no WETC at the block
    {"call": "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a", "fn": "balanceOf(address)(uint256)", "args": ["0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"], "is": 0}
    found: 0
- [ok] bridge-eth: the bridge holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"], "is": 0}
    found: 0
- [ok] wetc-mint-open: the token's minting is not finished
    {"call": "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a", "fn": "mintingFinished()(bool)", "is": false}
    found: False
