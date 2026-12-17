# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
A Safe guard's observer key loses its signed role when its account takes code

Contract: MixinSafeGuard 0x5cfe246e7f5d2473e34d0f2b33552076a682d68c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x5cfe246e7f5d2473e34d0f2b33552076a682d68c#code)

Why this severity: Nothing breaks until the observer's account takes real code; an EIP-7702 delegation keeps matching.

What happens: The guard stores an observer key for a 2-of-3 Safe and blocks any transaction the observer co-signs until a year past the Safe's last execution. Once the observer's account takes real code, its ordinary signature stops matching; approved hashes and contract signatures still match.

What the team can do: Before the observer's account takes real code, keep it an EIP-7702 delegation or confirm by approved hashes; a new key needs a fresh guard.

Evidence:
- The [guard](https://etherscan.io/address/0x5cfe246e7f5d2473e34d0f2b33552076a682d68c#code) recovers the first two signatures of each guarded transaction and, when one matches the stored observer, blocks the transaction for its registered hours.
- The [approved-hash form](https://etherscan.io/address/0x5cfe246e7f5d2473e34d0f2b33552076a682d68c#code) of a signature is matched from its r value with no recovery; an owner sets it by calling the Safe directly.
- The Safe it watches held [750 ETH and 81,000 XIN](https://etherscan.io/address/0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb) at the block.

# Sentences of What happens

- what-1: The guard stores an observer key for a 2-of-3 Safe and blocks any transaction the observer co-signs until a year past the Safe's last execution.  (checks: guard-slot, observer, threshold, safe-owners, observer-stored, recovers-first, recovers-second, ascending-owner, lock, timelock, timelock-hours, reset-clock, guard-called)
- what-2: Once the observer's account takes real code, its ordinary signature stops matching; approved hashes and contract signatures still match.  (checks: ecdsa-plain, ecdsa-ethsign, guard-v0, guard-v1-branch, guard-v1-r, safe-v1)

# Other parts and their checks

- evidence-1: checks recovers-first, recovers-second, observer-stored, lock, timelock
- evidence-2: checks guard-v1-branch, guard-v1-r, safe-v1, approvehash, approvehash-owner
- evidence-3: checks safe-eth, safe-xin, xin-symbol, xin-decimals
- justification: checks obs-code, ecdsa-plain, ecdsa-ethsign
- action: checks approvehash, safe-v1, guard-v1-branch, one-shot
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] guard-slot: the Safe's guard slot holds this guard at the study block
    {"storage": "0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb", "slot": "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8", "is": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c"}
    found: 0x0000000000000000000000005cfe246e7f5d2473e34d0f2b33552076a682d68c
- [ok] observer: the guard's stored observer key for this Safe
    {"call": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "fn": "safeObserver(address)(address)", "args": ["0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb"], "is": "0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff"}
    found: 0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff
- [ok] timelock: the registered wait is 8,760 hours, one year
    {"call": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "fn": "safeTimelock(address)(uint256)", "args": ["0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb"], "is": 8760}
    found: 8760
- [ok] last-write: the guard's last write for the Safe is 1,793,901,359, 2026-11-05 17:55:59 UTC
    {"call": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "fn": "safeLastTxTime(address)(uint256)", "args": ["0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb"], "is": 1793901359}
    found: 1793901359
- [ok] threshold: the Safe's threshold is 2
    {"call": "0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb", "fn": "getThreshold()(uint256)", "args": [], "is": 2}
    found: 2
- [ok] safe-owners: three owners; the observer 0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff is the middle address
    {"call": "0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb", "fn": "getOwners()(address[])", "args": [], "is": ["0x0cb983aa39d3876d2fa90e237e0be62e3ce81dd1", "0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff", "0xa528a6939e9e409fefcd8c4cb063a62eba0817ea"]}
    found: ('0x0cb983aa39d3876d2fa90e237e0be62e3ce81dd1', '0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff', '0xa528a6939e9e409fefcd8c4cb063a62eba0817ea')
- [ok] obs-code: the observer key's account holds no code at the block, so its ordinary signature still matches today
    {"code": "0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff", "is": "empty"}
    found: empty, 0 bytes
- [ok] observer-stored: the key the guard compares against is the stored observer
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "line": 61, "has": "address observer = safeObserver[msg.sender];"}
    found: contracts/MixinSafeGuard.sol lines 61-61: address observer = safeObserver[msg.sender];
- [ok] recovers-first: the guard recovers the first signature of each guarded transaction
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "line": 62, "has": "address currentSigner = recoverSignerAddress(signatures, txHash, 0);"}
    found: contracts/MixinSafeGuard.sol lines 62-62: address currentSigner = recoverSignerAddress(signatures, txHash, 0);
- [ok] recovers-second: when the first is not the observer, the guard recovers the second
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "line": 64, "has": "currentSigner = recoverSignerAddress(signatures, txHash, 1);"}
    found: contracts/MixinSafeGuard.sol lines 64-64: currentSigner = recoverSignerAddress(signatures, txHash, 1);
- [ok] ascending-owner: a verified blob's entries are strictly ascending owners, so the observer, the middle address, lands among the first two entries
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/Safe.sol", "line": 331, "has": "require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, \"GS026\");"}
    found: contracts/Safe.sol lines 331-331: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, "GS026");
- [ok] lock: a match with the observer makes the transaction wait past the last execution by the registered hours
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "line": 71, "has": "require(block.timestamp > lockTime, \"Safe is locked\");"}
    found: contracts/MixinSafeGuard.sol lines 71-71: require(block.timestamp > lockTime, "Safe is locked");
- [ok] timelock-hours: the wait is the stored timelock counted in hours
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "lines": [68, 70], "has": "safeTimelock[msg.sender] *"}
    found: contracts/MixinSafeGuard.sol lines 68-70: uint256 lockTime = safeLastTxTime[msg.sender] + safeTimelock[msg.sender] * 1 hours;
- [ok] reset-clock: every guarded execution restarts the clock the wait is counted from
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "line": 76, "has": "safeLastTxTime[msg.sender] = block.timestamp;"}
    found: contracts/MixinSafeGuard.sol lines 76-76: safeLastTxTime[msg.sender] = block.timestamp;
- [ok] guard-called: the Safe's execution calls its guard's pre-execution check with the signature blob
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/Safe.sol", "line": 177, "has": "Guard(guard).checkTransaction("}
    found: contracts/Safe.sol lines 177-177: Guard(guard).checkTransaction(
- [ok] ecdsa-plain: the plain-signature match is a plain ecrecover, which the change empties for an account with real code
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "line": 104, "has": "return ecrecover(txHash, v, r, s);"}
    found: contracts/MixinSafeGuard.sol lines 104-104: return ecrecover(txHash, v, r, s);
- [ok] ecdsa-ethsign: the eth_sign form is recovered with ecrecover the same way
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "line": 100, "has": "return ecrecover(signedHash, v - 4, r, s);"}
    found: contracts/MixinSafeGuard.sol lines 100-100: return ecrecover(signedHash, v - 4, r, s);
- [ok] guard-v0: a contract-signature entry (v 0) is matched from its r value, with no recovery
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "line": 89, "has": "return address(uint160(uint256(r)));"}
    found: contracts/MixinSafeGuard.sol lines 89-89: return address(uint160(uint256(r)));
- [ok] guard-v1-branch: the guard's approved-hash branch takes the signer from r with no recovery
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "lines": [90, 93], "has": "} else if (v == 1) {"}
    found: contracts/MixinSafeGuard.sol lines 90-93: } else if (v == 1) { // If v is 1 then it is an approved hash // When handling approved hashes the address of the approv
- [ok] guard-v1-r: an approved-hash signature (v 1) is matched from its r value, with no recovery
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "line": 93, "has": "return address(uint160(uint256(r)));"}
    found: contracts/MixinSafeGuard.sol lines 93-93: return address(uint160(uint256(r)));
- [ok] safe-v1: the Safe accepts an approved-hash entry when the hash was approved or the sender is the owner
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/Safe.sol", "line": 321, "has": "require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, \"GS025\");"}
    found: contracts/Safe.sol lines 321-321: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
- [ok] approvehash: an owner approves a transaction hash by calling the Safe directly, which an account with real code can still do
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/Safe.sol", "lines": [342, 344], "has": "approvedHashes[msg.sender][hashToApprove] = 1;"}
    found: contracts/Safe.sol lines 342-344: function approveHash(bytes32 hashToApprove) external { require(owners[msg.sender] != address(0), "GS030"); approvedHashe
- [ok] approvehash-owner: only a stored owner can approve a hash, so the act stays the observer's
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/Safe.sol", "line": 343, "has": "require(owners[msg.sender] != address(0), \"GS030\");"}
    found: contracts/Safe.sol lines 343-343: require(owners[msg.sender] != address(0), "GS030");
- [ok] one-shot: the registration refuses a Safe that already has an observer, so the stored key cannot be replaced on this guard
    {"source": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "file": "contracts/MixinSafeGuard.sol", "lines": [14, 18], "has": "Safe is already guarded"}
    found: contracts/MixinSafeGuard.sol lines 14-18: require( safeObserver[msg.sender] == address(0) && safeTimelock[msg.sender] == 0, "Safe is already guarded" );
- [ok] singleton: the proxy's singleton slot holds the 1.4.1 mastercopy whose verified source the Safe.sol checks read
    {"storage": "0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb", "slot": "0x0", "is": "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"}
    found: 0x00000000000000000000000029fcb43b46531bca003ddc8fcb67ffe91900c762
- [ok] mastercopy-approvehash: the mastercopy's runtime code has approveHash, the function the approved-hash path needs
    {"selector": "0x29fcb43b46531bca003ddc8fcb67ffe91900c762", "fn": "approveHash(bytes32)"}
    found: 0xd4d9bdcd present
- [ok] other-deploy: the family's other deployment holds no observer entry for this Safe
    {"call": "0xd1bb6a77bdbc868b4b15f795e9eaa7665e8c6203", "fn": "safeObserver(address)(address)", "args": ["0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb"], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] safe-eth: the Safe held 750 ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb"], "is": 750000000006789000000}
    found: 750000000006789000000
- [ok] safe-xin: the Safe held 81,000 XIN at the block
    {"call": "0xa974c709cfb4566686553a20790685a47aceaa33", "fn": "balanceOf(address)(uint256)", "args": ["0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb"], "is": 81000000000000000000000}
    found: 81000000000000000000000
- [ok] xin-symbol: the token is XIN
    {"call": "0xa974c709cfb4566686553a20790685a47aceaa33", "fn": "symbol()(string)", "args": [], "is": "XIN"}
    found: XIN
- [ok] xin-decimals: XIN has 18 decimals, so the balance is 81,000 tokens
    {"call": "0xa974c709cfb4566686553a20790685a47aceaa33", "fn": "decimals()(uint8)", "args": [], "is": 18}
    found: 18
