---
id: verifyingpayablepaymaster-0f49e216-signer-upgrade-only
format: 2
title: Paymaster stops sponsoring gas if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the proxy's live owner can upgrade first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  name: VerifyingPayablePaymaster
  code: verified
  code_url: https://etherscan.io/address/0x647b1b0963319dc10ca1c1964813ee1109dd594f#code
  proxy_of: '0x647b1b0963319dc10ca1c1964813ee1109dd594f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe2a87ebd4b6cfee30a835ee905836cefc4025767'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that can replace the signer before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x647b1b0963319dc10ca1c1964813ee1109dd594f'
  file: contracts/paymasters/PayableVerifyingPaymaster/PayableVerifyingPaymaster.sol
  line: 192
  has: if (verifyingSigner != userOpHash.toEthSignedMessageHash().recover(paymasterSignature)) {
  says: the paymaster signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x647b1b0963319dc10ca1c1964813ee1109dd594f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, on which recover reverts
  for:
  - justification
  - what
- id: set
  source: '0x647b1b0963319dc10ca1c1964813ee1109dd594f'
  file: contracts/paymasters/PayableVerifyingPaymaster/PayableVerifyingPaymaster.sol
  lines:
  - 53
  - 61
  has: verifyingSigner = _verifyingSigner;
  says: the signer is written in initialize, the one assignment to it in the contract
  for:
  - action
  - evidence-1
  - what
- id: reinit
  call: '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  fn: initialize(address,address,address)()
  args:
  - '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  - '0x0376a98a1a04a398539163088083a90739985385'
  - '0x0376a98a1a04a398539163088083a90739985385'
  from: '0x0376a98a1a04a398539163088083a90739985385'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again, even for the owner
  for:
  - action
  - evidence-1
  - what
- id: signer
  call: '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  fn: verifyingSigner()(address)
  is: '0xEa115Ff9438561e653C57225F907B321400AF6Fa'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xea115ff9438561e653c57225f907b321400af6fa'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: signernonce
  nonce: '0xea115ff9438561e653c57225f907b321400af6fa'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: handleops
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/EntryPoint.sol
  line: 92
  has: function handleOps(UserOperation[] calldata ops, address payable beneficiary) public nonReentrant {
  says: anyone, normally a bundler, sends the operations to the EntryPoint; no caller check
  for:
  - what
- id: validate
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/EntryPoint.sol
  line: 452
  has: 'try IPaymaster(paymaster).validatePaymasterUserOp{gas : gas}(op, opInfo.userOpHash, requiredPreFund) returns'
  says: the EntryPoint calls the paymaster's validation itself
  for:
  - what
- id: aa33
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/EntryPoint.sol
  line: 456
  has: 'revert FailedOp(opIndex, string.concat("AA33 reverted: ", revertReason));'
  says: a paymaster validation that reverts makes the EntryPoint reject the operation
  for:
  - what
- id: entrypoint
  call: '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the paymaster's EntryPoint
  for:
  - evidence-3
- id: deposit
  call: '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  fn: getDeposit()(uint256)
  is: '21394312184326674'
  says: the EntryPoint deposit that pays for gas is 0.0214 ETH
  for:
  - evidence-3
  - what
  - whose
- id: stake
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getDepositInfo(address)(uint112,bool,uint112,uint32,uint48)
  args:
  - '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  is:
  - '21394312184326674'
  - true
  - '100100000000000000'
  - 90001
  - 0
  says: the paymaster is staked with 0.1001 ETH and no withdrawal is pending
  for:
  - evidence-3
- id: deposit2024
  call: '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  fn: getDeposit()(uint256)
  at: 20527228
  is: '21394312184326674'
  says: the deposit was the same at block 20,527,228
  for:
  - notes
- id: deposit90d
  call: '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  fn: getDeposit()(uint256)
  at: 25790999
  is: '21394312184326674'
  says: the deposit was the same 648,000 blocks before the block
  for:
  - notes
- id: withdraw
  call: '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  fn: withdrawTo(address,uint256)()
  args:
  - '0x0376a98a1a04a398539163088083a90739985385'
  - '21394312184326674'
  from: '0x0376a98a1a04a398539163088083a90739985385'
  is: ''
  says: the owner withdraws the whole deposit without a signature
  for:
  - whose
- id: withdrawother
  call: '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  fn: withdrawTo(address,uint256)()
  args:
  - '0x0376a98a1a04a398539163088083a90739985385'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot withdraw the deposit
  for:
  - whose
- id: adminslot
  storage: '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000e2a87ebd4b6cfee30a835ee905836cefc4025767'
  says: the proxy's admin is the ProxyAdmin contract
  for:
  - action
  - evidence-2
- id: upgrade
  call: '0xe2a87ebd4b6cfee30a835ee905836cefc4025767'
  fn: upgrade(address,address)()
  args:
  - '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  - '0x647b1b0963319dc10ca1c1964813ee1109dd594f'
  from: '0x0376a98a1a04a398539163088083a90739985385'
  is: ''
  says: the ProxyAdmin's owner can upgrade this proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgradeother
  call: '0xe2a87ebd4b6cfee30a835ee905836cefc4025767'
  fn: upgrade(address,address)()
  args:
  - '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  - '0x647b1b0963319dc10ca1c1964813ee1109dd594f'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot upgrade
  for:
  - evidence-2
- id: paowner
  call: '0xe2a87ebd4b6cfee30a835ee905836cefc4025767'
  fn: owner()(address)
  is: '0x0376A98A1a04a398539163088083a90739985385'
  says: the owner of the ProxyAdmin
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x0f49e21609d5927dbecaecbc8018737ce230eaba'
  fn: owner()(address)
  is: '0x0376A98A1a04a398539163088083a90739985385'
  says: the paymaster's owner is the same account
  for:
  - notes
- id: ownercode
  code: '0x0376a98a1a04a398539163088083a90739985385'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x0376a98a1a04a398539163088083a90739985385'
  is: 9
  says: the owner has sent transactions
  for:
  - justification
- id: no1271
  bytecode: '0x647b1b0963319dc10ca1c1964813ee1109dd594f'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - what
- id: simulate
  source: '0x647b1b0963319dc10ca1c1964813ee1109dd594f'
  file: contracts/account-abstraction/interfaces/IEntryPoint.sol
  lines:
  - 139
  - 145
  has: Simulate a call to account.validateUserOp and paymaster.validatePaymasterUserOp.
  says: the EntryPoint's simulation, which bundlers run on one operation, calls the paymaster's validation
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f49e216, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to signer-upgrade-only (same pattern): a VerifyingPaymaster proxy whose signer is written
    only in initialize, so only an upgrade replaces it. PQ-17 INFORMATIONAL, liveness, unfixed no-vouch: the signature
    is checked in validatePaymasterUserOp, which only the EntryPoint calls inside a bundler''s handleOps (#3429,
    #3673). Its deposit is live and looks unused. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. moved to signer-upgrade-only (same pattern): a VerifyingPaymaster proxy whose signer is written only in initialize, so only an upgrade replaces it. PQ-"
  claims: "1c1ca2f41eb7b88c769ddf9a5cb7dbc9912a7f378472863d2208a639f4a346f1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unfixed third-party: the signer loses nothing, users lose the sponsorship (lead, #4423). Checks and header facts re-ran ok."
  claims: "0104deea4b10dac982f964fe91e4cbb5a6ba876f0b050dc6f4439bee499193ed"
related: []
---

## What happens

This paymaster pays gas for user operations that one stored key signs. If that key's account takes real code, sponsoring stops: bundlers simulate the operation before any code of the signer runs, and the check fails. Only an upgrade can replace the key.

## Evidence

- The [paymaster code](https://etherscan.io/address/0x647b1b0963319dc10ca1c1964813ee1109dd594f#code) compares the recovered address with verifyingSigner, which is set in initialize.
- The [proxy admin](https://etherscan.io/address/0xe2a87ebd4b6cfee30a835ee905836cefc4025767) can upgrade the paymaster; its owner is an account without code.
- The [paymaster](https://etherscan.io/address/0x0f49e21609d5927dbecaecbc8018737ce230eaba) has 0.021 ETH deposited in the EntryPoint and is staked, so sponsoring is open.

## Reviewer notes

### Mechanism

The address is a transparent proxy. A bundler, or any other account, calls handleOps on the EntryPoint 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, which calls validatePaymasterUserOp. That function (lines 177-199) compares verifyingSigner with the ECDSA-recovered address (line 192). For a signer with real code ecrecover returns nothing, OpenZeppelin's recover reverts and the EntryPoint rejects the operation (AA33). The reason is third-party: the key's holder loses nothing when it does not vouch, and users lose the sponsorship. In a bundler's simulation no code of the signer has run either. handleOps has no caller gate, so a sender that calls the signer's wallet first could still pass; bundlers do not do that. verifyingSigner (0xea11...f6fa, no code, nonce 0) is written in initialize (line 60), which now reverts; no other line writes it. The ProxyAdmin's owner 0x0376...5385 (no code, nonce 9) also owns the paymaster; its simulated upgrade succeeds. State: the signed path is open (no pause, EntryPoint set, 0.0214 ETH deposit, 0.1001 ETH stake) but looks dormant: the deposit reads the same at blocks 20,527,228, 25,790,999 and 26,438,999, though equal reads do not prove that nothing happened between them. The owner withdraws the deposit by a direct call, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a function that replaces the signer: verifyingSigner is assigned at line 60 alone, and initialize reverts as already initialized.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no 0x1626ba7e selector.
- Ruled out: locked funds: the owner's simulated withdrawTo of the whole deposit succeeds without a signature.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, with no gas amount set.
- Ruled out: a signer that is already a contract: it has no code at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: unfixed no-vouch to third-party, as the lead ruled for paymasters (#4423): users lose by the failed check, not the signer.
