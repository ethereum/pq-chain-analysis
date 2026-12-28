---
id: registrationsipa-35335b77-fixed-signer
format: 2
title: zkMoney payment clone recovery stops once the key's account takes real code
status: "candidate"
severity: INFORMATIONAL
justification: 'A migration notice: nothing breaks until the recovery account itself takes real code; the key has
  no replacement here.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35335b77ea3d98f2f94315c7097ad033aeaa180f'
  name: RegistrationSIPA
  project: zkmoney
  code: verified
  code_url: https://etherscan.io/address/0x777a3f233aeb11658ee75605baa8831a4c84b5ea#code
  proxy_of: '0x777a3f233aeb11658ee75605baa8831a4c84b5ea'
  copies: 13
  family: a59945cae4d9073c2486b1b4214399aa
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
unfixed: third-party
impact: funds-locked
action: Tell users to recover any later deposit by signature before the recovery account takes real code; a delegation
  keeps working.
evidence_level: source
checks:
- id: code-clone
  code: '0x35335b77ea3d98f2f94315c7097ad033aeaa180f'
  is: contract
  bytes: 173
  says: the address is a deployed clone whose code delegates every call to the implementation it names
  for:
  - what
- id: clone-impl
  bytecode: '0x35335b77ea3d98f2f94315c7097ad033aeaa180f'
  has: 777a3f233aeb11658ee75605baa8831a4c84b5ea
  says: the clone's code carries the implementation address as its one constant
  for:
  - proxy_of
  - upgradeable
- id: factory-read
  call: '0x54a4c129dff1f060218252c0edfd40e50baf53e5'
  fn: cloneImplementation(address)(address)
  args:
  - '0x35335b77ea3d98f2f94315c7097ad033aeaa180f'
  is: '0x777a3f233aeb11658ee75605baa8831a4c84b5ea'
  says: the team's factory reads the clone's constant back as the implementation address
  for:
  - proxy_of
- id: impl-name
  source: '0x777a3f233aeb11658ee75605baa8831a4c84b5ea'
  file: RegistrationSIPA.sol
  line: 41
  has: contract RegistrationSIPA is SIPABase {
  says: the implementation's verified source names the contract RegistrationSIPA
  for:
  - name
- id: aztec-src
  source: '0x777a3f233aeb11658ee75605baa8831a4c84b5ea'
  file: SIPABase.sol
  line: 14
  has: into the Aztec L2
  says: the verified source names the Aztec L2 the clone sweeps into
  for:
  - project
- id: team-repo
  ref: https://github.com/aztec-labs-eng/zkmoney/blob/c46c3413aad4315f1569b60488561371fc3c9869/packages/l1-contracts/solidity/src/periphery/RegistrationSIPA.sol
  says: the team's own zkMoney repository holds the registration payment-address code
  for:
  - project
- id: holder-ref
  ref: https://github.com/aztec-labs-eng/zkmoney/blob/c46c3413aad4315f1569b60488561371fc3c9869/packages/sdk/src/services/sipa/sipaSelfResolve.ts#L143-L150
  says: the team's SDK sets the recovery address from the registering wallet's stealth key, not the payer's account
  for:
  - action
  - what
  - notes
- id: args-struct
  source: '0x777a3f233aeb11658ee75605baa8831a4c84b5ea'
  file: SIPABase.sol
  lines:
  - 51
  - 56
  has: address recoveryAddress;
  says: the per-clone args baked into the clone's bytecode carry the recovery key
  for:
  - justification
- id: args-read
  source: '0x777a3f233aeb11658ee75605baa8831a4c84b5ea'
  file: SIPABase.sol
  lines:
  - 213
  - 218
  has: Clones.fetchCloneArgs(address(this))
  says: the key is decoded from the clone's own immutable args, so no function can replace it
  for:
  - evidence-1
  - justification
  - upgradeable
  - what
- id: recov-addr
  call: '0x35335b77ea3d98f2f94315c7097ad033aeaa180f'
  fn: recoveryAddress()(address)
  is: '0x2e58b220c73704ca188675ab36ca1d1d0be0a1b1'
  says: this clone's recovery key at the block
  for:
  - justification
  - what
- id: key-code
  code: '0x2e58b220c73704ca188675ab36ca1d1d0be0a1b1'
  is: empty
  says: the recovery key's account holds no code at the block
  for:
  - what
- id: key-nonce
  nonce: '0x2e58b220c73704ca188675ab36ca1d1d0be0a1b1'
  is: 0
  says: the recovery key's account has never sent a transaction, so it is presumed live
  for:
  - what
- id: recover-erc20
  source: '0x777a3f233aeb11658ee75605baa8831a4c84b5ea'
  file: SIPABase.sol
  lines:
  - 192
  - 195
  has: safeTransfer(target, balance)
  says: the ERC-20 recovery needs a signature recovering the fixed key, then sends the whole balance to the signed
    target
  for:
  - action
  - evidence-1
  - what
- id: recover-eth
  source: '0x777a3f233aeb11658ee75605baa8831a4c84b5ea'
  file: SIPABase.sol
  lines:
  - 206
  - 209
  has: 'target.call{value: balance}'
  says: the ETH recovery needs the same signature over the fixed key, then sends the whole ETH balance to the signed
    target
  for:
  - evidence-1
  - what
- id: sweep-once
  source: '0x777a3f233aeb11658ee75605baa8831a4c84b5ea'
  file: SIPABase.sol
  lines:
  - 134
  - 138
  has: require(!swept
  says: a non-resweepable clone accepts one sweep and then blocks every further sweep
  for:
  - what
- id: swept-true
  call: '0x35335b77ea3d98f2f94315c7097ad033aeaa180f'
  fn: swept()(bool)
  is: true
  says: this clone's one sweep has already run at the block
  for:
  - what
- id: resweep-false
  call: '0x35335b77ea3d98f2f94315c7097ad033aeaa180f'
  fn: resweepable()(bool)
  is: false
  says: this clone is not resweepable
  for:
  - what
- id: deposit-pool
  call: '0x35335b77ea3d98f2f94315c7097ad033aeaa180f'
  fn: depositPool()(address)
  is: '0xef794ef19bb7b19b86e904941e2683ce1188feb8'
  says: the deposit pool this clone's sweeps settle into
  for:
  - what
- id: allowance-zero
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: allowance(address,address)(uint256)
  args:
  - '0x35335b77ea3d98f2f94315c7097ad033aeaa180f'
  - '0xef794ef19bb7b19b86e904941e2683ce1188feb8'
  is: 0
  says: the clone's token allowance to the deposit pool is spent
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x35335b77ea3d98f2f94315c7097ad033aeaa180f'
  is: 0
  says: the address's ETH balance at the block
  for:
  - what
- id: dai-zero
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35335b77ea3d98f2f94315c7097ad033aeaa180f'
  is: 0
  says: the address's DAI balance at the block
  for:
  - what
- id: funding-log
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000045e6cfe2a96c74228c2bda854d1e90917831ed64'
  - '0x00000000000000000000000035335b77ea3d98f2f94315c7097ad033aeaa180f'
  from: 25946356
  to: 25946356
  count: 1
  has: d02ab486cedc0000
  says: the payer sent the address 15 DAI in one transfer
  for:
  - evidence-2
  - what
- id: sweep-pool-log
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000035335b77ea3d98f2f94315c7097ad033aeaa180f'
  - '0x000000000000000000000000ef794ef19bb7b19b86e904941e2683ce1188feb8'
  from: 25946385
  to: 25946385
  count: 1
  has: 91b77e5e5d9a0000
  says: the sweep sent the remaining 10.5 DAI to the deposit pool
  for:
  - evidence-2
  - what
- id: sweep-fee-log
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000035335b77ea3d98f2f94315c7097ad033aeaa180f'
  - '0x000000000000000000000000078987244486ff338f74db48530afbd3aba60fd5'
  from: 25946385
  to: 25946385
  count: 1
  has: 3e73362871420000
  says: the sweep paid a 4.5 DAI fee to the committed beneficiary
  for:
  - evidence-2
  - what
- id: sweep-tx
  tx: '0xdfbb5b97046691ff8bc8735b37594795744ab07a7cf6a36a368ee57e5859e3df'
  ok: true
  says: the relayer's transaction deployed the clone and swept it, and succeeded
  for:
  - evidence-2
  - what
- id: recover-any-sender
  source: '0x777a3f233aeb11658ee75605baa8831a4c84b5ea'
  file: SIPABase.sol
  line: 184
  has: function recoverERC20(bytes calldata signature, address target, address token, bytes32 nonce) public {
  says: recoverERC20 is public with no caller check, so the recovery key's own account can send the recovery itself
  for:
  - notes
- id: recover-eth-any-sender
  source: '0x777a3f233aeb11658ee75605baa8831a4c84b5ea'
  file: SIPABase.sol
  line: 199
  has: function recoverETH(bytes calldata signature, address target, bytes32 nonce) public {
  says: recoverETH is public with no caller check as well
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-35335b77, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RegistrationSIPA (verified source on Sourcify: implementation 0x777a3f23..., recoverERC20/recoverETH
    at lines 184-211, _args at 213-218): the row moves from signed-shortcut-lost (PQ-19) to fixed-signer (PQ-17)
    on the author''s re-issue - the code has no direct-call path for the recovery act (it compares ECDSA.recover
    against a key baked into the clone''s immutable args with no replacement), so a signed recovery by that key
    stops when its account takes real code, and any tokens sent to the clone later are stuck. State at the block:
    funded 15 DAI (block 25,946,356) and swept once in the deploy+sweep tx 0xdfbb5b97...; swept true, resweepable
    false, DAI allowance to the pool 0, 0 ETH and 0 DAI held — funds-locked on anything sent later. The recovery
    key 0x2e58b220... is an EOA that has never sent a transaction (presumed live). Project zkmoney rests on the
    verified source naming the Aztec L2 plus a ref to the team''s repo (aztec-labs-eng/zkmoney) at pinned commit
    c46c3413...; the 13 same-code family addresses each carry their own args and keys, and the 4.5 DAI out-event
    in the notes is a token the address never held (its balanceOf reverts) — the card claims only the ETH and DAI
    balances it can read. Refuter agreed with no objections (21 checks re-run, its own reads of the sweep state,
    allowances, balances and the recovery key); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: the sweep is spent (swept true, resweepable false), only recoverERC20/recoverETH move funds, and both need ECDSA.recover == the key fixed in the clone's immutable args."
  claims: "ed2f6a0664d7ea0f1829da18e96872526b1bf6f9ac77ec86a706a9885607b78f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recovery needs the clone's fixed key (SIPABase.sol 192, 206, 213-218); the team SDK derives it from the registrant's stealth key (sipaSelfResolve.ts 143-150), and another account paid"
  claims: "c05c4d149d085e05f53b568249ddbbd4571eecf1da6b6017ed1c2f46c4be1067"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims are backed: fixed recovery key in clone args (args-read), recoverERC20/ETH ECDSA-only, sweep spent, 15 DAI split 10.5/4.5 by logs; the card asserts no loser and keeps its Question open."
  claims: "296f4a325836afd4d7b69eec2731110b5a7597f2197d2a344095bec06a32f558"
related: []
---

## What happens

A zkMoney payment clone: a payer funded it with 15 DAI, a relayer swept it into the deposit pool; its one sweep is spent. Only the registering wallet's recovery key can move tokens sent later. If that key's account takes real code, the signature fails unless its holder vouches; the payer cannot.

## Evidence

- [recoverERC20 and recoverETH](https://etherscan.io/address/0x777a3f233aeb11658ee75605baa8831a4c84b5ea#code) send the whole balance to the signed target, recovering the clone's fixed key.
- [The relayer swept the 15 DAI here](https://etherscan.io/tx/0xdfbb5b97046691ff8bc8735b37594795744ab07a7cf6a36a368ee57e5859e3df): 10.5 to the pool, 4.5 to the beneficiary.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone whose 173-byte code carries one constant, the implementation 0x777a3f23 (RegistrationSIPA, verified on Sourcify), and delegates every call to it. The clone's appended immutable args hold (intentHash, recoveryAddress, rollupVersion, resweepable); _args() decodes them from the clone's own code (SIPABase.sol lines 213-218), so the recovery key is fixed at deployment and no function can set another. sweep (lines 131-143) is permissionless: it requires !swept (set for a non-resweepable clone) and the committed intentHash, pays the fee and bridges the rest through the pinned DEPOSIT_POOL. The signed paths are recoverERC20 (lines 184-196) and recoverETH (lines 199-211): anyone calls them with an EIP-191-prefixed signature over keccak256(address(this), chainid, target, token, nonce); ECDSA.recover must equal args.recoveryAddress, the nonce burns in usedNonces, and the whole balance then goes to target. No other function moves funds, there is no ERC-1271 branch and no function checks the sender, so under EIP-8151 an account that takes real code (not a 7702 delegation) recovers to nothing and both exits revert. At the block the clone had been funded 15 DAI and swept once (swept true, resweepable false, allowance to the pool 0), holding 0 ETH and 0 DAI; its recovery key 0x2e58b220 has no code and a zero transaction count. The team's SDK derives that key per deposit from the registering wallet's stealth key (sipaSelfResolve.ts 143-150); the 15 DAI came from another account, 0x45e6cfe2.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path: the verified source has none; both recovery functions compare ECDSA.recover with the fixed key directly.
- Ruled out: the row's claimed root issue (a signed shortcut beside a direct call): no function acts on the caller, and recovery has no direct-call path; the code compares the recovered address with a key fixed in the clone's args.
- Ruled out: another exit for later deposits: the sweep is spent (swept true, resweepable false), the DAI allowance to the pool is 0, and the source has no other fund-moving function.
- Ruled out: thirteen addresses run this implementation; this card is this address alone, and the other twelve have their own args, keys and state.
- Ruled out: a 4.5 out-event of a token this address never held (balanceOf reverts).

### Questions

- Does the later payer hold the registering wallet's stealth recovery key? Neither the code nor the reads show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: kept under the amended EIP-8151: the key is the registering wallet's stealth key, not the payer's (#3598).
- 2026-12-26: #5535: Part B: no check shows whether a later payer holds the recovery key, so it stays a candidate with that question.
