---
id: tickets-9e385efb-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose the permit shortcut
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  name: Tickets
  code: verified
  code_url: https://etherscan.io/address/0x9e385efbebf873219b4b7ed0a2966984dd9a9998#code
  copies: 2
  family: 0a1f3d50eaadd7560b16e4252ecb48a3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bca13d46fc37b2dfd55b2842be68802211ada0a5348251206de6ff6bde48ba5e5360c37298de156fa50f0da6d3aa0ee19235cc673165837253cc0921228d2db1c'
  from: '0x0000000000000000000000000000000000005678'
  is: 0x
  says: a permit signed for the named owner succeeds at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong
  call: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  data: '0xd505accf000000000000000000000000de168414f42d94453fdef395260b383e218ede04000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bca13d46fc37b2dfd55b2842be68802211ada0a5348251206de6ff6bde48ba5e5360c37298de156fa50f0da6d3aa0ee19235cc673165837253cc0921228d2db1c'
  from: '0x0000000000000000000000000000000000005678'
  reverts_with: '0x4b800e46'
  says: a signature naming another owner reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - 1
  from: '0xde168414f42d94453fdef395260b383e218ede04'
  is: true
  says: the holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: total supply at the block is 1,000,000,000 tokens
  for:
  - evidence-2
  - what
- id: balance
  call: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde168414f42d94453fdef395260b383e218ede04'
  is: '1000000000000000000000000000'
  says: the holder account holds the whole supply at the block
  for:
  - evidence-2
  - what
- id: deployer-code
  code: '0xde168414f42d94453fdef395260b383e218ede04'
  is: empty
  says: the account holding the whole supply has no code
  for:
  - evidence-2
  - what
- id: deployer-nonce
  nonce: '0xde168414f42d94453fdef395260b383e218ede04'
  min: 1
  says: the holder account is live and has sent transactions
  for:
  - notes
- id: name
  call: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  fn: name()(string)
  is: Tickets
  says: the token's name at the block is Tickets
  for:
  - name
- id: symbol
  call: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  fn: symbol()(string)
  is: TIX
  says: the token's symbol at the block is TIX
  for:
  - name
- id: no-1271
  bytecode: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-owner
  selector: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  fn: owner()
  absent: true
  says: the runtime code has no owner function
  for:
  - notes
- id: no-pause
  selector: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  fn: pause()
  absent: true
  says: the runtime code has no pause function
  for:
  - notes
- id: no-upgrade
  selector: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - notes
- id: transfer-log
  logs: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no Transfer event of this token in the last 2,000 blocks
  for:
  - notes
- id: copy-name
  call: '0x9f8481cff242dda74b4f0a46b2a0addd40830d38'
  fn: name()(string)
  is: Tickets
  says: the other address with the same code has the same name
  for:
  - notes
- id: copy-symbol
  call: '0x9f8481cff242dda74b4f0a46b2a0addd40830d38'
  fn: symbol()(string)
  is: TIX
  says: the other address with the same code has the same symbol
  for:
  - notes
- id: copy-supply
  call: '0x9f8481cff242dda74b4f0a46b2a0addd40830d38'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the other address with the same code has the same total supply
  for:
  - notes
- id: copy-balance
  call: '0x9f8481cff242dda74b4f0a46b2a0addd40830d38'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde168414f42d94453fdef395260b383e218ede04'
  is: '1000000000000000000000000000'
  says: the same plain account holds the whole supply of the other address
  for:
  - notes
- id: copy-transfer-log
  logs: '0x9f8481cff242dda74b4f0a46b2a0addd40830d38'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no Transfer event of the other address in the last 2,000 blocks
  for:
  - notes
- id: permit-present
  selector: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - evidence-1
  - what
- id: approve-present
  selector: '0x9e385efbebf873219b4b7ed0a2966984dd9a9998'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve function
  for:
  - evidence-2
  - what
- id: eip-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change''s text: a recovery answers only for an account with no code or a 7702 delegation'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9e385efb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts/header: the card names the contract VeloxCoin, but the deployed token''s name() is Tickets,
    symbol() is TIX and its EIP-712 domain name is Tickets; the verified source constructor sets VeloxCoin/VLX,
    so it is only a partial match and the header should name the token Tickets (TIX) or state the source mismatch.
    (the card was edited after this answer)'
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address runs an ERC-20 token with permit (name Tickets, symbol TIX, supply 1e27 all held
    by the plain account 0xde1684...): a permit built for a fresh key succeeds at the block and a signature naming
    another owner reverts with ERC2612InvalidSigner; approve sets the caller''s own allowance with no signature;
    the runtime code has no ERC-1271 selector and no owner, pause or upgrade function. A holder whose account takes
    real code loses permit; an EIP-7702 delegation keeps working. Migration notice, PQ-19, INFORMATIONAL (the study''s
    LOW is replaced); the card is a candidate because the verified source fetched for the address is VeloxCoin (constructor
    sets VeloxCoin/VLX) while the runtime code contains and returns Tickets/TIX, so the card rests on runtime bytecode
    and calls (evidence_level bytecode), not that source. Refuter objection resolved: the header name is now Tickets
    with the name and symbol calls as checks, and the source mismatch is stated in the notes. The other same-code
    address 0x9f8481cf... has the same name, symbol, supply and holder; both are dormant, so the card is about this
    address alone.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Calls settle it: a built permit succeeds for the named owner and reverts for another, approve returns true, no ERC-1271 selector; the card notes the source mismatch (VeloxCoin vs Tickets)."
  claims: "ec805cd7e17496c95f33d5ef01c4a4096b6d2d3dd74eac7bf6f23187c0635220"
related: []
---

## What happens

This ERC-20 token approves a spender by permit when an ECDSA signature recovers to the named owner. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. At the block the whole supply sits in one plain account.

## Evidence

- [permit](https://etherscan.io/address/0x9e385efbebf873219b4b7ed0a2966984dd9a9998#code) accepts a signature built for the named owner and reverts with ERC2612InvalidSigner for another owner; no ERC-1271 selector is in the code.
- [approve](https://etherscan.io/address/0x9e385efbebf873219b4b7ed0a2966984dd9a9998#code) sets the caller's own allowance with no signature; the whole supply sits in one plain account.

## Reviewer notes

### Mechanism

The runtime code at the block is 4,058 bytes and exposes name, symbol, totalSupply, balanceOf, approve, permit, nonces and DOMAIN_SEPARATOR. A permit call built for a fresh key at the block succeeds, and the same call with another owner named reverts with ERC2612InvalidSigner; approve returns true for the holder. The runtime code has no ERC-1271 selector and no owner, pause or upgrade function. The verified source fetched for this address is VeloxCoin, whose constructor sets VeloxCoin/VLX, but the runtime code contains and returns name Tickets and symbol TIX, so this card rests on the runtime code and the calls, not that source. Under EIP-8151 a recovered account with real code returns nothing, so permit reverts for that holder; an EIP-7702 delegation still recovers. At block 26,438,999 totalSupply is 1e27, all held by the plain account 0xde168414f42d94453fdef395260b383e218ede04; the other address with the same code, 0x9f8481cff242dda74b4f0a46b2a0addd40830d38, has the same name, symbol, supply and holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-first route: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and a permit naming another owner reverts.
- Ruled out: a stored key or own-funds exit: the recovered address must equal the owner named in the call, and that owner can call approve directly, so this is the signed-shortcut notice.
- Ruled out: a closed or paused path: the code has no owner, pause or upgrade function, and a built permit succeeds at the block.
- Ruled out: this address being an idle copy while another is in use: the other address with the same code, 0x9f8481cff242dda74b4f0a46b2a0addd40830d38, has the same name, symbol and supply, its whole supply is held by the same plain account, and no Transfer event of either token appears in the last 2,000 blocks; both are dormant, so this card is about this address alone.
- Ruled out: the verified source: it is VeloxCoin, whose constructor sets VeloxCoin/VLX, while the runtime code contains and returns Tickets/TIX; the card therefore uses the runtime code and calls only.
- Ruled out: the family header: 2 addresses run this code (row fact).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
