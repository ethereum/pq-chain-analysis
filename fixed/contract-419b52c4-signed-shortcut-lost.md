---
id: contract-419b52c4-signed-shortcut-lost
format: 2
title: Vexqode IMD holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only a way of signing is lost: a holder whose account takes real code can still call approve itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x419b52c47e340130c5e556934b26fbd37957a212'
  code: bytecode
  code_url: https://etherscan.io/address/0x419b52c47e340130c5e556934b26fbd37957a212#code
  copies: 2
  family: 0e317a35c5d7df0b4c15e11c302b3735
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Before a holder's account takes real code, grant allowances with approve; its signed permits stop working
  then.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x419b52c47e340130c5e556934b26fbd37957a212'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x419b52c47e340130c5e556934b26fbd37957a212'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the standard EIP-2612 Permit type
  for:
  - what
- id: ecrecover
  bytecode: '0x419b52c47e340130c5e556934b26fbd37957a212'
  has: 60a4358783015260c43560608301528380525afa156104d8578751168581151591826104ce575b5050156104ca577f8c5be1e5
  says: permit sends r and s to a STATICCALL with all gas, requires a non-zero matching address, then emits Approval
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x419b52c47e340130c5e556934b26fbd37957a212'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x419b52c47e340130c5e556934b26fbd37957a212'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  - '1'
  from: '0x6ff07892a4459dd8981b06303eb8f95b43b284da'
  is: true
  says: a holder sets an allowance by a direct approve call, with no signature
  for:
  - action
  - justification
  - what
- id: approve-tx
  tx: '0x763fdb792d121df2a0cf29f8a2b687cf7a4b683aaea4068933b4e9ad771b1dae'
  to: '0x419b52c47e340130c5e556934b26fbd37957a212'
  ok: true
  says: the deployer approved Permit2 by calling approve directly
  for:
  - evidence-2
- id: deployer-balance
  call: '0x419b52c47e340130c5e556934b26fbd37957a212'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ff07892a4459dd8981b06303eb8f95b43b284da'
  is: '249999999999999999999999999'
  says: the deployer holds all but 1 wei of the 250,000,000-token supply
  for:
  - what
- id: deployer-nonce
  call: '0x419b52c47e340130c5e556934b26fbd37957a212'
  fn: nonces(address)(uint256)
  args:
  - '0x6ff07892a4459dd8981b06303eb8f95b43b284da'
  is: '0'
  says: the deployer has never used permit
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-419b52c4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Vexqode IMD permit is ECDSA-only, direct approve open; the refuter
    agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "8fbbca2616a85db531fa4f537811ea69abf67672a8b9763fa706eaeb9208f012"
related: []
---

## What happens

Vexqode IMD's permit sets an allowance from the holder's ECDSA signature and never asks an account with real code; an EIP-7702 delegation keeps working. approve does the same by a direct call. Permit is open but unused: the deployer holds nearly all the supply and its permit nonce is 0.

## Evidence

- The [contract's code](https://etherscan.io/address/0x419b52c47e340130c5e556934b26fbd37957a212#code) recovers the permit signer with ecrecover, compares it with the owner, and has no ERC-1271 call.
- The deployer set its only allowance with a [direct approve call](https://etherscan.io/tx/0x763fdb792d121df2a0cf29f8a2b687cf7a4b683aaea4068933b4e9ad771b1dae), not a permit.

## Reviewer notes

### Mechanism

Unverified code (code hash 0x855ddc5d... matches the dossier). permit (selector 0xd505accf) reverts past the deadline, builds the EIP-712 digest with the standard Permit type hash, reads and increments the owner's nonce, normalises v, then puts the digest, v, r and s (calldata 0xa4, 0xc4) in memory and makes a STATICCALL with all remaining gas. It takes the returned address, requires it non-zero and equal to the owner, then stores the allowance and emits Approval (LOG3 with topic 0x8c5be1e5). There is no second branch: no extcodesize test and no isValidSignature call. approve (0x095ea7b3) stores the allowance for msg.sender with no signature. The token holds no ETH and no priced tokens; the deployer EOA 0x6ff07892... holds 249,999,999.999... of the 250,000,000 supply and the Uniswap v4 PoolManager holds 1 wei.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector of isValidSignature(bytes32,bytes) is absent and the permit path's only STATICCALL is the recovery itself.
- Ruled out: a fixed gas amount: the recovery call forwards GAS (opcode 0x5a before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an upgrade or admin path: the scaffold reads no proxy and no admin; nothing is to be fixed by the team, a holder only switches to approve.
- Ruled out: transfer and transferFrom make a STATICCALL to 0x993c4b7249ffe5f6758bd6937b6ab7eb2a79b9f8 (selector 0x6b81a713) on the sender; that check is not a signature check and does not touch permit or approve.
- Ruled out: the one other address running this code is not this card's: this card speaks of this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
