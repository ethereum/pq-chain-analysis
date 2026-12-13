---
id: contract-525bfb86-rotate-signer-before-migrating
format: 2
title: Bet contract stops taking signed bets if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks while the signer key is plain; if its account takes real code, new bets stop until
  the owner rotates it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  code: bytecode
  code_url: https://etherscan.io/address/0x525bfb8681226bd69ee2191d38389e46f6cd126c#code
  copies: 3
  family: 8217ceb11663a55e0ad62c78f7d418d1
  upgradeable: 'no'
  admin: '0x8bda3a914908cf9d93451370fb0471cf6aa98cc7'
value:
  usd: 90
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Rotate before migrating: from the owner account, store a fresh signer key before the signer''s account
  takes real code.'
evidence_level: bytecode
checks:
- id: signer-key
  call: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  fn: secretSigner()(address)
  is: '0xd2c79a489d6732e5fa4ae55094dd52beba3ae59c'
  says: the one key the signed paths must recover to, today a plain account address
  for:
  - what
- id: key-slot
  storage: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  slot: '0x0e'
  is: '0x000000000000000000000000d2c79a489d6732e5fa4ae55094dd52beba3ae59c'
  says: the key sits in one plain storage slot, so a function can replace it
  for:
  - notes
- id: ecdsa-match
  bytecode: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  has: '0x51600e54600160a060020a03908116911614'
  says: the runtime code loads the stored key (slot 14) and compares it with a recovered signature address
  for:
  - evidence-1
  - what
- id: rotate
  call: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  fn: setSecretSigner(address)()
  args:
  - '0xd2c79a489d6732e5fa4ae55094dd52beba3ae59c'
  from: '0x8bda3a914908cf9d93451370fb0471cf6aa98cc7'
  is: 0x
  says: 'the owner can store the signer key: the simulation from the owner account succeeds'
  for:
  - action
  - justification
  - what
- id: rotate-gate
  call: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  fn: setSecretSigner(address)()
  args:
  - '0xd2c79a489d6732e5fa4ae55094dd52beba3ae59c'
  from: '0x00000000000000000000000000000000000000d2'
  reverts: true
  says: 'only the owner can replace the key: the same call from another account reverts'
  for:
  - notes
- id: owner
  call: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  fn: owner()(address)
  is: '0x8bda3a914908cf9d93451370fb0471cf6aa98cc7'
  says: the account that may rotate the key, the deployer's
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x8bda3a914908cf9d93451370fb0471cf6aa98cc7'
  is: empty
  says: the owner is an ordinary account that can send the rotation transaction
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0xd2c79a489d6732e5fa4ae55094dd52beba3ae59c'
  is: empty
  says: the signer key's account holds no code today, so the signed path still works
  for:
  - what
- id: erc1271-final
  selector: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks an account through the final ERC-1271 interface
  for:
  - notes
- id: erc1271-legacy
  selector: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy one
  for:
  - notes
- id: place-tx
  tx: '0xc973d258eb8005f3677e919e0d5abe3f09f9083fc7950b610bb01e9abbe71dc3'
  to: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  ok: true
  says: a player's signed bet through the token path, in real use
  for:
  - evidence-2
- id: settle-tx
  tx: '0x7d8a4163c8e2a7dc5a350e038004259b114337caddcdd6b9603544d5f2ffc9ce'
  to: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  ok: true
  says: the settlement of a bet, a direct call to the contract
  for:
  - evidence-3
- id: locked
  call: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  fn: lockedInBets()(uint256)
  is: 0
  says: nothing is locked for active bets
  for:
  - what
- id: jackpot
  call: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  fn: jackpotSize()(uint256)
  is: 0
  says: the jackpot counter is zero
  for:
  - what
- id: all-gas
  bytecode: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  has: '0x865af1'
  says: the recovery is called with all remaining gas, not a fixed amount
  for:
  - notes
- id: bet-state
  bytecode: '0x525bfb8681226bd69ee2191d38389e46f6cd126c'
  has: '0x4265742073686f756c6420626520696e20616e20276163746976652720737461'
  says: the code carries the Dice2Win family's settlement state message
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-525bfb86, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Dice2Win-family dice contract: both signed bet paths recover with all-gas ecrecover
    and revert unless the result equals slot 14''s key, which only the owner (live EOA) can rotate via setSecretSigner
    (simulated from the owner: succeeds; from any other account: reverts); no ERC-1271 selector exists. PQ-17 migration
    notice, INFORMATIONAL: bets stop only if the signer''s account takes real code. Re-rated from LOW. The card
    is a candidate on unverified bytecode, states the dormant state (lockedInBets and jackpotSize read zero, last
    use January 2019), and leaves the owner-set uint8''s meaning as an open question. Card check accepted (verify.json).'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md settles every claim: both bet paths recover with all-gas ecrecover against slot 14's key, only the owner can rotate it, and no ERC-1271 selector exists."
  claims: "a16ed09a024f673a5da4257bfdd33d5230a6b475f671a123965e9b7fbaf15234"
related: []
---

## What happens

Bets open only when a signature recovers to the stored key. If that key's account takes real code, the signature check fails and no new bet opens until the owner stores another key; an EIP-7702 delegation still recovers. No bet is open: the locked-bet and jackpot counters read zero.

## Evidence

- The [unverified code](https://etherscan.io/address/0x525bfb8681226bd69ee2191d38389e46f6cd126c#code) compares each ecrecover result with the stored signer key.
- A [player's bet](https://etherscan.io/tx/0xc973d258eb8005f3677e919e0d5abe3f09f9083fc7950b610bb01e9abbe71dc3) reached the contract through the signed path.
- Its [settlement](https://etherscan.io/tx/0x7d8a4163c8e2a7dc5a350e038004259b114337caddcdd6b9603544d5f2ffc9ce) was a direct call to the contract.

## Reviewer notes

### Mechanism

Both signed bet paths (one takes ether, one pulls a token the contract has been given) recover a signature with ecrecover, forwarding all remaining gas, and revert unless the recovered address equals the address stored at slot 14; on a match they record the bet against the player and take the stake. The compare pattern appears twice, once per path. setSecretSigner writes a new address to slot 14, guarded only by a check that the caller equals the address at slot 10: a simulation from the owner account succeeds, from any other account it reverts. Settlement is a separate direct call with no recovery in it; its recorded calls came from the key's own account (read on the explorer). The code is unverified; its settlement state message matches the open-source Dice2Win dice contract, a family that was widely copied. The key's recoveries in the study's records end at block 7,054,735 and its settlement came a block later (January 2019); nothing has called the contract in the 90 days to this block. An owner function also sets a uint8 the signed paths compare the bet against (100 at this block); what it means is not established.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for a signer whose account has code: neither the final nor the legacy isValidSignature selector appears in the code, so nothing asks the account itself; the rotation notice is the whole story.
- Ruled out: A fixed-gas recovery beside this notice: both recoveries forward all remaining gas to the precompile, so no sender-gas-limits finding applies here.
- Ruled out: A 7702 delegation breaking the path: a delegation is not real code, ecrecover still recovers the account, and the signed path keeps working while the key stays a plain key.
- Ruled out: A dead or absent owner: owner() reads the deployer account, an ordinary account with no code, and the rotation simulation from it succeeds.
- Ruled out: Funds stuck if the signer migrates: no bet is open (both counters read zero), settlement needs no signature, and the owner also holds plain transfer paths to move ether out, so the impact is liveness only.
- Ruled out: Other copies of this code: two more addresses run it; their keys, state and holdings are their own and are judged on their own rows.
- Ruled out: A team or operator: no verified source, no explorer tag and no project naming was found for this deployment, so the card names no team.

### Questions

- What the owner-set uint8 that the signed bet paths compare the bet against (100 at this block) means - a cap or an on/off setting - is not established from the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
