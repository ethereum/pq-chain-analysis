---
id: contract-1cfa0822-rotate-signer-before-migrating
format: 2
title: Takers' payments lock if two of four validator keys take real code
status: confirmed
severity: CRITICAL
justification: Takers' payments free only on three of four validator signatures, and only those can replace the set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  code: bytecode
  code_url: https://etherscan.io/address/0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
unfixed: third-party
action: Keep three of the four validator keys plain accounts, or deploy a new exchange whose verifier checks post-quantum signatures.
evidence_level: bytecode
checks:
- id: code
  code: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  is: contract
  bytes: 8350
  says: the address runs 8,350 bytes of code of its own, not a proxy
  for:
  - notes
- id: ecdsa
  bytecode: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all the gas
  for:
  - evidence-1
  - what
- id: ecdsa-s
  bytecode: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the upper bound on s that the ECDSA library checks
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: set-no
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: setNumber()(uint64)
  is: 1
  says: one validator set, number 1, is current
  for:
  - notes
- id: signers
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: signersOfSet(uint64)(address[])
  args:
  - 1
  is:
  - '0x179f02ffb18793dc6b7022fe86c29637aaf85920'
  - '0x5e1f6427e296c85954d81f3915b363caf15e2c3b'
  - '0x6b6e617b622c572c0ddb2d76148e9b547c86e6e0'
  - '0xa4b869130b85c5ff0f0351c56a7911975213e2a4'
  says: set 1 holds four keys
  for:
  - evidence-2
  - justification
  - what
- id: quorum
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  data: '0x42cde4e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the current set's quorum is three
  for:
  - evidence-2
  - justification
  - what
- id: set-row
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  data: '0xe468f7c40000000000000000000000000000000000000000000000000000000000000001'
  is: '0x2bdb005124d44bc71fff360a566e1213d3fceabbdcab2561cce877d1f091562400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004'
  says: set 1 is recorded with quorum 3 and four members
  for:
  - evidence-2
  - what
- id: eoa1
  code: '0x179f02ffb18793dc6b7022fe86c29637aaf85920'
  is: empty
  says: validator 1 is a plain account with no code
  for:
  - evidence-2
  - what
- id: member1
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: memberOf(uint64,address)(bool)
  args:
  - 1
  - '0x179f02ffb18793dc6b7022fe86c29637aaf85920'
  is: true
  says: validator 1 is a member of set 1
  for:
  - what
- id: eoa2
  code: '0x5e1f6427e296c85954d81f3915b363caf15e2c3b'
  is: empty
  says: validator 2 is a plain account with no code
  for:
  - evidence-2
  - what
- id: member2
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: memberOf(uint64,address)(bool)
  args:
  - 1
  - '0x5e1f6427e296c85954d81f3915b363caf15e2c3b'
  is: true
  says: validator 2 is a member of set 1
  for:
  - what
- id: eoa3
  code: '0x6b6e617b622c572c0ddb2d76148e9b547c86e6e0'
  is: empty
  says: validator 3 is a plain account with no code
  for:
  - evidence-2
  - what
- id: member3
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: memberOf(uint64,address)(bool)
  args:
  - 1
  - '0x6b6e617b622c572c0ddb2d76148e9b547c86e6e0'
  is: true
  says: validator 3 is a member of set 1
  for:
  - what
- id: eoa4
  code: '0xa4b869130b85c5ff0f0351c56a7911975213e2a4'
  is: empty
  says: validator 4 is a plain account with no code
  for:
  - evidence-2
  - what
- id: member4
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: memberOf(uint64,address)(bool)
  args:
  - 1
  - '0xa4b869130b85c5ff0f0351c56a7911975213e2a4'
  is: true
  says: validator 4 is a member of set 1
  for:
  - what
- id: exchange
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: exchange()(address)
  is: '0xe6E46bc4Ac862196ee57fA1D4BB14B167cBb3842'
  says: the contract names one exchange
  for:
  - what
- id: only-exchange
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  data: '0x35f49944000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: ONLY_EXCHANGE
  says: the check function refuses a caller that is not the exchange
  for:
  - what
- id: propose-fn
  bytecode: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  has: c2f98abd
  says: the code has a function that takes a new address list, quorum, grace period and signatures
  for:
  - justification
- id: activate-fn
  selector: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: activateValidators()
  says: the code has a function that installs a proposed set
  for:
  - justification
- id: nothing-pending
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: activateValidators()()
  reverts_with: CHANGE_WAIT
  says: no set change is waiting at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: 'take-locks'
  source: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  file: 'contracts/v8/OLinxExchange.sol'
  line: 354
  has: 'takeStatus[id] = LOCKED;'
  says: 'a take locks the taker''s payment in the exchange'
  for:
  - evidence-3
  - notes
- id: 'deliver-gate'
  source: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  file: 'contracts/v8/OLinxExchange.sol'
  line: 367
  has: 'bytes32 id = msg.sender == address(transport) ? keccak256(abi.encode(m)) : transport.verifyAndConsume(m, proof);'
  says: 'deliver accepts a message only after the verifier''s verifyAndConsume accepts it'
  for:
  - evidence-3
  - justification
  - notes
- id: 'settle-locked'
  source: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  file: 'contracts/v8/OLinxExchange.sol'
  line: 410
  has: 'require(takeStatus[m.takeId] == LOCKED, "TAKE_STATE");'
  says: 'a take is settled only through a delivered message, and only while it is locked'
  for:
  - notes
- id: 'taker-refund'
  source: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  file: 'contracts/v8/OLinxExchange.sol'
  line: 431
  has: 'if (converted == bytes32(0)) _push(t.payToken, t.taker, unused);'
  says: 'the taker''s unused payment goes back to it only in that settlement'
  for:
  - evidence-3
  - notes
- id: 'maker-cancel'
  source: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  file: 'contracts/v8/OLinxExchange.sol'
  line: 302
  has: 'require(offerStatus[id] == ACTIVE && o.maker == msg.sender, "NOT_CANCELLABLE");'
  says: 'the cancel call is for an offer''s maker, never for a take'
  for:
  - notes
- id: 'immutable-transport'
  source: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  file: 'contracts/v8/OLinxExchange.sol'
  line: 65
  has: 'IOLinxTransport public immutable transport;'
  says: 'the exchange''s verifier is an immutable: no setting or upgrade changes it'
  for:
  - justification
  - notes
- id: 'transport-is-verifier'
  call: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  fn: 'transport()(address)'
  is: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  says: 'the exchange''s one verifier is this contract'
  for:
  - justification
  - notes
- id: 'set-change-stranger'
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  data: '0xc2f98abd0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000151800000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000a200000000000000000000000000000000000000000000000000000000000000a300000000000000000000000000000000000000000000000000000000000000a4000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000412906c3a91429ce5da35fdd8a2b5d77ff046fe1c8b1938cfafe4fc45b22a9e59f4ee65e797b9884d2a143597549604a35cb7a88e92debe70e491df4e70ce09d651b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041601dad6d146307d1f4a457e74b56974d93231b6914f8d3384c6b3d8bce732445713a9e5b6aaec78549668c0e5a9b19197a42acb73dd1a2d92fcc7a1837f8d29e1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041474dafbfa42b5c6c3985af2027f7d5f6a1ff95844995d87ae5c041329d8487ea1777d2141bde2bac6fa140225df182d003ec10741ba346b0e3cfb656498cce251c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'SIGNER'
  says: 'a set change signed by keys that are not in the current set is refused'
  for:
  - justification
  - action
  - notes
- id: 'set-change-quorum'
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  data: '0xc2f98abd0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000151800000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000a200000000000000000000000000000000000000000000000000000000000000a300000000000000000000000000000000000000000000000000000000000000a4000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000412906c3a91429ce5da35fdd8a2b5d77ff046fe1c8b1938cfafe4fc45b22a9e59f4ee65e797b9884d2a143597549604a35cb7a88e92debe70e491df4e70ce09d651b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041601dad6d146307d1f4a457e74b56974d93231b6914f8d3384c6b3d8bce732445713a9e5b6aaec78549668c0e5a9b19197a42acb73dd1a2d92fcc7a1837f8d29e1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041474dafbfa42b5c6c3985af2027f7d5f6a1ff95844995d87ae5c041329d8487ea1777d2141bde2bac6fa140225df182d003ec10741ba346b0e3cfb656498cce251c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2':
      stateDiff:
        '0x9f817bf00762e830a5f99c26ff1eaa58efcf2a5f9bed629ce4abc18b39a0d07d': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xbd9b6dc1fb1d0f55a429b2ac125842e9888e778365e5c63d2d96db8fc12cfecc': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc91fb4aa8fce084203d865ac69e6020009251f987111e7d525d4baaf7714855e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x'
  says: 'the same change passes once three keys are members of the current set (test keys put in by override)'
  for:
  - justification
  - action
  - notes
- id: 'set-change-two'
  call: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  data: '0xc2f98abd0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000151800000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000a200000000000000000000000000000000000000000000000000000000000000a300000000000000000000000000000000000000000000000000000000000000a4000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000412906c3a91429ce5da35fdd8a2b5d77ff046fe1c8b1938cfafe4fc45b22a9e59f4ee65e797b9884d2a143597549604a35cb7a88e92debe70e491df4e70ce09d651b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041601dad6d146307d1f4a457e74b56974d93231b6914f8d3384c6b3d8bce732445713a9e5b6aaec78549668c0e5a9b19197a42acb73dd1a2d92fcc7a1837f8d29e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2':
      stateDiff:
        '0x9f817bf00762e830a5f99c26ff1eaa58efcf2a5f9bed629ce4abc18b39a0d07d': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xbd9b6dc1fb1d0f55a429b2ac125842e9888e778365e5c63d2d96db8fc12cfecc': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc91fb4aa8fce084203d865ac69e6020009251f987111e7d525d4baaf7714855e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'QUORUM'
  says: 'with only two member signatures the change is refused: the quorum is three'
  for:
  - justification
  - action
  - notes
- id: 'no-owner'
  selector: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: 'owner()'
  absent: true
  says: 'the verifier has no owner function'
  for:
  - justification
  - notes
- id: 'no-transfer'
  selector: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: 'transferOwnership(address)'
  absent: true
  says: 'the verifier has no function to hand its control on'
  for:
  - notes
- id: 'no-upgrade'
  selector: '0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2'
  fn: 'upgradeToAndCall(address,bytes)'
  absent: true
  says: 'the verifier has no upgrade function'
  for:
  - justification
  - notes
- id: 'halted'
  call: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  fn: 'newActivityHalted()(bool)'
  is: 'true'
  says: 'the exchange refuses new offers and takes at the block'
  for:
  - notes
- id: 'admin-halt'
  call: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  fn: 'admin()(address)'
  is: '0x1835f8ff5e430f3644490423f6aaaff9abd1a1cc'
  says: 'the exchange''s admin, which can also lift the halt, is one account'
  for:
  - notes
- id: 'exchange-eth'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args:
  - '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  is: '0'
  says: 'the exchange holds no ETH at the block'
  for:
  - notes
- id: 'exchange-usdt'
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  is: '0'
  says: 'the exchange holds no USDT, the one token its offers used'
  for:
  - notes
- id: 'take-refunded'
  call: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  fn: 'takeStatus(bytes32)(uint8)'
  args:
  - '0x9428d1b4785aaff85f31e235b8fd21620c5ba9f4fc4773d995445bc40e9085ce'
  is: '3'
  says: 'the one take ever made on the exchange was refunded after a delivered message'
  for:
  - notes
- id: 'refund-tx'
  tx: '0xc84fa3294f26deb5ae1cf7c3c85af65fd0342cbc2bf1a721f822c79c693fce73'
  to: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  ok: true
  says: 'a delivery to the exchange, checked by this verifier, succeeded at block 26,299,208'
  for:
  - notes
- id: 'peer-bnb'
  call: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  fn: 'peer(uint256)(address)'
  args:
  - '56'
  is: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  says: 'the exchange names its own address on BNB Chain as a partner'
  for:
  - notes
- id: 'peer-polygon'
  call: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  fn: 'peer(uint256)(address)'
  args:
  - '137'
  is: '0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842'
  says: 'the exchange names its own address on Polygon as a partner'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1cfa0822, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action: empty; the card should say to replace the validator set before any validator moves its account
    to code, once the proposal path is confirmed'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Message checker stops counting a signer that takes real code. The exchange asks this contract to
    check messages signed by four validator keys; three must sign. Each signature is recovered with ECDSA and the
    signer is looked up in the set; there is no ERC-1271 path. A validator whose account takes real code stops counting;
    an EIP-7702 delegation keeps working. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
- who: "skylenet:T-01a2bf16-6f09-7421-9abd-d8b79264237a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4 signers/quorum 3, no owner/upgrade, immutable transport and set-change checks match."
  claims: "176b43db4cd936127e9dc4b559c870bb3e639f8cc2867a03f17bb959162470f9"
related: []
---

## What happens

The exchange 0xe6e46bc4 frees a taker's locked payment only on a message that three of four validator keys signed. If two of those accounts take real code, no message passes and no new set can be signed in, so payments still locked stay locked for good. Takers can't make the validators vouch.

## Evidence

- [The signature check](https://etherscan.io/address/0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2#code) recovers each signature with the ecrecover precompile and holds no ERC-1271 selector.
- [Validator set 1](https://etherscan.io/address/0x1cfa082275c5a933ae9c195ca8ca6ccd2239b4c2#readContract) lists four accounts without code and a quorum of three.
- [The exchange](https://etherscan.io/address/0xe6e46bc4ac862196ee57fa1d4bb14b167cbb3842#code) returns a taker's payment only on a message this verifier accepts; a taker has no cancel or timeout.

## Reviewer notes

### Mechanism

Unverified verifier, read from the bytecode; the exchange 0xe6e46bc4 (OLinxExchange, verified source) is the one contract that calls it. A take locks the taker's payment (line 354); only deliver reaches the settlement that frees it (lines 410-431), after verifyAndConsume accepts a message, which needs three of the four set-1 keys (line 367). The exchange has no cancel or timeout for a take and can't change its verifier (immutable, line 65); a maker can cancel only its own offer (line 302). The verifier has no owner, transfer or upgrade function. Its one way to change the set, proposeValidators, needs the current set's quorum: signatures from non-members revert SIGNER, three member signatures pass, two revert QUORUM (the set-change checks put three test keys in as members by override). So once two of the four accounts hold real code, no message and no set change can pass, and a taker's payment still locked is locked for good. A new set voted in by the same keys is no update path (AGENTS.md, "Signers who replace their own keys"): CRITICAL. In use the path worked: the one take (block 26,241,380) was refunded on a delivered message at 26,299,208. At the block the exchange is halted for new activity and holds no ETH and no USDT, so nothing is locked on this network now; its partners on BNB Chain and Polygon hold takes this node can't read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: no 0x1626ba7e or 0x20c13b0b in the code; the one other STATICCALL is to the exchange.
- Ruled out: a fixed gas amount: the ecrecover call forwards all gas (PUSH1 1 GAS STATICCALL).
- Ruled out: an unused implementation: the code is the address's own (not a proxy) and 1 call came in the 90 days to the block.
- Not established: who holds the four validator keys. None has sent a transaction, and the deployer and the exchange's admin are other accounts. It does not change the rating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: who sends the signed call, and so who loses when it is refused, isn't established (the census on #6011).
- 2026-12-28: #6112: INFORMATIONAL to CRITICAL (step 3, 'Signers who replace their own keys'): a refused message locks a taker's payment for good, only the current set's own quorum can replace the set, and the exchange can't change its verifier; unfixed: third-party.
- 2026-12-28: the open questions were answered or stated as not established, so the card can be confirmed (#6034).
