---
id: remotedomaindepositor-36a8e347-rotate-signer-before-migrating
format: 2
title: Deposit approvals stop only if three of four attesters move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an attester moves its account to real code; the domain manager can enable a new attester
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36a8e347006e151f4a0e9559fea239439611777a'
  name: RemoteDomainDepositor
  project: circle
  code: verified
  code_url: https://etherscan.io/address/0x0093a77b14fee8593cc5e381fd674948cf84df13#code
  proxy_of: '0x0093a77b14fee8593cc5e381fd674948cf84df13'
  copies: 6
  family: f68e5698229f43049ee66b5d9ab29081
  upgradeable: 'yes'
  admin: '0x8888888199b2df864bf678259607d6d5ebb4e3ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 491
impact: liveness
action: Enable a new attester and disable the old one before any attester's account moves to real code.
evidence_level: source
checks:
- id: erc1271
  source: '0x0093a77b14fee8593cc5e381fd674948cf84df13'
  file: src/modules/remote-domain-depositor/Attestable.sol
  line: 281
  has: function isValidSignature(bytes32 hash, bytes calldata signature) external view returns (bytes4 magicValue)
    {
  says: the contract answers ERC-1271 signature checks
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0093a77b14fee8593cc5e381fd674948cf84df13'
  file: src/modules/remote-domain-depositor/Attestable.sol
  line: 367
  has: address _recoveredAttester = ECDSA.recover(hash, v, r, s);
  says: each attester signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x0093a77b14fee8593cc5e381fd674948cf84df13'
  file: src/modules/remote-domain-depositor/Attestable.sol
  lines:
  - 336
  - 345
  has: numSignatures != curSigThreshold
  says: the number of signatures must equal the threshold
  for:
  - evidence-1
  - what
- id: enabled
  source: '0x0093a77b14fee8593cc5e381fd674948cf84df13'
  file: src/modules/remote-domain-depositor/Attestable.sol
  line: 377
  has: '!isAttesterEnabled(_recoveredAttester)'
  says: each recovered address must be an enabled attester
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x36a8e347006e151f4a0e9559fea239439611777a'
  fn: signatureThreshold()(uint256)
  is: 2
  says: two signatures are required
  for:
  - evidence-1
  - what
- id: attesters
  call: '0x36a8e347006e151f4a0e9559fea239439611777a'
  fn: persistentEnabledAttesters()(address[])
  is:
  - '0xb82c39fdd52cb34406be7dcfc55e59fe0c3ae9fd'
  - '0xf5ad46db84a6d52ec30acdb87b6a5d67a4d69f7d'
  - '0xf990995558ab81cca3aef3301e91eeda9f43fca0'
  - '0xab5ce81660a24d5f10ddfffa9582c4cf8ea2862b'
  says: four attesters are enabled
  for:
  - what
- id: att1
  code: '0xb82c39fdd52cb34406be7dcfc55e59fe0c3ae9fd'
  is: empty
  says: attester 1 has no code
  for:
  - what
- id: att2
  code: '0xf5ad46db84a6d52ec30acdb87b6a5d67a4d69f7d'
  is: empty
  says: attester 2 has no code
  for:
  - what
- id: att3
  code: '0xf990995558ab81cca3aef3301e91eeda9f43fca0'
  is: empty
  says: attester 3 has no code
  for:
  - what
- id: att4
  code: '0xab5ce81660a24d5f10ddfffa9582c4cf8ea2862b'
  is: empty
  says: attester 4 has no code
  for:
  - what
- id: enable
  source: '0x0093a77b14fee8593cc5e381fd674948cf84df13'
  file: src/modules/remote-domain-depositor/Attestable.sol
  line: 220
  has: function enableAttester(address newAttester) external onlyDomainManager {
  says: the domain manager enables attesters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disable
  source: '0x0093a77b14fee8593cc5e381fd674948cf84df13'
  file: src/modules/remote-domain-depositor/Attestable.sol
  line: 229
  has: function disableAttester(address attester) external onlyDomainManager {
  says: the domain manager disables attesters
  for:
  - action
  - evidence-2
- id: dm
  call: '0x36a8e347006e151f4a0e9559fea239439611777a'
  fn: domainManager()(address)
  is: '0x1d6ddddae56e9c6ab44aca83ba2a16b295b362ce'
  says: the domain manager at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dm-code
  code: '0x1d6ddddae56e9c6ab44aca83ba2a16b295b362ce'
  is: empty
  says: the domain manager is an account without code, not a dead or zero address
  for:
  - evidence-2
  - justification
- id: owner
  call: '0x36a8e347006e151f4a0e9559fea239439611777a'
  fn: owner()(address)
  is: '0x8888888199b2df864bf678259607d6d5ebb4e3ce'
  says: the owner that can replace the domain manager and upgrade
  for:
  - notes
- id: balance
  call: '0x77777777dcc4d5a8b6e418fd04d8997ef11000ee'
  fn: availableBalance(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x36a8e347006e151f4a0e9559fea239439611777a'
  is: 5468074548741
  says: the deposit wallet records 5,468,074.548741 USDC under this contract's address
  for:
  - what
- id: tx
  tx: '0x9c52b9e9216929d5f30f12d381aec5e82a6e6d1752e3f37378319b294c334db4'
  to: '0x77777777dcc4d5a8b6e418fd04d8997ef11000ee'
  ok: true
  says: a successful call to the deposit wallet
  for:
  - evidence-3
- id: burnlog
  logs: '0x77777777dcc4d5a8b6e418fd04d8997ef11000ee'
  topic: '0x12ee2719e7e2dec9f2a0041286b66669153dff0d36719f692b8bbaa4dfe0aa87'
  topics:
  - '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x00000000000000000000000036a8e347006e151f4a0e9559fea239439611777a'
  from: 26378916
  to: 26378916
  count: 1
  has: 00000000000000000000000000000000000000000000000000000002540be400
  says: in that block the deposit wallet logged one USDC burn of 10,000 against this contract
  for:
  - evidence-3
- id: team
  source: '0x0093a77b14fee8593cc5e381fd674948cf84df13'
  file: src/modules/remote-domain-depositor/Attestable.sol
  line: 2
  has: Copyright 2025 Circle Internet Group, Inc.
  says: the verified source names Circle
  for:
  - project
- id: next
  call: '0x36a8e347006e151f4a0e9559fea239439611777a'
  fn: nextSignatureThreshold()(uint256)
  is: 2
  says: the target threshold is also two
  for:
  - what
- id: pending
  call: '0x36a8e347006e151f4a0e9559fea239439611777a'
  fn: signatureThresholdValidUntilBlock()(uint256)
  is: 0
  says: no threshold change is pending
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36a8e347, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: with four enabled attesters and exactly two signatures required, two migrating attesters
    do not stop approvals; it takes three. The title should say approvals stop if three of the four attesters move
    to real code (or that each migrating attester must be replaced); whose: the card does not say whose the 5.47M
    USDC credited to this contract is; rechecked-later could not be checked: whether the deposit wallet''s operator
    acts on the signed burn intent before the on-chain check needs the walle (the card was edited after this answer)'
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x36a8e347 is Circle''s RemoteDomainDepositor: approval to spend the USDC its deposit wallet
    records under it needs ECDSA signatures from exactly 2 of 4 enabled attesters, with no ERC-1271 path and no
    threshold change pending, so approvals stop only if three attesters move to real code; the domain manager can
    enable replacements. PQ-17, INFORMATIONAL (re-rated from LOW), candidate: whose USDC it is, and whether the
    wallet acts elsewhere before checking the signature, are open. Refuter''s title objection held and was corrected.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all claims settled: source shows isValidSignature needs exactly 2 of 4 stored ECDSA attesters (Attestable.sol:281,367) and node reads confirm threshold 2, four code-less attesters, live domain manager"
  claims: "95af0ba8cec4e8511a8a887170a5d9c943aeab1c8fbce562523fb803ffc648eb"
related: []
---

## What happens

A deposit wallet records 5.47M USDC under this contract's address. The contract approves spending it when exactly two of its four attesters sign with ECDSA. With three attesters on real code no valid pair is left; an EIP-7702 delegation keeps working. The domain manager can enable replacements.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0093a77b14fee8593cc5e381fd674948cf84df13#code) recovers each signature with ECDSA and needs exactly two enabled attesters.
- [enableAttester](https://etherscan.io/address/0x0093a77b14fee8593cc5e381fd674948cf84df13#code) and disableAttester can be called only by the domain manager, an account without code.
- [A burn](https://etherscan.io/tx/0x9c52b9e9216929d5f30f12d381aec5e82a6e6d1752e3f37378319b294c334db4) of 10,000 USDC from the balance the deposit wallet records under this contract.

## Reviewer notes

### Mechanism

The proxy runs RemoteDomainDepositor. isValidSignature (Attestable.sol line 281) calls _isValidSignatureHelper: the signature count must equal the threshold (lines 336-345), each 65-byte signature is recovered with ECDSA.recover (line 367), addresses must ascend, and each must be enabled (line 377). At the block the threshold is 2, the target threshold is 2 and no change is pending, and four attesters are enabled, all accounts without code: two migrating attesters leave a valid pair, three do not. enableAttester (line 220) and disableAttester (line 229) are domain-manager only; a disabled attester stays valid for 50,400 blocks (line 246). The domain manager is an account without code that has sent no transaction, presumed live; the owner, a contract, can replace it (DomainManageable.sol line 80) and upgrade the proxy (RemoteDomainDepositor.sol line 56). The deposit wallet 0x77777777 records 5,468,074.548741 USDC under this address and burned 10,000 USDC against it in the cited transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for attesters with code: the helper only recovers with ECDSA (lines 350-382).
- Ruled out: a failure with nobody migrating: the recovery forwards all gas through the OpenZeppelin library; no fixed gas amount.
- Ruled out: the family's replay 0xa62224ee: its receipt logs do not name this address, so it belongs to another copy and is not cited.
- Ruled out: a direct path: this contract has no function that spends its deposit-wallet balance without the attesters' signatures.

### Questions

- The deposit wallet may check this contract's approval on chain only after the transfer it approves was already honoured elsewhere; if so, attesters migrating would void approvals another party relied on, a rated issue rather than a notice. Which is it, and who holds the attester keys?
- Whose is the 5.47M USDC the deposit wallet records under this contract (users who deposited on a remote domain, Circle, or both)? No read here shows it, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
