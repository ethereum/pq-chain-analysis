---
id: contract-1a41232a-signed-shortcut-lost
format: 2
title: OkToken vault holders lose permit if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve still works by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a41232a01261109af098393e967370f4783c9c7'
  code: bytecode
  code_url: https://etherscan.io/address/0x1a41232a01261109af098393e967370f4783c9c7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct call instead of a signed permit once the holder's account takes real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x1a41232a01261109af098393e967370f4783c9c7'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with a staticcall that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: permit-own
  call: '0x1a41232a01261109af098393e967370f4783c9c7'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b5caa657239d40c7247e1cfae0f6257bd01eab4c6af2d5bd91b9c8d9171c1939111f87fb27462a7a293cc566c29a155776214740afc69f61710c6d4a4f0722eb7'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: a permit for owner 0xf39f...2266 signed with that owner's own ECDSA key succeeds when anyone submits it
  for:
  - evidence-1
  - justification
  - what
- id: permit-other
  call: '0x1a41232a01261109af098393e967370f4783c9c7'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b21cd28461a5ec342d9539ba532b6a8702a463c0bbb96b5605c8168f3d255c7ec0eb29f5ffa03fc9cc719aea8943d4461fdaa429badf8e934450b44677f5d5118'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x4b800e4600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: 'the same permit signed by another key reverts with ERC2612InvalidSigner(recovered, owner): the recovered
    address must equal the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x1a41232a01261109af098393e967370f4783c9c7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 'true'
  says: approve sets an allowance on a direct call from the holder, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x1a41232a01261109af098393e967370f4783c9c7'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: asset
  call: '0x1a41232a01261109af098393e967370f4783c9c7'
  fn: asset()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the vault's underlying asset is USDT
  for:
  - what
- id: supply
  call: '0x1a41232a01261109af098393e967370f4783c9c7'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: one share (1e18 units) is outstanding at the block
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a41232a01261109af098393e967370f4783c9c7'
  is: '1000000'
  says: the vault holds 1 USDT that backs the outstanding shares
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a41232a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: no check shows who holds the single share, and its 1 USDT is below minDeposit and minMint,
    so it is likely a seed mint; the card should leave whose empty with a question, not say users'' funds (the card
    was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OkToken (OKT), an unverified USDT vault share token whose permit accepts only an ECDSA signature
    from the named owner (shown by on-chain permit simulations), with no ERC-1271 path; approve still works. Kept
    as an INFORMATIONAL PQ-19 migration notice on bytecode evidence, a candidate. Correction by the reader on the
    refuter''s objection: whose was users, backed by no check of who holds the one share; set empty, with the holder
    as an open question (it needs Transfer logs).'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit-own succeeds, permit-other reverts ERC2612InvalidSigner, approve works by direct call, no 1626ba7e in code: signed permit lost, direct approve remains, PQ-19 as claimed"
  claims: "e138db5093e9b7ee331ef0ca235f0557a4f24468afc1278c0097b94caba7a1f9"
related: []
---

## What happens

OkToken is a vault share token over USDT whose permit sets an allowance when the holder signs it with ECDSA. If a holder's account takes real code, its permits stop; approving by a direct call keeps working, and an EIP-7702 delegation still signs.

## Evidence

- The [code](https://etherscan.io/address/0x1a41232a01261109af098393e967370f4783c9c7#code) recovers a permit's signer with ECDSA and reverts unless it is the named owner.
- Its [approve](https://etherscan.io/address/0x1a41232a01261109af098393e967370f4783c9c7#code) runs on a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

Unverified code; selectors and custom errors match OpenZeppelin v5 ERC20, ERC20Permit and ERC4626 with extra functions (deposit, mint, withdraw and redeem with a minimum argument, withdrawWithPermit, redeemWithPermit). asset() is USDT. permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers it through ECDSA.tryRecover (a staticcall to precompile 1 with all remaining gas) and reverts with ERC2612InvalidSigner(signer, owner) when the recovered address differs from the owner argument; then it sets the allowance. At the block a permit signed by the owner's own key succeeds in a call, and the same permit signed by another key reverts with ERC2612InvalidSigner. No ERC-1271 selector appears in the code. approve sets the caller's allowance with no signature and succeeds on a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the staticcall to precompile 1 forwards GAS, all remaining gas (bytecode ...855afa).
- Ruled out: an ERC-1271 path for a holder with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: an upgrade or admin path: the tool reads no proxy and no admin, and the selector table has no owner or upgrade function.
- Ruled out: sender-gas-limits or a rated issue: the dossier lists no replays and no calls in the 90 days before the block.
- Ruled out: copies: the dossier lists none.

### Questions

- Whose the 1 USDT and the 1e18 shares are: it is below minDeposit and minMint, so possibly a seed mint by the deployer; showing the holder needs the Transfer logs of this address.
- withdrawWithPermit and redeemWithPermit were not traced in the bytecode; they likely call the same permit check, which this card does not claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
