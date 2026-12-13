---
id: contract-7348ed38-signed-shortcut-lost
format: 2
title: Signed token transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed transfer is lost; holders keep their tokens and an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8'
  code: bytecode
  code_url: https://etherscan.io/address/0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1713
impact: liveness
action: Tell holders who sign transfers here to send tokens with the token itself once their accounts take real
  code.
evidence_level: executed
checks:
- id: dispatch
  bytecode: '0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8'
  has: 80639885ce7f1461003b5780639b66f40b14610057575b600080fd
  says: the code dispatches only two functions and reverts on any other call
  for:
  - notes
- id: prefix
  bytecode: '0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash is wrapped in the Ethereum Signed Message prefix before recovery
  for:
  - evidence-1
  - what
- id: bad-sig
  bytecode: '0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8'
  has: 4761736c6573735472616e736665723a20626164207369676e6174757265
  says: 'the code holds the revert reason ''GaslessTransfer: bad signature'''
  for:
  - evidence-1
  - what
- id: bad-nonce
  bytecode: '0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8'
  has: 4761736c6573735472616e736665723a20626164206e6f6e6365
  says: 'the code holds the revert reason ''GaslessTransfer: bad nonce'''
  for:
  - what
- id: transferfrom
  bytecode: '0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8'
  has: 6323b872dd
  says: the code pushes the transferFrom selector to move the holder's tokens
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: nonce-used
  call: '0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8'
  data: '0x9b66f40b000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000258b2c53c2b93f111ab008a72a8c5111f4a12c05'
  is: '0x000000000000000000000000000000000000000000000000000000000000004a'
  says: the replayed holder's USDT nonce here is 74, the nonce its signed transfer used
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8'
  is: 0
  says: the contract holds no ETH
  for:
  - what
  - whose
- id: transfer-log
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000258b2c53c2b93f111ab008a72a8c5111f4a12c05'
  - '0x000000000000000000000000ed1f81d5c57abcb707c7c7630a43520d54faba10'
  from: 26410821
  to: 26410821
  count: 1
  says: the signed transfer moved USDT straight from the holder to the recipient
  for:
  - action
  - justification
  - what
  - whose
- id: replay-today
  replay: '0xac86664643531ac0fef17671a724aded171315635c8f7739ef9b2e4743db7759'
  run: today
  ok: true
  says: the real signed transfer succeeds as it ran
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0xac86664643531ac0fef17671a724aded171315635c8f7739ef9b2e4743db7759'
  run: eip8151
  ok: true
  says: it still succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-2
- id: replay-code
  replay: '0xac86664643531ac0fef17671a724aded171315635c8f7739ef9b2e4743db7759'
  run: eip8151_signer_code
  ok: false
  says: it reverts under EIP-8151 when the holder's account has real code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replay-7702
  replay: '0xac86664643531ac0fef17671a724aded171315635c8f7739ef9b2e4743db7759'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds when the holder's account holds an EIP-7702 delegation
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-7348ed38, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified relayer: moves a holder''s approved tokens on that holder''s ECDSA signature (prefixed
    hash, recovered signer must equal from, ecrecover with all gas, no ERC-1271), read from disassembly. Replays:
    succeeds today and under EIP-8151 alone, reverts with real code at the holder, succeeds with a delegation. The
    holder keeps the token''s own transfer. Re-rated LOW to INFORMATIONAL, PQ-19. No team named. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: prefixed recovery must equal from ('bad signature'), then transferFrom; no 1271; live path (dossier replay of a real transfer); token transfer remains"
  claims: "83a4e89c3e8cb27ee185a84579c0f401de3f975fa943e7cd82ffa54ce4c1249d"
related: []
---

## What happens

It moves a holder's approved tokens when the holder signs the token, recipient, amount and next nonce with ECDSA. A holder whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working, and the holder can still move its tokens with the token itself.

## Evidence

- The [contract's code](https://etherscan.io/address/0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8#code) recovers the signer with ECDSA, reverts with "bad signature" unless it is the holder, then calls transferFrom.
- A [real transfer](https://etherscan.io/tx/0xac86664643531ac0fef17671a724aded171315635c8f7739ef9b2e4743db7759) of USDT succeeds today and under the change, and reverts when the holder's account has real code.

## Reviewer notes

### Mechanism

Unverified code with two functions (dispatcher). 0x9885ce7f(token, from, to, amount, nonce, signature) requires nonce == stored nonce[token][from] + 1 ("GaslessTransfer: bad nonce"), hashes abi.encodePacked(token, from, to, amount, nonce), wraps it in the Ethereum Signed Message prefix, recovers with the OpenZeppelin ECDSA routine (precompile called with all gas), and requires the recovered address to equal `from` ("GaslessTransfer: bad signature"). It then stores the nonce, calls token.transferFrom(from, to, amount) through a safe-call helper, and emits an event. 0x9b66f40b(token, user) returns the stored nonce; for the replayed holder on USDT it reads 74 (0x4a), the nonce of the replayed transfer. The contract holds nothing; the tokens move straight from holder to recipient. Under EIP-8151 a holder with real code recovers to nothing, so the require fails; the holder can still transfer the tokens itself through the token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code; the only EXTCODESIZE is in the helper that calls the token.
- Ruled out: a break with nobody migrating: the replay under EIP-8151 alone succeeds, and the precompile is called with all remaining gas, so no gas amount is fixed.
- Ruled out: a replay that bundles other signed steps: the transaction calls this contract once, and USDT's transferFrom checks no signature.
- Ruled out: an owner or upgrade path: the dispatcher has only the two functions and reverts otherwise; the tool reads it as not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
