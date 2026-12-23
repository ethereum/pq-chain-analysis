---
id: contract-49f434d5-signed-shortcut-lost
format: 2
title: Operator cannot collect a user's signed payment once its account has real code
status: confirmed
severity: INFORMATIONAL
justification: The user keeps its tokens and can pay by a direct transfer; only the operator's signed collection stops.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x49f434d5cecbeebbc5d58e411204a023bcc2a199'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/dba84f338a882f2303648996ccaf76849d58dc23955709d3a84b9e71b30c1191.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x41768688d1d3da4ffec235c9926dcf4131778205'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Take a direct transfer from users whose accounts have real code, or call the user's own wallet first so that it can vouch.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a210-3acf-7082-a3ac-ff1637665208, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The owner's call passes the signature check with a test signature and fails as another signer; the user's call is refused, no ERC-1271 path, and a direct USDT transfer passes with code at the user."
  claims: "d9329ea8a22f69516bcfc4db7882afc5dcd3182c9129c24b80549c078fc4ccd5"
related: []
checks:
- id: signed
  call: '0x49f434d5cecbeebbc5d58e411204a023bcc2a199'
  data: '0x04104abd0000000000000000000000006b928c6db94c921ed46ebf4a0d4dd1e3153335f0000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c8706cddd474849825da1b146fe3d4cede2e38a996ebc8bf0858032eead9542e524b25d65d7c456f87bfe7342bc8778bfd9c364821d07883ed6bf610fceb582d3'
  reverts_with: no balance
  from: '0x41768688d1d3da4ffec235c9926dcf4131778205'
  says: a valid signature by a test account passes the signature check and stops only at its empty balance
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0x49f434d5cecbeebbc5d58e411204a023bcc2a199'
  data: '0x04104abd0000000000000000000000006b928c6db94c921ed46ebf4a0d4dd1e3153335f0000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c8706cdd0474849825da1b146fe3d4cede2e38a996ebc8bf0858032eead9542e524b25d65d7c456f87bfe7342bc8778bfd9c364821d07883ed6bf610fceb582d3'
  reverts: true
  from: '0x41768688d1d3da4ffec235c9926dcf4131778205'
  says: with one digit of the signature changed the call is refused as another signer
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: user-sends
  call: '0x49f434d5cecbeebbc5d58e411204a023bcc2a199'
  data: '0x04104abd0000000000000000000000006b928c6db94c921ed46ebf4a0d4dd1e3153335f0000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c8706cddd474849825da1b146fe3d4cede2e38a996ebc8bf0858032eead9542e524b25d65d7c456f87bfe7342bc8778bfd9c364821d07883ed6bf610fceb582d3'
  reverts_with: not owner
  from: '0x6b928c6db94c921ed46ebf4a0d4dd1e3153335f0'
  says: the same call is refused when the user sends it
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x49f434d5cecbeebbc5d58e411204a023bcc2a199'
  fn: owner()(address)
  is: '0x41768688d1d3da4ffec235c9926dcf4131778205'
  says: the account that may send it
  for:
  - what
  - evidence-2
  - notes
- id: treasury
  call: '0x49f434d5cecbeebbc5d58e411204a023bcc2a199'
  fn: treasury()(address)
  is: '0x41768688d1d3da4ffec235c9926dcf4131778205'
  says: the address that receives the tokens
  for:
  - what
  - notes
- id: direct
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0xa9059cbb00000000000000000000000041768688d1d3da4ffec235c9926dcf413177820500000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x6b928c6db94c921ed46ebf4a0d4dd1e3153335f0'
  override:
    '0x6b928c6db94c921ed46ebf4a0d4dd1e3153335f0':
      code: '0x60006000f3'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x6d15cd42ac824f4edc45ea471102674efbda2c4b5b3bf05e324ca35fda45add1': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  is: '0x'
  says: a direct USDT transfer from the user to the treasury passes with code at the user and a token balance
  for:
  - what
  - justification
  - action
- id: no-1271
  bytecode: '0x49f434d5cecbeebbc5d58e411204a023bcc2a199'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
  - action
---

## What happens

This contract moves the tokens a user approved to the owner's treasury, on the user's signature. Only the owner can send the call. If the user's account takes real code, the signature is refused unless its own code vouches. The user keeps its tokens and can pay by a direct transfer.

## Evidence

- A [signed call](https://etherscan.io/address/0x49f434d5cecbeebbc5d58e411204a023bcc2a199#code) by the owner passes the signature check; with one digit of the user's signature changed, it is refused. Both were run at the block.
- The [contract](https://etherscan.io/address/0x49f434d5cecbeebbc5d58e411204a023bcc2a199#code) refuses the same call from the user; its [decompiled code](code/dba84f338a882f2303648996ccaf76849d58dc23955709d3a84b9e71b30c1191.sol) lets only the owner send it.

## Reviewer notes

### Mechanism

0x04104abd (user, token, amount, v, r, s) and 0x8e1e761c, its form for several tokens, want the owner as caller ("not owner"), recover the signer of one fixed hash (REQUIRED_HASH behind a constant prefix) with ecrecover and compare it with the user ("signer mismatch"). They then move the user's approved tokens to the treasury.

### Checks

- eth_getCode at block 26,680,000: 5,684 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,680,000: 0x41768688d1d3da4ffec235c9926dcf4131778205
- Sourcify and Routescan for 0x49f434d5cecbeebbc5d58e411204a023bcc2a199: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Two calls were sent, both reverted with "signer mismatch": the prefix in the code is itself a hash, so a wallet's normal message signature does not match. The check above signs the digest the code builds.
- The direct way to the same end is the user's own token transfer.
- Ruled out: an ERC-1271 path; a lock, since the contract keeps no tokens of the user.
- Its whole history (Xatu canonical_execution_transaction, to block 26,692,031) has the signed function called only from the owner 0x41768688d1d3da4ffec235c9926dcf4131778205; both calls reverted.
- The user's direct USDT transfer to the treasury passes with code set at the user and a token balance (check direct).
- The signed path is live at the block: the owner is set and sends it; no pause or end exists.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4768, a second reading of the rows #4674 set aside: every signed function, its caller gate, and calls at the block. Filed on the lead's ruling of 2026-12-23 on #4768: a refused signature leaves the signer its tokens and a direct way to pay, so the card gives no unfixed reason.
- 2026-12-23: confirmed for #4791: the whole history has only the operator sending the signed call; the user's direct transfer passes with code at the user (check direct); no unfixed reason.
