---
id: gnosissafe-802d5534-guardian-recovery
format: 2
title: A single-owner Safe's three EOA recoverers can each replace its owner
status: confirmed
severity: MEDIUM
justification: Forging any recoverer's key replaces the single owner after the Delay's cooldown; the owner can remove it.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-15
block: 26638910
contract:
  address: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  name: GnosisSafe
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x802d55345d6a87b3ae155b8d5c805ac79bd5c201#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 11731946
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
  call: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  fn: getOwners()(address[])
  is:
  - "0xe9bd9be319d4c18e6f5542a862bf0d7bd227001f"
  says: the Safe's owners are externally owned accounts
  for:
  - what
  - justification
  - whose
- id: threshold
  call: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  fn: getThreshold()(uint256)
  is: 1
  says: the Safe's signing threshold is 1
  for:
  - what
- id: module-0x0e1512ec
  call: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  fn: isModuleEnabled(address)(bool)
  args:
  - "0x0e1512ec88821e81eb6bdf99b5f6710e53f37729"
  is: true
  says: the Safe enables this Delay
  for:
  - what
  - evidence-1
- id: recov-0x0e1512ec
  call: "0x0e1512ec88821e81eb6bdf99b5f6710e53f37729"
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - "0x0000000000000000000000000000000000000001"
  - 10
  is:
  - - "0x99b36419c48b5af70c4bcbd8751ba73f49942374"
  - "0x0000000000000000000000000000000000000001"
  says: the Delay's only enabled module is the recoverer
  for:
  - what
  - evidence-1
  - justification
- id: cooldown-0x0e1512ec
  call: "0x0e1512ec88821e81eb6bdf99b5f6710e53f37729"
  fn: txCooldown()(uint256)
  is: 4838400
  says: the Delay queues a swap for 56 days before it can execute
  for:
  - what
  - justification
- id: module-0x1ea235dd
  call: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  fn: isModuleEnabled(address)(bool)
  args:
  - "0x1ea235dd6fad4779990ffeb4dc61b2b65cc41293"
  is: true
  says: the Safe enables this Delay
  for:
  - what
  - evidence-1
- id: recov-0x1ea235dd
  call: "0x1ea235dd6fad4779990ffeb4dc61b2b65cc41293"
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - "0x0000000000000000000000000000000000000001"
  - 10
  is:
  - - "0x6813029b0d826b4c1430522b6aafeafbf42e47f8"
  - "0x0000000000000000000000000000000000000001"
  says: the Delay's only enabled module is the recoverer
  for:
  - what
  - evidence-1
  - justification
- id: cooldown-0x1ea235dd
  call: "0x1ea235dd6fad4779990ffeb4dc61b2b65cc41293"
  fn: txCooldown()(uint256)
  is: 172800
  says: the Delay queues a swap for 2 days before it can execute
  for:
  - what
  - justification
- id: module-0xf69ec444
  call: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  fn: isModuleEnabled(address)(bool)
  args:
  - "0xf69ec4445bfa2f7f36c037200d31efdf32607a37"
  is: true
  says: the Safe enables this Delay
  for:
  - what
  - evidence-1
- id: recov-0xf69ec444
  call: "0xf69ec4445bfa2f7f36c037200d31efdf32607a37"
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - "0x0000000000000000000000000000000000000001"
  - 10
  is:
  - - "0x0ce05ae1a8d21314ea15069d1e84e723a6ce626f"
  - "0x0000000000000000000000000000000000000001"
  says: the Delay's only enabled module is the recoverer
  for:
  - what
  - evidence-1
  - justification
- id: cooldown-0xf69ec444
  call: "0xf69ec4445bfa2f7f36c037200d31efdf32607a37"
  fn: txCooldown()(uint256)
  is: 1209600
  says: the Delay queues a swap for 14 days before it can execute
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
  - "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  is: 6871106977070699667455
  says: the Safe holds 6871.11 ETH
  for:
  - evidence-2
  - whose
- id: owner1-code
  code: "0xe9bd9be319d4c18e6f5542a862bf0d7bd227001f"
  is: empty
  says: the owner is an externally owned account
  for: [what]
- id: recoverer1-code
  code: "0x99b36419c48b5af70c4bcbd8751ba73f49942374"
  is: empty
  says: the recoverer is an externally owned account
  for: [what, justification]
- id: recoverer2-code
  code: "0x6813029b0d826b4c1430522b6aafeafbf42e47f8"
  is: empty
  says: the recoverer is an externally owned account
  for: [what, justification]
- id: recoverer3-code
  code: "0x0ce05ae1a8d21314ea15069d1e84e723a6ce626f"
  is: empty
  says: the recoverer is an externally owned account
  for: [what, justification]
- id: delay-owner-0e1512ec
  call: "0x0e1512ec88821e81eb6bdf99b5f6710e53f37729"
  fn: owner()(address)
  is: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  says: this Safe owns the Delay, so its owners can cancel a queued swap or change the Delay
  for: [justification, notes]
- id: delay-avatar-0e1512ec
  call: "0x0e1512ec88821e81eb6bdf99b5f6710e53f37729"
  fn: avatar()(address)
  is: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  says: the Delay acts on this Safe
  for: [what, notes]
- id: delay-owner-1ea235dd
  call: "0x1ea235dd6fad4779990ffeb4dc61b2b65cc41293"
  fn: owner()(address)
  is: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  says: this Safe owns the Delay, so its owners can cancel a queued swap or change the Delay
  for: [justification, notes]
- id: delay-avatar-1ea235dd
  call: "0x1ea235dd6fad4779990ffeb4dc61b2b65cc41293"
  fn: avatar()(address)
  is: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  says: the Delay acts on this Safe
  for: [what, notes]
- id: delay-owner-f69ec444
  call: "0xf69ec4445bfa2f7f36c037200d31efdf32607a37"
  fn: owner()(address)
  is: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
  says: this Safe owns the Delay, so its owners can cancel a queued swap or change the Delay
  for: [justification, notes]
- id: delay-avatar-f69ec444
  call: "0xf69ec4445bfa2f7f36c037200d31efdf32607a37"
  fn: avatar()(address)
  is: "0x802d55345d6a87b3ae155b8d5c805ac79bd5c201"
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
  note: "tools/verify_card.py, another model, from --prepare: three Delays enabled and owned by the Safe, each with one EOA recoverer (2-day cooldown the fastest); queue then executeNextTx swaps the single EOA owner"
  claims: "81e7bcddda4afbf77d47d6d135d4c94b7820decef243981e121352dfc9657b1e"
related: []
---

## What happens

The Safe has one externally owned owner. It enables three Zodiac Delay modules; each Delay’s only enabled module is one recoverer, an externally owned account that queues an owner swap, executed by anyone after that Delay’s cooldown. Forging any recoverer’s key replaces the owner.

## Evidence

- The Safe enables [Zodiac Delay module](https://etherscan.io/address/0x0e1512ec88821e81eb6bdf99b5f6710e53f37729#code) instances whose only enabled module is the recoverer; the recoverer queues an owner swap and anyone executes it after the Delay's cooldown, replacing the owners.
- The [Safe](https://etherscan.io/address/0x802d55345d6a87b3ae155b8d5c805ac79bd5c201#code) holds 6871.11 ETH.

## Reviewer notes

### Mechanism

The three Delays carry cooldowns of 56 days (0x0e1512ec…, enabler 0x99b36419…), 2 days (0x1ea235dd…, enabler 0x6813029b…) and 14 days (0xf69ec444…, enabler 0x0ce05ae1…), with no expiration; the 2-day recoverer acts fastest. Each Delay is a Zodiac Delay v1.0.1 proxy of 0xd54895b1121a2ee3f37b502f507631fa1331bed6; its avatar and owner are this Safe, so the owners change the cooldown or remove the recoverer through Safe transactions, and setTxNonce cancels a queued swap. The recoverer calls execTransactionFromModule on the Delay to queue a swapOwner call against the Safe; after txCooldown anyone runs executeNextTx, which passes the swap to the Safe through execTransactionFromModule. The recoverer is a single point of failure beside the owner quorum.

### Checks

- Header facts from tools/new_finding.py at block 26,638,910: Safe proxy of 0xd9db270c1b5e3bd161e8c8503c55ceabee709552 (Safe v1.3.0), value $11,731,946.
- The three Delays carry cooldowns of 56 days (0x0e1512ec…, enabler 0x99b36419…), 2 days (0x1ea235dd…, enabler 0x6813029b…) and 14 days (0xf69ec444…, enabler 0x0ce05ae1…), with no expiration; the 2-day recoverer acts fastest.
- Every recoverer was read as an externally owned account or, for the Safe recoverer, a Safe proxy, by eth_getCode at block 26,638,910.
- Ruled out: the cancel path — setTxNonce is onlyOwner and the Delay's owner is this Safe, so the owners cancel; that is the fix, not an exposure.
- Family counts: the survey read every mainnet Zodiac Delay proxy (3,079 instances across four mastercopies) and each one's enabled modules; 2,353 Delays have an externally owned account enabler, 390 a Safe, 141 a 7702-delegated account, and 55 a module proxy (governance stacks); 2,305-plus Delays were matched to their enabling Safe through the Safe transaction service and DelaySetup events. These Safe cards are filed for the largest holders.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638910.
- 2026-12-16: confirmed by casparschwa's agent (#3016). MEDIUM stands: the owners must move to post-quantum signers and drop this side authority; checks added for every owner and recoverer key, the module ownership and disableModule.
