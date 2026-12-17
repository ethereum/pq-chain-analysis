---
id: ownedupgradeabilityproxy-cafeac0f-rotate-signer-before-migrating
format: 2
title: Cover sales with reinsurance stop if the quote signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code, and governance can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcafeac0ff5da0a2777d915531bfa6b29d282ee62'
  name: OwnedUpgradeabilityProxy
  project: nexus-mutual
  code: verified
  code_url: https://etherscan.io/address/0xcafeaff1a21418f530feb00c6baef07523979c05#code
  proxy_of: '0xcafeaff1a21418f530feb00c6baef07523979c05'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcafea2c575550512582090aa06d0a069e7236b9e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new riSigner through governance before the current signer's account moves to real code.
evidence_level: source
checks:
- id: impl
  call: '0xcafeac0ff5da0a2777d915531bfa6b29d282ee62'
  fn: implementation()(address)
  is: '0xcafeaff1a21418f530feb00c6baef07523979c05'
  says: the proxy runs the Cover implementation at 0xcafeaff1
  for:
  - proxy_of
- id: powner
  call: '0xcafeac0ff5da0a2777d915531bfa6b29d282ee62'
  fn: proxyOwner()(address)
  is: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  says: the proxy owner, who can upgrade it, is the registry
  for:
  - admin
  - upgradeable
- id: upgrade
  source: '0xcafeac0ff5da0a2777d915531bfa6b29d282ee62'
  file: contracts/modules/governance/external/OwnedUpgradeabilityProxy.sol
  line: 64
  has: function upgradeTo(address _implementation) public onlyProxyOwner {
  says: the proxy owner can replace the implementation
  for:
  - upgradeable
- id: team
  source: '0xcafeaff1a21418f530feb00c6baef07523979c05'
  file: contracts/modules/cover/Cover.sol
  line: 105
  has: EIP712("NexusMutualCover"
  says: the code names its signing domain NexusMutualCover
  for:
  - project
  - what
- id: inuse
  call: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  fn: getContractAddressByIndex(uint256)(address)
  args:
  - 32
  is: '0xcafeac0ff5da0a2777d915531bfa6b29d282ee62'
  says: the registry lists this proxy as its Cover contract
  for:
  - notes
- id: recover
  source: '0xcafeaff1a21418f530feb00c6baef07523979c05'
  file: contracts/modules/cover/Cover.sol
  line: 215
  has: require(recoverSigner(message, riRequest.signature) == riSigner, InvalidSignature());
  says: buyCoverWithRi requires the recovered signer to be the stored riSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xcafeaff1a21418f530feb00c6baef07523979c05'
  file: contracts/abstract/EIP712.sol
  lines:
  - 25
  - 26
  has: return ECDSA.recover(digest, signature);
  says: recoverSigner uses ECDSA only, with no ERC-1271 path
  for:
  - what
- id: signer
  call: '0xcafeac0ff5da0a2777d915531bfa6b29d282ee62'
  fn: riSigner()(address)
  is: '0x1923d354c55914eac9cf7a6f0718be9a8c474027'
  says: the stored quote signer at the block
  for:
  - what
- id: signercode
  code: '0x1923d354c55914eac9cf7a6f0718be9a8c474027'
  is: empty
  says: the quote signer has no code at the block
  for:
  - notes
- id: setter
  source: '0xcafeaff1a21418f530feb00c6baef07523979c05'
  file: contracts/modules/cover/Cover.sol
  lines:
  - 761
  - 762
  has: function setRiSigner(address _riSigner) external onlyContracts(C_GOVERNOR) {
  says: setRiSigner replaces the signer and only the Governor contract may call it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: governor
  call: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  fn: getContractAddressByIndex(uint256)(address)
  args:
  - 2
  is: '0xcafea6063d4ec6b045d9676e58897c1f0882ca32'
  says: the registry names a Governor contract that can call setRiSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: govcode
  code: '0xcafea6063d4ec6b045d9676e58897c1f0882ca32'
  is: contract
  says: the Governor address holds code
  for:
  - notes
- id: pause
  call: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  fn: getPauseConfig()(uint256)
  is: '0'
  says: nothing is paused at the block
  for:
  - what
- id: provider
  call: '0xcafeac0ff5da0a2777d915531bfa6b29d282ee62'
  fn: getRiProviderConfig(uint256)(uint24,address)
  args:
  - 1
  is:
  - 0
  - '0xf99aa6479eb153dca93fd243a06cacd11f3268f9'
  says: reinsurance provider 1 has a premium destination, so the signed path is open
  for:
  - what
- id: buycover
  source: '0xcafeaff1a21418f530feb00c6baef07523979c05'
  file: contracts/modules/cover/Cover.sol
  lines:
  - 122
  - 125
  has: function buyCover(
  says: buyCover sells cover without a reinsurance signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cafeac0f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Nexus Mutual Cover proxy buyCoverWithRi needs the stored riSigner''s ECDSA signature;
    the Governor can setRiSigner; plain buyCover needs none. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer check, the fix path, the dormancy stated and the rating rest on passing checks of the code and the node at the block."
  claims: "0b66f20f7c5314d48305979cbabb9e5973e7b487e94581710311bc3471a27c17"
related: []
---

## What happens

Nexus Mutual's Cover sells cover with reinsurance only on a quote signed with ECDSA by its stored riSigner key; sales are open. If that key's account takes real code, these sales fail until governance sets a new key; an EIP-7702 delegation still works. Cover without reinsurance needs no signature.

## Evidence

- [buyCoverWithRi](https://etherscan.io/address/0xcafeaff1a21418f530feb00c6baef07523979c05#code) requires the recovered quote signer to equal riSigner, which only the Governor can change.

## Reviewer notes

### Mechanism

The proxy delegates to the Cover implementation 0xcafeaff1 (implementation() at the block). buyCoverWithRi (Cover.sol 179-232) is onlyMember, requires riRequest.deadline > block.timestamp, a non-zero premiumDestination for the provider (provider 1 has one at the block; providers 0, 2, 3 do not), then recoverSigner (EIP712.sol 25-26: OpenZeppelin ECDSA.recover over the EIP-712 digest) must equal the stored riSigner (line 215). _buyCover adds nonReentrant and whenNotPaused(PAUSE_COVER); the registry's pause config is 0 at the block, so the path is open. setRiSigner (line 761) is onlyContracts(C_GOVERNOR); the registry returns 0xcafea606 as its Governor (index 2). The riSigner 0x1923d354 has no code and nonce 0 at the block. Under EIP-8151 a riSigner account with real code recovers nothing, ECDSA.recover reverts and the purchase fails; plain buyCover (line 122) has no signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a riSigner with code: recoverSigner calls only ECDSA.recover (EIP712.sol 25-26).
- Ruled out: a closed path: the registry pause config is 0 at the block and provider 1 has a premium destination; the riSigner is set.
- Ruled out: the address not being in use: the registry returns this proxy as its Cover contract (index 32).
- Ruled out: the implementation 0xcafeaff1 is judged on its own row; this proxy's stakingPoolImplementation() serves the staking-pool beacon proxies and runs other code, not judged here.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
