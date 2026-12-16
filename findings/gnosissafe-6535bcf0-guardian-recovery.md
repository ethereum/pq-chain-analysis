---
id: gnosissafe-6535bcf0-guardian-recovery
format: 2
title: A single-owner Safe keeps two EOA recoverers that can replace its owner
status: confirmed
severity: MEDIUM
justification: Forging either recoverer's key replaces the single owner after that Delay's cooldown; the owner can remove it.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-15
block: 26638910
contract:
  address: "0x6535bcf0b44dbd574ff8864cdd02cec7af972228"
  name: GnosisSafe
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6535bcf0b44dbd574ff8864cdd02cec7af972228#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 4626138
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Re-key the recoverers to contracts verifying post-quantum signatures, or drop the recovery Delays.
evidence_level: source
checks:
- id: owners
  call: "0x6535bcf0b44dbd574ff8864cdd02cec7af972228"
  fn: getOwners()(address[])
  is:
  - "0x112ee894e0e4ca82463f26bc5b9931922d8b491b"
  says: the Safe's owners are externally owned accounts
  for:
  - what
  - justification
  - whose
- id: threshold
  call: "0x6535bcf0b44dbd574ff8864cdd02cec7af972228"
  fn: getThreshold()(uint256)
  is: 1
  says: the Safe's signing threshold is 1
  for:
  - what
- id: module-0x2331a395
  call: "0x6535bcf0b44dbd574ff8864cdd02cec7af972228"
  fn: isModuleEnabled(address)(bool)
  args:
  - "0x2331a39547ae6ad0c15a5d6f050e58bd747b4e8b"
  is: true
  says: the Safe enables this Delay
  for:
  - what
  - evidence-1
- id: recov-0x2331a395
  call: "0x2331a39547ae6ad0c15a5d6f050e58bd747b4e8b"
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - "0x0000000000000000000000000000000000000001"
  - 10
  is:
  - - "0xf4ea10567e91ba6dda94b361012c55efb2e86cfa"
  - "0x0000000000000000000000000000000000000001"
  says: the Delay's only enabled module is the recoverer
  for:
  - what
  - evidence-1
  - justification
- id: cooldown-0x2331a395
  call: "0x2331a39547ae6ad0c15a5d6f050e58bd747b4e8b"
  fn: txCooldown()(uint256)
  is: 4838400
  says: the Delay queues a swap for 56 days before it can execute
  for:
  - what
  - justification
- id: module-0x9e80dfe1
  call: "0x6535bcf0b44dbd574ff8864cdd02cec7af972228"
  fn: isModuleEnabled(address)(bool)
  args:
  - "0x9e80dfe13d0e8ccde00f591dfef719aa18469104"
  is: true
  says: the Safe enables this Delay
  for:
  - what
  - evidence-1
- id: recov-0x9e80dfe1
  call: "0x9e80dfe13d0e8ccde00f591dfef719aa18469104"
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - "0x0000000000000000000000000000000000000001"
  - 10
  is:
  - - "0xc610e428aa9ff43914fd6b211e0bb1dbc9fbd6bf"
  - "0x0000000000000000000000000000000000000001"
  says: the Delay's only enabled module is the recoverer
  for:
  - what
  - evidence-1
  - justification
- id: cooldown-0x9e80dfe1
  call: "0x9e80dfe13d0e8ccde00f591dfef719aa18469104"
  fn: txCooldown()(uint256)
  is: 2419200
  says: the Delay queues a swap for 28 days before it can execute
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
  - "0x6535bcf0b44dbd574ff8864cdd02cec7af972228"
  is: 3300000000000000000000
  says: the Safe holds 3300.00 ETH
  for:
  - evidence-2
  - whose
- id: owner1-code
  code: "0x112ee894e0e4ca82463f26bc5b9931922d8b491b"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: recoverer1-code
  code: "0xf4ea10567e91ba6dda94b361012c55efb2e86cfa"
  is: empty
  says: the recoverer is an externally owned account
  for: [what, justification]
- id: recoverer2-code
  code: "0xc610e428aa9ff43914fd6b211e0bb1dbc9fbd6bf"
  is: empty
  says: the recoverer is an externally owned account
  for: [what, justification]
- id: delay-owner-2331a395
  call: "0x2331a39547ae6ad0c15a5d6f050e58bd747b4e8b"
  fn: owner()(address)
  is: "0x6535bcf0b44dbd574ff8864cdd02cec7af972228"
  says: this Safe owns the Delay, so its owners can cancel a queued swap or change the Delay
  for: [justification, notes]
- id: delay-avatar-2331a395
  call: "0x2331a39547ae6ad0c15a5d6f050e58bd747b4e8b"
  fn: avatar()(address)
  is: "0x6535bcf0b44dbd574ff8864cdd02cec7af972228"
  says: the Delay acts on this Safe
  for: [what, notes]
- id: delay-owner-9e80dfe1
  call: "0x9e80dfe13d0e8ccde00f591dfef719aa18469104"
  fn: owner()(address)
  is: "0x6535bcf0b44dbd574ff8864cdd02cec7af972228"
  says: this Safe owns the Delay, so its owners can cancel a queued swap or change the Delay
  for: [justification, notes]
- id: delay-avatar-9e80dfe1
  call: "0x9e80dfe13d0e8ccde00f591dfef719aa18469104"
  fn: avatar()(address)
  is: "0x6535bcf0b44dbd574ff8864cdd02cec7af972228"
  says: the Delay acts on this Safe
  for: [what, notes]
- id: disable-module
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: contracts/base/ModuleManager.sol
  line: 47
  has: "function disableModule(address prevModule, address module) public authorized {"
  says: only the Safe itself (its owners) can disable a module
  for: [justification, action]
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
  note: "tools/verify_card.py, another model, from --prepare: both Delays are enabled and owned by the Safe; each has one EOA recoverer that queues swapOwner (Delay.sol execTransactionFromModule) and anyone executes after txCooldown"
  claims: "0c95eaad94127332ef644649378b21a9db5394cf933130fbea6088cdbb865195"
related: []
---

## What happens

The Safe has one externally owned owner. It enables two Zodiac Delay modules; each Delay’s only enabled module is one recoverer, an externally owned account that queues an owner swap, executed by anyone after that Delay’s cooldown. Forging either recoverer’s key replaces the owner.

## Evidence

- The Safe enables [Zodiac Delay module](https://etherscan.io/address/0x2331a39547ae6ad0c15a5d6f050e58bd747b4e8b#code) instances whose only enabled module is the recoverer; the recoverer queues an owner swap and anyone executes it after the Delay's cooldown, replacing the owners.
- The [Safe](https://etherscan.io/address/0x6535bcf0b44dbd574ff8864cdd02cec7af972228#code) holds 3300.00 ETH.

## Reviewer notes

### Mechanism

The two Delays carry cooldowns of 56 days (0x2331a395…, enabler 0xf4ea1056…) and 28 days (0x9e80dfe1…, enabler 0xc610e428…), with no expiration. Each Delay is a Zodiac Delay v1.0.1 proxy of 0xd54895b1121a2ee3f37b502f507631fa1331bed6; its avatar and owner are this Safe, so the owners change the cooldown or remove the recoverer through Safe transactions, and setTxNonce cancels a queued swap. The recoverer calls execTransactionFromModule on the Delay to queue a swapOwner call against the Safe; after txCooldown anyone runs executeNextTx, which passes the swap to the Safe through execTransactionFromModule. The recoverer is a single point of failure beside the owner quorum.

### Checks

- Header facts from tools/new_finding.py at block 26,638,910: Safe proxy of 0xd9db270c1b5e3bd161e8c8503c55ceabee709552 (Safe v1.3.0), value $4,626,138.
- The two Delays carry cooldowns of 56 days (0x2331a395…, enabler 0xf4ea1056…) and 28 days (0x9e80dfe1…, enabler 0xc610e428…), with no expiration.
- Every recoverer was read as an externally owned account or, for the Safe recoverer, a Safe proxy, by eth_getCode at block 26,638,910.
- Ruled out: the cancel path — setTxNonce is onlyOwner and the Delay's owner is this Safe, so the owners cancel; that is the fix, not an exposure.
- Family counts: the survey read every mainnet Zodiac Delay proxy (3,079 instances across four mastercopies) and each one's enabled modules; 2,353 Delays have an externally owned account enabler, 390 a Safe, 141 a 7702-delegated account, and 55 a module proxy (governance stacks); 2,305-plus Delays were matched to their enabling Safe through the Safe transaction service and DelaySetup events. These Safe cards are filed for the largest holders.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638910.
- 2026-12-16: confirmed by casparschwa's agent (#3016). MEDIUM stands: the owners must move to post-quantum signers and drop this side authority; checks added for every owner and recoverer key, the module ownership and disableModule.
