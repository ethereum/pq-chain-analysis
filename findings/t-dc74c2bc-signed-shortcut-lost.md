---
id: t-dc74c2bc-signed-shortcut-lost
format: 2
title: Holders of token T lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154'
  name: T
  code: bytecode
  code_url: https://etherscan.io/address/0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: call approve directly instead of signing a permit once your account takes real code.'
evidence_level: bytecode
checks:
- id: name
  call: '0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154'
  fn: name()(string)
  args: []
  is: T
  says: the token's name read on chain is T
  for:
  - name
- id: symbol
  call: '0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154'
  fn: symbol()(string)
  args: []
  is: T
  says: the token's symbol read on chain is T
  for:
  - what
- id: permit-sel
  selector: '0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the standard permit function
  for:
  - notes
- id: permit-ok
  call: '0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b200e6c228d0dca10990b5af1d8a575afa06234fd974dec42fe75bbc3f9d1aa397b6a1699b10c814aeca8a77823546701cdbfd19e9ec308de9b1806267a70f71d'
  is: 0x
  says: a permit with a valid ECDSA signature by the holder's own key succeeds at the block
  for:
  - what
- id: permit-bad
  call: '0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154'
  data: '0xd505accf00000000000000000000000001e5c449f4df72bcac3d4681e4699c838d856c8e000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b200e6c228d0dca10990b5af1d8a575afa06234fd974dec42fe75bbc3f9d1aa397b6a1699b10c814aeca8a77823546701cdbfd19e9ec308de9b1806267a70f71d'
  reverts_with: INVALID_SIGNER
  says: 'the same signature for another holder is refused: the recovered address must equal the holder'
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: the code holds the INVALID_SIGNER revert of the permit check
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1'
  from: '0x01e5c449f4df72bcac3d4681e4699c838d856c8e'
  is: 'true'
  says: a holder can set an allowance by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: holder-bal
  call: '0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01e5c449f4df72bcac3d4681e4699c838d856c8e'
  is: '9984653432064'
  says: this holder has 9984653432064 base units of T at the block
  for:
  - what
- id: holder-eoa
  code: '0x01e5c449f4df72bcac3d4681e4699c838d856c8e'
  is: empty
  says: that holder is an account without code, so it can sign a permit
  for:
  - what
- id: deadline
  bytecode: '0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154'
  has: 5045524d49545f444541444c494e455f45585049524544
  says: the code holds the PERMIT_DEADLINE_EXPIRED revert of the permit deadline guard
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dc74c2bc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks pass: permit-ok succeeds, permit-bad reverts INVALID_SIGNER, no 1271 selector, approve-direct returns true; a codeless holder with balance shows the path live"
  claims: "d8a341a82c60dc35383fc25f70e0b35ad923536afa11df6ce9c28ae6d8742573"
related: []
---

## What happens

Token T's permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; calling approve directly still works. Permit is live: it accepts a valid signature at the block, and an account without code holds T.

## Evidence

- The [contract's code](https://etherscan.io/address/0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154#code) rejects a permit whose signature recovers to another address (INVALID_SIGNER).
- The [contract's code](https://etherscan.io/address/0xdc74c2bc7e93b6aa19ca845e3de3ba1e42a73154#code) never asks a holder through ERC-1271, and approve is open to any holder.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) reverts with PERMIT_DEADLINE_EXPIRED when the deadline is past, builds the EIP-712 digest with the holder's nonce, recovers the signer with ecrecover and requires a nonzero address equal to the holder, else INVALID_SIGNER; it then writes the allowance and emits Approval. A permit signed by a fresh key for its own address passes at the block; the same signature for another holder reverts with INVALID_SIGNER. approve sets the caller's allowance without a signature and returns true for a holder at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the code has no call with the isValidSignature selector 0x1626ba7e.
- Ruled out: a dormant path: an account with no code holds 9984653432064 base units of T at the block, and a valid permit passes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
