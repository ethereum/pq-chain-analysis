---
id: contract-f8bb3d7f-rotate-signer-before-migrating
format: 2
title: Vault's signed withdrawals stop if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; as owner it can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  code: bytecode
  code_url: https://etherscan.io/address/0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105#code
  copies: 2
  family: 17cb94afd7367b55baca6751f9bbebbf
  upgradeable: 'no'
  admin: '0x14c9edbd32863cf058caee0cd51d09f0d48b43c8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Set a new signer with ownerSetAuthorizedSigner before the owner and signer account moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  has: 6005549091506001600160a01b0380831691161461126857
  says: the recovered address is compared with the signer stored in slot 5, else revert
  for:
  - evidence-1
  - justification
  - what
- id: badsig-eth
  call: '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  fn: withdrawETH(address,uint256,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '0'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  reverts_with: 'vault: bad signature'
  says: withdrawETH accepts nonce 0 and then rejects a valid ECDSA signature from another key
  for:
  - evidence-1
  - what
- id: badsig-erc20
  call: '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  fn: withdrawERC20(address,address,uint256,uint256,bytes)()
  args:
  - '0xd9a442856c234a39a81a089c06451ebaa4306a72'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '0'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  reverts_with: 'vault: bad signature'
  says: withdrawERC20 accepts nonce 0 and then rejects a valid ECDSA signature from another key
  for:
  - evidence-1
  - what
- id: badnonce-erc20
  call: '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  fn: withdrawERC20(address,address,uint256,uint256,bytes)()
  args:
  - '0xd9a442856c234a39a81a089c06451ebaa4306a72'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '1'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  reverts_with: 'vault: bad nonce'
  says: nonce 1 is refused, so the signer's withdrawal nonce is still 0
  for:
  - what
- id: signer
  call: '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  fn: authorizedSigner()(address)
  is: '0x14c9edbd32863cf058caee0cd51d09f0d48b43c8'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  fn: owner()(address)
  is: '0x14c9edbd32863cf058caee0cd51d09f0d48b43c8'
  says: the owner is the same address as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x14c9edbd32863cf058caee0cd51d09f0d48b43c8'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: setter
  selector: '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  fn: ownerSetAuthorizedSigner(address)
  says: the owner's signer setter is in the code
  for:
  - action
  - evidence-2
  - justification
- id: setter-gate
  call: '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  fn: ownerSetAuthorizedSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x3741cd84c9a36d995c80ac018e024cf85c03cfd7'
  reverts_with: 'Ownable: caller is not the owner'
  says: the signer setter is owner-only
  for:
  - action
  - evidence-2
  - justification
- id: no1271
  selector: '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  absent: true
  says: no ERC-1271 isValidSignature call
  fn: isValidSignature(bytes32,bytes)
  for:
  - what
- id: no1271-legacy
  selector: '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  absent: true
  says: no legacy isValidSignature call
  fn: isValidSignature(bytes,bytes)
  for:
  - what
- id: pufeth
  call: '0xd9a442856c234a39a81a089c06451ebaa4306a72'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105'
  is: '433138302806006444'
  says: the vault holds 0.433 pufETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f8bb3d7f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault (unverified): signed withdrawals recover with ECDSA against slot 5, the owner''s own key,
    no ERC-1271; the owner can call ownerSetAuthorizedSigner directly. Live, never used (nonce 0). Key-rotation
    notice: INFORMATIONAL (PQ-17), from LOW. Refuter agreed. Candidate: whose open.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; bytecode shows ECDSA against one stored key and an owner-only setter. A migration notice at INFORMATIONAL."
  claims: "e17f10928fe20c67c3f85fa0c34d779d66179e576a7268cced9f76a2929fbb82"
related: []
---

## What happens

This vault pays out ETH and tokens on an ECDSA signature from one stored signer key, which is also its owner. The signed path is live but unused: its nonce is still 0. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105#code) compares the recovered address with the stored signer and reverts with "vault: bad signature" otherwise.
- The owner and the signer are the same address, and [the code](https://etherscan.io/address/0xf8bb3d7ffa145e35adbd21a9b91970c99e08e105#code) lets the owner set a new signer.

## Reviewer notes

### Mechanism

Unverified code (DepositVaultV2 in its EIP-712 domain). withdrawETH (0xab273e18) and withdrawERC20 (0x0d8a1b1e), and signed setters (0x8ee776d9 signer, 0xd3d72412 operator, 0xabb904c0 recipient), check a per-signer nonce, recover the EIP-712 digest with OpenZeppelin ECDSA (staticcall to the precompile forwarding all gas, at 0x1a5b), and compare the result with authorizedSigner in slot 5 (0x1212-0x1229), reverting "vault: bad signature". No ERC-1271 fallback. ownerSetAuthorizedSigner (0x2ad36687) is owner-only and replaces slot 5. Owner and signer are both 0x14c9edbd..., an account with no code and nonce 0 at the block (never sent a transaction; presumed live). The owner can call the setter directly even after its account takes real code, so the signed path can be restored by pointing it at a new ECDSA key. The operator (0x3741cd84...) bridges tokens to the stored recipient through zkLink (0x96dffbb2, operator-only); its only calls in the last 90 days were init and one bridge of pufETH. The vault holds 0.433 pufETH at the block, which the priced token list does not count.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile passes GAS (bytes 0x855afa at 0x1a5a).
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: the signer being unset: authorizedSigner is 0x14c9edbd... at the block.
- Ruled out: an owner withdrawal without a signature: the owner functions found are ownerSetOperator, ownerSetAuthorizedSigner, a recipient setter (0xa6c7ef5b) and ownership transfer; the operator can only bridge to the stored recipient.
- Ruled out: the copy of this code (one more address) is not judged here.

### Questions

- Whose money does the vault hold? It holds 0.433 pufETH at the block; one deposit (block 25,865,283, tx 0x14556bcb570a7c7efb0ddf57fc7759a66c753a774284e6099685d1e46155633c) came from 0xdf5639e022ba4f14aaae6c7f04e73f724fb8e1ad, and whose is left empty until logs show who that is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
