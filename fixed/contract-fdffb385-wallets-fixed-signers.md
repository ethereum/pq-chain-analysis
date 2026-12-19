---
id: contract-fdffb385-wallets-fixed-signers
format: 2
title: Wallet holding 19 ETH locks once five of its 15 fixed owners take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; five such owners lock it, as no function
  replaces them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  code: decompiled
  code_url: code/0x27a689bdb0a2b6bae609b945e090ac1c4dc96555d12d78ba7dcee59a7ee79a75.sol
  copies: 62
  family: 75aebbd46f5023fb62f67237c10f9f87
  upgradeable: 'no'
value:
  usd: 34597
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before five owners take real code, have 11 owners sign a transfer of the funds to a wallet whose owners
  can be replaced.
evidence_level: bytecode
checks:
- id: disp
  bytecode: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  has: 6000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff168063313ce567146101055780634123cb6b14610136578063472d71d114610161578063746c91711461021a578063864353541461024557806388671ad4146102fe578063aaf5eb681461044a578063bfe370d91461047557
  says: the dispatcher lists eight functions; none replaces an owner or the threshold
  for:
  - justification
  - what
- id: gate
  bytecode: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  has: 6060600061067833610865565b151561068357600080fd
  says: the signed execute first passes the caller to the owner check and reverts if it is not an owner
  for:
  - action
  - what
- id: thr
  bytecode: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  has: 8551885114155b80610a9b57506000548851105b15610aa557600080fd
  says: it reverts unless the signature arrays match in length and hold at least m_required (slot 0) signatures
  for:
  - action
  - evidence-1
  - justification
  - what
- id: req
  call: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  fn: m_required()(uint256)
  is: '11'
  says: 11 owner signatures are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: num
  call: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  fn: m_numOwners()(uint256)
  is: '15'
  says: the wallet has 15 owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  is: '19172260500000000000'
  says: the wallet holds 19.17 ETH
  for:
  - evidence-1
- id: no1271a
  selector: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: tx1
  tx: '0xd6931777b73cdf1d1506b3983e69094c6f2f635a101824b4d6683d16dc4ff1b4'
  to: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  ok: true
  says: a 2022 call to the signed execute succeeded
  for:
  - evidence-2
- id: o0
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0x3'
  is: '0x000000000000000000000000422657ad4222eb2f3edfd8d4c96b5928de146f67'
  says: owner 1 of 15 (slot 3) is 0x422657ad4222eb2f3edfd8d4c96b5928de146f67
  for:
  - notes
- id: c0
  code: '0x422657ad4222eb2f3edfd8d4c96b5928de146f67'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-1
- id: o1
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0x4'
  is: '0x000000000000000000000000067c94c00588f53fc24b34cd3760b669691ff430'
  says: owner 2 of 15 (slot 4) is 0x067c94c00588f53fc24b34cd3760b669691ff430
  for:
  - notes
- id: c1
  code: '0x067c94c00588f53fc24b34cd3760b669691ff430'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-1
- id: o2
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0x5'
  is: '0x0000000000000000000000004f44c4f2a66c2c1efce4a20f45c99cd7b7f92085'
  says: owner 3 of 15 (slot 5) is 0x4f44c4f2a66c2c1efce4a20f45c99cd7b7f92085
  for:
  - notes
- id: c2
  code: '0x4f44c4f2a66c2c1efce4a20f45c99cd7b7f92085'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-1
- id: o3
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0x6'
  is: '0x000000000000000000000000d5e7888bd7ddfe08b600c4671e3c967aadc0e973'
  says: owner 4 of 15 (slot 6) is 0xd5e7888bd7ddfe08b600c4671e3c967aadc0e973
  for:
  - notes
- id: c3
  code: '0xd5e7888bd7ddfe08b600c4671e3c967aadc0e973'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-1
- id: o4
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0x7'
  is: '0x0000000000000000000000002b1903ebec623d1b3dd3db35598c60256f36d500'
  says: owner 5 of 15 (slot 7) is 0x2b1903ebec623d1b3dd3db35598c60256f36d500
  for:
  - notes
- id: c4
  code: '0x2b1903ebec623d1b3dd3db35598c60256f36d500'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-1
- id: o5
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0x8'
  is: '0x000000000000000000000000fb9b4e8e9da6ee1aaefe87da81fb2f019dabd3cc'
  says: owner 6 of 15 (slot 8) is 0xfb9b4e8e9da6ee1aaefe87da81fb2f019dabd3cc
  for:
  - notes
- id: c5
  code: '0xfb9b4e8e9da6ee1aaefe87da81fb2f019dabd3cc'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-1
- id: o6
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0x9'
  is: '0x0000000000000000000000002166f18612550321724862d7a8e85a556833d26b'
  says: owner 7 of 15 (slot 9) is 0x2166f18612550321724862d7a8e85a556833d26b
  for:
  - notes
- id: c6
  code: '0x2166f18612550321724862d7a8e85a556833d26b'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-1
- id: o7
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0xa'
  is: '0x000000000000000000000000c5b725f0e56d457a8003b115aedd99a2e86695c2'
  says: owner 8 of 15 (slot 10) is 0xc5b725f0e56d457a8003b115aedd99a2e86695c2
  for:
  - notes
- id: c7
  code: '0xc5b725f0e56d457a8003b115aedd99a2e86695c2'
  is: empty
  says: owner 8 has no code
  for:
  - evidence-1
- id: o8
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0xb'
  is: '0x00000000000000000000000020acc97e9b9a073dfd7526c83e5ccc7e8fbacd2d'
  says: owner 9 of 15 (slot 11) is 0x20acc97e9b9a073dfd7526c83e5ccc7e8fbacd2d
  for:
  - notes
- id: c8
  code: '0x20acc97e9b9a073dfd7526c83e5ccc7e8fbacd2d'
  is: empty
  says: owner 9 has no code
  for:
  - evidence-1
- id: o9
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0xc'
  is: '0x00000000000000000000000037f20789d94582cd44aa933332c2d0bb36dea7e1'
  says: owner 10 of 15 (slot 12) is 0x37f20789d94582cd44aa933332c2d0bb36dea7e1
  for:
  - notes
- id: c9
  code: '0x37f20789d94582cd44aa933332c2d0bb36dea7e1'
  is: empty
  says: owner 10 has no code
  for:
  - evidence-1
- id: o10
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0xd'
  is: '0x0000000000000000000000004266905e48a31c40a682891fdd8c3284c019a377'
  says: owner 11 of 15 (slot 13) is 0x4266905e48a31c40a682891fdd8c3284c019a377
  for:
  - evidence-2
- id: c10
  code: '0x4266905e48a31c40a682891fdd8c3284c019a377'
  is: empty
  says: owner 11 has no code
  for:
  - evidence-1
- id: o11
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0xe'
  is: '0x000000000000000000000000be12270858780c741f06e4aeb628f19b7b8056a3'
  says: owner 12 of 15 (slot 14) is 0xbe12270858780c741f06e4aeb628f19b7b8056a3
  for:
  - notes
- id: c11
  code: '0xbe12270858780c741f06e4aeb628f19b7b8056a3'
  is: empty
  says: owner 12 has no code
  for:
  - evidence-1
- id: o12
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0xf'
  is: '0x0000000000000000000000008bb2472485b8b112cc166728d719d38b210c781e'
  says: owner 13 of 15 (slot 15) is 0x8bb2472485b8b112cc166728d719d38b210c781e
  for:
  - notes
- id: c12
  code: '0x8bb2472485b8b112cc166728d719d38b210c781e'
  is: empty
  says: owner 13 has no code
  for:
  - evidence-1
- id: o13
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0x10'
  is: '0x0000000000000000000000004559fdc761d9f75542a16b0aace85efe5085eb04'
  says: owner 14 of 15 (slot 16) is 0x4559fdc761d9f75542a16b0aace85efe5085eb04
  for:
  - notes
- id: c13
  code: '0x4559fdc761d9f75542a16b0aace85efe5085eb04'
  is: empty
  says: owner 14 has no code
  for:
  - evidence-1
- id: o14
  storage: '0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c'
  slot: '0x11'
  is: '0x000000000000000000000000819e5b3e5fa2a573880f28b341d9cb8fc2093460'
  says: owner 15 of 15 (slot 17) is 0x819e5b3e5fa2a573880f28b341d9cb8fc2093460
  for:
  - notes
- id: c14
  code: '0x819e5b3e5fa2a573880f28b341d9cb8fc2093460'
  is: empty
  says: owner 15 has no code
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-fdffb385, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified wallet (19 ETH): a payout needs 11 of 15 fixed owners'' ECDSA signatures; the caller
    does not count as one, and no function changes owners or threshold. Locks once five owners take real code. Re-rated
    HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; an owner sends the transaction (checked as the caller) and first calls each other signing owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet pays out when one of its 15 fixed owners calls it with ECDSA signatures from at least 11 owners. An owner whose account takes real code no longer counts, and calling does not replace its signature; a delegation still works. Funds lock once five owners take real code.

## Evidence

- [The wallet](https://etherscan.io/address/0xfdffb38544dc145795e9ea2b82fc3dcb3c72e59c#code) needs 11 of 15 owner signatures and holds 19.17 ETH; none of its owners has code.
- [A 2022 payout](https://etherscan.io/tx/0xd6931777b73cdf1d1506b3983e69094c6f2f635a101824b4d6683d16dc4ff1b4) is a direct call to this wallet from its owner 0x4266905e.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (the decompiler only names the functions). The dispatcher has eight functions: decimals, PRECISION, m_numOwners, m_required, two public ecrecover helpers, one pure helper, and the signed execute 0x88671ad4; the fallback only logs deposits. 0x88671ad4 first requires the caller to be an owner (helper 0x0865 reads the owner index at mapping 0x0102; revert otherwise). It then requires the v, r and s arrays to have equal length and at least m_required (slot 0) entries, rejects an operation hash already used (mapping 0x0105), recovers each signature with the precompile (all gas forwarded), and requires each recovered address to be an owner not already counted in this call (mapping 0x0103, cleared per call by helper 0x127c). The caller is a gate only: its own approval is not counted, so each of the 11 approvals must be an ECDSA signature. Owners sit in slots 3 to 17 (m_numOwners = 15) and no function writes them or m_required. Under EIP-8151 an owner whose account has real code recovers to nothing; once five of the 15 do, only 10 can sign and nothing moves the funds.

### Checks

- Header facts: this address alone, at block 26,438,999; 62 addresses run this code.
- Ruled out: a migrated owner approving by calling (a signed shortcut only): the caller must be an owner, but the threshold counts recovered signatures alone, so a caller with real code still needs 11 other ECDSA signatures.
- Ruled out: an ERC-1271 path for owners with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace owners, change the threshold or upgrade: the dispatcher lists eight functions, none writes the owner slots or slot 0; no delegatecall.
- Ruled out: a fixed gas amount to the precompile: both recovery calls forward all remaining gas; no replay is listed for this family.
- Ruled out: owners already with code: all 15 stored owners are empty accounts at the block.
- Ruled out: the 61 other addresses with this code have their own owners and balances and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
