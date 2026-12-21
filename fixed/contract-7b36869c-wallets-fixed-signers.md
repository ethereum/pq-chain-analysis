---
id: contract-7b36869c-wallets-fixed-signers
format: 2
title: Two-of-three multisig with fixed owners locks once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; before that, two owners can sign the ETH
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b36869ca50b6a90655890199b5fe0998028cd6c'
  code: decompiled
  code_url: code/0xfbe98beb124cbdf1da832d38e008428e716157232b7c33f185b44aa6e033feb9.sol
  proxy_of: '0xdbb60b8ae494bd4976ab36a601250e48cdb1bcb0'
  copies: 145
  family: b30106ea6cf274f21fa3c2292cc6af3f
value:
  usd: 52
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves to real code, have two owners sign a transfer of the ETH to a wallet whose owners
  can change.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x7b36869ca50b6a90655890199b5fe0998028cd6c'
  slot: '0x4'
  is: '0x000000000000000000000000dbb60b8ae494bd4976ab36a601250e48cdb1bcb0'
  says: the wallet's execute delegates to the logic at 0xdbb60b8a stored in slot 4
  for:
  - proxy_of
  - what
- id: dcall
  bytecode: '0x7b36869ca50b6a90655890199b5fe0998028cd6c'
  has: 6356b16cd5
  says: the wallet forwards execute to the logic's execute (0x56b16cd5)
  for:
  - proxy_of
  - what
- id: nosetup
  bytecode: '0x7b36869ca50b6a90655890199b5fe0998028cd6c'
  has: 63abb12634
  absent: true
  says: the logic's setup function is not reachable through the wallet
  for:
  - what
- id: thr
  storage: '0x7b36869ca50b6a90655890199b5fe0998028cd6c'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the threshold is 2
  for:
  - action
  - justification
  - what
- id: n
  storage: '0x7b36869ca50b6a90655890199b5fe0998028cd6c'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: three owners are stored
  for:
  - action
  - justification
  - what
- id: o0
  call: '0x7b36869ca50b6a90655890199b5fe0998028cd6c'
  data: '0xaa5df9e20000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000004f1f6bb5735b6d17268a752a181d66c2dc82ac'
  says: owner 0 is 0x004f1f6b…
  for:
  - action
  - justification
  - what
- id: c0
  code: '0x004f1f6bb5735b6d17268a752a181d66c2dc82ac'
  is: empty
  says: owner 0 has no code
  for:
  - action
  - justification
- id: o1
  call: '0x7b36869ca50b6a90655890199b5fe0998028cd6c'
  data: '0xaa5df9e20000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000003f5286b00986b63623c91c07fab291c4af242841'
  says: owner 1 is 0x3f5286b0…
  for:
  - action
  - justification
  - what
- id: c1
  code: '0x3f5286b00986b63623c91c07fab291c4af242841'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: o2
  call: '0x7b36869ca50b6a90655890199b5fe0998028cd6c'
  data: '0xaa5df9e20000000000000000000000000000000000000000000000000000000000000002'
  is: '0x0000000000000000000000005bd1a8336f2b8079e48359444adfb585c5fe8811'
  says: owner 2 is 0x5bd1a833…
  for:
  - action
  - justification
  - what
- id: c2
  code: '0x5bd1a8336f2b8079e48359444adfb585c5fe8811'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: ecrec
  bytecode: '0xdbb60b8ae494bd4976ab36a601250e48cdb1bcb0'
  has: 9091019190865af1
  says: each signature is recovered with the precompile, forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0xdbb60b8ae494bd4976ab36a601250e48cdb1bcb0'
  has: 6002602052604090205460ff16151561059557
  says: each recovered address must be flagged as an owner (mapping in slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  bytecode: '0xdbb60b8ae494bd4976ab36a601250e48cdb1bcb0'
  has: 600160a060020a038084169082161161056e57
  says: recovered addresses must be strictly increasing, so distinct
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b36869ca50b6a90655890199b5fe0998028cd6c'
  is: 29060872577719852
  says: the wallet holds 0.029 ETH
  for:
  - what
- id: tx
  tx: '0xe7905469f017c76aea8d408e8487929c8b770fad11d760c9013c8a2f53aebb32'
  to: '0x7b36869ca50b6a90655890199b5fe0998028cd6c'
  ok: true
  says: a signed execute on this wallet succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b36869c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified proxy that forces every call into the logic''s execute (logic 0xdbb60b8a, from slot 4):
    a 2-of-3 ECDSA multisig whose owners and logic cannot change (setup unreachable through the proxy). Moved to
    wallets-fixed-signers, PQ-17, INFORMATIONAL: its 0.029 ETH locks once two owners take real code (the third owner,
    never seen signing, counted). Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This wallet moves funds only on ECDSA signatures of two of its three owners, stored at setup with no function to change them; anyone can relay them. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, its 0.029 ETH is locked.

## Evidence

- [The wallet's logic](https://etherscan.io/address/0xdbb60b8ae494bd4976ab36a601250e48cdb1bcb0#code) recovers each signature with ecrecover and requires distinct stored owners.
- [A signed execute](https://etherscan.io/tx/0xe7905469f017c76aea8d408e8487929c8b770fad11d760c9013c8a2f53aebb32) on this wallet succeeded.

## Reviewer notes

### Mechanism

Unverified SimpleMultiSig-style code, read from the disassembly. The wallet exposes threshold (0x42cde4e8), nonce (0xaffed0e0), ownersArr (0xaa5df9e2) and execute (0xeb8295da), which delegatecalls execute (0x56b16cd5) of the logic whose address is in slot 4. The logic recovers each signature with the precompile (CALL with all remaining gas), requires each recovered address to be greater than the last and flagged in the owner mapping (slot 2), increments the nonce (slot 0) and calls the destination. Storage at the block: threshold 2, three owners. The logic's only other writing function is setup (0xabb12634), which the wallet does not route; the logic has no delegatecall, so neither the owners nor slot 4 can change.

### Checks

- Header facts: this address alone, at block 26,438,999; 145 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the logic has no such call.
- Ruled out: a direct path for an owner: execute counts only recovered signatures, never the caller.
- Ruled out: a way to replace owners or the logic address: the wallet routes only the four functions above and the logic's execute writes only the nonce.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
