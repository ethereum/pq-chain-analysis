# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FX bridge validators must replace keys before their accounts take real code

Contract: FxBridgeLogic 0x20e7efc18f4d03670edc2fd86b840ab2d01e030d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code)

Why this severity: Nothing breaks unless a validator's account takes real code; the current set can replace that key first.

What happens: This bridge sends batches and changes its validator set only when validators holding enough power sign with ECDSA. Today it lists no bridge token and cannot mint FX, so no batch pays out; its owner can add a token. A validator whose account takes real code stops counting.

What the team can do: Have validators sign updateValset with a set that replaces a key before that key's account takes real code.

Evidence:
- [verifySig](https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code) accepts a validator only if ECDSA recovers that validator's address.
- [updateValset](https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code) stores a new validator set once enough of the current set signs it.

# Sentences of What happens

- what-1: This bridge sends batches and changes its validator set only when validators holding enough power sign with ECDSA.  (checks: recover, threshold, batchsig, update, notpaused)
- what-2: Today it lists no bridge token and cannot mint FX, so no batch pays out; its owner can add a token.  (checks: notokens, fxtoken, mintline, mintfail, mintowner, fxowner, addtoken, owner, ownerlive)
- what-3: A validator whose account takes real code stops counting.  (checks: recover, skip)

# Other parts and their checks

- evidence-1: checks recover, skip, threshold
- evidence-2: checks update
- justification: checks recover, update
- action: checks update
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"label": null}

# The author's checks, as run

- [ok] recover: a validator signature counts only if ecrecover returns the stored validator address
    {"source": "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419", "file": "contracts/FxBridgeLogic.sol", "line": 275, "has": "return _signer == ecrecover(messageDigest, _v, _r, _s);"}
    found: contracts/FxBridgeLogic.sol lines 275-275: return _signer == ecrecover(messageDigest, _v, _r, _s);
- [ok] skip: a validator whose signature is left out (v = 0) is skipped; a supplied signature that does not match reverts
    {"source": "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419", "file": "contracts/FxBridgeLogic.sol", "lines": [290, 291], "has": "if (_v[i] != 0) {"}
    found: contracts/FxBridgeLogic.sol lines 290-291: if (_v[i] != 0) { require(verifySig(_currentValidators[i], _theHash, _v[i], _r[i], _s[i]), "Validator signature does not
- [ok] threshold: the signing validators' power must exceed the threshold
    {"source": "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419", "file": "contracts/FxBridgeLogic.sol", "line": 299, "has": "require(cumulativePower > _powerThreshold, \"Submitted validator set signatures do not have enough power.\");"}
    found: contracts/FxBridgeLogic.sol lines 299-299: require(cumulativePower > _powerThreshold, "Submitted validator set signatures do not have enough power.");
- [ok] batchsig: submitBatch checks the validators' signatures over the batch before paying out
    {"source": "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419", "file": "contracts/FxBridgeLogic.sol", "lines": [181, 200], "has": "checkValidatorSignatures("}
    found: contracts/FxBridgeLogic.sol lines 181-200: checkValidatorSignatures( _currentValidators, _currentPowers, _v, _r, _s, keccak256(abi.encode( state_fxBridgeId, // byt
- [ok] update: updateValset stores a new validator set after the current set's signatures pass the threshold
    {"source": "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419", "file": "contracts/FxBridgeLogic.sol", "lines": [123, 125], "has": "state_lastValsetCheckpoint = newCheckpoint;"}
    found: contracts/FxBridgeLogic.sol lines 123-125: checkValidatorSignatures(_currentValidators, _currentPowers, _v, _r, _s, newCheckpoint, state_powerThreshold); state_las
- [ok] mintline: a batch of the FX token mints it to each destination
    {"source": "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419", "file": "contracts/FxBridgeLogic.sol", "line": 208, "has": "IERC20MetadataUpgradeable(state_fxOriginatedToken).mint(_destinations[i], _amounts[i]);"}
    found: contracts/FxBridgeLogic.sol lines 208-208: IERC20MetadataUpgradeable(state_fxOriginatedToken).mint(_destinations[i], _amounts[i]);
- [ok] addtoken: the owner can add a bridge token
    {"source": "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419", "file": "contracts/FxBridgeLogic.sol", "line": 79, "has": "function addBridgeToken(address _tokenAddr) public onlyOwner returns (bool)"}
    found: contracts/FxBridgeLogic.sol lines 79-79: function addBridgeToken(address _tokenAddr) public onlyOwner returns (bool) {
- [ok] notokens: the bridge token list is empty
    {"call": "0x20e7efc18f4d03670edc2fd86b840ab2d01e030d", "fn": "bridgeTokens(uint256)(address)", "args": [0], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] fxtoken: the only other accepted token is the FX token
    {"call": "0x20e7efc18f4d03670edc2fd86b840ab2d01e030d", "fn": "state_fxOriginatedToken()(address)", "is": "0x097c90e1bafe4df4d0efdefd1a128b3246e452c2"}
    found: 0x097c90e1bafe4df4d0efdefd1a128b3246e452c2
- [ok] fxowner: the FX token's owner is another address, not this bridge
    {"call": "0x097c90e1bafe4df4d0efdefd1a128b3246e452c2", "fn": "owner()(address)", "is": "0x3f2ae98f4e1aba32b0777bfc485468d8175eb6a2"}
    found: 0x3f2ae98f4e1aba32b0777bfc485468d8175eb6a2
- [ok] mintfail: the FX token refuses a mint from this bridge
    {"call": "0x097c90e1bafe4df4d0efdefd1a128b3246e452c2", "data": "0x40c10f1900000000000000000000000020e7efc18f4d03670edc2fd86b840ab2d01e030d0000000000000000000000000000000000000000000000000000000000000001", "from": "0x20e7efc18f4d03670edc2fd86b840ab2d01e030d", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] mintowner: the same mint succeeds from the token's owner, so the refusal is about the caller
    {"call": "0x097c90e1bafe4df4d0efdefd1a128b3246e452c2", "data": "0x40c10f1900000000000000000000000020e7efc18f4d03670edc2fd86b840ab2d01e030d0000000000000000000000000000000000000000000000000000000000000001", "from": "0x3f2ae98f4e1aba32b0777bfc485468d8175eb6a2", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] owner: the bridge has an owner
    {"call": "0x20e7efc18f4d03670edc2fd86b840ab2d01e030d", "fn": "owner()(address)", "is": "0xbea332584a468b462100f8bfe5b38b0573ef1e36"}
    found: 0xbea332584a468b462100f8bfe5b38b0573ef1e36
- [ok] ownerlive: the owner has sent 1,292 transactions
    {"nonce": "0xbea332584a468b462100f8bfe5b38b0573ef1e36", "min": 1292}
    found: 1292
- [ok] notpaused: the bridge is not paused
    {"call": "0x20e7efc18f4d03670edc2fd86b840ab2d01e030d", "fn": "paused()(bool)", "is": false}
    found: False
