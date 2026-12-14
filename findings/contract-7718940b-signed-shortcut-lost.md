---
id: contract-7718940b-signed-shortcut-lost
format: 2
title: TUSD payers whose accounts take real code lose the signed payment path
status: candidate
severity: INFORMATIONAL
justification: A payer loses only the signed way to pay, and only by moving the account to real code; a direct transfer
  keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7718940ba845463bf6dd12c36817231de2e8dcc1'
  code: bytecode
  code_url: https://etherscan.io/address/0x7718940ba845463bf6dd12c36817231de2e8dcc1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Pay with a direct transfer from the paying account before it takes real code; an EIP-7702 delegation keeps
  the signed path.
evidence_level: bytecode
checks:
- id: rwa-selector
  selector: '0x7718940ba845463bf6dd12c36817231de2e8dcc1'
  fn: receiveWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the code has the signed receiveWithAuthorization function
  for:
  - evidence-1
  - justification
  - what
- id: transfer-selector
  selector: '0x7718940ba845463bf6dd12c36817231de2e8dcc1'
  fn: transfer(address,uint256)
  says: the code has the direct transfer function
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x7718940ba845463bf6dd12c36817231de2e8dcc1'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x7718940ba845463bf6dd12c36817231de2e8dcc1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: sig-ok
  call: '0x7718940ba845463bf6dd12c36817231de2e8dcc1'
  data: '0xef55bec60000000000000000000000009940bde9ad56a992929259699c792af3bb5ec2770000000000000000000000005ecf7b9705e02c51a6cc7634beba3067e972a11b00000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000000000000000000000000000000000006af57ab7000000000000000000000000000000000000000000000000000000006af581fbd5315cc80a49adb3bdb5c7fed100a0449b2257e3274a4a7e96349bc7580f55aa000000000000000000000000000000000000000000000000000000000000001c93eedeffbc36e5b1104d2fe8a5ea4a3d64f03cd519db9a682abad191e48eb968527e66b806a8492e632d36fabda43f0151f5d77e9340893821293255aa8ab48d'
  from: '0x5ecf7b9705e02C51A6Cc7634BeBa3067e972a11b'
  at: 26397713
  is: 0x
  says: the payer's signature for the payment verifies when the payee contract replays the signed call at the transaction's
    block
  for:
  - evidence-2
  - what
- id: sig-bad
  call: '0x7718940ba845463bf6dd12c36817231de2e8dcc1'
  data: '0xef55bec60000000000000000000000009940bde9ad56a992929259699c792af3bb5ec2770000000000000000000000005ecf7b9705e02c51a6cc7634beba3067e972a11b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006af57ab7000000000000000000000000000000000000000000000000000000006af581fbd5315cc80a49adb3bdb5c7fed100a0449b2257e3274a4a7e96349bc7580f55aa000000000000000000000000000000000000000000000000000000000000001c93eedeffbc36e5b1104d2fe8a5ea4a3d64f03cd519db9a682abad191e48eb968527e66b806a8492e632d36fabda43f0151f5d77e9340893821293255aa8ab48d'
  from: '0x5ecf7b9705e02C51A6Cc7634BeBa3067e972a11b'
  at: 26397713
  reverts_with: signature
  says: 'the same signature with a different value is refused: the call verifies the signature against the payer
    named in the call'
  for:
  - evidence-1
  - justification
  - what
- id: used-nonce
  call: '0x7718940ba845463bf6dd12c36817231de2e8dcc1'
  fn: authorizationState(address,bytes32)(bool)
  args:
  - '0x9940bde9ad56a992929259699c792af3bb5ec277'
  - '0xd5315cc80a49adb3bdb5c7fed100a0449b2257e3274a4a7e96349bc7580f55aa'
  is: true
  says: the nonce that payment consumed is still marked used at the pinned block
  for:
  - evidence-2
  - what
- id: tx1
  tx: '0x57e175f5c32182db5459a7d2e8e331b4f9777cdb2e116c2e56f29a8a3075ed3c'
  to: '0x5ecf7b9705e02C51A6Cc7634BeBa3067e972a11b'
  ok: true
  says: the payment transaction from the payer to the payee contract succeeded
  for:
  - evidence-2
- id: replay-8151
  replay: '0x4807403c0f41339178fa09ba028fa9b9644ba6c686d51702c3bf89ace7e1c062'
  run: eip8151
  ok: true
  says: the recorded payment still succeeds under the change; its payer account has no code
  for:
  - notes
- id: payer-code
  code: '0x9940bde9ad56a992929259699c792af3bb5ec277'
  is: empty
  says: the payer observed at the block holds an account with no code
  for:
  - notes
- id: balance-payer
  call: '0x7718940ba845463bf6dd12c36817231de2e8dcc1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9940bde9ad56a992929259699c792af3bb5ec277'
  is: 992000000
  says: the payer's own balance the signed path moves from
  for:
  - whose
- id: symbol
  call: '0x7718940ba845463bf6dd12c36817231de2e8dcc1'
  fn: symbol()(string)
  is: TUSD
  says: the token's symbol at the address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7718940b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A TUSD-symbol token (unverified 2,093-byte code; the recovered-address comparison is backed by
    a bytecode check and executed probes): receiveWithAuthorization requires the caller to be the payee, the block
    time to sit in the window, an unused payer nonce, and a signature over a fixed DOMAIN_SEPARATOR constant that
    must recover to the payer named in the call, with neither ERC-1271 selector present, while transfer moves the
    caller''s own tokens with no signature - the PQ-19 shape, INFORMATIONAL (the row was LOW), kept a candidate
    by its bytecode evidence with the refuter''s re-run as the second check: a payer whose account takes real code
    loses the signed path while a direct transfer keeps working; a delegation still counts. The executed probes
    prove the mechanism (the real payments'' inner calls verify at their transaction''s block, other values revert
    ''signature'', the consumed nonces still read used), and the recorded payment replayed under EIP-8151 still
    succeeds, so nothing breaks with nobody acting. mint has no permission check, stated as a fact. The payee routers
    are fee-charging contracts owned by the observed payer; no project is claimed. Refuter agreed with no objections
    (19 attempts, its own from-swap and coded-caller tests); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the token (symbol TUSD re-read, unverified 2,093-byte code as the header states) carries receiveWithAuthorization (selector re-read) which requires the caller to be the payee, the block time between validAfter and validBefore, an unused payer nonce marked under keccak256(abi.encode(payer, 2)), and a signature over a fixed DOMAIN_SEPARATOR constant that must recover to the payer named in the call, with neither ERC-1271 selector present; transfer (selector re-read) moves the caller's own tokens with no signature - the PQ-19 shape: a payer whose account takes real code loses the signed path while a direct transfer keeps working, and an EIP-7702 delegation still counts. The executed probes back the mechanism (the real payments' inner calls verify at their transaction's block, any other value reverts 'signature', the consumed nonces still read used at the pinned block), and the recorded payment replayed under EIP-8151 still succeeds, so nothing breaks with nobody acting - correctly kept out of the notice. The mint function's lack of a permission check is a fact a check can back and the card states it without alarm. INFORMATIONAL fits; whose left unset is honest (the payee routers are fee-charging contracts owned by the observed payer). The card stays a candidate on its bytecode evidence with the refuter's re-run as the second check. No other card covers this address."
  claims: "fd4453695820fe1ef515765ba4b67a2a4043ebb8fdf9f673be1f56e2a4b2e9e3"
related: []
---

## What happens

The token (symbol TUSD) lets a payer pay a contract through an ECDSA-signed receiveWithAuthorization call and move tokens by a direct transfer. A payer whose account takes real code loses the signed path; a direct transfer from that address keeps working, and an EIP-7702 delegation still counts.

## Evidence

- [The signed function](https://etherscan.io/address/0x7718940ba845463bf6dd12c36817231de2e8dcc1#code) recovers the signature and requires the payer named in the call; no ERC-1271 path exists.
- [A real payment](https://etherscan.io/tx/0x57e175f5c32182db5459a7d2e8e331b4f9777cdb2e116c2e56f29a8a3075ed3c) shows a payee contract pulling the payer's tokens through this signed path.

## Reviewer notes

### Mechanism

receiveWithAuthorization (selector 0xef55bec6) first requires the caller to be the payee named in the call (revert "caller must be payee"), then the block time to sit between validAfter and validBefore ("too early", "too late"), then that the payer's nonce is unused (revert "used"). The nonce is marked under keccak256(abi.encode(payer, 2)); the view authorizationState(address,bytes32) (0xe94a0102) reads the same slot. It then builds an EIP-712 digest from a fixed DOMAIN_SEPARATOR (a constant in the code, 0x0b84878001f285bf...) and the authorization fields, and calls ecrecover with all remaining gas; the recovered address must equal the payer named in the call (revert "signature"). It moves the value from the payer's balance to the caller and marks the nonce used. transfer (0xa9059cbb) moves the caller's own tokens with no signature. The dispatcher accepts no value, holds no ERC-1271 selector, and has no pause, owner or allowance: the token's functions are name, symbol, decimals, totalSupply, balanceOf, transfer, version, DOMAIN_SEPARATOR, mint, authorizationState and receiveWithAuthorization. mint(address,uint256) has no permission check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for payers with code: the code holds neither isValidSignature selector, and the recovery is compared only with the payer named in the call.
- Ruled out: a fixed gas amount for the recovery: the code forwards all remaining gas to the precompile, so no fixed-gas finding applies here.
- Ruled out: a break with nobody acting: the recorded payment re-run under the change still succeeds (its payer has no code), so this stays a notice.
- Ruled out: a closed path: the token has no pause and no owner, and the recorded payment still verifies when replayed from the payee contract at the transaction's block.
- Ruled out: a rechecked signature held by another party: the signature is verified in the same call that moves the tokens, and in the observed transactions the payer sends the transaction itself.
- Ruled out: an unused copy or implementation: this address is the token itself, called by real transactions, and the registry reads no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
