---
id: contract-39720ae0-signed-shortcut-lost
format: 2
title: Signed withdrawals and transfers stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a user's account takes real code; the delayed direct withdrawal remains available.
category: migration-notice
pattern: PQ-19
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x39720ae04ea011f844a653db7f2ddf009ce37025#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
unfixed: no-vouch
action: Tell users to finish any signed transfer before moving their accounts to real code; direct withdrawals stay
  open.
evidence_level: bytecode
checks:
- id: code
  code: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  is: contract
  bytes: 20135
  says: the address holds 20,135 bytes of contract code at the block
  for:
  - what
- id: sel-admin
  selector: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  fn: withdrawAdmin(address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the withdrawAdmin selector
  for:
  - what
- id: sel-transfer
  selector: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  fn: transferTokens(address,address,address,uint256,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the transferTokens selector
  for:
  - what
- id: sel-request
  selector: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  fn: withdrawRequest(address,uint256)
  says: the code has the withdrawRequest selector
  for:
  - what
- id: sel-user
  selector: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  fn: withdrawUser(uint256)
  says: the code has the withdrawUser selector
  for:
  - what
- id: sel-1271
  selector: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - notes
- id: no-upgrade
  selector: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: no-impl-slot
  storage: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-admin-slot
  storage: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: no-beacon-slot
  storage: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
- id: gas-pattern
  bytecode: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  has: 61646e5a03f1
  says: the recovery call gets all remaining gas minus 25,710, not a fixed amount
  for:
  - notes
- id: prefix
  bytecode: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes the 32-byte Ethereum Signed Message prefix
  for:
  - what
- id: role-withdraw
  bytecode: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  has: '7769746864726177'
  says: the withdraw path checks a withdraw role string
  for:
  - evidence-1
  - what
- id: role-transfer
  bytecode: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  has: 7472616e7366657220746f6b656e73
  says: the transfer path checks a transfer tokens role string
  for:
  - evidence-1
  - what
- id: admin-ok
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  data: '0x34643b5d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e66a129310c0006148632e864d2c8475d076c79b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c47fa272d1cc284a9cd50b9740d816874f9a1034ffbc3830a7701d97945f803c568c25c600bd47d2f2027ae8f4b13b344427fdff9436a19e4e32181da8604ca2e'
  from: '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  is: 0x
  says: withdrawAdmin accepts a test key's signature for its user argument when the deployer sends it
  for:
  - evidence-1
  - justification
  - what
- id: admin-no-role
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  data: '0x34643b5d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e66a129310c0006148632e864d2c8475d076c79b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c47fa272d1cc284a9cd50b9740d816874f9a1034ffbc3830a7701d97945f803c568c25c600bd47d2f2027ae8f4b13b344427fdff9436a19e4e32181da8604ca2e'
  from: '0x000000000000000000000000000000000000c0de'
  reverts: true
  says: withdrawAdmin reverts for a caller without the withdraw role
  for:
  - what
- id: admin-wrong-user
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  data: '0x34643b5d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c47fa272d1cc284a9cd50b9740d816874f9a1034ffbc3830a7701d97945f803c568c25c600bd47d2f2027ae8f4b13b344427fdff9436a19e4e32181da8604ca2e'
  from: '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  reverts: true
  says: withdrawAdmin rejects the signature when the user argument differs
  for:
  - evidence-1
  - what
- id: admin-empty
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  data: '0x34643b5d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e66a129310c0006148632e864d2c8475d076c79b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000568c25c600bd47d2f2027ae8f4b13b344427fdff9436a19e4e32181da8604ca2e'
  from: '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  reverts: true
  says: withdrawAdmin reverts when the signature recovers nobody
  for:
  - justification
  - what
- id: transfer-ok
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  data: '0xd50a26640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e66a129310c0006148632e864d2c8475d076c79b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cbde5abd2628bbb635fa2504a2c99dba43b9a8a9562dd78121e342bef95173f275fcaa1c4dff279a36d3d85b92843ffbc2c4737c67ddb236b2d35b4f55ae8077b'
  from: '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  is: 0x
  says: transferTokens accepts a test key's signature for its from argument when the deployer sends it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-no-role
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  data: '0xd50a26640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e66a129310c0006148632e864d2c8475d076c79b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cbde5abd2628bbb635fa2504a2c99dba43b9a8a9562dd78121e342bef95173f275fcaa1c4dff279a36d3d85b92843ffbc2c4737c67ddb236b2d35b4f55ae8077b'
  from: '0x000000000000000000000000000000000000c0de'
  reverts: true
  says: transferTokens reverts for a caller without the transfer tokens role
  for:
  - what
- id: transfer-wrong-from
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  data: '0xd50a26640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cbde5abd2628bbb635fa2504a2c99dba43b9a8a9562dd78121e342bef95173f275fcaa1c4dff279a36d3d85b92843ffbc2c4737c67ddb236b2d35b4f55ae8077b'
  from: '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  reverts: true
  says: transferTokens rejects the signature when the from argument differs
  for:
  - evidence-1
  - what
- id: transfer-empty
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  data: '0xd50a26640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e66a129310c0006148632e864d2c8475d076c79b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000055fcaa1c4dff279a36d3d85b92843ffbc2c4737c67ddb236b2d35b4f55ae8077b'
  from: '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  reverts: true
  says: transferTokens reverts when the signature recovers nobody
  for:
  - justification
  - what
- id: direct-request
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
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
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  data: '0xdab70e3c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9652d01fc9645117a94bb476e84e5d601513e6ee'
  override:
    '0x39720ae04ea011f844a653db7f2ddf009ce37025':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7af': '0x0000000000000000000000009652d01fc9645117a94bb476e84e5d601513e6ee'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b0': '0x0000000000000000000000007777777777777777777777777777777777777777'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b2': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b3': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xe4833d722790bfa6e92dfd82e309f63e62c1d31dda29473795450eb053deae7d': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xa14c3d6b574d1e531bee9df1e006eb7a6ee252ea8d6813584085ea67274934ab': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x7777777777777777777777777777777777777777':
      code: '0x60015f5260205ff3'
  is: 0x
  says: with a deposit of a stand-in token and a request in storage, its owner collects the withdrawal with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-user-other
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  data: '0xdab70e3c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x39720ae04ea011f844a653db7f2ddf009ce37025':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7af': '0x0000000000000000000000009652d01fc9645117a94bb476e84e5d601513e6ee'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b0': '0x0000000000000000000000007777777777777777777777777777777777777777'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b2': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b3': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xe4833d722790bfa6e92dfd82e309f63e62c1d31dda29473795450eb053deae7d': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xa14c3d6b574d1e531bee9df1e006eb7a6ee252ea8d6813584085ea67274934ab': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x7777777777777777777777777777777777777777':
      code: '0x60015f5260205ff3'
  reverts: true
  says: another caller cannot collect the request owner's withdrawal
  for:
  - evidence-2
- id: delay
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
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
  - '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-2
  - what
  - notes
- id: tokens-total
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  fn: tokensTotal(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: its tracked total of ETH deposits is zero
  for:
  - evidence-2
  - notes
- id: request-len
  storage: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  slot: '0x9'
  is: 0
  says: no withdrawal request is stored at the block
  for:
  - evidence-2
- id: fee-role
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  fn: hasRole(address,string)(bool)
  args:
  - '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  - token whitelist
  is: true
  says: the deployer holds the token whitelist role, given at deployment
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
- id: role-w
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  fn: hasRole(address,string)(bool)
  args:
  - '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  - withdraw
  is: true
  says: the deployer holds the withdraw role, so it can send that signed call
  for:
  - what
  - notes
- id: role-t
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  fn: hasRole(address,string)(bool)
  args:
  - '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  - transfer tokens
  is: true
  says: the deployer holds the transfer tokens role, so it can send that signed call
  for:
  - what
  - notes
- id: dep-code
  code: '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  is: empty
  says: the deployer is an account without code
  for:
  - notes
- id: setup-open
  call: '0x39720ae04ea011f844a653db7f2ddf009ce37025'
  data: '0xe5e97c650000000000000000000000003d1ba9be9f66b8ee101911bc36d3fb562eac22440000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  is: 0x
  says: the deployer can still list a token at the block, so the exchange can be put to use
  for:
  - evidence-2
  - notes
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a40a-ea78-720e-aaf3-635a2e15046e, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed withdrawAdmin and transferTokens calls pass for a test key and revert on empty recovery at this address, while the unsigned request and delayed withdrawal stay open; the deployer's roles keep the copy usable."
  claims: "7f0bac102bf3b4559c9373400d63daece1ce0c0bd2852764db689ccd2df2a4ce"
related:
- contract-05beaa27-signed-shortcut-lost
---

## What happens

This unused exchange lets a role holder relay users' signed withdrawals and transfers. ECDSA must recover the named user; real code stops recovery. The role holder sends, so the user cannot vouch; an EIP-7702 delegation still recovers. Users can still request and collect a withdrawal after a delay.

## Evidence

- The [code](https://etherscan.io/address/0x39720ae04ea011f844a653db7f2ddf009ce37025#code) gates both signed functions on a role and requires ecrecover to return the user argument.
- The [contract](https://etherscan.io/address/0x39720ae04ea011f844a653db7f2ddf009ce37025#code) lets any caller create a withdrawal request and pays the request owner after a one-day delay. It is unused: it holds no ETH and has no request, but its deployer can still set it up.
- The [amended EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) lets an account with real code vouch for its signature in the same transaction; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

Not a proxy. Deposits credit balance[token][msg.sender] and tokensTotal[token].  withdrawRequest pushes a request; withdrawUser(id) pays the owner after delay (slot 8 = 86,400 s), debiting balance[token][user] by amount + fee and paying ETH with a 2,300-gas CALL or an ERC20 transfer. The signed paths withdrawAdmin and transferTokens require a role ("withdraw" / "transfer tokens"), hash the 32-byte-prefixed arguments, call ecrecover with gasleft() - 0x646e, require the result to equal the named user, and mark the hash used. withdrawAdmin calls the payout helper; transferTokens moves balance[token][from] to to and the fee account internally. Under EIP-8151 ecrecover returns nothing for real code (a delegation still recovers), so both signed calls revert for a user whose account takes real code; the direct request and delayed withdrawal have no signature and remain. The role holder sends the transaction and nothing calls the user's account first, so the user's code cannot vouch; the direct path was never lost.

At the block this copy is dormant: no ETH, no tracked ETH deposit and no withdrawal request. Its deployer, 0xc513038a, holds the withdraw and transfer tokens roles and made four token-listing calls in 2018. It can still list a token, so users could deposit again.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Ruled out: Fixed gas: the ecrecover CALL gets GAS - 0x646e, not a constant (gas-pattern).
- Ruled out: An ERC-1271 path: no isValidSignature selector (sel-1271).
- Ruled out: No direct exit: withdrawRequest is open to any caller; withdrawUser pays its owner a stand-in token whose deposit and request the check puts in storage.
- Ruled out: Funds locked by the 2,300-gas payout: the holder sends the direct withdrawal, so the holder's own withdrawal takes it; no receive code is shown; impact stays liveness.
- Ruled out: A signature re-checked after reliance: both signed functions check and use the signature in the same call.
- Ruled out: Proxy or upgrade: EIP-1967 slots empty and no upgrade selector (no-impl-slot, no-upgrade).
- Ruled out: Other ecrecover callers: two ecrecover CALLs (withdrawAdmin, transferTokens); trade's DELEGATECALLs go to fixed slice library 0x1bfe712f14ecaf891e0919172192e56e621bce9a with no ecrecover call.
- Ruled out: Role holders: the deployer holds both roles (role-w, role-t); a full list was not read.
- Ruled out: Replay or sender gas limit: the dossier has no replay or failing transaction.
- Ruled out: A vouch: the role holder sends the transaction and nothing calls the user's account first, so the user's account cannot vouch in it (unfixed: no-vouch).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4279: filed as a dormant copy of contract-05beaa27-signed-shortcut-lost, whose card gives the path; its state and its roles were read here.
