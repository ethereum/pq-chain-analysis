---
id: zecswap-5c02d1b7-shielded-payout-signature
format: 2
title: Shielded swap payouts lock if the user's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the user named in a swap moves its account to real code before the swap's shielded payout.
category: migration-notice
pattern: PQ-16
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5c02d1b77993ff53d65fe55e181957f2f9aa2a55"
  name: "ZecSwap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5c02d1b77993ff53d65fe55e181957f2f9aa2a55#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 130
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Finish a swap's shielded payout, refund payout or rescue before the account that signs it takes real code.
evidence_level: source
checks:
- id: payout-signed
  source: "0x5c02d1b77993ff53d65fe55e181957f2f9aa2a55"
  file: src/ZecSwap.sol
  line: 388
  has: "_checkSignature(terms.user, keccak256(abi.encode(PAYOUT_TYPEHASH, id, msg.sender, fee)), signature);"
  says: a shielded payout always needs the swap user's signature, whoever sends it
  for: [what, evidence-1, action]
- id: payoutto-excluded
  source: "0x5c02d1b77993ff53d65fe55e181957f2f9aa2a55"
  file: src/ZecSwap.sol
  line: 399
  has: "swap.stage != Stage.Claimed || terms.payoutNote != 0 || swap.paidOut"
  says: the direct payoutTo is refused to a swap with a shielded payout note
  for: [what, evidence-1, justification]
- id: refund-signed
  source: "0x5c02d1b77993ff53d65fe55e181957f2f9aa2a55"
  file: src/ZecSwap.sol
  lines: [341, 343]
  has: "terms.maker, keccak256(abi.encode(REFUND_PAYOUT_TYPEHASH, id, msg.sender, fee)), signature"
  says: a shielded refund payout needs the maker's signature
  for: [what, action]
- id: ecdsa-only
  source: "0x5c02d1b77993ff53d65fe55e181957f2f9aa2a55"
  file: src/ZecSwap.sol
  lines: [566, 567]
  has: "if (recovered == address(0) || recovered != signer) revert BadSignature();"
  says: _checkSignature recovers with ecrecover only, with no ERC-1271 path
  for: [what, evidence-2]
- id: no-1271
  bytecode: "0x5c02d1b77993ff53d65fe55e181957f2f9aa2a55"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payout checks the user's signature even from the user (ZecSwap.sol 388); payoutTo refuses swaps with a payout note (399); refundPayout needs the maker's (341-343); ecrecover only, no 1626ba7e."
  claims: "5bd44b4bfaeb94752d3ce8b30bd3b7227c9a104ca651e836dcdfed659f344184"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the shielded payout takes any sender, so the swap user sends it from the signing account, whose code vouches for its own signature first.'
related: []
---

## What happens

This ZEC/USDC atomic swap pays a claimed swap into a shielded note only with the swap user's ECDSA signature, and a
refunded one with the maker's; the direct payout is closed to such swaps. If that signer's account takes real code
first, the payout can never be signed and the tokens stay locked.

## Evidence

- [payout](https://etherscan.io/address/0x5c02d1b77993ff53d65fe55e181957f2f9aa2a55#code) always needs the user's signature, and payoutTo refuses swaps that
  pay to a shielded note.
- [_checkSignature](https://etherscan.io/address/0x5c02d1b77993ff53d65fe55e181957f2f9aa2a55#code) recovers with ecrecover only; the code has no ERC-1271 path.

## Reviewer notes

### Mechanism

A swap with a payout note settles through payout (lines 377-392), which checks the user's EIP-712 signature with
_checkSignature (lines 559-568, ecrecover only), whoever sends it; payoutTo (lines 394-424), the only path without a
signature for the user, is refused when the swap has a payout note (line 399). refundPayout (lines 329-345) and rescue
need the maker's or user's signature the same way. Under EIP-8151 a user or maker whose account has real code is not
recovered, so its shielded payout never passes; the contract has no owner or upgrade path to release the tokens.

### Checks

- Header facts at block 26,590,000; row 1632 of the post-snapshot rows (#465, task #604), family `0x73152fdc`.
- The contract holds about $130; its first swaps ran in blocks 26,524,407 to 26,525,758.
- Not checked: whether a swap with a payout note was open at the block; the finding concerns every such swap.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).
- 2026-12-09: second reading for #709 (parithosh:01a257b2-5f1e); its one open question did not bear on the finding and is now a limit of scope under Checks.
