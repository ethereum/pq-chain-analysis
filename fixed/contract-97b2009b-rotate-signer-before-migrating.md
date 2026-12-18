---
id: contract-97b2009b-rotate-signer-before-migrating
format: 2
title: Pool withdrawals stop if its withdraw signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  code: bytecode
  code_url: https://etherscan.io/address/0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 11
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the withdraw signer with setWithdrawSigner before the signer's account moves to real code.
evidence_level: executed
checks:
- id: cmp
  bytecode: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  has: 6004546001600160a01b03908116911614
  says: the recovered address is compared with the address in storage slot 4
  for:
  - evidence-1
  - justification
  - what
- id: setslot
  bytecode: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  has: 6003546001600160a01b0316331461076f57604051634755657960e01b815260040160405180910390fd5b6001600160a01b0381166107965760405163d92e233d60e01b815260040160405180910390fd5b600480546001600160a01b0319166001600160a01b0383169081179091556040517f6a1ec14c73c79dc67d81962f7d634d8d9631eee07f703d6d32e9d462cc8201dc
  says: setWithdrawSigner checks the caller against the admin in slot 3, then writes the new signer to slot 4 and
    emits WithdrawSignerUpdated
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: signerslot
  storage: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  slot: 4
  is: '0x661c739d315bb7c9afd80953e83fc5826435452b'
  says: the withdraw signer at the block
  for:
  - evidence-2
  - what
- id: adminslot
  storage: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  slot: 3
  is: '0x661c739d315bb7c9afd80953e83fc5826435452b'
  says: the admin at the block is the same address as the signer
  for:
  - action
  - evidence-2
- id: signereoa
  code: '0x661c739d315bb7c9afd80953e83fc5826435452b'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: usergood
  call: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  data: '0x8bea247a0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004183fe0f1d9e7979a502919ac729e3f58d333a2b613da629dcab1da8ec2eb9b38d41d18c4e6e0e0334075e90379b92e89c879dcfabf8fd5ca47f41f6f34ab218b51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0xff9c617f33b3717b7b0e8e71dcc8c21cdb55aed507b998b9f43bfcbe91c699eb'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with a test signer and a root holding the user's leaf, withdraw with the test signer's signature succeeds
  for:
  - evidence-1
  - justification
  - what
- id: userbad
  call: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  data: '0x8bea247a0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417d698f6b3baa3afe6e48e50aa13f2ef0e52616012a929848670a6affabead97d72751f8de2230b38967bdb93f3f7ebc58777c368bee0c040a17fbaeaecf21e311c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0xff9c617f33b3717b7b0e8e71dcc8c21cdb55aed507b998b9f43bfcbe91c699eb'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0x8baa579f'
  says: the same withdrawal signed by another key reverts InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: noproof
  call: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  data: '0x8bea247a0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004183fe0f1d9e7979a502919ac729e3f58d333a2b613da629dcab1da8ec2eb9b38d41d18c4e6e0e0334075e90379b92e89c879dcfabf8fd5ca47f41f6f34ab218b51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xb05e92fa'
  says: without the leaf in the stored root the same withdrawal reverts on the Merkle proof
  for:
  - what
- id: realtx
  tx: '0x5210b45afed64e5e5dceb10f4184996819f3cfa24072c906aa5e72f0685cc51e'
  to: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  ok: true
  says: the admin's adminWithdraw carrying the signer's signature succeeded
  for:
  - evidence-2
- id: realgood
  call: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  data: '0x25757666000000000000000000000000a5fdb69f410ff432b2033b01c45c794e1f5949d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056b23463362200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000069fa3fcd00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001e196fdb8179bb7ac5ad7b3d1cb18279583ea918353e02d81ea49b9dd67bccd760000000000000000000000000000000000000000000000000000000000000041572d0436dc3b9c1e33931c76c1782839e8c24c1b6df86dbead85361fa5ed4c4017a1aee54640ea47cc6fc950be15f265f494d1a826eca29e6fa4ebbd9cc554741c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x661c739d315bb7c9afd80953e83fc5826435452b'
  at: 25030716
  is: 0x
  says: the real adminWithdraw succeeds one block before it was mined
  for:
  - evidence-2
  - what
- id: realbad
  call: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  data: '0x25757666000000000000000000000000a5fdb69f410ff432b2033b01c45c794e1f5949d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056b23463362200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000069fa3fcd00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001e196fdb8179bb7ac5ad7b3d1cb18279583ea918353e02d81ea49b9dd67bccd760000000000000000000000000000000000000000000000000000000000000041572d0436dc3c9c1e33931c76c1782839e8c24c1b6df86dbead85361fa5ed4c4017a1aee54640ea47cc6fc950be15f265f494d1a826eca29e6fa4ebbd9cc554741c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x661c739d315bb7c9afd80953e83fc5826435452b'
  at: 25030716
  reverts_with: '0x8baa579f'
  says: with one byte of the signature changed it reverts InvalidSignature
  for:
  - evidence-2
  - what
- id: setok
  call: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  data: '0x7ccbfe7c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x661c739d315bb7c9afd80953e83fc5826435452b'
  is: 0x
  says: the admin can call setWithdrawSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setother
  call: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  data: '0x7ccbfe7c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x47556579'
  says: any other caller is refused OnlyAdmin
  for:
  - action
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  is: 10744065
  says: the pool holds 10.744065 USDC
  for:
  - evidence-3
- id: tracked
  storage: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  slot: '0xa8e1248eddf82e10c0adc6c737b6d8da17674abf51801ea5a4549f41c2dfdf21'
  is: 10744065
  says: the tracked USDC deposits equal the USDC balance
  for:
  - evidence-3
- id: rescue
  call: '0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc'
  data: '0x4707d000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000661c739d315bb7c9afd80953e83fc5826435452b'
  from: '0x661c739d315bb7c9afd80953e83fc5826435452b'
  reverts_with: '0xc0ef17d3'
  says: the admin's rescueToken for USDC reverts NoSurplus
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-97b2009b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified pool (signing domain VeilNet): every withdrawal needs a Merkle proof and an ECDSA
    signature (no ERC-1271, all gas to ecrecover) from one stored withdraw signer, which the admin (the same account,
    no code, nonce 25) replaces with setWithdrawSigner. Executed calls with a test signer and root in storage pass
    with a good signature and revert InvalidSignature with a wrong one; a real admin withdrawal replays and fails
    with one byte changed. Re-rated from LOW to an INFORMATIONAL migration notice (PQ-17): breaks only if the signer
    moves its account to real code; the admin can rotate first. whose stays empty as a question (the one deposit
    read was the admin''s own), so the card stays a candidate. Author and refuter agree; no corrections by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp and setslot show the slot-4 signer check and admin setter; usergood/userbad, realgood/realbad, rescue and tracked show the signed path is live and the only USDC exit."
  claims: "0561b0af3c35294d8e77efe6a91c94bf44199d211de24591b6e3bebf13b84211"
related: []
---

## What happens

Each withdrawal from this pool, by a user or by the admin, needs a Merkle proof and an ECDSA signature from one stored withdraw signer. If that signer's account takes real code, withdrawals stop until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc#code) compares the recovered address with the stored signer; with a test signer set, a good signature withdraws and a wrong one reverts.
- The admin [withdrew with the signer's signature](https://etherscan.io/tx/0x5210b45afed64e5e5dceb10f4184996819f3cfa24072c906aa5e72f0685cc51e); the admin, the same address as the signer, can replace the signer.
- At the block the pool holds 10.74 USDC, all of it counted as deposits that only a signed withdrawal releases ([code](https://etherscan.io/address/0x97b2009b4f734e0b1f6c8e159b5e491c22e3e1bc#code)).

## Reviewer notes

### Mechanism

Unverified code; read from bytecode and executed calls. withdraw (0x8bea247a) requires msg.sender to be the user; adminWithdraw (0x25757666) requires msg.sender to be the admin (slot 3). Both then require amount > 0 and deadline >= now, check a Merkle proof of keccak(keccak(abi.encode(user, token, amount))) against the root in slot 2, reject a spent nullifier keccak(abi.encode(root, user, token, amount)) (mapping slot 6), recover an EIP-712 signature (domain VeilNet, version 1) over (user, token, amount, nullifier, deadline) with OpenZeppelin ECDSA (all gas forwarded to the precompile) and require it to equal slot 4, check the tracked balance (mapping slot 5), then pay the user. setWithdrawSigner (admin only) writes slot 4; transferAdmin replaces slot 3; updateMerkleRoot sets slot 2. rescueToken pays the admin only the surplus above the tracked balance. At the block slots 3 and 4 both hold 0x661c739d…452b, an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector is absent in both forms, and the recovered address is compared with slot 4 directly.
- Ruled out: a direct path around the signature: adminWithdraw also needs it (the real admin withdrawal with one byte changed reverts InvalidSignature), and rescueToken reverts NoSurplus for USDC.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so nothing breaks under the change with nobody migrating; the dossier lists no replays.

### Questions

- Who deposited the 10.74 USDC? The only deposit read (the first 30,000 blocks after deployment at block 25,030,243) is 0.0001 ETH from the admin itself, so whose money the pool holds is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
