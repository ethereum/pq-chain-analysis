---
id: contract-a2754251-signed-shortcut-lost
format: 2
title: MRCAN holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  code: bytecode
  code_url: https://etherscan.io/address/0xa27542512d737179b6c4ac7a72a772b786f86f27#code
  copies: 3
  family: 0d284bf96f44e8dd8d5c64a7cfb0c0e8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  fn: symbol()(string)
  is: MRCAN
  says: the token's symbol is MRCAN
  for:
  - what
- id: permit-fn
  selector: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - what
- id: approve-fn
  selector: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: recover-op
  bytecode: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  has: 6325c0072360e11b
  says: the code raises ERC2612InvalidSigner (0x4b800e46) when the recovered address is not the holder
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bc7058b1ab10020bbd9398e30bbb6c411d3bd9223daab963871ccd608784e9eb56048a1dbcfaa6eba33246398a02dda3bff5ddfdb88ae840370a51b1224ee0a47'
  is: ''
  says: a permit signed by the key 0x…01 for its address 0x7e5f…5bdf, nonce 0, deadline 4102444800, is accepted
    at the block
  for:
  - what
- id: permit-real-code
  call: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bc7058b1ab10020bbd9398e30bbb6c411d3bd9223daab963871ccd608784e9eb56048a1dbcfaa6eba33246398a02dda3bff5ddfdb88ae840370a51b1224ee0a47'
  is: ''
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xfe'
  says: 'the same permit passes with real code (0xfe) at the signer: the code never asks the holder''s account'
  for:
  - action
  - evidence-1
  - what
- id: bad-permit
  call: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  data: '0xd505accf000000000000000000000000d0ef37e5956fbe9b5d0da92b3b75490cc1a83dbe000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bc7058b1ab10020bbd9398e30bbb6c411d3bd9223daab963871ccd608784e9eb56048a1dbcfaa6eba33246398a02dda3bff5ddfdb88ae840370a51b1224ee0a47'
  reverts_with: '0x4b800e46'
  says: 'the same signature offered for another holder reverts with ERC2612InvalidSigner: the recovered address
    must be the holder'
  for:
  - evidence-1
- id: approve-op
  bytecode: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  has: 5b5f3361040e81858561076756
  says: 'approve passes CALLER as the owner to the internal approve: it sets the caller''s own allowance'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a direct approve call with no signature succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: approve-tx
  tx: '0xa6141cc79033d0dae0569cee7f34eba376f27f6218a154dd1df789332ccfc9a7'
  to: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  ok: true
  says: a holder called approve on this token directly, and it succeeded
  for:
  - evidence-2
- id: no-owner
  selector: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - notes
- id: no-pause
  selector: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - notes
- id: no-upgrade
  selector: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - notes
- id: pool-balance
  call: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '316690035222467886876238839'
  says: the Uniswap v4 PoolManager holds 316,690,035.22 MRCAN
  for:
  - notes
- id: clone-balance
  call: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d10eb1013df2002dbf3cb79e61a8a8b1da858df'
  is: '16670000000000000000000000'
  says: the clone at 0x0d10…58df holds 16,670,000 MRCAN
  for:
  - notes
- id: tester-balance
  call: '0xa27542512d737179b6c4ac7a72a772b786f86f27'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd0ef37e5956fbe9b5d0da92b3b75490cc1a83dbe'
  is: '39964777532113123744545'
  says: 0xd0ef…3dbe holds 39,964.78 MRCAN
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a2754251, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MRCAN (Meridian Canary Sep26), unverified: permit trusts only an ECDSA signature, with no ERC-1271
    path, and approve still works directly. Candidate INFORMATIONAL PQ-19 from bytecode, live: no owner, pause or
    upgrade. whose is an open question (most supply sits in the Uniswap v4 PoolManager), so it stays a candidate.
    The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok and permit-real-code pass at the block (live, ECDSA only, no 1271), bad-permit reverts 0x4b800e46, and approve-call plus tx 0xa6141cc7 (selector 095ea7b3) show the direct path"
  claims: "6a5597d07bc74001ed3450a0f48e4fbdc3b86549172b77cf59f621515f4a6107"
related: []
---

## What happens

The MRCAN token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. Permit is live at the block: a fresh signature is accepted. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa27542512d737179b6c4ac7a72a772b786f86f27#code) recovers the signer with the ecrecover precompile and reverts unless it is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xa27542512d737179b6c4ac7a72a772b786f86f27#code) sets the caller's own allowance with no signature, as in [this transaction](https://etherscan.io/tx/0xa6141cc79033d0dae0569cee7f34eba376f27f6218a154dd1df789332ccfc9a7).

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly; it matches OpenZeppelin 5 ERC20Permit with ERC-7802 crosschainMint and crosschainBurn restricted to an immutable bridge. permit (selector d505accf) reverts if block.timestamp is past the deadline, takes and increments nonces[owner], builds the EIP-712 digest, and calls the ecrecover precompile with all remaining gas (GAS STATICCALL, no fixed amount); a zero result reverts, and a result other than owner reverts with ERC2612InvalidSigner (0x4b800e46). It then sets the allowance. approve (095ea7b3) passes CALLER as owner to the same _approve. The deadline and the nonce are the signer's own; the dispatcher's 20 selectors include no owner, pause or upgrade function, so nothing can switch permit off. A simulated permit signed by a known key passes at the block, also with real code (0xfe) put at the signer: the code never calls the holder's account. Under EIP-8151 that recovery returns no address, so the holder's permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and the simulated permit passes with real code at the signer.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: another signed function: the only STATICCALL in the code is the recovery in permit; the only CALL goes to an immutable distributor hook that is the zero address and is skipped.
- Ruled out: an unused address: a holder called approve directly (transaction cited), and three holders hold MRCAN at the block (the balance checks).
- Ruled out: an owner who could switch permit off: the code has no owner(), paused() or upgradeToAndCall selector, and every one of its 20 selectors is a token, permit, EIP-712 or bridge function.

### Questions

- Whose tokens does permit govern? At the block the Uniswap v4 PoolManager holds 316,690,035.22 MRCAN, a clone at 0x0d10eb1013df2002dbf3cb79e61a8a8b1da858df holds 16,670,000 and 0xd0ef37e5956fbe9b5d0da92b3b75490cc1a83dbe, which made the direct approve cited, holds 39,964.78. Whether these are users' or the token team's own (the name says it is a canary) is not shown by any check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
