---
id: governancedistributionv2-df58414e-rotate-signer-before-migrating
format: 2
title: Withdrawals need a signature from a factory-listed signer
status: candidate
severity: INFORMATIONAL
justification: A trusted signer whose account takes real code stops being recovered; the factory has functions to
  replace signers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf58414e910a5c3413cbd0b249d6f1523286ea14'
  name: GovernanceDistributionV2
  code: verified
  code_url: https://etherscan.io/address/0x65a8b1adbdec910838a69cf330346bdaeff797f1#code
  proxy_of: '0x65a8b1adbdec910838a69cf330346bdaeff797f1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x60184ecbaa3d809916dbad3775792f08c8c2889b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: impl
  storage: '0xdf58414e910a5c3413cbd0b249d6f1523286ea14'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000065a8b1adbdec910838a69cf330346bdaeff797f1'
  says: the proxy's EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: name
  source: '0x65a8b1adbdec910838a69cf330346bdaeff797f1'
  file: C/Projects/Chainenable/iTrust/iTrust/contracts/contracts/phase1/vaults/GovernanceDistributionV2.sol
  line: 15
  has: contract GovernanceDistributionV2 is
  says: the implementation's contract declaration
  for:
  - name
- id: withdraw
  source: '0x65a8b1adbdec910838a69cf330346bdaeff797f1'
  file: C/Projects/Chainenable/iTrust/iTrust/contracts/contracts/phase1/vaults/GovernanceDistributionV2.sol
  line: 162
  has: function withdrawTokens(
  says: the signed function's header
  for:
  - what
- id: signer
  source: '0x65a8b1adbdec910838a69cf330346bdaeff797f1'
  file: C/Projects/Chainenable/iTrust/iTrust/contracts/contracts/phase1/vaults/GovernanceDistributionV2.sol
  lines:
  - 162
  - 179
  has: address signer = _recoverSigner(message, sig);
  says: withdrawTokens recovers the signer from the signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x65a8b1adbdec910838a69cf330346bdaeff797f1'
  file: C/Projects/Chainenable/iTrust/iTrust/contracts/contracts/phase1/vaults/GovernanceDistributionV2.sol
  lines:
  - 340
  - 352
  has: return ecrecover(message, v, r, s);
  says: the recovery returns ecrecover of the message
  for:
  - evidence-1
  - justification
  - what
- id: trusted
  source: '0x65a8b1adbdec910838a69cf330346bdaeff797f1'
  file: C/Projects/Chainenable/iTrust/iTrust/contracts/contracts/phase1/vaults/GovernanceDistributionV2.sol
  lines:
  - 301
  - 306
  has: isTrustedSignerAddress(signer)
  says: the recovered address is asked of the factory
  for:
  - evidence-1
  - what
- id: factory
  storage: '0xdf58414e910a5c3413cbd0b249d6f1523286ea14'
  slot: '0x35'
  is: '0x000000000000000000000000b47d82bf7756e58d5d0ae656cd59a7b943898f11'
  says: slot 53 of the proxy holds the factory address
  for:
  - what
- id: tokaddr
  call: '0xb47d82bf7756e58d5d0ae656cd59a7b943898f11'
  fn: getGovernanceTokenAddress()(address)
  args: []
  is: '0xf88b137cfa667065955abd17525e89edcf4d6426'
  says: the factory names this governance token
  for:
  - notes
- id: tokbal
  call: '0xf88b137cfa667065955abd17525e89edcf4d6426'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf58414e910a5c3413cbd0b249d6f1523286ea14'
  is: '3924913414764224970226582'
  says: the contract's balance of that token
  for:
  - notes
- id: factoryimpl
  storage: '0xb47d82bf7756e58d5d0ae656cd59a7b943898f11'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000067ce65289cd3f947ef9c1d0942a156549c76e761'
  says: the factory's implementation slot
  for:
  - notes
- id: add
  source: '0x67ce65289cd3f947ef9c1d0942a156549c76e761'
  file: iTrustVaultFactory.sol
  lines:
  - 89
  - 92
  has: function addTrustedSigner(address newAddress) external onlyAdmin
  says: the factory adds a trusted signer
  for:
  - justification
- id: revoke
  source: '0x67ce65289cd3f947ef9c1d0942a156549c76e761'
  file: iTrustVaultFactory.sol
  lines:
  - 165
  - 168
  has: function revokeTrustedSigner(address newAddress) external onlyAdmin
  says: the factory revokes a trusted signer
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xdf58414e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A trusted signer whose account takes real code stops being recovered; the
    factory has functions to replace signers. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawTokens (GovernanceDistributionV2.sol:162-179) recovers via ecrecover (340-352) and requires factory isTrustedSignerAddress (301-306); add/revoke read on factory impl."
  claims: "78d88977f81ea332edda1d6a837283a6cdbc52e987030bd67d6a8d5580996f5d"
related: []
---

## What happens

withdrawTokens recovers a signer from the signature with ecrecover and asks the factory whether that address is a trusted signer.

## Evidence

- [withdrawTokens](https://etherscan.io/address/0xdf58414e910a5c3413cbd0b249d6f1523286ea14#code) recovers the signer with ecrecover and checks it against the factory's trusted signers.

## Reviewer notes

### Mechanism

withdraw and signer: withdrawTokens recovers the signer (recover) and calls the trusted check (trusted) on the factory read at slot 53 (factory). add and revoke: the factory's functions that change trusted signers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: recover: the recovery function returns ecrecover of the message with no ERC-1271 call in lines 340-352.

### Questions

- No read here names an account the factory trusts as a signer, so its code and transaction count are unread.
- Who holds a factory admin entry is unread.
- Whether a trusted signer is set at the block is unread; a signer whose account takes real code stops counting, and the contract holds a balance of the factory's governance token.
- Which signers the factory lists as trusted was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
