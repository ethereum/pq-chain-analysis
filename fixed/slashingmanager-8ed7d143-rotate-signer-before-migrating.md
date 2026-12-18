---
id: slashingmanager-8ed7d143-rotate-signer-before-migrating
format: 2
title: Shibarium slashing votes drop validator signers that take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if validator signers move to real code; each validator's owner can install a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ed7d143ef452316ab1123d28ab302dc3b80d3ce'
  name: SlashingManager
  code: verified
  code_url: https://etherscan.io/address/0x8ed7d143ef452316ab1123d28ab302dc3b80d3ce#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Each validator installs a new signer with the StakeManager's updateSigner before its signer account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x8ed7d143ef452316ab1123d28ab302dc3b80d3ce'
  file: SlashingManager.sol
  has: address signer = voteHash.ecrecovery(sigElement);
  says: each vote is recovered with ECDSA and mapped to a validator
  lines:
  - 5163
  - 5167
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x8ed7d143ef452316ab1123d28ab302dc3b80d3ce'
  file: SlashingManager.sol
  has: return (_stakePower >= stakeManager.currentValidatorSetTotalStake().mul(2).div(3).add(1));
  says: votes must hold two thirds of the stake plus one
  line: 5182
  for:
  - evidence-1
  - what
- id: registered
  call: '0xf486e3b6a432bdd6edaae85a565cd7682a7862bb'
  fn: getSlashingManagerAddress()(address)
  is: '0x8ed7d143Ef452316Ab1123d28Ab302dC3b80d3ce'
  says: the registry still points to this slashing manager
  for:
  - what
- id: nonce0
  call: '0x8ed7d143ef452316ab1123d28ab302dc3b80d3ce'
  fn: slashingNonce()(uint256)
  is: 0
  says: no slashing has ever been applied
  for:
  - what
- id: map
  call: '0x65218a41fb92637254b4f8c97448d3df343a3064'
  fn: signerToValidator(address)(uint256)
  args:
  - '0x83f93e670b1a7c1a200befa97fe6555b92c72851'
  is: 1
  says: validator signers are kept in the StakeManager
  for:
  - action
  - justification
  - what
- id: setowner
  call: '0x65218a41fb92637254b4f8c97448d3df343a3064'
  fn: updateSigner(uint256,bytes)()
  args:
  - 1
  - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0xf6aa8b10baa3c228fc94f3344b4a4a3bbf152ccd'
  is: ''
  says: a validator's owner can install a new signer key
  for:
  - action
  - justification
- id: setother
  call: '0x65218a41fb92637254b4f8c97448d3df343a3064'
  fn: updateSigner(uint256,bytes)()
  args:
  - 1
  - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8ed7d143, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Shibarium slashing votes drop validator signers that take real code. Slashing needs ECDSA votes from
    validators holding two thirds of the stake plus one. A validator whose signer takes real code stops counting;
    an EIP-7702 delegation keeps working. It is the registered slashing manager but has never slashed: dormant.
    Each validator installs a new signer with the StakeManager''s updateSigner before its signer account takes INFORMATIONAL
    PQ-17 (confirmed), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

Slashing needs ECDSA votes from validators holding two thirds of the stake plus one. A validator whose signer takes real code stops counting; an EIP-7702 delegation keeps working. It is the registered slashing manager but has never slashed: dormant.

## Evidence

- [verifyConsensus](https://etherscan.io/address/0x8ed7d143ef452316ab1123d28ab302dc3b80d3ce#code) recovers each vote and sums the stake of validators found by signer.

## Reviewer notes

### Mechanism

verifyConsensus (lines 5158-5183) recovers each 65-byte vote with ecrecover, maps the signer to a validator through the StakeManager, adds stake and delegated stake, and requires two thirds of the total plus one. Validator signers live in the StakeManager, where a validator's NFT owner replaces them with updateSigner (simulated for validator 1). The registry points to this contract; slashingNonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: verifyConsensus has none (lines 5158-5183).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
