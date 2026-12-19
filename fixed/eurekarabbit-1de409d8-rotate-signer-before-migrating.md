---
id: eurekarabbit-1de409d8-rotate-signer-before-migrating
format: 2
title: 'EurekaRabbit: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed unlock is closed: its signer was never set. The owner can set one with setLCSignerAddress.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  name: EurekaRabbit
  code: verified
  code_url: https://etherscan.io/address/0x1de409d82ed96c91bfc69966667e420ae4a56bfe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x813af18ec8260d6fcd027259929153112be98a34'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: If you set a signer with setLCSignerAddress, replace it the same way before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  file: contracts/EurekaRabbit.sol
  line: 116
  has: require(_recover(_hash(salt, msg.sender, tokenId, validDay), token) == LCSigner, "400");
  says: unlockBySelf recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  file: contracts/EurekaRabbit.sol
  line: 60
  has: function setLCSignerAddress
  says: setLCSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-1
  storage: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000cd1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'LCSigner (slot 3281) is zero at the block'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-2
  storage: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000006'
  is: '0x000000000000000000000000813af18ec8260d6fcd027259929153112be98a34'
  says: 'Slot 6 holds the owner, so the layout counts as written'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-3
  source: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  file: 'contracts/EurekaRabbit.sol'
  line: 116
  has: '== LCSigner, "400");'
  says: 'unlockBySelf needs the recovered address to equal LCSigner'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-4
  source: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  file: 'contracts/EurekaRabbit.sol'
  line: 228
  has: 'return hash.toEthSignedMessageHash().recover(token);'
  says: '_recover uses the ECDSA library recover'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-5
  source: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 104
  has: '_throwError(error);'
  says: 'recover throws on an error'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-6
  source: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines: [174, 175]
  has: 'return (address(0), RecoverError.InvalidSignature);'
  says: 'A zero recovery is an error, so recover never returns zero'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-7
  source: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  file: 'contracts/EurekaRabbit.sol'
  line: 61
  has: 'require(newAddress != address(0), "400");'
  says: 'The setter refuses the zero address'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-8
  call: '0x1de409d82ed96c91bfc69966667e420ae4a56bfe'
  fn: 'owner()(address)'
  is: '0x813af18ec8260d6fcd027259929153112be98a34'
  says: 'The owner at the block'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-9
  code: '0x813af18ec8260d6fcd027259929153112be98a34'
  is: 'empty'
  says: 'The owner is an account without code'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-10
  nonce: '0x813af18ec8260d6fcd027259929153112be98a34'
  is: 42
  says: 'The owner has sent 42 transactions'
  for:
  - notes
  - what
  - justification
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LCSigner slot is zero and OZ recover never returns zero, so unlockBySelf fails; the live owner (nonce 42) can set a signer with setLCSignerAddress"
  claims: "425b593d43653815114ad3841551b547898d600e13c73206a5256739df5f2edf"
related: []
---

## What happens

unlockBySelf accepts only an ECDSA signature of the signer kept in storage. That signer was never set, and recovery never returns zero, so every call fails. The owner reopens it with setLCSignerAddress. A signer with real code then fails; an EIP-7702 delegation still works.

## Evidence

- [unlockBySelf](https://etherscan.io/address/0x1de409d82ed96c91bfc69966667e420ae4a56bfe#code) accepts only the signer kept in storage, which is still unset; recovery never returns zero, so it fails until the owner sets a signer.
- [setLCSignerAddress](https://etherscan.io/address/0x1de409d82ed96c91bfc69966667e420ae4a56bfe#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

unlockBySelf (contracts/EurekaRabbit.sol, line 115) recovers a signer on line 116 and tests it on line 116 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setLCSignerAddress (contracts/EurekaRabbit.sol, line 60) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Dormant: unlockBySelf fails at the block: LCSigner (slot 3281, layout checked by the owner in slot 6) is zero and the ECDSA library reverts on a zero recovery. The owner 0x813a…8a34 (no code, nonce 42) reopens with setLCSignerAddress (line 60), which refuses zero.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the signed unlock failing because its signer was never set and how it reopens; migration notice and rating stand.
