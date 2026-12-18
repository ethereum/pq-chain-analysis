# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
zkMoney payment clone recovery stops once the key's account takes real code

Contract: RegistrationSIPA 0x35335b77ea3d98f2f94315c7097ad033aeaa180f · project zkmoney
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x777a3f233aeb11658ee75605baa8831a4c84b5ea#code)

Why this severity: A migration notice: nothing breaks until the recovery account itself takes real code; the key has no replacement here.

What happens: A zkMoney payment clone: a payer funded it with 15 DAI, a relayer swept it into the deposit pool; its one sweep is spent. Only the recovery key's signature can move tokens sent to it later; if that account takes real code, the signature fails and they are stuck; a delegation still works.

What the team can do: Tell users to recover any later deposit by signature before the recovery account takes real code; a delegation keeps working.

Evidence:
- [recoverERC20 and recoverETH](https://etherscan.io/address/0x777a3f233aeb11658ee75605baa8831a4c84b5ea#code) send the whole balance to the signed target, recovering the clone's fixed key.
- [The relayer swept the 15 DAI here](https://etherscan.io/tx/0xdfbb5b97046691ff8bc8735b37594795744ab07a7cf6a36a368ee57e5859e3df): 10.5 to the pool, 4.5 to the beneficiary.

# Sentences of What happens

- what-1: A zkMoney payment clone: a payer funded it with 15 DAI, a relayer swept it into the deposit pool; its one sweep is spent.  (checks: code-clone, funding-log, sweep-tx, sweep-pool-log, sweep-fee-log, deposit-pool, sweep-once, swept-true, resweep-false)
- what-2: Only the recovery key's signature can move tokens sent to it later; if that account takes real code, the signature fails and they are stuck; a delegation still works.  (checks: recover-erc20, recover-eth, args-read, recov-addr, swept-true, resweep-false, allowance-zero, eth-zero, dai-zero, key-code, key-nonce)

# Other parts and their checks

- evidence-1: checks recover-erc20, recover-eth, args-read
- evidence-2: checks sweep-tx, funding-log, sweep-pool-log, sweep-fee-log
- justification: checks args-read, args-struct, recov-addr
- action: checks recover-erc20, holder-ref
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source
- facts the author states beside the tool's: {"name": "RegistrationSIPA", "proxy_of": "0x777a3f233aeb11658ee75605baa8831a4c84b5ea", "upgradeable": "no", "project": "zkmoney"}

# The author's checks, as run

- [ok] code-clone: the address is a deployed clone whose code delegates every call to the implementation it names
    {"code": "0x35335b77ea3d98f2f94315c7097ad033aeaa180f", "is": "contract", "bytes": 173}
    found: contract, 173 bytes
- [ok] clone-impl: the clone's code carries the implementation address as its one constant
    {"bytecode": "0x35335b77ea3d98f2f94315c7097ad033aeaa180f", "has": "777a3f233aeb11658ee75605baa8831a4c84b5ea"}
    found: present in 173 bytes
- [ok] factory-read: the team's factory reads the clone's constant back as the implementation address
    {"call": "0x54a4c129dff1f060218252c0edfd40e50baf53e5", "fn": "cloneImplementation(address)(address)", "args": ["0x35335b77ea3d98f2f94315c7097ad033aeaa180f"], "is": "0x777a3f233aeb11658ee75605baa8831a4c84b5ea"}
    found: 0x777a3f233aeb11658ee75605baa8831a4c84b5ea
- [ok] impl-name: the implementation's verified source names the contract RegistrationSIPA
    {"source": "0x777a3f233aeb11658ee75605baa8831a4c84b5ea", "file": "RegistrationSIPA.sol", "line": 41, "has": "contract RegistrationSIPA is SIPABase {"}
    found: src/periphery/RegistrationSIPA.sol lines 41-41: contract RegistrationSIPA is SIPABase {
- [ok] aztec-src: the verified source names the Aztec L2 the clone sweeps into
    {"source": "0x777a3f233aeb11658ee75605baa8831a4c84b5ea", "file": "SIPABase.sol", "line": 14, "has": "into the Aztec L2"}
    found: src/periphery/SIPABase.sol lines 14-14: /// them into the Aztec L2.
- [skip] team-repo: the team's own zkMoney repository holds the registration payment-address code
    {"ref": "https://github.com/aztec-labs-eng/zkmoney/blob/c46c3413aad4315f1569b60488561371fc3c9869/packages/l1-contracts/solidity/src/periphery/RegistrationSIPA.sol"}
    found: a written record, not re-run
- [skip] holder-ref: the team's wallet code sets a registration clone's recovery address from the payer's own legacy account
    {"ref": "https://github.com/aztec-labs-eng/zkmoney/blob/c46c3413aad4315f1569b60488561371fc3c9869/packages/front-core/src/engine/registration/registrationDepositSeed.ts"}
    found: a written record, not re-run
- [ok] args-struct: the per-clone args baked into the clone's bytecode carry the recovery key
    {"source": "0x777a3f233aeb11658ee75605baa8831a4c84b5ea", "file": "SIPABase.sol", "lines": [51, 56], "has": "address recoveryAddress;"}
    found: src/periphery/SIPABase.sol lines 51-56: struct Args { bytes32 intentHash; address recoveryAddress; uint256 rollupVersion; bool resweepable; }
- [ok] args-read: the key is decoded from the clone's own immutable args, so no function can replace it
    {"source": "0x777a3f233aeb11658ee75605baa8831a4c84b5ea", "file": "SIPABase.sol", "lines": [213, 218], "has": "Clones.fetchCloneArgs(address(this))"}
    found: src/periphery/SIPABase.sol lines 213-218: /// @dev Decode the clone's immutable args from its own bytecode. The bare implementation has none (and never /// holds 
- [ok] recov-addr: this clone's recovery key at the block
    {"call": "0x35335b77ea3d98f2f94315c7097ad033aeaa180f", "fn": "recoveryAddress()(address)", "is": "0x2e58b220c73704ca188675ab36ca1d1d0be0a1b1"}
    found: 0x2e58b220c73704ca188675ab36ca1d1d0be0a1b1
- [ok] key-code: the recovery key's account holds no code at the block
    {"code": "0x2e58b220c73704ca188675ab36ca1d1d0be0a1b1", "is": "empty"}
    found: empty, 0 bytes
- [ok] key-nonce: the recovery key's account has never sent a transaction, so it is presumed live
    {"nonce": "0x2e58b220c73704ca188675ab36ca1d1d0be0a1b1", "is": 0}
    found: 0
- [ok] recover-erc20: the ERC-20 recovery needs a signature recovering the fixed key, then sends the whole balance to the signed target
    {"source": "0x777a3f233aeb11658ee75605baa8831a4c84b5ea", "file": "SIPABase.sol", "lines": [192, 195], "has": "safeTransfer(target, balance)"}
    found: src/periphery/SIPABase.sol lines 192-195: require(ECDSA.recover(digest, signature) == _args().recoveryAddress, Errors.SIPA__InvalidSignature()); usedNonces[nonce]
- [ok] recover-eth: the ETH recovery needs the same signature over the fixed key, then sends the whole ETH balance to the signed target
    {"source": "0x777a3f233aeb11658ee75605baa8831a4c84b5ea", "file": "SIPABase.sol", "lines": [206, 209], "has": "target.call{value: balance}"}
    found: src/periphery/SIPABase.sol lines 206-209: require(ECDSA.recover(digest, signature) == _args().recoveryAddress, Errors.SIPA__InvalidSignature()); usedNonces[nonce]
- [ok] sweep-once: a non-resweepable clone accepts one sweep and then blocks every further sweep
    {"source": "0x777a3f233aeb11658ee75605baa8831a4c84b5ea", "file": "SIPABase.sol", "lines": [134, 138], "has": "require(!swept"}
    found: src/periphery/SIPABase.sol lines 134-138: require(DEPOSIT_POOL.rollupVersion() == args.rollupVersion, Errors.SIPA__RollupVersionMismatch()); if (!args.resweepable
- [ok] swept-true: this clone's one sweep has already run at the block
    {"call": "0x35335b77ea3d98f2f94315c7097ad033aeaa180f", "fn": "swept()(bool)", "is": true}
    found: True
- [ok] resweep-false: this clone is not resweepable
    {"call": "0x35335b77ea3d98f2f94315c7097ad033aeaa180f", "fn": "resweepable()(bool)", "is": false}
    found: False
- [ok] deposit-pool: the deposit pool this clone's sweeps settle into
    {"call": "0x35335b77ea3d98f2f94315c7097ad033aeaa180f", "fn": "depositPool()(address)", "is": "0xef794ef19bb7b19b86e904941e2683ce1188feb8"}
    found: 0xef794ef19bb7b19b86e904941e2683ce1188feb8
- [ok] allowance-zero: the clone's token allowance to the deposit pool is spent
    {"call": "0x6b175474e89094c44da98b954eedeac495271d0f", "fn": "allowance(address,address)(uint256)", "args": ["0x35335b77ea3d98f2f94315c7097ad033aeaa180f", "0xef794ef19bb7b19b86e904941e2683ce1188feb8"], "is": 0}
    found: 0
- [ok] eth-zero: the address's ETH balance at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x35335b77ea3d98f2f94315c7097ad033aeaa180f"], "is": 0}
    found: 0
- [ok] dai-zero: the address's DAI balance at the block
    {"call": "0x6b175474e89094c44da98b954eedeac495271d0f", "fn": "balanceOf(address)(uint256)", "args": ["0x35335b77ea3d98f2f94315c7097ad033aeaa180f"], "is": 0}
    found: 0
- [ok] funding-log: the payer sent the address 15 DAI in one transfer
    {"logs": "0x6b175474e89094c44da98b954eedeac495271d0f", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "topics": ["0x00000000000000000000000045e6cfe2a96c74228c2bda854d1e90917831ed64", "0x00000000000000000000000035335b77ea3d98f2f94315c7097ad033aeaa180f"], "from": 25946356, "to": 25946356, "count": 1, "has": "d02ab486cedc0000"}
    found: 1 logs in blocks 25,946,356 to 25,946,356, the last in block 25,946,356
- [ok] sweep-pool-log: the sweep sent the remaining 10.5 DAI to the deposit pool
    {"logs": "0x6b175474e89094c44da98b954eedeac495271d0f", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "topics": ["0x00000000000000000000000035335b77ea3d98f2f94315c7097ad033aeaa180f", "0x000000000000000000000000ef794ef19bb7b19b86e904941e2683ce1188feb8"], "from": 25946385, "to": 25946385, "count": 1, "has": "91b77e5e5d9a0000"}
    found: 1 logs in blocks 25,946,385 to 25,946,385, the last in block 25,946,385
- [ok] sweep-fee-log: the sweep paid a 4.5 DAI fee to the committed beneficiary
    {"logs": "0x6b175474e89094c44da98b954eedeac495271d0f", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "topics": ["0x00000000000000000000000035335b77ea3d98f2f94315c7097ad033aeaa180f", "0x000000000000000000000000078987244486ff338f74db48530afbd3aba60fd5"], "from": 25946385, "to": 25946385, "count": 1, "has": "3e73362871420000"}
    found: 1 logs in blocks 25,946,385 to 25,946,385, the last in block 25,946,385
- [ok] sweep-tx: the relayer's transaction deployed the clone and swept it, and succeeded
    {"tx": "0xdfbb5b97046691ff8bc8735b37594795744ab07a7cf6a36a368ee57e5859e3df", "ok": true}
    found: block 25,946,385, to 0xca11bde05977b3631167028862be2a173976ca11, succeeded
