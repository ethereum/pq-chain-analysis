---
id: contract-31d058b5-rotate-signer-before-migrating
format: 2
title: Rotate the checkout signer before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed calls need the key the contract stores; if that account takes real code they revert until
  the admin replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  code: bytecode
  code_url: https://etherscan.io/address/0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8870ded19e1fc2def295c48a2520107ad4a03362'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 244
impact: liveness
action: Replace the stored signer with a new key before that account takes real code; the admin-only setter refuses
  an address with code.
evidence_level: bytecode
checks:
- id: checkout-name
  bytecode: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  has: 436865636b6f7574436f6e7472616374
  says: the code's own revert string names it a checkout contract
  for:
  - what
- id: uniswap-router
  call: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  fn: uniswapRouter()(address)
  is: '0xe592427a0aece92de3edee1f18e0157c05861564'
  says: uniswapRouter returns Uniswap's swap router
  for:
  - what
- id: usdc
  call: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  fn: usdcTokenAddress()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: usdcTokenAddress returns USDC
  for:
  - what
- id: signer
  call: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  fn: getAuthSigner()(address)
  is: '0xe45ab2cb78ae7eb38b4ea72a1592760aca359d0c'
  says: getAuthSigner returns the one signer address the contract stores
  for:
  - justification
  - what
- id: slot5
  storage: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: '0x000000000000000000000000e45ab2cb78ae7eb38b4ea72a1592760aca359d0c'
  says: the signer is storage slot 5, so a function can replace it
  for:
  - what
- id: admin
  call: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  fn: getAdmin()(address)
  is: '0x8870ded19e1fc2def295c48a2520107ad4a03362'
  says: getAdmin returns the account that can reconfigure the contract
  for:
  - admin
  - what
- id: admin-eoa
  code: '0x8870ded19e1fc2def295c48a2520107ad4a03362'
  is: empty
  says: the admin account has no code at the block
  for:
  - admin
- id: rotate
  call: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  data: '0x8ccf2be10000000000000000000000001111111111111111111111111111111111111111'
  from: '0x8870ded19e1fc2def295c48a2520107ad4a03362'
  is: 0x
  says: the admin can replace the signer with an account that has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-admin-only
  call: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  data: '0x8ccf2be10000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x4f3b514e'
  says: any other caller is refused when it tries to replace the signer
  for:
  - action
  - evidence-2
  - what
- id: rotate-refuses-contract
  call: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  data: '0x8ccf2be1000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0x8870ded19e1fc2def295c48a2520107ad4a03362'
  reverts_with: '0x0784b4aa'
  says: the setter refuses a new signer that is a contract
  for:
  - action
  - evidence-2
- id: other-signer-rejected
  call: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  data: '0xd87a29931111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001bb43ed1595dc50dc5ae231757a218130ac4ee9ae1f86d827982ab258558f8803a398b3420e3d8fe95c8c00216182c3fd0a745c8dca8e32a8659b3f3baf6b35272'
  reverts_with: '0x0e3dcc1e000000000000000000000000e45ab2cb78ae7eb38b4ea72a1592760aca359d0c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: a signature by another key is refused, naming the stored signer and the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: stored-signer-accepted
  call: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  data: '0xd87a29931111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001bb43ed1595dc50dc5ae231757a218130ac4ee9ae1f86d827982ab258558f8803a398b3420e3d8fe95c8c00216182c3fd0a745c8dca8e32a8659b3f3baf6b35272'
  is: 0x
  override:
    '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: the same call succeeds when the stored slot holds the key that signed it
  for:
  - evidence-1
  - what
- id: used
  logs: '0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7'
  topic: '0xd2059d4f35bc78bfc0c2688ce24a013cb4a6a1345059a9db8a4c31d13ec302b5'
  from: 26378251
  to: 26378251
  count: 1
  says: the contract emitted its event in a real transaction at block 26,378,251
  for:
  - evidence-3
- id: tx-ok
  tx: '0x7c6c93407774956b8c7f74af11b068641fc7272e42b300af4d5c285b3184a15f'
  to: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  ok: true
  says: that transaction succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31d058b5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL, a candidate from unverified code: this contract recovers a signer from each
    signed call and requires the one key in storage slot 5 (getAuthSigner 0xe45ab2...), which only the admin (getAdmin
    0x8870..., an EOA) can replace through changeAuthSigner; that function refuses any address with code (AccountIsContract),
    so the team cannot rotate to a smart-account signer, while an EIP-7702 delegation on the signer keeps working.
    The proof is one call pair: cancelAuthorization signed by a fresh key reverts 0x0e3dcc1e(expected 0xe45ab2...,
    recovered 0xf39f...), and the same calldata succeeds with slot 5 overridden to that key. The signed path is
    live: AuthorizationUsed, emitted only after the signature check, came from this address in successful tx 0x7c6c934...,
    and 25 recoveries to the stored signer are in the 90-day window. The study''s replay is not cited (it does not
    show which check failed), and the card assumes the admin and signer keys are the team''s, which the chain does
    not show. The refuter agreed with no objection and re-read the slot, the setter, both keys and the live path
    itself.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A signed call with another key reverts naming the stored signer, and the same calldata succeeds with slot 5 overridden to that key; changeAuthSigner is admin-only and refuses a contract."
  claims: "d0593f8ee3f2d6c749986743bf772ec2e3c5da21e038462a91e17de629d4fcd8"
related: []
---

## What happens

This checkout contract stores Uniswap's swap router and USDC. Some of its calls recover a signer from a signature they carry and require the one key it stores, or they revert. If that key's account takes real code, those calls fail until the admin replaces it; an EIP-7702 delegation still works.

## Evidence

- [Code](https://etherscan.io/address/0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7#code): another key's signature is refused, naming the stored signer; with that slot set to the key the call succeeds.
- [Setter](https://etherscan.io/address/0x31d058b5e02c8b01c749e6844d86cdd3f2962cd7#writeContract): only the admin can replace the key, and a contract cannot be the new signer.
- [Tx](https://etherscan.io/tx/0x7c6c93407774956b8c7f74af11b068641fc7272e42b300af4d5c285b3184a15f): the contract emitted its event here at block 26,378,251, and the transaction succeeded.

## Reviewer notes

### Mechanism

The runtime code is unverified (20,763 bytes). cancelAuthorization (0xd87a2993) builds keccak256(0x1901, DOMAIN_SEPARATOR, keccak256(CANCEL_AUTHORIZATION_TYPEHASH, id)), recovers the signer with OpenZeppelin's ECDSA (the code carries ECDSAInvalidSignature 0xf645eedf and the secp256k1 half-order constant) and compares the recovered address with storage slot 5, which getAuthSigner (0x95b9fdf2) returns. A mismatch reverts with 0x0e3dcc1e(expected, recovered). changeAuthSigner (0x8ccf2be1) writes slot 5 when msg.sender is slot 0 (getAdmin, 0x6e9960c3) and the new address has no code (AccountIsContract 0x0784b4aa). The call graph reaches the same comparison from four more external functions (0x36aa4f71, 0x5b8e05f2, 0xb02fcb98, 0xb2b0de87) through the helper at 0x242d.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: changeAuthSigner refuses any address with code, and the check compares ecrecover's answer with the stored address directly (checks other-signer-rejected, rotate-refuses-contract).
- Ruled out: Not a proxy: the address holds its own 20,763-byte runtime code and the scan counts no delegatecall; the admin is an EOA with no code at the block (check admin-eoa).
- Ruled out: The published replay of 0x7c6c9340 runs with real code at the signer at 204,691 gas against 727,008 today, but it does not show which check failed, so the card does not rest on it.
- Ruled out: The recovered address is neither the caller nor the sender: the study's window reports 25 recoveries returning 0xe45ab2, while the transactions come from 4337 bundlers; the call checks test the comparison itself.
- Ruled out: A sender-gas-limits issue is not claimed: no transaction of this address's own fails on its gas limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
