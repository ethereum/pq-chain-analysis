---
id: bitgame-d1525341-signed-shortcut-lost
format: 2
title: BITGAME holders whose accounts take real code lose the permit path
status: candidate
severity: INFORMATIONAL
justification: 'A migration notice: permit dies for a holder whose account takes real code, while approve by direct
  call stays.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  name: BITGAME
  code: bytecode
  code_url: https://etherscan.io/address/0xd1525341bde6de73490554b5b6b76db7e3207b7e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly before moving the account to real code; an EIP-7702 delegation keeps permit working.
evidence_level: bytecode
checks:
- id: live
  code: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  is: contract
  bytes: 7193
  says: the address holds 7,193 bytes of deployed code at the block
  for:
  - notes
- id: namecall
  call: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  fn: name()(string)
  is: BITGAME
  says: the token's name() returns BITGAME
  for:
  - name
- id: supply
  call: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  fn: totalSupply()(uint256)
  is: 1393796574908163946346000838784596303775393
  says: the token has a live total supply
  for:
  - notes
- id: permit
  selector: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit selector is in the runtime code
  for:
  - action
  - what
- id: approve
  selector: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  fn: approve(address,uint256)
  says: the direct approve selector is in the runtime code
  for:
  - action
  - justification
  - what
- id: typehash
  bytecode: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the EIP-2612 permit typehash is fixed in the runtime code
  for:
  - evidence-1
  - what
- id: mismatch
  bytecode: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  has: 4b800e46
  says: the invalid-signer error (recovered address differs from the holder) is in the runtime code
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  has: 1626ba7e
  absent: true
  says: 'the ERC-1271 magic value is absent: the code never asks a signer''s contract'
  for:
  - notes
- id: allgas
  bytecode: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  has: 5afa
  says: the precompile call forwards the remaining gas (gas then staticcall), not a fixed amount
  for:
  - notes
- id: nonce1
  nonce: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  is: 1
  says: the token's transaction count is 1, the value a fresh contract starts at
  for:
  - evidence-2
- id: valid-sig
  call: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  data: '0xd505accf0000000000000000000000005a776c128d032328278f1c039faae038849fb1ad000000000000000000000000d1525341bde6de73490554b5b6b76db7e3207b7e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b10891e61eb3c912aa35ce4c09d49ed73a45cbb088899a27d4d6a305c6895fb976e09bc958727ad737d61c0b94834f47f027fc2cf2f1a2b222189bed69e71eb39'
  from: '0x00000000000000000000000000000000000dEaD0'
  is: 0x
  says: a permit signed off chain with a fresh holder key over the contract's own domain succeeds when an unrelated
    address submits it
  for:
  - what
- id: erc1271-absent
  call: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  data: '0x1626ba7edd5f4a40891243106ad927058f4519a6fd2037f7356b0a02219316326a4f20250000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000003c19457468657265756d205369676e6564204d6573736167653a0a3332dd5f4a40891243106ad927058f4519a6fd2037f7356b0a02219316326a4f202500000000'
  reverts: true
  says: 'calling ERC-1271 isValidSignature on the contract reverts: the code has no contract-wallet path'
  for:
  - what
- id: claim-log
  logs: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26215453
  to: 26215453
  count: 1
  says: 'the token emitted its Transfer in block 26,215,453 (2026-10-17): its code ran there in the airdrop claim,
    the study''s 1 counted call'
  for:
  - evidence-2
  - what
- id: nonces-airdrop
  call: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  fn: nonces(address)(uint256)
  args:
  - '0x84f1e166d7f0c4884cbff06a35600442c80ecd76'
  is: 0
  says: 'the airdrop contract that held the tokens has permit nonce 0: it never used permit'
  for:
  - what
- id: nonces-claimer
  call: '0xd1525341bde6de73490554b5b6b76db7e3207b7e'
  fn: nonces(address)(uint256)
  args:
  - '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
  is: 0
  says: 'the claimer''s permit nonce is 0: it never used permit'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1525341, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: ''nothing has called it since deployment'' is false - the token''s transfer ran in
    the successful airdrop-claim tx 0xe8d2621da7df78c90c4900983edd106bcc645e21375dd6de992b914f5b3cfbea at block
    26,215,453 (2026-10-17), the study''s own 1 counted call, while the token''s own nonce (1) counts only its outgoing
    transactions; say instead: the study''s table shows 1 call in the 90 days, that airdrop claim; what-3: ''no
    holder has used permit'' does not follow from the token''s own nonce - a permit us (the card was edited after
    this answer)'
- who: reader-102, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BitGame token: a spender is approved by a direct call or by an owner-signed EIP-2612 permit. INFORMATIONAL
    PQ-19 migration notice: nothing breaks unless a holder''s own account takes real code, approve keeps working
    and an EIP-7702 delegation recovers permit (fix: approve directly or keep the delegation). Corrections per the
    lead''s ruling in PR #2756: added the attempts as checks — valid-sig (a fresh valid permit succeeds at block
    26438999) and erc1271-absent (an ERC-1271 isValidSignature call reverts) — wired into what[0] and what[1]. The
    refuter''s objection that no holder usage was shown was resolved by replacing the unsupported transfer-count
    claim with executed reads: the window''s only movement was the airdrop-claim transfer (0xe8d2621d…, the study''s
    one counted call) and both that claimer and the airdrop address show permit nonce 0 (checks claim-log, nonces-airdrop,
    nonces-claimer from the refuter, kept in the draft).'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode-level card whose claims match its checks: the permit typehash, invalid-signer error, single ecrecover staticcall with forwarded gas and absent ERC-1271 magic value are all read from the runtime code; the two new checks execute both sides (a fresh valid permit succeeds from an unrelated sender, the ERC-1271 call reverts). The usage claim rests on the study's single counted call, the Transfer log pinned to block 26,215,453, and permit nonce 0 for both addresses of that movement. The one open question (holder distribution) backs no claim: value.usd is 0 and nothing on the card depends on who holds."
  claims: "1b8c53513a204b3672f2452c8d419a0bc7f67f768f84fe853e93797a4cdeb220"
related: []
---

## What happens

permit approves a spender from the holder's signature, only if the recovered address is the holder. A holder whose account takes real code loses permit; a 7702 delegation works and approve stays open. No holder used permit: the window's only movement was the airdrop claim; both addresses nonce 0.

## Evidence

- The runtime code holds the permit typehash and the invalid-signer error: the recovered address must equal the holder or the call reverts. [code](https://etherscan.io/address/0xd1525341bde6de73490554b5b6b76db7e3207b7e#code)
- The study's window shows one call: the airdrop claim's transfer at block 26,215,453 (2026-10-17); the token's own count of 1 counts only outgoing transactions. [logs](https://etherscan.io/address/0xd1525341bde6de73490554b5b6b76db7e3207b7e)

## Reviewer notes

### Mechanism

The runtime is a Solidity 0.8.30 token whose error selectors are the OpenZeppelin set, with the standard transfer and approval functions and an EIP-2612 permit. permit(owner, spender, value, deadline, v, r, s) first reverts with the expired-signature error when the deadline has passed, then hashes the typed message: the fixed permit typehash with owner, spender, value, the holder's stored nonce and the deadline, over a domain of name BIT, version 1, chainId 1 and this address. It recovers the signature with one staticcall to the ecrecover precompile, forwarding all remaining gas (the gas opcode sits immediately before the call), after rejecting an oversized s value. The recovered address is then compared with the owner argument; on mismatch the call reverts with the invalid-signer error naming both. On match it writes the allowance. The code holds no other recovery: one staticcall in total, no extcodesize or extcodehash, and no ERC-1271 magic value, so an account with code is never asked for a signature verdict. Under EIP-8151 the precompile returns no address for an account holding real code, so the recovered address cannot equal the owner and permit reverts for that holder; a 7702-delegated account still recovers. approve (a direct call) keeps working unchanged. No transaction has been sent to the token since it was created: its transaction count is 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount for the recovery: the precompile call forwards all remaining gas (the gas opcode directly before the staticcall) and the scan found no constant, so this is not a fixed-gas row.
- Ruled out: An ERC-1271 path for a holder with code: the code holds no extcodesize or extcodehash and no ERC-1271 magic value, and it never calls the holder's account.
- Ruled out: PQ-15: permit is checked in the same call that uses it, so no party holds a signature and relies on it before an on-chain recheck.
- Ruled out: A closed path: permit is callable today by any holder, nothing disables it, and the code holds no owner function that could.
- Ruled out: Real recoveries: the study's traces and replays record none for this address, and no transaction has reached it since creation.
- Ruled out: In use elsewhere: the scanner lists no copies of this code and no dependents, so this address alone runs it.

### Questions

- Which addresses received the minted supply, so who holds BIT today, shows only in event logs, which this review does not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
