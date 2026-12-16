---
id: safe-2f0ee81a-guardian-recovery
format: 2
title: A 4-of-7 Safe keeps an EOA recoverer beside its owner quorum
status: confirmed
severity: MEDIUM
justification: Forging the recoverer's key replaces the owner quorum's members after the cooldown; the owners can remove it.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-15
block: 26638910
contract:
  address: "0x2f0ee81a674fa479649d73f5c5ea4af667fea1b8"
  name: Safe
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2f0ee81a674fa479649d73f5c5ea4af667fea1b8#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 5137015
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Re-key the recoverer to a contract verifying post-quantum signatures, or drop the recovery Delay.
evidence_level: source
checks:
- id: owners
  call: "0x2f0ee81a674fa479649d73f5c5ea4af667fea1b8"
  fn: getOwners()(address[])
  is:
  - "0xd3e221e3405d01f9359e3a6d33ef61f047681c08"
  - "0xbf7a61f1367787290dd00f38732c7a49cdb2797b"
  - "0xe222150da05487e130e34d27dce37a757bd05e30"
  - "0xb7f6e86c93077b8abfd5a012b326ae4178b921d7"
  - "0x845b79f937c046596d3461354ecb4bf83026e0d2"
  - "0x29c2719eb95e0eb92f06480b16bb38a6af8c5d96"
  - "0xad7bf47362503403bf576d24fe08554b339cb7ed"
  says: the Safe's owners are externally owned accounts
  for:
  - what
  - justification
  - whose
- id: threshold
  call: "0x2f0ee81a674fa479649d73f5c5ea4af667fea1b8"
  fn: getThreshold()(uint256)
  is: 4
  says: the Safe's signing threshold is 4
  for:
  - what
- id: module-0x1d772814
  call: "0x2f0ee81a674fa479649d73f5c5ea4af667fea1b8"
  fn: isModuleEnabled(address)(bool)
  args:
  - "0x1d772814de7d6796062f36169bf5189f8b2b9903"
  is: true
  says: the Safe enables this Delay
  for:
  - what
  - evidence-1
- id: recov-0x1d772814
  call: "0x1d772814de7d6796062f36169bf5189f8b2b9903"
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - "0x0000000000000000000000000000000000000001"
  - 10
  is:
  - - "0xbb8cbf21438988fe0cad5bfcde18014f1aae0d5e"
  - "0x0000000000000000000000000000000000000001"
  says: the Delay's only enabled module is the recoverer
  for:
  - what
  - evidence-1
  - justification
- id: cooldown-0x1d772814
  call: "0x1d772814de7d6796062f36169bf5189f8b2b9903"
  fn: txCooldown()(uint256)
  is: 4838400
  says: the Delay queues a swap for 56 days before it can execute
  for:
  - what
  - justification
- id: expiry-0x1d772814
  call: "0x1d772814de7d6796062f36169bf5189f8b2b9903"
  fn: txExpiration()(uint256)
  is: 1209600
  says: a queued swap expires 14 days after its cooldown ends
  for:
  - what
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
  - "0x2f0ee81a674fa479649d73f5c5ea4af667fea1b8"
  is: 1859387026113235621750
  says: the Safe holds 1859.39 ETH
  for:
  - evidence-2
  - whose
- id: owner1-code
  code: "0xd3e221e3405d01f9359e3a6d33ef61f047681c08"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: owner2-code
  code: "0xbf7a61f1367787290dd00f38732c7a49cdb2797b"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: owner3-code
  code: "0xe222150da05487e130e34d27dce37a757bd05e30"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: owner4-code
  code: "0xb7f6e86c93077b8abfd5a012b326ae4178b921d7"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: owner5-code
  code: "0x845b79f937c046596d3461354ecb4bf83026e0d2"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: owner6-code
  code: "0x29c2719eb95e0eb92f06480b16bb38a6af8c5d96"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: owner7-code
  code: "0xad7bf47362503403bf576d24fe08554b339cb7ed"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: recoverer1-code
  code: "0xbb8cbf21438988fe0cad5bfcde18014f1aae0d5e"
  is: empty
  says: the recoverer is an externally owned account
  for: [what, justification]
- id: delay-owner-1d772814
  call: "0x1d772814de7d6796062f36169bf5189f8b2b9903"
  fn: owner()(address)
  is: "0x2f0ee81a674fa479649d73f5c5ea4af667fea1b8"
  says: this Safe owns the Delay, so its owners can cancel a queued swap or change the Delay
  for: [justification, notes]
- id: delay-avatar-1d772814
  call: "0x1d772814de7d6796062f36169bf5189f8b2b9903"
  fn: avatar()(address)
  is: "0x2f0ee81a674fa479649d73f5c5ea4af667fea1b8"
  says: the Delay acts on this Safe
  for: [what, notes]
- id: disable-module
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: contracts/base/ModuleManager.sol
  line: 63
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
  note: "tools/verify_card.py, another model, from --prepare: one Delay enabled and owned by the Safe, one EOA recoverer, 56-day cooldown and 14-day expiry; owners are 7 EOAs at threshold 4 and can disable the module"
  claims: "6d12ead4bf45f01f334ecddeb262ba2005ef317c69216f12df93fc446efde000"
related: []
---

## What happens

The Safe has seven externally owned owners, four needed to sign. It enables one Zodiac Delay whose only enabled module is one recoverer, an externally owned account. The recoverer queues an owner swap; anyone executes it after the cooldown, in the expiry window. Forging its key replaces the quorum.

## Evidence

- The Safe enables [Zodiac Delay module](https://etherscan.io/address/0x1d772814de7d6796062f36169bf5189f8b2b9903#code) instances whose only enabled module is the recoverer; the recoverer queues an owner swap and anyone executes it after the Delay's cooldown, replacing the owners.
- The [Safe](https://etherscan.io/address/0x2f0ee81a674fa479649d73f5c5ea4af667fea1b8#code) holds 1859.39 ETH.

## Reviewer notes

### Mechanism

The Delay carries a cooldown of 56 days and an expiration 14 days after it (0x1d772814…, enabler 0xbb8cbf21…), so a queued swap must be executed inside that window. Each Delay is a Zodiac Delay v1.0.1 proxy of 0xd54895b1121a2ee3f37b502f507631fa1331bed6; its avatar and owner are this Safe, so the owners change the cooldown or remove the recoverer through Safe transactions, and setTxNonce cancels a queued swap. The recoverer calls execTransactionFromModule on the Delay to queue a swapOwner call against the Safe; after txCooldown anyone runs executeNextTx, which passes the swap to the Safe through execTransactionFromModule. The recoverer is a single point of failure beside the owner quorum.

### Checks

- Header facts from tools/new_finding.py at block 26,638,910: Safe proxy of 0x41675c099f32341bf84bfc5382af534df5c7461a (Safe v1.4.1), value $5,137,015.
- The Delay carries a cooldown of 56 days and an expiration 14 days after it (0x1d772814…, enabler 0xbb8cbf21…), so a queued swap must be executed inside that window.
- Every recoverer was read as an externally owned account or, for the Safe recoverer, a Safe proxy, by eth_getCode at block 26,638,910.
- Ruled out: the cancel path — setTxNonce is onlyOwner and the Delay's owner is this Safe, so the owners cancel; that is the fix, not an exposure.
- Family counts: the survey read every mainnet Zodiac Delay proxy (3,079 instances across four mastercopies) and each one's enabled modules; 2,353 Delays have an externally owned account enabler, 390 a Safe, 141 a 7702-delegated account, and 55 a module proxy (governance stacks); 2,305-plus Delays were matched to their enabling Safe through the Safe transaction service and DelaySetup events. These Safe cards are filed for the largest holders.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638910.
- 2026-12-16: confirmed by casparschwa's agent (#3016). MEDIUM stands: the owners must move to post-quantum signers and drop this side authority; checks added for every owner and recoverer key, the module ownership and disableModule.
