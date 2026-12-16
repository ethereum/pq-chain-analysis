---
id: safe-fc248691-guardian-recovery
format: 2
title: A 2-of-3 Safe's recovery Delay lets a Safe recoverer swap its owners
status: confirmed
severity: MEDIUM
justification: Forging the recoverer Safe's owner keys swaps this Safe's owners after the cooldown; the owners can remove it.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-15
block: 26638910
contract:
  address: "0xfc248691a4ce26f6a8bcabcf7847e00c24f350cc"
  name: Safe
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfc248691a4ce26f6a8bcabcf7847e00c24f350cc#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 3853275
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Re-key the recoverer Safe's owners to post-quantum signers, or drop the recovery Delay.
evidence_level: source
checks:
- id: owners
  call: "0xfc248691a4ce26f6a8bcabcf7847e00c24f350cc"
  fn: getOwners()(address[])
  is:
  - "0x9a783f735779f1686dcd277a39bfb83854d97df9"
  - "0x860a5a12a81b3585b7e6a5c14ea65817816553ca"
  - "0x7ddfd559010aaf20a7390195a9e6b2687d9986c2"
  says: the Safe's owners are externally owned accounts
  for:
  - what
  - justification
  - whose
- id: threshold
  call: "0xfc248691a4ce26f6a8bcabcf7847e00c24f350cc"
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe's signing threshold is 2
  for:
  - what
- id: module-0x02ae0255
  call: "0xfc248691a4ce26f6a8bcabcf7847e00c24f350cc"
  fn: isModuleEnabled(address)(bool)
  args:
  - "0x02ae025557fc8d05a1c59fea58f4b7f95b4150c9"
  is: true
  says: the Safe enables this Delay
  for:
  - what
  - evidence-1
- id: recov-0x02ae0255
  call: "0x02ae025557fc8d05a1c59fea58f4b7f95b4150c9"
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - "0x0000000000000000000000000000000000000001"
  - 10
  is:
  - - "0x42be00ea202f3e7e8176e298f021e57d0a2f80b2"
  - "0x0000000000000000000000000000000000000001"
  says: the Delay's only enabled module is the recoverer
  for:
  - what
  - evidence-1
  - justification
- id: cooldown-0x02ae0255
  call: "0x02ae025557fc8d05a1c59fea58f4b7f95b4150c9"
  fn: txCooldown()(uint256)
  is: 8640000
  says: the Delay queues a swap for 100 days before it can execute
  for:
  - what
  - justification
- id: queue
  source: "0xd54895b1121a2ee3f37b502f507631fa1331bed6"
  file: "contracts/Delay.sol"
  line: 130
  has: "function execTransactionFromModule("
  says: only the Delay's enabled module, the recoverer, queues transactions
  for:
  - what
  - evidence-1
  - justification
- id: execute
  source: "0xd54895b1121a2ee3f37b502f507631fa1331bed6"
  file: "contracts/Delay.sol"
  line: 178
  has: "function executeNextTx("
  says: anyone executes the queued swap once the cooldown has passed
  for:
  - what
  - evidence-1
- id: cancel
  source: "0xd54895b1121a2ee3f37b502f507631fa1331bed6"
  file: "contracts/Delay.sol"
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: only the Delay's owner, this Safe, cancels a queued swap
  for:
  - what
  - justification
- id: wallet-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xfc248691a4ce26f6a8bcabcf7847e00c24f350cc"
  is: 2748687596568926799340
  says: the Safe holds 2748.69 ETH
  for:
  - evidence-2
  - whose
- id: owner1-code
  code: "0x9a783f735779f1686dcd277a39bfb83854d97df9"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: owner2-code
  code: "0x860a5a12a81b3585b7e6a5c14ea65817816553ca"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: owner3-code
  code: "0x7ddfd559010aaf20a7390195a9e6b2687d9986c2"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: recoverer1-code
  code: "0x42be00ea202f3e7e8176e298f021e57d0a2f80b2"
  is: contract
  says: the recoverer is a contract (a Safe proxy)
  for: [what, justification]
- id: delay-owner-02ae0255
  call: "0x02ae025557fc8d05a1c59fea58f4b7f95b4150c9"
  fn: owner()(address)
  is: "0xfc248691a4ce26f6a8bcabcf7847e00c24f350cc"
  says: this Safe owns the Delay, so its owners can cancel a queued swap or change the Delay
  for: [justification, notes]
- id: delay-avatar-02ae0255
  call: "0x02ae025557fc8d05a1c59fea58f4b7f95b4150c9"
  fn: avatar()(address)
  is: "0xfc248691a4ce26f6a8bcabcf7847e00c24f350cc"
  says: the Delay acts on this Safe
  for: [what, notes]
- id: disable-module
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: contracts/base/ModuleManager.sol
  line: 142
  has: "function disableModule(address prevModule, address module) public override authorized {"
  says: only the Safe itself (its owners) can disable a module
  for: [justification, action]
- id: recoverer-owners
  call: "0x42be00ea202f3e7e8176e298f021e57d0a2f80b2"
  fn: getOwners()(address[])
  is: ["0x6ffa7910dec9ded105f73d8db3726fe9dbde5c43", "0x9a783f735779f1686dcd277a39bfb83854d97df9", "0x860a5a12a81b3585b7e6a5c14ea65817816553ca", "0x7ddfd559010aaf20a7390195a9e6b2687d9986c2", "0x5ffc0e2f3219c3334acb3b980c074b39781ce2c3", "0x934a0e21898da5feb7acc3129e5df999d3af4814"]
  says: the recoverer Safe has six owners, including this Safe's three
  for: [what, justification, notes]
- id: recoverer-threshold
  call: "0x42be00ea202f3e7e8176e298f021e57d0a2f80b2"
  fn: getThreshold()(uint256)
  is: 1
  says: any one of the recoverer Safe's owners can act for it
  for: [what, justification, notes]
- id: recoverer-owner1-code
  code: "0x6ffa7910dec9ded105f73d8db3726fe9dbde5c43"
  is: empty
  says: the recoverer Safe's owner is an externally owned account
  for: [what]
- id: recoverer-owner2-code
  code: "0x9a783f735779f1686dcd277a39bfb83854d97df9"
  is: empty
  says: the recoverer Safe's owner is an externally owned account
  for: [what]
- id: recoverer-owner3-code
  code: "0x860a5a12a81b3585b7e6a5c14ea65817816553ca"
  is: empty
  says: the recoverer Safe's owner is an externally owned account
  for: [what]
- id: recoverer-owner4-code
  code: "0x7ddfd559010aaf20a7390195a9e6b2687d9986c2"
  is: empty
  says: the recoverer Safe's owner is an externally owned account
  for: [what]
- id: recoverer-owner5-code
  code: "0x5ffc0e2f3219c3334acb3b980c074b39781ce2c3"
  is: empty
  says: the recoverer Safe's owner is an externally owned account
  for: [what]
- id: recoverer-owner6-code
  code: "0x934a0e21898da5feb7acc3129e5df999d3af4814"
  is: empty
  says: the recoverer Safe's owner is an externally owned account
  for: [what]
sources:
- who: "skylenet:T-01a27b7e-342d-71e3-a1a2-b9372747cff0"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: one Delay enabled and owned by the Safe; its recoverer is a Safe with six EOA owners at threshold 1, so one forged key queues the owner swap after 100 days"
  claims: "f9f218db5eb3c677db03ce19b27d699cedc5c8586555dea14ffdcdceac1f20f1"
related: []
---

## What happens

The Safe has three externally owned owners with a threshold of two. It enables one Zodiac Delay whose only enabled module is the recoverer, itself a Safe with externally owned keys. The recoverer queues an owner swap; anyone executes it after the cooldown. Forging those keys swaps these owners.

## Evidence

- The Safe enables [Zodiac Delay module](https://etherscan.io/address/0x02ae025557fc8d05a1c59fea58f4b7f95b4150c9#code) instances whose only enabled module is the recoverer; the recoverer queues an owner swap and anyone executes it after the Delay's cooldown, replacing the owners.
- The [Safe](https://etherscan.io/address/0xfc248691a4ce26f6a8bcabcf7847e00c24f350cc#code) holds 2748.69 ETH.

## Reviewer notes

### Mechanism

The Delay carries a cooldown of 100 days (0x02ae0255…) with no expiration. The recoverer 0x42be00ea… is a Safe proxy with six externally owned owners and threshold 1, so any one of those keys queues the swap; three of them are also this Safe's owners. Each Delay is a Zodiac Delay v1.0.1 proxy of 0xd54895b1121a2ee3f37b502f507631fa1331bed6; its avatar and owner are this Safe, so the owners change the cooldown or remove the recoverer through Safe transactions, and setTxNonce cancels a queued swap. The recoverer calls execTransactionFromModule on the Delay to queue a swapOwner call against the Safe; after txCooldown anyone runs executeNextTx, which passes the swap to the Safe through execTransactionFromModule. The recoverer is a single point of failure beside the owner quorum.

### Checks

- Header facts from tools/new_finding.py at block 26,638,910: Safe proxy of 0xff51a5898e281db6dfc7855790607438df2ca44b (Safe v1.5.0), value $3,853,275.
- The Delay carries a cooldown of 100 days (0x02ae0255…) with no expiration. The recoverer 0x42be00ea… is a Safe proxy: getOwners returns six accounts, all without code, and getThreshold 1.
- Every recoverer was read as an externally owned account or, for the Safe recoverer, a Safe proxy, by eth_getCode at block 26,638,910.
- Ruled out: the cancel path — setTxNonce is onlyOwner and the Delay's owner is this Safe, so the owners cancel; that is the fix, not an exposure.
- Family counts: the survey read every mainnet Zodiac Delay proxy (3,079 instances across four mastercopies) and each one's enabled modules; 2,353 Delays have an externally owned account enabler, 390 a Safe, 141 a 7702-delegated account, and 55 a module proxy (governance stacks); 2,305-plus Delays were matched to their enabling Safe through the Safe transaction service and DelaySetup events. These Safe cards are filed for the largest holders.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638910.
- 2026-12-16: confirmed by casparschwa's agent (#3016). MEDIUM stands: the owners must move to post-quantum signers and drop this side authority; checks added for every owner and recoverer key, the module ownership and disableModule.
