---
id: okurouter-b1f3a7b8-rotate-signer-before-migrating
format: 2
title: Oku router's warrant signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the warrant signer's account takes real code; the owner Safe can list a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  name: OkuRouter
  code: verified
  code_url: https://etherscan.io/address/0xb1f3a7b816b0681188f54dfa400991b93adf00ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x37333a9626e99ec2012f3cc47a062649cf741303'
value:
  usd: 1632
  whose: operator
  basis: held
activity:
  txs_90d: 3869
impact: liveness
action: List a new warrant signer with updateValidSigner from the owner Safe before the current signer's account
  takes real code.
evidence_level: executed
checks:
- id: recover
  source: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  file: contracts/libraries/CanoeHelper.sol
  line: 72
  has: address recoveredSigner = ECDSA.recover(
  says: the warrant signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  file: contracts/libraries/CanoeHelper.sol
  line: 79
  has: recoveredSigner == warrant.verifyingSigner,
  says: the recovered address must equal the signer named in the warrant
  for:
  - evidence-1
  - justification
  - what
- id: bypass
  source: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  file: contracts/libraries/CanoeHelper.sol
  line: 38
  has: if (warrant.verifyingSigner == address(0)) {
  says: a warrant naming the zero signer skips the recovery
  for:
  - what
- id: signer-listed
  source: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  file: contracts/routers/BaseAggregator.sol
  line: 157
  has: require(validSigners[signer], "INVALID_SIGNER");
  says: the named signer must be listed in validSigners
  for:
  - evidence-1
  - what
- id: warrant-req
  source: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  file: contracts/routers/BaseAggregator.sol
  line: 199
  has: recipient == msg.sender || warrant.verifyingSigner != address(0),
  says: a swap paying another recipient needs a non-zero warrant signer
  for:
  - what
- id: set-src
  source: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  file: contracts/OkuRouter.sol
  lines:
  - 82
  - 83
  has: function updateValidSigner(address target, bool add) external onlyOwner {
  says: the owner adds or removes listed signers
  for:
  - action
  - justification
- id: owner
  call: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  fn: owner()(address)
  args: []
  is: '0x37333a9626e99ec2012f3cc47a062649cf741303'
  says: the owner is 0x37333a96…1303
  for:
  - action
  - justification
- id: safe-threshold
  call: '0x37333a9626e99ec2012f3cc47a062649cf741303'
  fn: getThreshold()(uint256)
  args: []
  is: '2'
  says: the owner is a Safe with threshold 2
  for:
  - justification
- id: set-owner
  call: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  data: '0x72286fa900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x37333a9626e99ec2012f3cc47a062649cf741303'
  is: 0x
  says: the owner can list a new signer
  for:
  - action
  - justification
  - what
- id: set-other
  call: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  data: '0x72286fa900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa70000000000000000000000002222222222222222222222222222222222222222'
  says: another address cannot
  for:
  - notes
- id: listed-b8cb
  call: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  fn: validSigners(address)(bool)
  args:
  - '0xb8cb2af1bf29c13e6f2882c8c1c66acf16027c22'
  is: 'true'
  says: 0xb8cb2af1…7c22 is a listed signer
  for:
  - evidence-2
  - what
- id: zero-listed
  call: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  fn: validSigners(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 'true'
  says: the zero signer is listed, so swaps paid to the caller pass without a warrant
  for:
  - what
- id: paused
  call: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the router is not paused
  for:
  - notes
- id: code-b8cb
  code: '0xb8cb2af1bf29c13e6f2882c8c1c66acf16027c22'
  is: empty
  says: the signer has no code
  for:
  - evidence-2
- id: tx-swap
  tx: '0xf3a1487ac6db7be838eb439f48653f409fdf1efb79d656efece6807ab14c852f'
  to: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  ok: true
  says: a real fillQuoteEthToToken to recipient 0xa19d…fb87 from 0x9a19…7c43 with a warrant from 0xb8cb2af1…7c22
    succeeded
  for:
  - evidence-2
- id: replay-today
  replay: '0xe58c827dec13c2be64aa99ec18ab6ad4a425011003189e543e56a3175d33b73f'
  run: today
  ok: true
  says: the swap succeeds as sent
  for:
  - evidence-3
- id: replay-code
  replay: '0xe58c827dec13c2be64aa99ec18ab6ad4a425011003189e543e56a3175d33b73f'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer under EIP-8151 it reverts
  for:
  - evidence-3
  - what
- id: replay-deleg
  replay: '0xe58c827dec13c2be64aa99ec18ab6ad4a425011003189e543e56a3175d33b73f'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer it succeeds
  for:
  - evidence-3
  - what
- id: fee-kept
  source: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  file: contracts/routers/BaseAggregator.sol
  line: 235
  has: minus our fees, which are kept in this contract
  says: swap fees stay in the router
  for:
  - whose
- id: sweep-src
  source: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  file: contracts/OkuRouter.sol
  lines:
  - 125
  - 129
  has: function sweepAll(
  says: the owner-only sweep is the balance's exit
  for:
  - whose
- id: sweep-owner
  call: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  data: '0xccb60e250000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  from: '0x37333a9626e99ec2012f3cc47a062649cf741303'
  is: 0x
  says: the owner's sweepAll of the ETH balance works at the block
  for:
  - whose
- id: sweep-other
  call: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  data: '0xccb60e250000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa70000000000000000000000002222222222222222222222222222222222222222'
  says: nobody else can sweep
  for:
  - whose
- id: sweeps
  logs: '0xb1f3a7b816b0681188f54dfa400991b93adf00ed'
  topic: '0x8210728e7c071f615b840ee026032693858fbcd5e5359e67e438c890f59e5620'
  from: 26085270
  to: 26087269
  min: 1
  says: the owner has swept fee tokens out (TokenWithdrawn)
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b1f3a7b8, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card shows ''whose funds not established''; set whose to operator. The balance is
    swap fees the router keeps (BaseAggregator.sol line 235) and only the owner Safe can move with sweepAll, which
    it has used (TokenWithdrawn events since block 26,085,270). (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OkuRouter: swaps paying someone other than the caller need a warrant signed by a listed signer
    (ECDSA, no ERC-1271); no direct route pays a third party, so not the automation ruling; in use (29 third-party
    fills, more after the block); the owner Safe can updateValidSigner. The held $1,632 is swap fees the router
    keeps and the owner sweeps (operator). LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected only to whose;
    the reader set operator with its checks (fee retention in code plus sweeps) and resubmitted ACCEPTED.'
related: []
---

## What happens

Oku's swap router pays another recipient only on a warrant signed by a signer the owner lists, checked by ECDSA. If that signer's account takes real code, such swaps revert until the owner lists another; an EIP-7702 delegation keeps working, and swaps paid to the caller need no warrant.

## Evidence

- [verifyWarrant](https://etherscan.io/address/0xb1f3a7b816b0681188f54dfa400991b93adf00ed#code) recovers the warrant with ECDSA and requires the listed signer it names.
- [A real swap](https://etherscan.io/tx/0xf3a1487ac6db7be838eb439f48653f409fdf1efb79d656efece6807ab14c852f) paid another recipient on a warrant from 0xb8cb2af1…7c22, a listed signer with no code.
- [This swap](https://etherscan.io/tx/0xe58c827dec13c2be64aa99ec18ab6ad4a425011003189e543e56a3175d33b73f) reverts when replayed with real code at that signer and succeeds with a delegation.

## Reviewer notes

### Mechanism

Each fill function (fillQuoteEthToToken, fillQuoteTokenToToken, fillQuoteTokenToEth and their permit variants) has onlyApprovedSigner(warrant.verifyingSigner): validSigners[signer] must be true (BaseAggregator line 157). A swap whose recipient is not msg.sender requires verifyingSigner != 0 (line 199). CanoeHelper.verifyWarrant returns early when verifyingSigner is zero (line 38); otherwise it builds the EIP-712 digest, recovers it with OpenZeppelin ECDSA.recover (line 72) and requires the result to equal verifyingSigner (line 79). Under EIP-8151 a signer with real code recovers nothing, so ECDSA.recover reverts and the swap fails. validSigners[0] is true at the block, so swaps paid to msg.sender pass with no warrant. updateValidSigner (OkuRouter line 82) is onlyOwner; the owner is a Safe 1.4.1 with threshold 2 of 3 owners. The contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route: verifyWarrant calls only OpenZeppelin ECDSA.recover and compares the result (CanoeHelper lines 72-81).
- Ruled out: A direct path for the same act: a swap that pays another recipient needs a non-zero verifyingSigner (line 199); a swap paid to the caller needs no warrant because the zero address is listed.
- Ruled out: A dead owner: the owner 0x37333a96…1303 is a Safe 1.4.1 with threshold 2 and three owners; updateValidSigner succeeds from it and reverts from another address.
- Ruled out: The replay belonging to another step: in 0xe58c827d…b73f the signer 0xb8cb2af1…7c22 appears once in the calldata, in the warrant passed to this router, so only this router recovers it.
- Ruled out: A sender-gas-limits fault: the replay under EIP-8151 alone succeeds.
- Ruled out: Permit paths: user permits are checked by the token or Permit2, not by this router's recovery.
- Ruled out: Whose money: the router holds about 1,632 USD of ETH and tokens; only the owner's sweepAll moves it, which shows control, not ownership, so whose is left empty.
- Ruled out: The old LOW rating: the signer holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
