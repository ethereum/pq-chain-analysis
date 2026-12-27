---
id: verifyingpaymaster-2cc0c798-rotate-signer-before-migrating
format: 2
title: Alchemy paymaster signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cc0c7981d846b9f2a16276556f6e8cb52bfb633'
  name: VerifyingPaymaster
  project: alchemy
  code: verified
  code_url: https://etherscan.io/address/0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4#code
  proxy_of: '0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new verifyingSigner with updateVerifyingSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: c1
  source: '0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4'
  file: src/VerifyingPaymaster.sol
  line: 221
  has: if (verifyingSigner != hash.toEthSignedMessageHash().recover(paymasterData)) {
  says: The standard sponsorship succeeds only if ECDSA recovers verifyingSigner.
  for:
  - evidence-1
  - what
- id: c2
  source: '0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4'
  file: src/VerifyingPaymaster.sol
  line: 289
  has: if (verifyingSigner != hash.toEthSignedMessageHash().recover(signature)) {
  says: Permit-mode sponsorship uses the same ECDSA signer check.
  for:
  - evidence-1
- id: c3
  source: '0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4'
  file: src/VerifyingPaymaster.sol
  line: 333
  has: if (verifyingSigner != hash.toEthSignedMessageHash().recover(signature)) {
  says: Pre-approval and post-op modes use the same ECDSA signer check.
  for:
  - evidence-1
- id: c4
  source: '0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: Signer recovery uses the ecrecover precompile.
  for:
  - what
- id: rotate
  source: '0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4'
  file: src/VerifyingPaymaster.sol
  has: function updateVerifyingSigner(address newVerifyingSigner) external onlyOwner {
  line: 112
  says: The owner can replace the signer only with another address.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vs
  call: '0x2cc0c7981d846b9f2a16276556f6e8cb52bfb633'
  fn: verifyingSigner()(address)
  is: '0x13dc4c4458941ef33e02c9b5a34c4d55b6f5dbc2'
  says: the current signer
  for:
  - what
- id: vs-eoa
  code: '0x13dc4c4458941ef33e02c9b5a34c4d55b6f5dbc2'
  is: empty
  says: the signer has no code today
  for:
  - justification
- id: owner
  call: '0x2cc0c7981d846b9f2a16276556f6e8cb52bfb633'
  fn: owner()(address)
  is: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
  min: 1
  says: the owner is a live account
  for:
  - what
- id: dep
  call: '0x2cc0c7981d846b9f2a16276556f6e8cb52bfb633'
  fn: getDeposit()(uint256)
  is: '1372686291352000236'
  says: the paymaster has about 1.37 ETH deposited at the EntryPoint
  for:
  - what
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x2cc0c7981d846b9f2a16276556f6e8cb52bfb633'
  fn: updateVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
  is: ''
  says: the owner can replace the signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x2cc0c7981d846b9f2a16276556f6e8cb52bfb633'
  fn: updateVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cc0c798, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Alchemy paymaster signer must be replaced before moving to real code. Alchemy''s paymaster pays
    users'' gas from its EntryPoint deposit only for operations its one verifyingSigner key signs with ECDSA. If
    that key''s account moves to real code, sponsorship stops until the owner, a live key, sets a new signer. An
    EIP-7702 delegation keeps working. Set a new verifyingSigner with updateVerifyingSigner before moving the signer''s
    account to real code. INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored or fixed signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "29d59bbb5e9766b2de2bc96538607911a9b555eefe6af13f8600ab4073471a12"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A live owner replaces the signer by a direct onlyOwner call (owner call passes, stranger refused, owner has sent transactions); covered under the #5704 ruling, so no unfixed label is correct."
  claims: "28598eb143519493e915fa9ac6b703e95d179c417ef318e83bb1d099fd7b9f7a"
related: [entrypoint-00000000-bundle-signer-code]
---

## What happens

Alchemy's paymaster pays users' gas only for operations its one verifyingSigner key signs with ECDSA. If that key's account moves to real code, sponsoring stops until the owner sets a new signer: the recovery runs before any code of the signer.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4#code) accepts a sponsorship only if ECDSA recovers verifyingSigner.
- [updateVerifyingSigner](https://etherscan.io/address/0xb4e809ab8e9990ab0465a2edb80a907aa5c2a3e4#code) lets the owner set a new signer.

## Reviewer notes

### Mechanism

VerifyingPaymaster (proxy 0x2cc0c798, implementation 0xb4e809ab) compares verifyingSigner with the ECDSA recovery of the paymaster data in every mode (lines 221, 289, 333); recovery ends in ecrecover (ECDSA.sol line 148). verifyingSigner is 0x13dc4c44, an account with no code. updateVerifyingSigner (line 112, onlyOwner) replaces it; the owner 0xddf32240 is an account without code that has sent transactions. The deposit at the EntryPoint is the paymaster's own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the check is ECDSA only (lines 221, 289, 333).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered under the census ruling of #5704 (AGENTS.md ruling 1 of 2026-12-23): a live owner replaces the signer by a direct call behind a plain owner check; unfixed removed.
