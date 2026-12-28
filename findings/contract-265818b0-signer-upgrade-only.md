---
id: contract-265818b0-signer-upgrade-only
format: 2
title: The game's stored operator key can be replaced only by a code upgrade
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, players lose the signed step and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x265818b054e8413bab870e0ce0d8ab68400cf0f9'
  code: bytecode
  code_url: https://etherscan.io/address/0x265818b054e8413bab870e0ce0d8ab68400cf0f9#code
  proxy_of: '0x4164a3dd96a7dc345829de2acb3f46f9766b4cec'
  copies: 2
  family: 6f2a8681c606d89a21f3518c23987b4e
  upgradeable: 'yes'
  admin: '0x996213ed4099707059b8b5d7489fff23dac9770d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
unfixed: third-party
action: Upgrade the contract to replace the stored operator key before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: pay-out
  tx: "0x2d82809ad5000eea89bd399e22903c4fbf138fd83e1fe38fe88da6ff2a668553"
  to: "0x265818b054e8413bab870e0ce0d8ab68400cf0f9"
  ok: true
  says: "withdrawFor paid a player's 0.0054 ETH balance; the call carries only the player's address"
  for:
  - notes
- id: withdraw-sel
  selector: "0x4164a3dd96a7dc345829de2acb3f46f9766b4cec"
  fn: "withdraw()"
  says: "a player can also take its own balance out by a direct call"
  for:
  - notes
- id: impl-slot
  storage: '0x265818b054e8413bab870e0ce0d8ab68400cf0f9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 373328749328668377057286996221965718594876296428
  says: the proxy's implementation slot holds the code reviewed here
  for:
  - notes
- id: proxy-code
  code: '0x265818b054e8413bab870e0ce0d8ab68400cf0f9'
  is: contract
  bytes: 130
  says: the address in use is a contract of 130 bytes (the proxy)
  for:
  - notes
- id: impl-code
  code: '0x4164a3dd96a7dc345829de2acb3f46f9766b4cec'
  is: contract
  bytes: 13228
  says: the implementation behind the proxy is a contract of 13,228 bytes
  for:
  - notes
- id: opsigner
  call: '0x265818b054e8413bab870e0ce0d8ab68400cf0f9'
  fn: operatorSigner()(address)
  is: '0x54a600649c2906f7bb0d52e74818ce025afd9a30'
  says: the one operator address the contract's getter returns
  for:
  - evidence-1
  - what
- id: opslot
  storage: '0x265818b054e8413bab870e0ce0d8ab68400cf0f9'
  slot: '0x03'
  is: 123713838768119779432006587575684976922064605294592
  says: storage slot 3 holds that operator address above a zero flag byte
  for:
  - notes
- id: compare
  bytecode: '0x4164a3dd96a7dc345829de2acb3f46f9766b4cec'
  has: '0x60035460081c6001600160a01b031614'
  says: the code loads slot 3, shifts out the flag byte and compares the result with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x4164a3dd96a7dc345829de2acb3f46f9766b4cec'
  has: '0x5f8080529060809060015afa'
  says: the signature precompile is called with the call's whole remaining gas, not a fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: pause-store
  bytecode: '0x4164a3dd96a7dc345829de2acb3f46f9766b4cec'
  has: '0x600160ff196003541617600355'
  says: the owner's pause function stores to slot 3 keeping every byte except the flag byte
  for:
  - justification
  - what
- id: unpause-store
  bytecode: '0x4164a3dd96a7dc345829de2acb3f46f9766b4cec'
  has: '0x60ff1916600355'
  says: unpause stores to slot 3 the same way, keeping the operator address bytes
  for:
  - justification
  - what
- id: no-erc1271
  bytecode: '0x4164a3dd96a7dc345829de2acb3f46f9766b4cec'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector appears nowhere in the runtime code
  for:
  - notes
- id: no-erc1271-old
  bytecode: '0x4164a3dd96a7dc345829de2acb3f46f9766b4cec'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 selector appears nowhere either
  for:
  - notes
- id: owner-call
  call: '0x265818b054e8413bab870e0ce0d8ab68400cf0f9'
  fn: owner()(address)
  is: '0x996213ed4099707059b8b5d7489fff23dac9770d'
  says: the owner who alone can upgrade the code
  for:
  - action
- id: owner-nonce
  nonce: '0x996213ed4099707059b8b5d7489fff23dac9770d'
  min: 100
  says: the owner is an active EOA, over 100 transactions
  for:
  - notes
- id: upg-sel
  selector: '0x4164a3dd96a7dc345829de2acb3f46f9766b4cec'
  fn: upgradeToAndCall(address,bytes)
  says: the code has the UUPS upgrade function
  for:
  - action
  - justification
  - what
- id: upg-tx
  tx: '0xa81c08f9a290b7aa8c837102ce6e243532c95184e8e5e6f90a11bf015eed4624'
  to: '0x265818b054e8413bab870e0ce0d8ab68400cf0f9'
  ok: true
  says: the owner's latest upgrade of this proxy, to the current implementation, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x265818b054e8413bab870e0ce0d8ab68400cf0f9'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: signer-nonce
  nonce: '0x54a600649c2906f7bb0d52e74818ce025afd9a30'
  is: 0
  says: the operator key's account has never sent a transaction
  for:
  - notes
- id: paused-false
  call: '0x265818b054e8413bab870e0ce0d8ab68400cf0f9'
  fn: paused()(bool)
  is: false
  says: the game is not paused at the block
  for:
  - notes
- id: season-id
  call: '0x265818b054e8413bab870e0ce0d8ab68400cf0f9'
  fn: currentSeasonId()(uint256)
  is: 2
  says: a second season is the current one, so the game is live
  for:
  - what
- id: "who-sends"
  tx: "0xf68f4dd98e60473b3f0ab449cad7ed6ff0abde8f4d1008806a6c4cb8f3f59868"
  to: "0x265818b054e8413bab870e0ce0d8ab68400cf0f9"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-265818b0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A season-based game contract (unverified 13,228-byte implementation behind an ERC-1967 proxy):
    the operator-signed call''s signature is recovered with the precompile at the call''s whole remaining gas and
    compared with one stored operator key (operatorSigner(), slot 3 bits 8-167), which no function can replace -
    pause and unpause are the only stores to that slot and both keep the address bytes, and the compare is entered
    from one place only. PQ-17 migration notice, INFORMATIONAL (the row was LOW), kept a candidate by its bytecode
    evidence with the refuter''s re-run as the second check: once the operator account takes real code, its signed
    call reverts until the owner''s UUPS upgrade installs a new key; the owner (an EOA with 104 transactions) has
    upgraded the proxy at least three times, so the upgrade path is live and the action is actionable. A second
    signed function verifies against an address the call names (a player''s key), a different pattern named in ruled_out.
    The two open questions (what the operator-signed function does in the game, and who holds the operator key -
    its account never sent a transaction) keep the card a candidate honestly. Refuter agreed with no objections
    (disassembling the full implementation); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the proxy's implementation slot names the 13,228-byte implementation whose code the checks read (re-read), operatorSigner() returns the address stored at slot 3 above a zero flag byte, the compare block loads slot 3, shifts out the flag byte and compares with the recovered address (bytecode pattern re-read), the precompile call is fed the whole remaining gas (not PQ-14), pause and unpause are the only stores to slot 3 and both keep the address bytes, and no other store writes that slot - so no function replaces the key, exactly the upgrade-only shape. The ERC-1271 selector is absent, and the second signed function verifies against an address the call names (a player's key), correctly named as a different pattern in ruled_out. The owner (an EOA with 104 transactions) has upgraded the proxy at least three times, most recently to this implementation, so the upgrade path is live and the action is actionable. The two open questions (what the operator-signed function does in the game, and who holds the operator key - the account never sent a transaction) keep the card a candidate honestly. INFORMATIONAL fits; nothing is locked. No other card covers this address."
  claims: "5ae453b5973249bd9eb579fb7dbeebe1afbcc16bf97e1beb7f7a9ae691cfabd7"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: stakes sit in the player's balance and leave by withdraw (a real withdrawFor ran), prizes by Merkle proof; the signer has no setter, so only the owner's upgrade replaces it."
  claims: "6c979bc4a2c4961561d4763d31104919c7ea6d2142828078917ea1f061f82ba0"
related: []
---

## What happens

This contract runs an on-chain game in seasons. A player's step needs an ECDSA signature from one stored operator address that no function replaces. If that account takes real code, the step reverts until the owner upgrades the code, and players can't make it vouch.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x4164a3dd96a7dc345829de2acb3f46f9766b4cec) recovers each signature with ecrecover and requires the result to equal its stored operatorSigner
- The owner last replaced the code behind this proxy in November 2026: [the upgrade transaction](https://etherscan.io/tx/0xa81c08f9a290b7aa8c837102ce6e243532c95184e8e5e6f90a11bf015eed4624)

## Reviewer notes

### Mechanism

The proxy delegates to implementation 0x4164a3dd96a7dc345829de2acb3f46f9766b4cec, 13,228 bytes of runtime code with no verified source anywhere. Its functions cover staking, prize claims, games and seasons, player sessions, a treasury, pause, ownership and the UUPS upgrade. operatorSigner() (0xf92e6492) returns storage slot 3 shifted right by 8: 0x54a600649c2906f7bb0d52e74818ce025afd9a30; byte 0 of that slot is the pause flag. One function (selector 0xfa3184df) hashes its arguments with the chain id and this address, parses a 65-byte (v,r,s) signature, recovers with the precompile at the call's whole remaining gas, and requires the recovered address to equal the address stored at slot 3 above its flag byte; on mismatch the caller reverts with BadSignature, on success it writes packed game state. pause() and unpause() (owner-only) are the only functions that store to slot 3, and both keep every byte except the flag byte; every other store writes another slot, and the current code has no initializer. That compare is entered from one place only, so no second function checks the operator key. A second signed function (0xa377bf54) verifies an EIP-191 signature against an address the call names, a player's own key. owner() is 0x996213ed4099707059b8b5d7489fff23dac9770d, an EOA with 104 transactions, which has upgraded this proxy at least three times, most recently to the current implementation. Amended text: players need the key's signature and lose the signed step when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Ruled out: A second operator-signed path: the compare is reached from one place; the other signed function verifies a signature the call names an address for (a player's own), a different pattern and row.
- Ruled out: Not in use: the owner upgraded the proxy to the current implementation days before the block and a season is running (the counter stands at 2).
- Ruled out: Funds locked: the address holds no ETH at the block (a balance check).
- Whose money: the signed step (0xfa3184df) opens a game and takes its stake from the player's balance in the same call. A refused step leaves the balance, and withdraw or withdrawFor pays it out unsigned. Joining, playing, the timeout, the prize claim (a Merkle proof) take no operator signature. All five games were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
- 2026-12-28: census reading: the money paths were read: stakes and winnings leave without the operator's signature (#6059).
