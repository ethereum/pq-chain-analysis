# The author proposes: not-affected

A Safe transaction guard runs only where a Safe points its guard slot at it, and no user of this code family points at this address. This address holds the guard's code, but no transaction called it in the 90 days before the block (the study's read), and the one Safe the study saw transact through this code family (0xA82bCC5b1942c3bf74c8eef18e1a6e0d8fafa4cb) has no observer entry, no timelock entry and a zero last-transaction time on this deployment; the verified source writes that time in two places only, at registration and in the post-execution hook, and erases it nowhere, so that Safe never registered with and never executed a transaction through this deployment. At the study block, and at the block of the family's placed transaction, that Safe's guard slot holds the family's other deployment 0x5cfe246e7f5d2473e34d0f2b33552076a682d68c, whose last-transaction time for the Safe is that transaction's timestamp and whose observer entry is set: the other deployment is the registered, working guard, and the row for the code in use belongs to it. Nothing here is closed: any Safe could still register with this deployment, which would be a new use of it.

Questions:
- Whether a Safe other than 0xA82bCC5b1942c3bf74c8eef18e1a6e0d8fafa4cb ever registered with this deployment shows only in its registration logs, which this review does not scan; any such Safe has not transacted through this guard in the 90 days before the block, since no transaction called the address.

# The author's checks, as run

- [ok] guard-code: this address holds a contract of the family's 4,507 bytes: the guard's code runs here
    {"code": "0xd1bb6a77bdbc868b4b15f795e9eaa7665e8c6203", "is": "contract", "bytes": 4507}
    found: contract, 4,507 bytes
- [ok] no-observer: this deployment holds no observer for the one Safe the study saw transact through this code family
    {"call": "0xd1bb6a77bdbc868b4b15f795e9eaa7665e8c6203", "fn": "safeObserver(address)(address)", "args": ["0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb"], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-timelock: no timelock is registered for that Safe on this deployment
    {"call": "0xd1bb6a77bdbc868b4b15f795e9eaa7665e8c6203", "fn": "safeTimelock(address)(uint256)", "args": ["0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb"], "is": 0}
    found: 0
- [ok] zero-last-tx: the last-transaction time this deployment holds for that Safe is zero
    {"call": "0xd1bb6a77bdbc868b4b15f795e9eaa7665e8c6203", "fn": "safeLastTxTime(address)(uint256)", "args": ["0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb"], "is": 0}
    found: 0
- [ok] reg-writes: the function that registers a guard writes the last-transaction time for the Safe that registers
    {"source": "0xd1bb6a77bdbc868b4b15f795e9eaa7665e8c6203", "file": "contracts/MixinSafeGuard.sol", "lines": [19, 21], "has": "safeLastTxTime[msg.sender] = block.timestamp;"}
    found: contracts/MixinSafeGuard.sol lines 19-21: safeObserver[msg.sender] = observerAddress; safeTimelock[msg.sender] = timelock; safeLastTxTime[msg.sender] = block.time
- [ok] hook-writes: the guard's post-execution hook writes the last-transaction time after every guarded execution
    {"source": "0xd1bb6a77bdbc868b4b15f795e9eaa7665e8c6203", "file": "contracts/MixinSafeGuard.sol", "lines": [75, 77], "has": "safeLastTxTime[msg.sender] = block.timestamp;"}
    found: contracts/MixinSafeGuard.sol lines 75-77: function checkAfterExecution(bytes32, bool) external override { safeLastTxTime[msg.sender] = block.timestamp; }
- [ok] guard-slot-now: at the study block the known Safe's guard slot holds the family's other deployment, not this address
    {"storage": "0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb", "slot": "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8", "is": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c"}
    found: 0x0000000000000000000000005cfe246e7f5d2473e34d0f2b33552076a682d68c
- [ok] guard-slot-at-tx: the same slot held the other deployment when the family's placed transaction ran
    {"storage": "0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb", "slot": "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8", "at": 26350264, "is": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c"}
    found: 0x0000000000000000000000005cfe246e7f5d2473e34d0f2b33552076a682d68c
- [ok] other-deploy-ran: the other deployment's last-transaction time for that Safe is 1,793,901,359, the placed transaction's timestamp of 2026-11-05
    {"call": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "fn": "safeLastTxTime(address)(uint256)", "args": ["0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb"], "is": 1793901359}
    found: 1793901359
- [ok] other-deploy-observer: the other deployment is the registered guard, holding an observer for that Safe
    {"call": "0x5cfe246e7f5d2473e34d0f2b33552076a682d68c", "fn": "safeObserver(address)(address)", "args": ["0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb"], "is": "0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff"}
    found: 0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff
- [ok] placed-tx: the family's placed transaction called that Safe and succeeded
    {"tx": "0xaf9652738d95968e5f76b3b624f0c6d2a9b0ba4b8a0656b513891d0a40a2a370", "to": "0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb", "ok": true}
    found: block 26,350,264, to 0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb, succeeded
