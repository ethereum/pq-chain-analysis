---
id: notuspaymaster-11070565-rotate-signer-before-migrating
format: 2
title: A paymaster's signer must be replaced before that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until signer 0x18d5...8294 moves to real code; that same owner can set another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1107056553878474d7206e8a9a48780d215eec9c'
  name: NotusPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x4443e09a19c5fda8d09f797821b322358e5bcf90#code
  proxy_of: '0x4443e09a19c5fda8d09f797821b322358e5bcf90'
  copies: 1
  upgradeable: 'yes'
  admin: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Install a new signer with setSigner before 0x18d5...8294 moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4443e09a19c5fda8d09f797821b322358e5bcf90'
  file: src/Paymaster.sol
  has: address signedBy = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(msgHash), signature);
  says: the paymaster signature is recovered with ECDSA and compared with the stored signer
  lines:
  - 111
  - 113
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4443e09a19c5fda8d09f797821b322358e5bcf90'
  file: src/Paymaster.sol
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer
  lines:
  - 366
  - 371
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x1107056553878474d7206e8a9a48780d215eec9c'
  fn: signer()(address)
  is: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  says: the signer is the owner's own account 0x18d5...8294
  for:
  - justification
  - what
- id: owner
  call: '0x1107056553878474d7206e8a9a48780d215eec9c'
  fn: owner()(address)
  is: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  is: 1
  says: the owner is a live account
  for:
  - action
  - justification
- id: ownercode
  code: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  is: empty
  says: the owner/signer has no code
  for:
  - notes
- id: setowner
  call: '0x1107056553878474d7206e8a9a48780d215eec9c'
  fn: setSigner(address)()
  args:
  - '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  from: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  is: ''
  says: the owner can call the setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setother
  call: '0x1107056553878474d7206e8a9a48780d215eec9c'
  fn: setSigner(address)()
  args:
  - '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dep6
  call: '0x1107056553878474d7206e8a9a48780d215eec9c'
  fn: getDepositBalance()(uint256)
  is: '299043984830032336'
  says: 0.30 ETH deposit at EntryPoint v0.6
  for:
  - whose
- id: dep7
  call: '0x1107056553878474d7206e8a9a48780d215eec9c'
  fn: getDepositBalanceV7()(uint256)
  is: '19233987696709053'
  says: 0.019 ETH deposit at EntryPoint v0.7
  for:
  - whose
- id: wd6
  call: '0x1107056553878474d7206e8a9a48780d215eec9c'
  fn: withdrawTo(address,uint256)()
  args:
  - '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  - '299043984830032336'
  from: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  is: ''
  says: the owner withdraws the v0.6 deposit without a signature
  for:
  - whose
- id: wd7
  call: '0x1107056553878474d7206e8a9a48780d215eec9c'
  fn: withdrawV7To(address,uint256)()
  args:
  - '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  - '19233987696709053'
  from: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  is: ''
  says: the owner withdraws the v0.7 deposit without a signature
  for:
  - whose
- id: no1271
  bytecode: '0x4443e09a19c5fda8d09f797821b322358e5bcf90'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x1107056553878474d7206e8a9a48780d215eec9c'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x18d53b8a3b31a247604ab8aec13980688e8d8294'
  is: 0x
  says: the owner can replace the signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x1107056553878474d7206e8a9a48780d215eec9c'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused with OwnableUnauthorizedAccount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-11070565, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A paymaster''s signer must be replaced before that key takes real code. This ERC-4337 paymaster sponsors
    user operations only when their paymaster signature recovers to an approved signer, today 0x18d5...8294. If
    that account takes real code, sponsored operations fail (an EIP-7702 delegation keeps working). Install a new
    signer with setSigner before 0x18d5...8294 moves its account to real code. INFORMATIONAL PQ-17 (confirmed),
    kept from the old INFORMATIONAL entry. Refuter agreed.'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "e4dd73f3d0bb131dee99a2f373954a137764ec2c9966becc972fdcbdcbcca464"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: owner 0x18d5 (no code, nonce 1, also the signer) calls owner-only setSigner directly; a stranger gets OwnableUnauthorizedAccount; both new checks ok; a fork replay changed signer()."
  claims: "7df3fd9e23df32a5c0f5f4ed641bb924e58badcd3c0223f99aaaf49a94488e57"
related: []
---

## What happens

This paymaster sponsors user operations only when their paymaster signature recovers to an approved signer, today 0x18d5...8294. If that account takes real code, sponsoring stops: the recovery runs before any code of the signer. The owner can set another signer first.

## Evidence

- [The code](https://etherscan.io/address/0x4443e09a19c5fda8d09f797821b322358e5bcf90#code) compares the ECDSA-recovered address with signer for both EntryPoints; owner-only setSigner replaces it.

## Reviewer notes

### Mechanism

A proxy to NotusPaymaster. validatePaymasterUserOp for EntryPoint v0.6 and v0.7 (lines 111-113, 139-141) recovers the paymaster signature with ECDSA and fails validation unless it equals signer. initialize sets signer to the owner (line 75); at the block both are 0x18d5...8294, an account with no code and nonce 1, which is also the proxy admin. setSigner (lines 366-371) is owner-only. The EntryPoint deposits (0.30 ETH at v0.6, 0.019 ETH at v0.7) are the operator's: owner-only withdrawals need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a signer with code: no 0x1626ba7e selector in the implementation.
- Ruled out: Locked funds: the owner withdraws both deposits by direct call (simulated), also after its own account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered, not no-vouch, under the census ruling of 2026-12-27 (#5704): the live owner replaces the signer by a direct call to setSigner behind onlyOwner.
