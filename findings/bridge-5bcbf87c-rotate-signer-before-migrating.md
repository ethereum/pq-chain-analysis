---
id: bridge-5bcbf87c-rotate-signer-before-migrating
format: 2
title: Bridge signer is its owner; replace it before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Owner signatures stop counting if its account takes real code; the owner can hand ownership over
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bcbf87c922d5a29fc4be7f133bfb4a5da1e210b'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44#code
  proxy_of: '0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44'
  copies: 6
  family: fa48a4c6054fc0551190836c219da13e
  upgradeable: 'yes'
  admin: '0x927b29c7c3d7d56b982104596fe50b9a0ef6a736'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44'
  file: contracts/main/modules/bridge/Bridge.sol
  line: 26
  has: contract Bridge is Initializable
  says: the contract is named Bridge
  for:
  - name
- id: signer
  source: '0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44'
  file: contracts/main/modules/bridge/Bridge.sol
  line: 551
  has: 'signerAddress: owner(),'
  says: the expected signer passed to the check is owner()
  for:
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44'
  file: contracts/main/libraries/ECDSAChecks.sol
  lines:
  - 54
  - 67
  has: address _signer = _messageHash.recover(
  says: validate recovers the signature and requires the recovered address to equal the signer address
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44'
  file: '@openzeppelin/contracts-upgradeable/access/Ownable2StepUpgradeable.sol'
  line: 42
  has: function transferOwnership(address newOwner) public virtual override onlyOwner {
  says: the owner starts a transfer of ownership
  for:
  - justification
- id: accept
  source: '0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44'
  file: '@openzeppelin/contracts-upgradeable/access/Ownable2StepUpgradeable.sol'
  line: 59
  has: function acceptOwnership() public virtual {
  says: the new owner accepts the transfer
  for:
  - notes
- id: owner
  call: '0x5bcbf87c922d5a29fc4be7f133bfb4a5da1e210b'
  fn: owner()(address)
  is: '0x927b29c7c3d7d56b982104596fe50b9a0ef6a736'
  says: the owner address
  for:
  - what
- id: ocode
  code: '0x927b29c7c3d7d56b982104596fe50b9a0ef6a736'
  is: empty
  says: the owner's account holds no code
  for:
  - what
- id: onon
  nonce: '0x927b29c7c3d7d56b982104596fe50b9a0ef6a736'
  is: 12
  says: the owner's account has sent 12 transactions
  for:
  - what
- id: mapper
  call: '0x5bcbf87c922d5a29fc4be7f133bfb4a5da1e210b'
  fn: Mapper()(address)
  is: '0x9b9f7f5804385793c1a757c85249c83248d171f3'
  says: the Mapper address the contract reads
  for:
  - what
- id: map1
  call: '0x9b9f7f5804385793c1a757c85249c83248d171f3'
  fn: mapInfo(uint256)(uint256,uint256,uint8,uint8,bytes32,bytes32,bool,bool,bool)
  args:
  - 1
  is:
  - 1
  - 1875
  - 1
  - 0
  - '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x000000000000000000000000f97b9bf62916f1eb42dd906a7254603e7b9fc4a7'
  - false
  - true
  - false
  says: map id 1 reads withdraw type 0 and allowed true
  for:
  - what
- id: wt
  source: '0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44'
  file: contracts/main/modules/mapper/interfaces/IMapper.sol
  lines:
  - 31
  - 35
  has: None,
  says: withdraw type 0 is None
  for:
  - what
- id: allowed
  source: '0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44'
  file: contracts/main/modules/bridge/Bridge.sol
  line: 137
  has: require(_mapInfo.isAllowed,
  says: bridgeTokens requires the mapping to be allowed
  for:
  - evidence-3
  - what
- id: wtcheck
  source: '0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44'
  file: contracts/main/modules/bridge/Bridge.sol
  line: 138
  has: _mapInfo.withdrawType == IMapper.WithdrawType.None
  says: bridgeTokens requires withdraw type None
  for:
  - evidence-3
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
- who: r-0x5bcbf87c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Owner signatures stop counting if its account takes real code; the owner
    can hand ownership over first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge.sol:551 passes owner() as signer, ECDSAChecks.validate recovers it; owner has no code, nonce 12; map 1 allowed true, withdraw None (lines 137-138); no pause guard in bridgeTokens."
  claims: "b07440e5912944a64a94bb09967ee8a3f9f038860a263f011e9fb9a96ec5c3c4"
related: []
---

## What happens

A bridging call needs a signature that recovers to the owner address. The owner's account has no code and has sent transactions. For map id 1 the Mapper reads allowed true and withdraw type None. An account that takes real code can no longer sign this way.

## Evidence

- [ECDSAChecks.validate](https://etherscan.io/address/0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44#code) recovers the signature and compares it with the signer address passed in.
- [bridgeTokens](https://etherscan.io/address/0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44#code) passes the owner as that signer address.
- [bridgeTokens](https://etherscan.io/address/0x63bb3d6a0335ee442a41071ab18fc3fa19b8ce44#code) requires the mapping to be allowed and its withdraw type to be None.

## Reviewer notes

### Mechanism

signer: the owner is the expected signer; recover: validate recovers and compares; mapper and map1: the Mapper address and its mapInfo read for map id 1; allowed, wtcheck and wt: the lines that require these values and the enum.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: owner, ocode and onon read the owner, its code and nonce; the pending owner and map ids other than 1 were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
