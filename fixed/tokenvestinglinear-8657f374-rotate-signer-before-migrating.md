---
id: tokenvestinglinear-8657f374-rotate-signer-before-migrating
format: 2
title: 'TokenVestingLinear: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8657f37439a241ad439ee98ca89a7755ca8c90b4'
  name: TokenVestingLinear
  code: verified
  code_url: https://etherscan.io/address/0x8657f37439a241ad439ee98ca89a7755ca8c90b4#code
  copies: 5
  family: e9f9105e435a0443597eb8a40d883d77
  upgradeable: 'no'
  admin: '0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8657f37439a241ad439ee98ca89a7755ca8c90b4'
  file: src/TokenVestingLinear.sol
  line: 326
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8657f37439a241ad439ee98ca89a7755ca8c90b4'
  file: src/TokenVestingLinear.sol
  line: 327
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8657f37439a241ad439ee98ca89a7755ca8c90b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8657f37439a241ad439ee98ca89a7755ca8c90b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8657f37439a241ad439ee98ca89a7755ca8c90b4'
  file: src/TokenVestingLinear.sol
  line: 163
  has: function setSignerAddress(address signerAddress_) external onlyOwner {
  says: setSignerAddress changes the signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x8657f37439a241ad439ee98ca89a7755ca8c90b4'
  fn: owner()(address)
  is: '0x370a976ecF1B02dD8F56279D55d85C946f4a3FC6'
  says: the owner is a contract at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x8657f37439a241ad439ee98ca89a7755ca8c90b4'
  fn: signerAddress()(address)
  is: '0x7708ff46D0aC2665aE05629614d1EE9Ea6880e2c'
  says: the stored signer is 0x7708ff46d0ac2665ae05629614d1ee9ea6880e2c at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7708ff46d0ac2665ae05629614d1ee9ea6880e2c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (src/TokenVestingLinear.sol:326-327) ECDSA-recovers and matches signerAddress; no 1271 selector; setSignerAddress (line 163) is onlyOwner; signer has no code."
  claims: "957671ab4799829291f2c17bed8ff56da57280280fd4c8f86d08b976120170de"
related: []
---

## What happens

TokenVestingLinear lets a signer approve a different payout wallet for a vesting schedule; _validateSignature recovers that signature with ECDSA. Only the stored signer counts. If its account takes real code, its approvals are refused; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x8657f37439a241ad439ee98ca89a7755ca8c90b4#code) recovers with ECDSA and accepts only the signer in storage; it never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x8657f37439a241ad439ee98ca89a7755ca8c90b4#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7708…0e2c](https://etherscan.io/address/0x7708ff46d0ac2665ae05629614d1ee9ea6880e2c), an account without code.

## Reviewer notes

### Mechanism

activateVesting calls _findRecepientWallet (lines 295-313). When the payout wallet differs from the schedule's own wallet it calls _validateSignature (line 322), which recovers a signer with OpenZeppelin ECDSA.recover (line 326) and requires it to equal signerAddress (line 327). Neither isValidSignature selector is in the code. setSignerAddress (line 163) is onlyOwner. Under EIP-8151 the recovery returns no address for a signer with real code, so approvals are refused until the owner sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the deployed code.
- Ruled out: a direct-call shortcut for the signer: the signer only approves a payout wallet other than the schedule's own wallet, which the schedule's holder cannot choose by calling directly (lines 295-313), so this is not a signed-shortcut case.
- Ruled out: same code as tokenvestinglinear-6812f550: this deployment has the same code hash as that one but its own signer, owner and token balance, read here.
- Ruled out: the signer is read as a plain account at the block, and the owner is a contract (a multisig), so a replacement is within reach.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
