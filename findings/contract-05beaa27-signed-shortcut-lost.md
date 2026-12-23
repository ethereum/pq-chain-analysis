---
id: contract-05beaa27-signed-shortcut-lost
format: 2
title: Signed withdrawals and transfers stop for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when a user's account takes real code; the delayed direct withdrawal remains available.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  code: bytecode
  code_url: https://etherscan.io/address/0x05beaa27bd1ca750684b02483100ad43eb24d450#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 180
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users to finish any signed transfer before moving their accounts to real code; direct withdrawals stay
  open.
evidence_level: bytecode
checks:
- id: code
  code: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  is: contract
  bytes: 20135
  says: the address holds 20,135 bytes of contract code at the block
  for:
  - what
- id: sel-admin
  selector: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: withdrawAdmin(address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the withdrawAdmin selector
  for:
  - what
- id: sel-transfer
  selector: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: transferTokens(address,address,address,uint256,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the transferTokens selector
  for:
  - what
- id: sel-request
  selector: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: withdrawRequest(address,uint256)
  says: the code has the withdrawRequest selector
  for:
  - what
- id: sel-user
  selector: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: withdrawUser(uint256)
  says: the code has the withdrawUser selector
  for:
  - what
- id: sel-1271
  selector: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - notes
- id: no-upgrade
  selector: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: no-impl-slot
  storage: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-admin-slot
  storage: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: no-beacon-slot
  storage: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
- id: gas-pattern
  bytecode: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  has: 61646e5a03f1
  says: the recovery call gets all remaining gas minus 25,710, not a fixed amount
  for:
  - notes
- id: prefix
  bytecode: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes the 32-byte Ethereum Signed Message prefix
  for:
  - what
- id: role-withdraw
  bytecode: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  has: '7769746864726177'
  says: the withdraw path checks a withdraw role string
  for:
  - evidence-1
  - what
- id: role-transfer
  bytecode: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  has: 7472616e7366657220746f6b656e73
  says: the transfer path checks a transfer tokens role string
  for:
  - evidence-1
  - what
- id: admin-ok
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  data: '0x34643b5d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000009652d01fc9645117a94bb476e84e5d601513e6ee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c6a9707798af10747ab64ad07cb89fe96cf103b0a2373dbdf7a4ec3373a3b1e3238eeb8181db31247329475c54dd6e83b95cf8a77d6300a46a3b12335e37f8171'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0x05beaa27bd1ca750684b02483100ad43eb24d450':
      stateDiff:
        '0x250faa494d49eb1194a61852a1556beaa7249ef6d1c7c1bc03478f79c25c405e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: withdrawAdmin accepts a signature from the user argument for a caller with the withdraw role
  for:
  - evidence-1
  - justification
  - what
- id: admin-no-role
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  data: '0x34643b5d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000009652d01fc9645117a94bb476e84e5d601513e6ee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c6a9707798af10747ab64ad07cb89fe96cf103b0a2373dbdf7a4ec3373a3b1e3238eeb8181db31247329475c54dd6e83b95cf8a77d6300a46a3b12335e37f8171'
  from: '0x000000000000000000000000000000000000c0de'
  reverts: true
  says: withdrawAdmin reverts for a caller without the withdraw role
  for:
  - what
- id: admin-wrong-user
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  data: '0x34643b5d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c6a9707798af10747ab64ad07cb89fe96cf103b0a2373dbdf7a4ec3373a3b1e3238eeb8181db31247329475c54dd6e83b95cf8a77d6300a46a3b12335e37f8171'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0x05beaa27bd1ca750684b02483100ad43eb24d450':
      stateDiff:
        '0x250faa494d49eb1194a61852a1556beaa7249ef6d1c7c1bc03478f79c25c405e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: withdrawAdmin rejects the signature when the user argument differs
  for:
  - evidence-1
  - what
- id: transfer-ok
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  data: '0xd50a266400000000000000000000000000000000000000000000000000000000000000000000000000000000000000009652d01fc9645117a94bb476e84e5d601513e6ee000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cb8c5df78fcb4a4488810fc5eb53a20bb3f6996917d5a290f90411c2218ce029d6d7bde9beaf551e2cd1959c9abbf8adb87f06fe8a8c289ae7dcb81da3e845f55'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0x05beaa27bd1ca750684b02483100ad43eb24d450':
      stateDiff:
        '0x1bb9eb74bf28481fd9633511f1120db60594d028f611adf6ef269be4ec1738b5': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: transferTokens accepts a signature from the from argument for a caller with the transfer tokens role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-no-role
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  data: '0xd50a266400000000000000000000000000000000000000000000000000000000000000000000000000000000000000009652d01fc9645117a94bb476e84e5d601513e6ee000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cb8c5df78fcb4a4488810fc5eb53a20bb3f6996917d5a290f90411c2218ce029d6d7bde9beaf551e2cd1959c9abbf8adb87f06fe8a8c289ae7dcb81da3e845f55'
  from: '0x000000000000000000000000000000000000c0de'
  reverts: true
  says: transferTokens reverts for a caller without the transfer tokens role
  for:
  - what
- id: transfer-wrong-from
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  data: '0xd50a26640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cb8c5df78fcb4a4488810fc5eb53a20bb3f6996917d5a290f90411c2218ce029d6d7bde9beaf551e2cd1959c9abbf8adb87f06fe8a8c289ae7dcb81da3e845f55'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0x05beaa27bd1ca750684b02483100ad43eb24d450':
      stateDiff:
        '0x1bb9eb74bf28481fd9633511f1120db60594d028f611adf6ef269be4ec1738b5': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: transferTokens rejects the signature when the from argument differs
  for:
  - evidence-1
  - what
- id: direct-request
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: withdrawRequest(address,uint256)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 1
  from: '0x9652d01fc9645117a94bb476e84e5d601513e6ee'
  is: 0
  says: any caller can create a withdrawal request with no signature
  for:
  - evidence-2
  - justification
  - what
- id: direct-user-ok
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  data: '0xdab70e3c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9652d01fc9645117a94bb476e84e5d601513e6ee'
  override:
    '0x05beaa27bd1ca750684b02483100ad43eb24d450':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7af': '0x0000000000000000000000009652d01fc9645117a94bb476e84e5d601513e6ee'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b0': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b2': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b3': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x3a69316418023f98e18cd307427348e915f621035ec75cff9c1a54a742acd96c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the request owner can collect the withdrawal after the delay with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-user-other
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  data: '0xdab70e3c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x05beaa27bd1ca750684b02483100ad43eb24d450':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7af': '0x0000000000000000000000009652d01fc9645117a94bb476e84e5d601513e6ee'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b0': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b2': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b3': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x3a69316418023f98e18cd307427348e915f621035ec75cff9c1a54a742acd96c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: another caller cannot collect the request owner's withdrawal
  for:
  - evidence-2
- id: delay
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: delay()(uint256)
  is: 86400
  says: the direct withdrawal delay is one day
  for:
  - evidence-2
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  is: '100000000000000000'
  says: the contract held 0.1 ETH at the block
  for:
  - evidence-2
  - what
  - whose
- id: tokens-total
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: tokensTotal(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '100000000000000000'
  says: the tracked total of ETH deposits equals the contract's 0.1 ETH
  for:
  - evidence-2
  - what
  - whose
- id: fee-bal
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  is: 0
  says: the fee account has no ETH balance credited
  for:
  - evidence-2
  - whose
- id: request-len
  storage: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  slot: '0x9'
  is: 0
  says: no withdrawal request is stored at the block
  for:
  - evidence-2
- id: fee-role
  call: '0x05beaa27bd1ca750684b02483100ad43eb24d450'
  fn: hasRole(address,string)(bool)
  args:
  - '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  - token whitelist
  is: true
  says: the fee account holds the token whitelist role, so roles are in use
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: an account with real code can vouch for its signature in the same transaction
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05beaa27, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 is marked Fixed by vouch, but the card has no unfixed; its own sentences say a
    role holder relays the user-signed withdrawal or transfer, so the ecrecover check runs in the role holder''s
    transaction where the signer''s code cannot have run first (the caller must hold the role, not the user) - the
    card should state unfixed: no-vouch (the census read: third-party). (the card was edited after this answer)'
- who: reader-179, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified exchange (20,135 bytes, not a proxy, no upgrade): withdrawAdmin and transferTokens are
    role-gated (withdraw / transfer tokens) and require ecrecover of the prefixed arguments to equal the named user;
    withdrawRequest is open to any caller and withdrawUser pays the owner after the 86400 s delay, debiting amount
    + fee. Holds 0.1 ETH, equal to tokensTotal(ETH), fee balance 0, so users'' deposits. PQ-19 INFORMATIONAL, impact
    liveness, candidate (bytecode evidence; three open questions: role holders, unpriced tokens, use of the signed
    paths). Refuter objected that PQ-19 is covered by a vouch and the card lacked unfixed: the role holder sends
    the transaction and nothing calls the user''s account first, so the user cannot vouch. Reader agreed, added
    unfixed: no-vouch and rewrote What happens/mechanism/ruled_out; resubmitted ACCEPTED.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawAdmin and transferTokens are role-gated and require ecrecover to equal the named user; the role holder sends so the user cannot vouch (no-vouch); withdrawRequest/withdrawUser stay open after the 86400s delay; 0.1 ETH is user deposits."
  claims: "20f29ddf61d0d9616cf52ff234a56f794f40b2b74077930c9ec37f3b53f0ee1e"
related: []
---

## What happens

The exchange holds deposits; a role holder relays signed withdrawals and transfers. ECDSA must recover the named user; real code stops recovery. The role holder sends, so the user cannot vouch; an EIP-7702 delegation still recovers. Users can still request and collect a withdrawal after a delay.

## Evidence

- The [code](https://etherscan.io/address/0x05beaa27bd1ca750684b02483100ad43eb24d450#code) gates both signed functions on a role and requires ecrecover to return the user argument.
- The [contract](https://etherscan.io/address/0x05beaa27bd1ca750684b02483100ad43eb24d450#code) lets any caller create a withdrawal request and pays the request owner after a one-day delay; it held 0.1 ETH, all user deposits.
- The [amended EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) lets an account with real code vouch for its signature in the same transaction; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

Not a proxy. Deposits credit balance[token][msg.sender] and tokensTotal[token].  withdrawRequest pushes a request; withdrawUser(id) pays the owner after delay (slot 8 = 86,400 s), debiting balance[token][user] by amount + fee and paying ETH with a 2,300-gas CALL or an ERC20 transfer. The signed paths withdrawAdmin and transferTokens require a role ("withdraw" / "transfer tokens"), hash the 32-byte-prefixed arguments, call ecrecover with gasleft() - 0x646e, require the result to equal the named user, and mark the hash used. withdrawAdmin calls the payout helper; transferTokens moves balance[token][from] to to and the fee account internally. Under EIP-8151 ecrecover returns nothing for real code (a delegation still recovers), so both signed calls revert for a user whose account takes real code; the direct request and delayed withdrawal have no signature and remain. The role holder sends the transaction and nothing calls the user's account first, so the user's code cannot vouch; the direct path was never lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas: the ecrecover CALL gets GAS - 0x646e, not a constant (gas-pattern).
- Ruled out: An ERC-1271 path: no isValidSignature selector (sel-1271).
- Ruled out: No direct exit: withdrawRequest is open to any caller; withdrawUser succeeds for the owner (direct-request, direct-user-ok, direct-user-other).
- Ruled out: Funds locked by the 2,300-gas payout: the holder sends the direct withdrawal, so the holder's own withdrawal takes it; no receive code is shown; impact stays liveness.
- Ruled out: A signature re-checked after reliance: both signed functions check and use the signature in the same call.
- Ruled out: Proxy or upgrade: EIP-1967 slots empty and no upgrade selector (no-impl-slot, no-upgrade).
- Ruled out: Other ecrecover callers: two ecrecover CALLs (withdrawAdmin, transferTokens); trade's DELEGATECALLs go to fixed slice library 0x1bfe712f14ecaf891e0919172192e56e621bce9a with no ecrecover call.
- Ruled out: Role holders: not enumerable and logs were not read; the fee account holds the token whitelist role (fee-role).
- Ruled out: Replay or sender gas limit: the dossier has no replay or failing transaction.
- Ruled out: A vouch: the role holder sends the transaction and nothing calls the user's account first, so the user's account cannot vouch in it (unfixed: no-vouch).

### Questions

- Which addresses hold the withdraw and transfer tokens roles? Event logs would show it; the mapping is not enumerable from state.
- Does the contract hold unpriced tokens besides the 0.1 ETH? The tool counts ETH and priced tokens only.
- Has either signed path been used? The request array is empty, but event logs were not read.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
