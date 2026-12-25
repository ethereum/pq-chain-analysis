---
id: coinflip-6607eb51-stipend-locked-payout
format: 2
title: 'Coinflip pays wins only by a transfer in the oracle''s callback'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the oracle''s callback pays a win, by transfer, and it runs once; a coded winner loses its win and its stake.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6607eb516b2c0baee69cd34983c89661cd69c56e"
  name: "Coinflip"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6607eb516b2c0baee69cd34983c89661cd69c56e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3fef05b96f9ac44532a080ed63b29166522b93a2"
value:
  usd: 469
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0x6607eb516b2c0baee69cd34983c89661cd69c56e'
  file: contracts/Coinflip.sol
  line: 79
  has: 'requestIdToBet[requestId] = Bet(msg.sender, msg.value, bet);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x6607eb516b2c0baee69cd34983c89661cd69c56e'
  file: contracts/Coinflip.sol
  line: 93
  has: 'payable(playerBet.player).transfer(betAmountWithoutFees * 2);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  data: '0x00000000'
  from: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  override:
    '0x271682deb8c4e0901d1a1550ad2e64d568e69909':
      code: '0x36600557005b733fef05b96f9ac44532a080ed63b29166522b93a231611fe0527f1fe543e36c06eb3cb0048dacabcb18204d16e53f11f32cb2fc2263ec08d65ae3610000527f641ef46b00000000000000000000000000000000000000000000000000000000610020527f0000004000000000000000000000000000000000000000000000000000000000610040527f0000000100000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080526000600061008460007f0000000000000000000000000000000000000000000000000000000000000000736607eb516b2c0baee69cd34983c89661cd69c56e5af161200052611fe051733fef05b96f9ac44532a080ed63b29166522b93a23103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000002c68af0bb140012'
  says: 'Chainlink''s callback pays the stored player 0.2 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  data: '0x00000000'
  from: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  override:
    '0x271682deb8c4e0901d1a1550ad2e64d568e69909':
      code: '0x36600557005b733fef05b96f9ac44532a080ed63b29166522b93a231611fe0527f1fe543e36c06eb3cb0048dacabcb18204d16e53f11f32cb2fc2263ec08d65ae3610000527f641ef46b00000000000000000000000000000000000000000000000000000000610020527f0000004000000000000000000000000000000000000000000000000000000000610040527f0000000100000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080526000600061008460007f0000000000000000000000000000000000000000000000000000000000000000736607eb516b2c0baee69cd34983c89661cd69c56e5af161200052611fe051733fef05b96f9ac44532a080ed63b29166522b93a23103612020526040612000f3'
    '0x3fef05b96f9ac44532a080ed63b29166522b93a2':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: subscription
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getSubscription(uint64)(uint96,uint64,address,address[])
  args: [242]
  is: [53413123835283174845, 31, '0x3fef05b96f9ac44532a080ed63b29166522b93a2', ['0x6607eb516b2c0baee69cd34983c89661cd69c56e', '0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493']]
  says: 'the subscription holds 53.4131 LINK and serves this contract'
  for: [evidence-2, notes]
- id: active
  call: '0x6607eb516b2c0baee69cd34983c89661cd69c56e'
  fn: _isGameActive()(bool)
  is: true
  says: 'the game takes bets'
  for: [evidence-2, notes]
- id: minbet
  call: '0x6607eb516b2c0baee69cd34983c89661cd69c56e'
  fn: minBetAmount()(uint256)
  is: 100000000000000000
  says: 'the smallest bet is 0.1 ETH'
  for: [evidence-2]
- id: vault
  call: '0x6607eb516b2c0baee69cd34983c89661cd69c56e'
  fn: VAULT()(address)
  is: '0xb328c8105f5603fc18c5797255e4fead975d5cfd'
  says: 'the fee goes to VAULT'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x6607eb516b2c0baee69cd34983c89661cd69c56e']
  is: 313000000000000010
  says: 'the contract holds 0.313 ETH'
  for: [evidence-2, whose, notes]
- id: keys
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getRequestConfig()(uint16,uint32,bytes32[])
  is: [3, 2500000, ['0xff8dedfbfa60af186cf3c830acbc32c05aae823045ae5ea7da1e45fbfaba4f92', '0x9fe0eebf5e446e3c998ec9bb19951541aee00bb90ea201ae456421a2ded86805', '0x8b15aa058056a19f94f93564b50b7bf0764f89634f21546869048e173928891e', '0x8af398995b04c28e9951adb9721ef74c74f93e6a478f39e7e0777be13527e7ef']]
  says: 'the coordinator''s proving keys do not include the key hash 0xd89b2bf1'
  for: [what, evidence-2, justification, notes]
- id: commitment
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getCommitment(uint256)(bytes32)
  args: ['0x6c06eb3cb0048dacabcb18204d16e53f11f32cb2fc2263ec08d65ae3641ef46b']
  is: '0xdfc677aa08e2e64ee1e2d359b3db306bbe309672f0e992bfdf9e776ea54a4be3'
  says: 'the one request is still unfulfilled'
  for: [notes]
- id: request
  logs: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  topic: '0x63373d1c4696214b898952999c9aaec57dac1ee2723cec59bea6888f489a9772'
  topics:
  - null
  - null
  - '0x0000000000000000000000006607eb516b2c0baee69cd34983c89661cd69c56e'
  from: 15194395
  to: 15194395
  count: 1
  has: '0xd89b2bf150e3b9e13446986e571fb9cab24b13cea0a43ea20a6049a85cc807cc'
  says: 'the contract''s only request names key hash 0xd89b2bf1'
  for: [notes]
- id: owner
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: owner()(address)
  is: '0x463219821e151c0c44364c27833e39386c48e64f'
  says: 'the coordinator''s owner is 0x46321982'
  for: [notes]
- id: owner-code
  code: '0x463219821e151c0c44364c27833e39386c48e64f'
  is: contract
  says: 'the coordinator''s owner is a contract'
  for: [notes]
- id: owner-target
  call: '0x463219821e151c0c44364c27833e39386c48e64f'
  fn: getVRFCoordinator()(address)
  is: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  says: 'the owner wrapper points at this coordinator'
  for: [notes]
- id: owner-owner
  call: '0x463219821e151c0c44364c27833e39386c48e64f'
  fn: owner()(address)
  is: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  says: 'the wrapper''s owner is a Gnosis Safe'
  for: [notes]
- id: safe-mastercopy
  call: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  fn: masterCopy()(address)
  is: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: 'the owner is a Gnosis Safe proxy'
  for: [notes]
- id: safe-owners
  call: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  fn: getOwners()(address[])
  is: ['0x1a2c8cb633c4768cae363b175b3d9bd7414f02f1', '0x582b97365b846f59bcaec80753d0756f66d2e12a', '0x1a9afaea5a3d20f7a20082c6f1da655f73be96fc', '0xb65b6d224351cd61f856c227b2d5cfc611e9b2d8', '0x4cd248bc8ce09ed1c0c0688c75c38902ac761967', '0x236bff6a0239066d6586bd6f44021ae9a2d850b0', '0xab70e084de1da8289079c0acc1b40bb05cd7b8eb', '0x09afdcde1a87ad9ace7d965f580eff05ee1c7dc3', '0x9ea1f784ae2c14dd39667031a4df4553d5690c80', '0x44713da18a0dd5c64ea7231651c16d177d09fbb5', '0x7c704eb7c6454d9c2cd3f460386a21adda71a8a7', '0x99b5c70f7cf97a44491466483439b630e875d773']
  says: 'twelve signers can act for it'
  for: [notes]
- id: safe-threshold
  call: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  fn: getThreshold()(uint256)
  is: 4
  says: 'four of them must sign'
  for: [notes]
- id: safe-nonce
  call: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  fn: nonce()(uint256)
  is: 184
  says: 'the Safe has executed 184 transactions'
  for: [notes]
- id: register-path
  call: '0x463219821e151c0c44364c27833e39386c48e64f'
  data: '0x6f64f03f000000000000000000000000c7939725901002c25e66ac11a170385b484d342c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  is: '0x'
  says: 'a call from the Safe registers a fresh proving key through the wrapper at the coordinator'
  for: [notes]
- id: register-gated
  call: '0x463219821e151c0c44364c27833e39386c48e64f'
  data: '0x6f64f03f000000000000000000000000c7939725901002c25e66ac11a170385b484d342c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Only callable by owner'
  says: 'only the wrapper''s owner can register a key'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f98-065a-7390-8563-d9f4ca88c3fc, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Coinflip pays wins only by the coordinator's callback transfer; the VRF owner wrapper's 4-of-12 Safe can register a proving key through to the coordinator, so the missing key is not a closed path."
  claims: "0f3e87f6b4ab8e504d425fa35fa4ef02511028ac0ca62f44dc8ee97b8c90c664"
related: []
---

## What happens

Coinflip takes bets in ETH and doubles a winning one. Only Chainlink's callback pays the win, with transfer. If the player's account has code that can't take the 2,300-gas stipend, the callback fails and is not repeated. The bet stays in the contract, and the player can't bet again.

## Evidence

- [fulfillRandomWords](https://etherscan.io/address/0x6607eb516b2c0baee69cd34983c89661cd69c56e#code) can be sent only by Chainlink's coordinator and pays the player stored for the bet with transfer.
- [The contract](https://etherscan.io/address/0x6607eb516b2c0baee69cd34983c89661cd69c56e#code) holds 0.313 ETH and a funded subscription; the coordinator has no proving key for its key hash.

## Reviewer notes

### Mechanism

requestCoinflip, open to any account while the game is active, asks Chainlink VRF v2 for a number and stores the player, the bet and its side (line 79). The callback pays a win (line 93), then a fee to VAULT, clears the bet and frees the player for the next one. The coordinator only records whether the callback succeeded, so after a refusal the bet stays stored for good, coinFlipsInProgress keeps the player out, and pendingPayouts keeps the win reserved.

The code has no withdrawal for the owner, so nothing else moves the ETH. At the block: balance 0.313 ETH, game active, subscription 242 funded. The key hash 0xd89b2bf1 this contract was built with is not one the coordinator has registered (getRequestConfig lists four others), so the one bet of 0.103 ETH from block 15,194,395 is still unfulfilled (its commitment is set); the simulation runs the callback it would get, a win. The coordinator's owner 0x46321982 is Chainlink's VRF owner wrapper: its registerProvingKey forwards to the coordinator, and its owner is a Gnosis Safe (0xcc4b5b07, 4 of 12 signers, 184 transactions executed). A registerProvingKey call from that Safe with a fresh key succeeds through the wrapper at the coordinator, and a call from any other address reverts. The path is open, not closed for good: the missing key is a state Chainlink can change, and whether it holds the key for 0xd89b2bf1 is off-chain. The bet stays unfulfilled until it does.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- The owner path: 0x46321982 is Chainlink's VRF owner wrapper (getVRFCoordinator is the coordinator), and its owner is the Gnosis Safe 0xcc4b5b07 (masterCopy 0xd9db270c, 12 owners, threshold 4, nonce 184). A registerProvingKey call with a fresh key from the Safe succeeds through the wrapper at the coordinator; from any other address it reverts `Only callable by owner`.
- Ruled out: a claim or refund by the player: none.
- Ruled out: an owner rescue: the owner can only change settings.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4547: filed as a candidate under PQ-40 from a scan of games whose payout runs only in an oracle's callback.
- 2026-12-22: #4575: corrected: the coordinator has no proving key for the contract's key hash, so its one bet is still unfulfilled; stays a candidate with its question.
- 2026-12-22: #4639: answered: the coordinator's owner is a VRF owner wrapper whose owner is a live Gnosis Safe, and a registerProvingKey call from it reaches the coordinator; the path is open, not closed for good. Confirmed.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
