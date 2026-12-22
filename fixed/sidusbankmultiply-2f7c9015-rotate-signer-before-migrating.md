---
id: sidusbankmultiply-2f7c9015-rotate-signer-before-migrating
format: 2
title: SENATE payout signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the trusted signer moves to real code; the admin can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86'
  name: SidusBankMultiply
  code: verified
  code_url: https://etherscan.io/address/0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86#code
  copies: 2
  family: 33810cb77eece541f7b057837bbadd5e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new trusted signer with setTrustedSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86'
  file: src/BankBatch.sol
  line: 56
  has: address signer = msgForSign.recover(signature);
  says: withdraw recovers the signer of the payout message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: trusted
  source: '0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86'
  file: src/BankBatch.sol
  line: 57
  has: require(trustedSigner[signer] == true, "Signature check failed");
  says: the recovered address must be a stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86'
  file: src/BankBatch.sol
  line: 61
  has: token.safeTransferFrom(wallet, msg.sender, amount[i]);
  says: each signed amount is pulled from the wallet to the caller
  for:
  - what
- id: setter
  source: '0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86'
  file: src/BankBatch.sol
  lines:
  - 90
  - 95
  has: trustedSigner[signer] = isValid;
  says: setTrustedSigner, callable by the default admin role, adds or removes a trusted signer
  for:
  - action
  - evidence-2
  - justification
- id: token
  bytecode: '0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86'
  has: 34be5b8c30ee4fde069dc878989686abe9884470
  says: the immutable token in the runtime code is 0x34be5b8c…, the SENATE token
  for:
  - what
- id: symbol
  call: '0x34be5b8c30ee4fde069dc878989686abe9884470'
  fn: symbol()(string)
  args: []
  is: SENATE
  says: the token is SENATE
  for:
  - notes
- id: wallet
  call: '0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86'
  fn: wallet()(address)
  args: []
  is: '0x2dac42826fd583ab5bea35e7f651126413302f60'
  says: payouts come from wallet 0x2dac4282…
  for:
  - what
- id: allowance
  call: '0x34be5b8c30ee4fde069dc878989686abe9884470'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2dac42826fd583ab5bea35e7f651126413302f60'
  - '0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86'
  is: '115792089237316195423570985008687907853269984665640558163654621637577561324935'
  says: the wallet allows this contract to pull its SENATE
  for:
  - notes
- id: signer-set
  call: '0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86'
  fn: trustedSigner(address)(bool)
  args:
  - '0x856f3f7f2de7694bd4f2ec5a590f674d75be611a'
  is: true
  says: the constructor's signer 0x856f3f7f… is still trusted
  for:
  - what
- id: signer-eoa
  code: '0x856f3f7f2de7694bd4f2ec5a590f674d75be611a'
  is: empty
  says: the trusted signer has no code yet
  for:
  - what
- id: admin
  call: '0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
  is: true
  says: the deployer 0x721d0941… holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin-live
  nonce: '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
  is: 168
  says: the admin is an account that has sent 168 transactions
  for:
  - justification
- id: deploy
  tx: '0xe25854e4375b266c9cb0681628a8518b196e5a733ffe561002d1da3161cc8cf1'
  ok: true
  says: the transaction from 0x721d0941… that created this contract succeeded
  for:
  - evidence-2
- id: paused
  call: '0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86'
  fn: paused()(bool)
  args: []
  is: false
  says: withdraw is not paused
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
- who: r-2f7c9015, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SidusBankMultiply pays SENATE from a set wallet (about 124,207 SENATE, near-unlimited allowance)
    to a caller with an ECDSA signature from a trusted signer; not paused, so the path is live. A trusted signer
    whose account takes real code stops counting, so it is a PQ-17 migration notice, INFORMATIONAL, re-rated from
    LOW: the admin, a live EOA, adds a new signer with setTrustedSigner first. The refuter agreed with no objections;
    no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim matches re-run checks: ECDSA recover then trustedSigner, live unpaused payout from an approved wallet, live admin can add a signer; INFORMATIONAL PQ-17 fits."
  claims: "1742b8a7215e75795f86c7b796653e5a9daa8b3e447cc65c1c1ea5bfc3a5bbd8"
related: []
---

## What happens

This contract pays SENATE tokens from a set wallet to a caller who presents an ECDSA signature from a trusted signer. If that signer's account moves to real code, its signatures stop counting and payouts stop; an EIP-7702 delegation keeps working. It is not paused.

## Evidence

- [withdraw](https://etherscan.io/address/0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86#code) recovers the signer with ECDSA and requires it to be a trusted signer.
- [setTrustedSigner](https://etherscan.io/address/0x2f7c901526dead76ba6fdd1738d7b5b0ec1eeb86#code) lets the admin add or remove signers; the deployer still holds the admin role.

## Reviewer notes

### Mechanism

withdraw (src/BankBatch.sol, lines 37-70) hashes the amounts, msg.sender, token, the caller's nonce, chain id, pids and expiry, recovers the signer with OpenZeppelin ECDSA.recover (line 56, which calls ecrecover and has no ERC-1271 branch), and requires trustedSigner[signer] (line 57). It then pulls each amount of the immutable token (SENATE, 0x34be5b8c…) from wallet to msg.sender with safeTransferFrom (line 61). setTrustedSigner (lines 90-95) sets any address's flag, onlyRole(DEFAULT_ADMIN_ROLE). At the block: signer 0x856f3f7f… (the constructor's signer) is trusted and has no code; the deployer 0x721d0941…, an EOA with 168 transactions, holds DEFAULT_ADMIN_ROLE; wallet is 0x2dac4282…, an EOA holding about 124,207 SENATE with a near-unlimited allowance to this contract; the contract is not paused. Under EIP-8151 nothing breaks until the signer's account takes real code; then every withdraw reverts until the admin adds a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: ECDSA.recover only calls ecrecover (ECDSA.sol line 142), and withdraw has no other check.
- Ruled out: a proxy or implementation: the code runs at this address on its own (no proxy points here in the study's copy table; constructor state is its own).
- Ruled out: a fixed gas amount: the recovery uses a staticcall with all gas, so nothing breaks with nobody migrating.
- Ruled out: the caller's own account: the caller is msg.sender, so a user whose account takes real code still withdraws.
- Ruled out: other trusted signers: the mapping cannot be listed and setTrustedSigner emits no event; only the constructor's signer was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
