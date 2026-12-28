---
id: contract-eacdc2d8-fixed-signer
format: 2
title: Bid escrow payouts wait on the operator's hardcoded signer key vouching
status: candidate
severity: CRITICAL
justification: The holder of the escrowed USDT cannot make the hardcoded signer's account vouch once it takes
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeacdc2d86f9645863970bfdcbb356b1b99346ab2'
  code: decompiled
  code_url: code/0x6840f9e25b7ec758be610e25d4207a6af1a978a6b42e186c1ed6f5f1f5c9729a.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Move the USDT out through a money-moving call signed by the key before that account takes code that does
  not vouch.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xeacdc2d86f9645863970bfdcbb356b1b99346ab2'
  has: 60e01c8063715018a611610064578063715018a6146101495780638da5cb5b14610160578063912f6e361461018b578063b58d6997146101a7578063f2fde38b146101c3578063f373bffc146101ec5761009c565b806315242463146100a15780633074d407146100cc57806336c9e78d146100e85780634835df991461010457806369fe0e2d14
  says: 'the dispatcher lists 11 selectors: the Ownable pair, a fee setter, and the money-moving selectors'
  for:
  - what
- id: ecrec
  bytecode: '0xeacdc2d86f9645863970bfdcbb356b1b99346ab2'
  has: 6020604051602081039080840390855afa
  says: a signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signercmp
  bytecode: '0xeacdc2d86f9645863970bfdcbb356b1b99346ab2'
  has: 733ab9e9c755476e6b560330e732fd3457a295a04f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with EQ to the hardcoded constant 0x3ab9e9c7...a295a04f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin
  call: '0xeacdc2d86f9645863970bfdcbb356b1b99346ab2'
  fn: owner()(address)
  is: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  says: the Ownable owner is the same address as the hardcoded signer
  for:
  - justification
  - what
- id: noset
  bytecode: '0xeacdc2d86f9645863970bfdcbb356b1b99346ab2'
  has: 3ab9e9c755476e6b560330e732fd3457a295a04f
  says: the constant appears only as a literal in the code, with no SSTORE writing it
  for:
  - justification
  - what
- id: no1271a
  bytecode: '0xeacdc2d86f9645863970bfdcbb356b1b99346ab2'
  has: 1626ba7e
  absent: true
  says: the code never asks the signer through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0xeacdc2d86f9645863970bfdcbb356b1b99346ab2'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeacdc2d86f9645863970bfdcbb356b1b99346ab2'
  is: '1980198'
  says: the contract holds 1.98 USDT
  for:
  - action
  - what
- id: signernonce
  nonce: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  min: 1
  says: the signer/owner account is a live EOA, not a dead key
  for:
  - notes
- id: use
  tx: '0xfc1f18c344ad9508a359d9b89bebdff8e7b38241a9260dc8cdf052697d834662'
  to: '0xeacdc2d86f9645863970bfdcbb356b1b99346ab2'
  ok: true
  says: a 2021 call on this contract recovered the signer's address
  for:
  - evidence-2
- id: usdt-in
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000b342cd565839af29e3071dc36af36b1508a2ff7d'
  - '0x000000000000000000000000eacdc2d86f9645863970bfdcbb356b1b99346ab2'
  from: 13996000
  to: 13997000
  count: 2
  says: 'two USDT transfers (1.98 and 0.99) from one bidder address into the escrow: the balance is bidders''
    deposits'
  for:
  - whose
  - what
- id: usdt-out
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000eacdc2d86f9645863970bfdcbb356b1b99346ab2'
  from: 13996000
  to: 13997000
  count: 2
  has: '0000000000000000000000003ab9e9c755476e6b560330e732fd3457a295a04f'
  says: 'the escrow paid 0.89 to a different address and the 0.10 fee to the fixed signer: claims pay the caller'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-eacdc2d8, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card states the USDT''s holder as not established without noting the escrow rule (AGENTS.md:
    a finding whose value is an escrow is about money in other contracts); bid 214''s stored fields (amount 0xf1b93,
    token USDT, status 3) show the balance traces to bid participants'' funds in transit through the contract, not
    the operator''s own treasury; this does not change the INFORMATIONAL/PQ-17 rating but the card should say whose
    more precisely than ''not established'''
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bid escrow (1.98 USDT): six money-moving selectors recover against a constant that
    is also owner(); no setter for it. Re-rated HIGH to INFORMATIONAL, PQ-17. The refuter argued whose is bid participants''
    (bid 214''s token field is USDT); the reader keeps whose not established: bid 214''s amount (990,099) is half
    the balance and its status 3 is undecoded, so no check yet shows whose all of it is.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked the claims against the node re-runs in brief.md, all ok: the bytecode compares the recovered address with EQ against the PUSH20 constant 0x3ab9e9c755476e6b560330e732fd3457a295a04f at the comparison site, the eleven-selector dispatcher holds only the Ownable trio, a fee setter and six money-moving selectors, owner() returns that same address, neither ERC-1271 selector is present, the bal check re-verified the 1.98 USDT the escrow holds, and the cited 2021 transaction re-ran with ecrecover returning the same address, so the signed path has actually been used. No selector writes the constant and the owner functions do not reach it, so no user can revive the check. The unfixed: third-party reading holds: whoever holds the escrowed USDT loses and can neither make the operator's signer account vouch nor use any setter."
  claims: "67357f49ddaa46cd1b7c69ad6640738eef67a6277352f880f893f1a9b8618938"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the bytecode recovers with all gas forwarded and compares EQ against the PUSH20 constant 0x3ab9e9c7...a04f, which appears only as a comparison literal (no SSTORE writes it) while owner() returns the same address and the owner setters never reach it, and neither ERC-1271 selector is present \u2014 so no user can revive or replace the check. The refuter's whose objection is now answered by checks: the two usdt-in and two usdt-out logs (1,000-block windows over the escrow's only active period) plus my own balance reads show 2,970,297 in minus 990,099 out equals the 1,980,198 USDT held, unchanged from block 13,996,700 through 26,438,999 \u2014 the balance is bidders' unclaimed deposits, whose: users, and the losers are not the signer who would vouch, so unfixed: third-party stands."
  claims: "d1d9dad20369b7bb5b49b6a2269b35fd1043bae33292f0de12e39d85999d78eb"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "114b4e11a3865650b8fce802f1506a5af10c96be3fd7f454aa4cce55e3bb8095"
- who: "siriusthemaster:reader-5441, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: all 12 checks pass; escrow payouts wait on the hardcoded signer, and no function changes who may sign."
  claims: "114b4e11a3865650b8fce802f1506a5af10c96be3fd7f454aa4cce55e3bb8095"
related: []
---

## What happens

Six money-moving calls on this bid escrow recover an ECDSA signature and require it match one hardcoded address, which no owner function can change. Whoever holds the escrowed USDT cannot make that account vouch once it takes code that does not.

## Evidence

- [The contract's bytecode](https://etherscan.io/address/0xeacdc2d86f9645863970bfdcbb356b1b99346ab2#code) recovers a signature and compares it with EQ to a PUSH20 constant.
- [A 2021 call](https://etherscan.io/tx/0xfc1f18c344ad9508a359d9b89bebdff8e7b38241a9260dc8cdf052697d834662) recovered that same address.

## Reviewer notes

### Mechanism

Unverified code (no source, verified:false). The dispatcher lists 11 selectors; four are the OpenZeppelin Ownable pair owner()/transferOwnership()/renounceOwnership() plus a fee setter, all gated by 'Ownable: caller is not the owner' against the owner slot. owner() returns 0x3ab9e9c755476e6b560330e732fd3457a295a04f. The other six selectors (the decompiler could not resolve their bodies) each recover a signature with the precompile, forwarding all remaining gas, then compare the recovered address with EQ against a PUSH20 constant equal to the same address, 0x3ab9e9c755476e6b560330e732fd3457a295a04f, hardcoded at the comparison site, not read from the owner slot. No selector writes to that constant (it never appears as an SSTORE target); the owner's setters (fee, transferOwnership, renounceOwnership) do not touch it. The contract holds 1.98 USDT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a setter for the hardcoded signer: it is a PUSH20 constant at the comparison site, never an SSTORE target; the owner's own setters (fee, transferOwnership, renounceOwnership) do not reach it, so whoever holds the USDT cannot revive the check and this stays unfixed: third-party.
- Ruled out: an owner-only rescue of the USDT: no selector moves the token without passing the signature check.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas.
- Ruled out: the key already has code: the signer/owner account is an EOA with nonce 49 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: reworked for the second reader's question: the USDT logs show one bidder's deposits in and a claim paid to a different address plus the signer's fee, so `whose: users` is filled and `unfixed: third-party` stands on checks.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
