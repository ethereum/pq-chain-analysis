---
id: councilstone-688c9141-rotate-signer-before-migrating
format: 2
title: CouncilStone mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The free mint works until the signer's account takes real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x688c91412f079cd6c9aeaa637b75dadd86febeef'
  name: CouncilStone
  code: verified
  code_url: https://etherscan.io/address/0x688c91412f079cd6c9aeaa637b75dadd86febeef#code
  copies: 1
  upgradeable: 'no'
  admin: '0x15fabe24bdaecedf75bd5c0a47bcd84d37d7c6cb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Call setSignerAddress with a new key before the signer's account moves to real code.
evidence_level: source
checks:
- id: mint
  source: '0x688c91412f079cd6c9aeaa637b75dadd86febeef'
  file: contracts/CouncilStone.sol
  lines:
  - 88
  - 102
  has: function freeMint(bytes calldata signature) external nonReentrant {
  says: freeMint requires the mint switch, room under the cap, an unclaimed caller and a valid signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x688c91412f079cd6c9aeaa637b75dadd86febeef'
  file: contracts/CouncilStone.sol
  lines:
  - 128
  - 130
  has: signerAddress ==
  says: the stored signer is compared with the address recovered by ECDSA from the signature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x688c91412f079cd6c9aeaa637b75dadd86febeef'
  file: contracts/CouncilStone.sol
  lines:
  - 77
  - 83
  has: function setSignerAddress(address _newAddress) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: active
  call: '0x688c91412f079cd6c9aeaa637b75dadd86febeef'
  fn: freeMintActivated()(bool)
  is: 'true'
  says: the free mint switch is on
  for:
  - what
- id: supply
  call: '0x688c91412f079cd6c9aeaa637b75dadd86febeef'
  fn: totalSupply()(uint256)
  is: '305'
  says: 305 stones are minted
  for:
  - what
- id: cap
  call: '0x688c91412f079cd6c9aeaa637b75dadd86febeef'
  fn: MAX_SUPPLY()(uint256)
  is: '340'
  says: the cap is 340
  for:
  - what
- id: signer-slot
  storage: '0x688c91412f079cd6c9aeaa637b75dadd86febeef'
  slot: '0xc'
  is: '0x000000000000000000000000dc90586e77086e3a236ad5145df7b4bd7f628067'
  says: the stored signer is 0xdc90586e77086e3a236ad5145df7b4bd7f628067
  for:
  - justification
  - what
- id: signer-code
  code: '0xdc90586e77086e3a236ad5145df7b4bd7f628067'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xdc90586e77086e3a236ad5145df7b4bd7f628067'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: owner
  call: '0x688c91412f079cd6c9aeaa637b75dadd86febeef'
  fn: owner()(address)
  is: '0x15fabE24bdAeCeDf75Bd5c0a47bcD84D37d7c6CB'
  says: the owner is 0x15fabE24bdAeCeDf75Bd5c0a47bcD84D37d7c6CB
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x15fabe24bdaecedf75bd5c0a47bcd84d37d7c6cb'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
- id: other-reverts
  call: '0x688c91412f079cd6c9aeaa637b75dadd86febeef'
  fn: setSignerAddress(address)
  args:
  - '0xDC90586e77086E3A236ad5145df7B4bd7F628067'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner cannot call the setter
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-688c9141, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): the free mint trusts a stored signer the owner replaces
    with setSignerAddress; the mint is live (305 of 340 minted).'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: freeMint (CouncilStone.sol:88-102) needs freeMintActivated (true), supply<340 (305) and signerAddress==ECDSA recover (128-130); owner-only setSignerAddress (77-83) can rotate it."
  claims: "f198a824163e8b2aff13ed6db8f37940317a2624c73894782813a214cfbf5ec2"
related: []
---

## What happens

The free mint is open and 305 of 340 stones are minted. It mints to a caller who brings a signature from the stored signer key, checked with ECDSA. The signer has no code and has sent no transaction. If its account takes real code, its signature stops counting; an EIP-7702 delegation still counts.

## Evidence

- [The free mint](https://etherscan.io/address/0x688c91412f079cd6c9aeaa637b75dadd86febeef#code) requires the mint to be on, supply under the cap and a signature from the stored signer.
- [The signer setter](https://etherscan.io/address/0x688c91412f079cd6c9aeaa637b75dadd86febeef#code) is owner-only; the owner is an account with no code.

## Reviewer notes

### Mechanism

mint: free mint requires the on flag, supply under the cap and an unclaimed caller, then compares the stored signer with the recovered address. recover: the compare. setter: replaces the signer. owner: owner at the block; other-reverts: a non-owner cannot call the setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: recover shows a direct compare with the recovered address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
