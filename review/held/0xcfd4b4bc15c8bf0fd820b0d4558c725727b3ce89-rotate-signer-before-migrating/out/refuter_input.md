# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ankr POL pool notary must rotate its key before that account takes real code

Contract: PolygonPool_R8 0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89 · project ankr
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x82af704a46d358b979f64b2e43823097312adf3d#code)

Why this severity: Nothing breaks unless the notary account takes real code; the owner replaces the key, and a delegation still works.

What happens: The pool takes an unstake fee in the Ankr token only when a signature recovers to its stored notary key. The key is set and holds no code; if its account takes real code, those unstakes revert until the owner rotates it. An unstake whose fee and use-before block are both zero skips the signature.

What the team can do: Keep the notary account free of contract code, or rotate the key with setNotary before that account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x82af704a46d358b979f64b2e43823097312adf3d#code) requires the unstake fee signature to recover to the stored notary key.
- [Ankr's documentation](https://github.com/Ankr-network/ankr-docs/blob/764618a64d51657eaa916a56d4c096488a6fcaf6/pages/staking-extra/staking-smart-contracts.mdx) names this address its POL pool.
- The pool [holds 7.3 POL](https://etherscan.io/address/0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89) — exactly its two pending stakes (6.198 and 1.105 tokens).

# Sentences of What happens

- what-1: The pool takes an unstake fee in the Ankr token only when a signature recovers to its stored notary key.  (checks: collectcall, feebranch, sigcheck, notaryslot)
- what-2: The key is set and holds no code; if its account takes real code, those unstakes revert until the owner rotates it.  (checks: notaryslot, notarycode, recoverzero, recoverrevert, feebranch, setnotary, owner, safenonce)
- what-3: An unstake whose fee and use-before block are both zero skips the signature.  (checks: zerofee)

# Other parts and their checks

- evidence-1: checks sigcheck
- evidence-2: checks docs, proxytarget, implcode, implslice
- evidence-3: checks polbal, pendstakes
- justification: checks sigcheck, notarycode, setnotary, owner, safenonce
- action: checks setnotary, owner, safenonce, notarycode
- whose (users): checks polbal, pendstakes, feebranch
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "ankr"}

# The author's checks, as run

- [ok] sigcheck: the unstake fee signature is recovered with ECDSA and compared with the stored notary key
    {"source": "0x82af704a46d358b979f64b2e43823097312adf3d", "file": "contracts/upgrades/PolygonPool_R8.sol", "line": 488, "has": "return ECDSAUpgradeable.recover(payloadHash, signature) == _notary;"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 488-488: return ECDSAUpgradeable.recover(payloadHash, signature) == _notary;
- [ok] feebranch: a token-fee unstake reverts unless that check passes, then takes the fee from the staker's Ankr token balance
    {"source": "0x82af704a46d358b979f64b2e43823097312adf3d", "file": "contracts/upgrades/PolygonPool_R8.sol", "lines": [333, 339], "has": "PolygonPool: invalid unstake fee signature"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 333-339: } else { require(block.number < useBeforeBlock, "PolygonPool: fee approval expired"); require( _checkUnstakeAnkrFeeSigna
- [ok] collectcall: each unstake entry passes the caller's fee, use-before block and signature to the fee collector
    {"source": "0x82af704a46d358b979f64b2e43823097312adf3d", "file": "contracts/upgrades/PolygonPool_R8.sol", "lines": [269, 270], "has": "_collectFee(msg.sender, fee, useBeforeBlock, signature);"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 269-270: function unstake(uint256 amount, uint256 fee, uint256 useBeforeBlock, bytes memory signature) override external payable 
- [ok] zerofee: the fee collector's zero-fee branch reads no signature
    {"source": "0x82af704a46d358b979f64b2e43823097312adf3d", "file": "contracts/upgrades/PolygonPool_R8.sol", "lines": [328, 332], "has": "if (fee == 0 && useBeforeBlock == 0)"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 328-332: if (fee == 0 && useBeforeBlock == 0) { require(msg.value >= ethUnstakeFee, "PolygonPool: not enough ETH to pay fee"); ad
- [ok] ankrname: the pool's own fee check is named for Ankr's token
    {"source": "0x82af704a46d358b979f64b2e43823097312adf3d", "file": "contracts/upgrades/PolygonPool_R8.sol", "line": 484, "has": "function _checkUnstakeAnkrFeeSignature("}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 484-484: function _checkUnstakeAnkrFeeSignature(
- [ok] setnotary: the owner alone replaces the key, with one call
    {"source": "0x82af704a46d358b979f64b2e43823097312adf3d", "file": "contracts/upgrades/PolygonPool_R8.sol", "lines": [451, 452], "has": "function setNotary(address notary) public onlyOwner"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 451-452: function setNotary(address notary) public onlyOwner { _notary = notary;
- [ok] recoverzero: the library treats a zero answer from the precompile as an invalid signature
    {"source": "0x82af704a46d358b979f64b2e43823097312adf3d", "file": "cryptography/ECDSAUpgradeable.sol", "lines": [170, 173], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0))"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 170-173: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] recoverrevert: the library's recover throws that error, which reverts the call
    {"source": "0x82af704a46d358b979f64b2e43823097312adf3d", "file": "cryptography/ECDSAUpgradeable.sol", "lines": [100, 102], "has": "(address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error);"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 100-102: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered;
- [ok] notaryslot: the stored notary key the signature is compared with
    {"storage": "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89", "slot": "0xcc", "is": "0x000000000000000000000000cc96eec323be48530802feb8d48b7838eccd123b"}
    found: 0x000000000000000000000000cc96eec323be48530802feb8d48b7838eccd123b
- [ok] opsame: the pool's operator account is the same address as the notary key
    {"storage": "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89", "slot": "0xcb", "is": "0x000000000000000000000000cc96eec323be48530802feb8d48b7838eccd123b"}
    found: 0x000000000000000000000000cc96eec323be48530802feb8d48b7838eccd123b
- [ok] stakers: the pool has recorded 507 staker entries
    {"storage": "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89", "slot": "0xca", "is": 507}
    found: 0x00000000000000000000000000000000000000000000000000000000000001fb
- [ok] stakergap: the operator's claim sweep has consumed 505 of them, leaving two deposits pending
    {"storage": "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89", "slot": "0xd0", "is": 505}
    found: 0x00000000000000000000000000000000000000000000000000000000000001f9
- [ok] proxytarget: the documented pool's implementation slot names 0x82af704a46d358b979f64b2e43823097312adf3d at the block
    {"storage": "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x82af704a46d358b979f64b2e43823097312adf3d"}
    found: 0x00000000000000000000000082af704a46d358b979f64b2e43823097312adf3d
- [ok] notarycode: the notary account holds no code at the block
    {"code": "0xcc96eec323be48530802feb8d48b7838eccd123b", "is": "empty"}
    found: empty, 0 bytes
- [ok] implcode: the implementation behind the documented pool is a 15,167-byte contract, this code's size
    {"code": "0x82af704a46d358b979f64b2e43823097312adf3d", "is": "contract", "bytes": 15167}
    found: contract, 15,167 bytes
- [ok] implslice: its code carries the family card's distinctive runtime bytes: the same code
    {"bytecode": "0x82af704a46d358b979f64b2e43823097312adf3d", "has": "0x806331884332146103415780633f12b57e1461035757600080fd5b80628179701461024a57806306394c9b1461027657806306e508d21461029857806319c650"}
    found: present in 15,167 bytes
- [ok] owner: the pool's owner, which alone can call setNotary
    {"call": "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89", "fn": "owner()(address)", "is": "0xa3464e1b86ee6941a600f9f69c61a47322af918f"}
    found: 0xa3464e1b86ee6941a600f9f69c61a47322af918f
- [ok] safenonce: the owner Safe's execution counter reads 79: it has executed 79 transactions and acts
    {"call": "0xa3464e1b86ee6941a600f9f69c61a47322af918f", "fn": "nonce()(uint256)", "is": 79}
    found: 79
- [ok] safethresh: the owner is a Safe with threshold 3
    {"call": "0xa3464e1b86ee6941a600f9f69c61a47322af918f", "fn": "getThreshold()(uint256)", "is": 3}
    found: 3
- [ok] safeversion: the owner answers the Safe version call: it is a Safe
    {"call": "0xa3464e1b86ee6941a600f9f69c61a47322af918f", "fn": "VERSION()(string)", "is": "1.3.0"}
    found: 1.3.0
- [ok] adminowner: the same Safe owns the proxy's admin contract
    {"call": "0x105dde3c9d87bd4c600c20afa0e39ea77aab0548", "fn": "owner()(address)", "is": "0xa3464e1b86ee6941a600f9f69c61a47322af918f"}
    found: 0xa3464e1b86ee6941a600f9f69c61a47322af918f
- [ok] polbal: the pool holds 7.3 POL at the block
    {"call": "0x455e53cbb86018ac2b8092fdcd39d8444affc3f6", "fn": "balanceOf(address)(uint256)", "args": ["0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"], "is": 7303468750000000000}
    found: 7303468750000000000
- [ok] pendstakes: the two stakes still pending are 6.198 and 1.105 POL, which sum to the balance
    {"call": "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89", "fn": "getPendingStakes()(address[],uint256[])", "is": [["0x4fac1acb3b89406aa07891507ab0111cf2a54e9f", "0x9a980e22322bd938d95993a2f04e5db6e2aae746"], [6198000000000000000, 1105468750000000000]]}
    found: ('0x4fac1acb3b89406aa07891507ab0111cf2a54e9f', '0x9a980e22322bd938d95993a2f04e5db6e2aae746'), (6198000000000000000, 1105468750000000000)
- [ok] execfalse: a valid signature by another account fails: the check compares against the stored key
    {"call": "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89", "fn": "_checkUnstakeAnkrFeeSignature(uint256,uint256,address,bytes)(bool)", "args": ["1", "26439000", "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "0xff2de98f25fc7443161f38f38b0bebf094baf59092ad3ac1f89b384adc426bb868fa85cd89aee8774ab3e2d0ee4324cc0b0a7fa24487303e946f6a57c3d1b7751c"], "is": false}
    found: False
- [ok] execmatch: with the stored key replaced by the signer's address in a simulation, the check passes: the signed path is live at the block
    {"call": "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89", "fn": "_checkUnstakeAnkrFeeSignature(uint256,uint256,address,bytes)(bool)", "args": ["1", "26439000", "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "0xff2de98f25fc7443161f38f38b0bebf094baf59092ad3ac1f89b384adc426bb868fa85cd89aee8774ab3e2d0ee4324cc0b0a7fa24487303e946f6a57c3d1b7751c"], "override": {"0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89": {"stateDiff": {"0x00000000000000000000000000000000000000000000000000000000000000cc": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}}}, "is": true}
    found: True
- [skip] docs: Ankr's own documentation names the proxy 0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89 its POL pool
    {"ref": "https://github.com/Ankr-network/ankr-docs/blob/764618a64d51657eaa916a56d4c096488a6fcaf6/pages/staking-extra/staking-smart-contracts.mdx"}
    found: a written record, not re-run
