---
id: claimright-d5aea1c8-rotate-signer-before-migrating
format: 2
title: ClaimRight signing key is replaceable and should rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: The check compares a recovered address with one stored key that the contract owner can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  name: ClaimRight
  code: verified
  code_url: https://etherscan.io/address/0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x042fc4ea3f836e1ea5dc4fb70ec90ded51c09eca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner replace the signing key with updateSigningAuthority before the signer's account moves to
  real code.
evidence_level: source
checks:
- id: name
  source: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  file: ClaimRight.sol
  line: 1474
  has: contract ClaimRight is Ownable
  says: the contract declaration names it ClaimRight
  for:
  - name
- id: claimfn
  source: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  file: ClaimRight.sol
  lines:
  - 1548
  - 1556
  has: function claimRight(
  says: claimRight is an external function with a signature as arguments
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  file: ClaimRight.sol
  line: 1589
  has: address signerAddress = ecrecover(digest, sigV, sigR, sigS);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  file: ClaimRight.sol
  line: 1590
  has: require(signerAddress == signingAuthority,
  says: the recovered address must equal the stored signing authority
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  file: ClaimRight.sol
  lines:
  - 1621
  - 1627
  has: function updateSigningAuthority(
  says: updateSigningAuthority is onlyOwner and assigns the stored signing authority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  fn: owner()(address)
  is: '0x042fc4ea3f836e1ea5dc4fb70ec90ded51c09eca'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  slot: '0x6'
  is: '0x000000000000000000000000fb855d8a9f0c184f3d1fc0c50de87c56a67b3213'
  says: slot 6 (the declared position of signingAuthority) reads this address
  for:
  - notes
- id: signercode
  code: '0xfb855d8a9f0c184f3d1fc0c50de87c56a67b3213'
  is: empty
  says: the stored signer's account has no code
  for:
  - notes
- id: signernonce
  nonce: '0xfb855d8a9f0c184f3d1fc0c50de87c56a67b3213'
  is: 0
  says: the stored signer's account has sent no transactions
  for:
  - notes
- id: feeamount
  call: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  fn: feeAmount()(uint256)
  is: '100000000000000000000'
  says: the fee amount reads 100e18
  for:
  - what
- id: collectnative
  call: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  fn: collectNative()(bool)
  is: false
  says: collectNative reads false
  for:
  - what
- id: diff-pass
  call: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  fn: claimRight(address,uint8,bytes32,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000abc'
  - 28
  - '0xa4ec5df50646de51738dd664e9794ae6a36db7b66e74e23c0e0a4ca9c475ad68'
  - '0x5a2601f28b4508b0281d7a4489cd796eb3f2bd311d04e823b4649fb9e3823b61'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SignataIdentity: The delegate key provided is not linked'
  says: with the stored key set to the signer of this signature the signature check passes and a later step reverts
  for:
  - notes
- id: diff-bad
  call: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  fn: claimRight(address,uint8,bytes32,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000abc'
  - 28
  - '0xa4ec5df50646de51738dd664e9794ae6a36db7b66e74e23c0e0a4ca9c475ad68'
  - '0x5a2601f28b4508b0281d7a4489cd796eb3f2bd311d04e823b4649fb9e3823b61'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ClaimRight: Invalid signature'
  says: with the stored key unchanged the same call fails the signature check
  for:
  - notes
- id: erc1271
  call: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  fn: claimRight(address,uint8,bytes32,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000abc'
  - 28
  - '0xa4ec5df50646de51738dd664e9794ae6a36db7b66e74e23c0e0a4ca9c475ad68'
  - '0x5a2601f28b4508b0281d7a4489cd796eb3f2bd311d04e823b4649fb9e3823b61'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000005555555555555555555555555555555555555555'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ClaimRight: Invalid signature'
  says: a stored key holding code that answers the ERC-1271 magic value does not make the call pass
  for:
  - notes
- id: guards
  source: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  file: ClaimRight.sol
  lines:
  - 1548
  - 1596
  has: 'require(!cancelledClaim[delegate], "ClaimRight: Claim cancelled");'
  says: 'the whole claimRight body: fee step, cancelled and claimed checks, then the signature check'
  for:
  - what
- id: claimed
  source: '0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2'
  file: ClaimRight.sol
  line: 1570
  has: require(claimedRight[delegate] != salt,
  says: the salt must differ from the delegate's stored claimedRight value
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
- who: r-0xd5aea1c8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The check compares a recovered address with one stored key that the contract
    owner can replace.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by source lines 1548-1596 and 1621-1627, the owner() call and the fee reads; the salt wording matches line 1570."
  claims: "01f318cf325491fb585f11bd2443cbaca394612b622842caf46cc3dfb54d3615"
related: []
---

## What happens

claimRight recovers a signer with ecrecover and requires it to equal the stored signing key. The owner can replace that key with updateSigningAuthority. claimRight takes a fee (reads 100e18, collectNative false), requires the delegate not cancelled and a salt unlike the delegate's stored salt.

## Evidence

- [claimRight](https://etherscan.io/address/0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2#code) recovers the signer with ecrecover and requires it to equal the stored signing key.
- [updateSigningAuthority](https://etherscan.io/address/0xd5aea1c83b57b03ebe7d71f3dbee7ae79cb9a4f2#code) replaces the stored key and is restricted to the owner.

## Reviewer notes

### Mechanism

claimfn, recover and require show the signed path; diff-pass and diff-bad show that the stored key in slot 6 is the one compared (signer reads its current value); setter and owner show who replaces it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: a stored signer that holds code answering the magic value does not make the same signature pass.
- Ruled out: fee: feeamount and collectnative read the fee state of claimRight.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
