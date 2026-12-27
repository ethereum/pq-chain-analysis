---
id: verifyingpaymaster-4fd9098a-rotate-signer-before-migrating
format: 2
title: A paymaster's owner must replace its signer before that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until signer 0x13dc...dbc2 moves to real code; the live owner can install another signer with
  one call first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fd9098af9ddcb41da48a1d78f91f1398965addc'
  name: VerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xa91dc6684e12cea529a7dadc002c153abd064714#code
  proxy_of: '0xa91dc6684e12cea529a7dadc002c153abd064714'
  copies: 1
  upgradeable: 'yes'
  admin: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Install a new signer with updateVerifyingSigner before 0x13dc...dbc2 moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa91dc6684e12cea529a7dadc002c153abd064714'
  file: src/VerifyingPaymaster.sol
  has: if (verifyingSigner != hash.toEthSignedMessageHash().recover(paymasterAndData[52:])) {
  says: the paymaster signature is recovered with ECDSA and compared with the stored signer
  line: 205
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa91dc6684e12cea529a7dadc002c153abd064714'
  file: src/VerifyingPaymaster.sol
  has: function updateVerifyingSigner(address newVerifyingSigner) public onlyOwner {
  says: the owner replaces the signer
  line: 121
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x4fd9098af9ddcb41da48a1d78f91f1398965addc'
  fn: verifyingSigner()(address)
  is: '0x13dc4c4458941ef33e02c9b5a34c4d55b6f5dbc2'
  says: the signer is 0x13dc...dbc2
  for:
  - justification
  - what
- id: signernonce
  nonce: '0x13dc4c4458941ef33e02c9b5a34c4d55b6f5dbc2'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: owner
  call: '0x4fd9098af9ddcb41da48a1d78f91f1398965addc'
  fn: owner()(address)
  is: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
  is: 127
  says: the owner is a live account
  for:
  - justification
- id: setowner
  call: '0x4fd9098af9ddcb41da48a1d78f91f1398965addc'
  fn: updateVerifyingSigner(address)()
  args:
  - '0x13dc4c4458941ef33e02c9b5a34c4d55b6f5dbc2'
  from: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
  is: ''
  says: the owner can call the setter
  for:
  - action
  - justification
  - what
- id: setother
  call: '0x4fd9098af9ddcb41da48a1d78f91f1398965addc'
  fn: updateVerifyingSigner(address)()
  args:
  - '0x13dc4c4458941ef33e02c9b5a34c4d55b6f5dbc2'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-1
  - justification
- id: deposit
  call: '0x4fd9098af9ddcb41da48a1d78f91f1398965addc'
  fn: getDeposit()(uint256)
  is: '1136481797519520371'
  says: the EntryPoint deposit is 1.14 ETH
  for:
  - whose
- id: withdraw
  call: '0x4fd9098af9ddcb41da48a1d78f91f1398965addc'
  fn: withdrawTo(address,uint256)()
  args:
  - '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
  - '1136481797519520371'
  from: '0xddf32240b4ca3184de7ec8f0d5aba27dec8b7a5c'
  is: ''
  says: the owner withdraws the whole deposit without a signature
  for:
  - whose
- id: no1271
  bytecode: '0xa91dc6684e12cea529a7dadc002c153abd064714'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4fd9098a, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A paymaster''s owner must replace its signer before that key takes real code. This ERC-4337 paymaster
    sponsors user operations only when their paymaster signature recovers to its stored signer 0x13dc...dbc2. If
    that account takes real code, sponsored operations fail (an EIP-7702 delegation keeps working); the owner can
    replace the signer first. Install a new signer with updateVerifyingSigner before 0x13dc...dbc2 moves its account
    to real code. INFORMATIONAL PQ-17 (confirmed), kept from the old INFORMATIONAL entry. Refuter agreed.'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored or fixed signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "9d23724fe4fb66c45b3251965690edba4cb9e2f880a829f2d6e1e97eaa82f060"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A live owner replaces the signer by a direct onlyOwner call (owner call passes, stranger refused, owner has sent transactions); covered under the #5704 ruling, so no unfixed label is correct."
  claims: "57dc173b465f2f6162cd42f5cc071f3686c9f40b89db5d2569833d346a27adff"
related: [entrypoint-5ff137d4-bundle-signer-code]
---

## What happens

This paymaster sponsors user operations only when their paymaster signature recovers to its stored signer 0x13dc...dbc2. If that account takes real code, sponsoring stops: the recovery runs before any code of the signer. The owner can replace the signer first.

## Evidence

- [VerifyingPaymaster](https://etherscan.io/address/0xa91dc6684e12cea529a7dadc002c153abd064714#code) compares the ECDSA-recovered address with verifyingSigner; owner-only updateVerifyingSigner replaces it.

## Reviewer notes

### Mechanism

A proxy to VerifyingPaymaster. _validatePaymasterUserOp (lines 205, 265, 307) recovers the paymaster signature with ECDSA and returns a validation failure unless it equals verifyingSigner (0x13dc...dbc2, no code, nonce 0). updateVerifyingSigner (line 121) is owner-only; the owner 0xddf3...7a5c is an account with nonce 127. The 1.14 ETH EntryPoint deposit is the operator's: withdrawTo is owner-only and needs no signature. The paymaster address holds no ETH itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a signer with code: no 0x1626ba7e selector in the implementation.
- Ruled out: Locked funds: the owner withdraws the deposit by a direct call (simulated).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered under the census ruling of #5704 (AGENTS.md ruling 1 of 2026-12-23): a live owner replaces the signer by a direct call behind a plain owner check, shown by the card's setowner and setother checks; unfixed removed.
