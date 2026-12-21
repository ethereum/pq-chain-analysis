---
id: enstoken-c1836021-sender-gas-limits
format: 2
title: ENS permits sent with gas limits estimated before EIP-8151 run out of gas
status: candidate
severity: LOW
justification: Permits sent with a tight limit estimated before activation run out of gas; the sender sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc18360217d8f7ab5e7c516566761ea12ce7f9d72'
  project: ens
  name: ENSToken
  code: verified
  code_url: https://etherscan.io/address/0xc18360217d8f7ab5e7c516566761ea12ce7f9d72#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7'
value:
  usd: 592
  basis: held
activity:
  txs_90d: 60307
impact: liveness
action: 'Permit senders'' wallets, such as 0x4d08...2d0b''s: re-estimate gas limits after activation; resend any
  permit that ran out.'
evidence_level: executed
checks:
- id: permit-recover
  source: '0xc18360217d8f7ab5e7c516566761ea12ce7f9d72'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer once with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xc18360217d8f7ab5e7c516566761ea12ce7f9d72'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 56
  - 58
  has: _approve(owner, spender, value);
  says: the recovered signer must be the holder, whose allowance is then set
  for:
  - evidence-1
  - what
- id: ec-plain
  source: '0xc18360217d8f7ab5e7c516566761ea12ce7f9d72'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no gas amount in code
  for:
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0x98888325e5531e0d24ff0680f7342a068189c76dbf7b44695a213c2025f13546'
  to: '0xc18360217d8f7ab5e7c516566761ea12ce7f9d72'
  ok: true
  says: a real permit sent directly to this address succeeds today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval
  logs: '0xc18360217d8f7ab5e7c516566761ea12ce7f9d72'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x0000000000000000000000006f8f2e14805371aa87004b02b08f3b2459ee1cb4'
  - '0x0000000000000000000000004d085dcb53c6faedf1ec912966af4b5856312d0b'
  from: 26347684
  to: 26347684
  count: 1
  says: in that block the permit set holder 0x6f8f...1cb4's allowance for the sender 0x4d08...2d0b
  for:
  - evidence-2
  - what
- id: sender
  code: '0x4d085dcb53c6faedf1ec912966af4b5856312d0b'
  is: empty
  says: the sender is an account without code, which sets its own gas limit
  for:
  - action
  - justification
- id: sender-nonce
  nonce: '0x4d085dcb53c6faedf1ec912966af4b5856312d0b'
  is: 10
  says: the sender has nonce 10 at the block
  for:
  - notes
- id: r-today
  replay: '0x98888325e5531e0d24ff0680f7342a068189c76dbf7b44695a213c2025f13546'
  run: today
  ok: true
  says: replayed today the permit reproduces its receipt (60,571 gas)
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x98888325e5531e0d24ff0680f7342a068189c76dbf7b44695a213c2025f13546'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 61,394 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx2
  tx: '0x6fa8c4b3f0d92831d0af14b56ac67c17a279e4f63f967f3d5d1702049e0f407e'
  to: '0xc18360217d8f7ab5e7c516566761ea12ce7f9d72'
  ok: true
  says: another permit sent directly here (limit 78,554, used 77,663)
  for:
  - notes
- id: tx3
  tx: '0xcbbed230df266ae0e14496da92a89c64c3070047e56ca088b65d43cb8f49ea85'
  to: '0xc18360217d8f7ab5e7c516566761ea12ce7f9d72'
  ok: true
  says: another permit sent directly here (limit 78,574, used 77,683)
  for:
  - notes
- id: team
  source: '0xc18360217d8f7ab5e7c516566761ea12ce7f9d72'
  file: contracts/ENSToken.sol
  line: 44
  has: 'ERC20("Ethereum Name Service", "ENS")'
  says: the token's name is Ethereum Name Service
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c1836021, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ENS token: permit recovers the holder (cold, +3,100) with no fixed gas; a spender''s permit 0x98888325
    had a limit 823 above the least that passes (author''s and refuter''s bisects) and runs out of gas in the EIP-8151
    replay. LOW PQ-18, liveness, candidate (no more-gas run). Refuter agreed; the reader unset whose because the
    card''s $592 is USDC stuck at the token address.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "637ea6457b89650555054ca0cf912305c45667a8640b2f6bbe420495a5455525"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ens: ENSToken.sol:44 reads \"ERC20(\"Ethereum Name Service\", \"ENS\")\"; 10 checks and the header facts hold on the node, 2 replays or refs not re-run here"
  claims: "da43568c6eb38686e53d75f7396838a7c532765b17262ed495eb63dbf781c552"
related: []
---

## What happens

The ENS token's permit recovers a holder's signature with ECDSA, with no fixed gas amount, and sets that holder's allowance. A real permit sent with a limit 823 gas above the least that passes runs out of gas replayed under EIP-8151.

## Evidence

- [permit](https://etherscan.io/address/0xc18360217d8f7ab5e7c516566761ea12ce7f9d72#code) recovers the signer with ECDSA, with no gas amount set in code, and sets the holder's allowance.
- [A real permit](https://etherscan.io/tx/0x98888325e5531e0d24ff0680f7342a068189c76dbf7b44695a213c2025f13546) sent by its spender for a holder succeeds today and runs out of gas replayed under EIP-8151.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol 40-59) recovers the signer once through ECDSA.recover (line 55), which calls Solidity's plain ecrecover (ECDSA.sol line 170; no gas amount in code), requires it to equal the holder (56) and sets the holder's allowance (58). Anyone may send it; the sender sets the gas limit. 0x98888325...3546 (block 26,347,684) was sent by 0x4d085dcb53c6faedf1ec912966af4b5856312d0b (no code, nonce 10 at the block), the spender, for holder 0x6f8f2e14805371aa87004b02b08f3b2459ee1cb4 (Approval log). Limit 61,394, used 60,571. eth_call bisect at block 26,347,683 from 0x4d08...2d0b with the same calldata and value 0: the least limit that passes is 60,571 (60,570 fails), so the limit is 823 above the least that passes. Under EIP-8151 the one recovery costs up to 3,100 more, above that margin; the study's replay runs out of gas at the limit. No eip8151_more_gas run exists, so no extra-gas figure is given; that a higher limit fixes it rests on the code forwarding all but 1/64 of the gas to the recovery. Two more permits in the window, 0x6fa8c4b3...407e (from 0x7bf738895366a726486e0c6daa5c53ec792010df, limit 78,554, used 77,663) and 0xcbbed230...ea85 (from 0x6f8f...1cb4, limit 78,574, used 77,683), carry limits about 890 above the gas used; they were not bisected or replayed.

### Checks

- Team: line 44 of ENSToken.sol in the verified source reads "ERC20("Ethereum Name Service", "ENS")".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: ECDSA.sol line 170 is a plain ecrecover, which forwards the gas left.
- Ruled out: a bundled step that checks the same signer: 0x98888325 calls permit on this address directly; its receipt has one log, this address's Approval.
- Ruled out: delegateBySig (ERC20Votes.sol 143-160), the other recovery: no tight sender of it was found; the window's one other recovery, 0xb1024d48...d157, was sent to 0xbee162fa5ae892be74f3f3e01c23da89adbccccc with limit 710,766 and used 339,189. DelegateChanged logs over the 90 days were not surveyed.
- Ruled out: the signer replay 0xe2d52d0f6af8136f7a35be36df8c513950ad621f9a5f15266373e0d690d5cad7 passes under EIP-8151 alone (it fails only with code at the signer, which is the holders' migration notice).
- Ruled out: the holders' migration notice is the separate card enstoken-c1836021-signed-shortcut-lost (permit and delegateBySig, PQ-19), not folded here.

### Questions

- A replay of 0x98888325e5531e0d24ff0680f7342a068189c76dbf7b44695a213c2025f13546 with 300,000 more gas (run eip8151_more_gas) would show that the sender's limit alone decides and give the extra gas it used; the dossier has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
