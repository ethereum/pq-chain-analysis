---
id: bronpaymaster-7cc0949b-rotate-signer-before-migrating
format: 2
title: A paymaster's signer must be replaced before that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until signer 0xc0b3...85c7 moves to real code; the live owner can install another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7cc0949bdde73c17eb56e46e636c01432e3242e9'
  name: BronPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x7cc0949bdde73c17eb56e46e636c01432e3242e9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5854e29a297489be56f2b7eca4cc1126be8af9ee'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Install a new signer with setVerifyingSigner before 0xc0b3...85c7 moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7cc0949bdde73c17eb56e46e636c01432e3242e9'
  file: project/contracts/BronPaymaster.sol
  has: bool sigOk = signature.length == 65 && verifyingSigner == ECDSA.recover(hash, signature);
  says: the paymaster signature is recovered with ECDSA and compared with the stored signer
  line: 192
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7cc0949bdde73c17eb56e46e636c01432e3242e9'
  file: project/contracts/BronPaymaster.sol
  has: function setVerifyingSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer
  line: 85
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x7cc0949bdde73c17eb56e46e636c01432e3242e9'
  fn: verifyingSigner()(address)
  is: '0xc0b37cfe816676fd10f58e975ffcc1ff66d285c7'
  says: the signer is 0xc0b3...85c7
  for:
  - justification
  - what
- id: signernonce
  nonce: '0xc0b37cfe816676fd10f58e975ffcc1ff66d285c7'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: owner
  call: '0x7cc0949bdde73c17eb56e46e636c01432e3242e9'
  fn: owner()(address)
  is: '0x5854e29a297489be56f2b7eca4cc1126be8af9ee'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x5854e29a297489be56f2b7eca4cc1126be8af9ee'
  is: 7
  says: the owner is a live account
  for:
  - action
  - justification
- id: paused
  call: '0x7cc0949bdde73c17eb56e46e636c01432e3242e9'
  fn: paused()(bool)
  is: false
  says: not paused
  for:
  - justification
  - what
- id: setowner
  call: '0x7cc0949bdde73c17eb56e46e636c01432e3242e9'
  fn: setVerifyingSigner(address)()
  args:
  - '0xc0b37cfe816676fd10f58e975ffcc1ff66d285c7'
  from: '0x5854e29a297489be56f2b7eca4cc1126be8af9ee'
  is: ''
  says: the owner can call the setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setother
  call: '0x7cc0949bdde73c17eb56e46e636c01432e3242e9'
  fn: setVerifyingSigner(address)()
  args:
  - '0xc0b37cfe816676fd10f58e975ffcc1ff66d285c7'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  call: '0x7cc0949bdde73c17eb56e46e636c01432e3242e9'
  fn: getDeposit()(uint256)
  is: '3227654289139226'
  says: the EntryPoint deposit is 0.0032 ETH
  for:
  - whose
- id: withdraw
  call: '0x7cc0949bdde73c17eb56e46e636c01432e3242e9'
  fn: withdrawTo(address,uint256)()
  args:
  - '0x5854e29a297489be56f2b7eca4cc1126be8af9ee'
  - '3227654289139226'
  from: '0x5854e29a297489be56f2b7eca4cc1126be8af9ee'
  is: ''
  says: the owner withdraws the deposit without a signature
  for:
  - whose
- id: validate-sel
  bytecode: '0x7cc0949bdde73c17eb56e46e636c01432e3242e9'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x7cc0949bdde73c17eb56e46e636c01432e3242e9"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x5854e29a297489be56f2b7eca4cc1126be8af9ee"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x7cc0949bdde73c17eb56e46e636c01432e3242e9"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7cc0949b, the row's refuter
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
    user operations only when their paymaster signature recovers to an approved signer, today 0xc0b3...85c7. If
    that account takes real code, sponsored operations fail (an EIP-7702 delegation keeps working). Install a new
    signer with setVerifyingSigner before 0xc0b3...85c7 moves its account to real code. INFORMATIONAL PQ-17 (confirmed),
    kept from the old INFORMATIONAL entry. Refuter agreed.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored approved signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "bd95628c58ed33c731ba3a03f045d7e890eee98943b7a36d2ec75e211fead5e5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "1ed01add4a67c1784808f338556ac67e1200e6ed584536a2f8e0748167cb1f31"
related: []
---

## What happens

This ERC-4337 paymaster sponsors user operations only when their paymaster signature recovers to an approved signer, today 0xc0b3...85c7. If that account takes real code, sponsored operations fail until the owner sets a new signer by a direct call.

## Evidence

- [The code](https://etherscan.io/address/0x7cc0949bdde73c17eb56e46e636c01432e3242e9#code) compares the ECDSA-recovered address with verifyingSigner; owner-only setVerifyingSigner replaces it.

## Reviewer notes

### Mechanism

BronPaymaster on EntryPoint 0x4337...d009. _validatePaymasterUserOp (line 192) recovers the 65-byte paymaster signature with ECDSA and fails validation unless it equals verifyingSigner (0xc0b3...85c7, no code, nonce 0). setVerifyingSigner (line 85) is owner-only; the owner 0x5854...f9ee has nonce 7. Not paused. The 0.0032 ETH EntryPoint deposit is the operator's: owner-only withdrawTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a signer with code: line 192 uses ECDSA.recover only.
- Covered: the owner 0x5854…f9ee replaces the signer by setVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
