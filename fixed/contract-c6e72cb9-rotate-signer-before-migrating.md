---
id: contract-c6e72cb9-rotate-signer-before-migrating
format: 2
title: Dice game owner must replace its bet signer before it takes real code
status: candidate
severity: INFORMATIONAL
justification: New bets stop only if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  code: bytecode
  code_url: https://etherscan.io/address/0xc6e72cb925900b1b0a731d2c4d7e082696608a42#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf69753083f111ffe43d0d7855213f82b49327c25'
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner set a new secret signer with setSecretSigner before the current signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: ecdsa-msg
  bytecode: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  has: 4543445341207369676e6174757265206973206e6f742076616c69642e
  says: the code holds the revert reason 'ECDSA signature is not valid.' of the bet signature check
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the signed hash uses the 'Ethereum Signed Message:' prefix of an ECDSA personal signature
  for:
  - what
- id: gasall
  bytecode: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  has: 6000865af1
  says: the recovery call forwards all remaining gas
  for:
  - notes
- id: sel-set
  selector: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  fn: setSecretSigner(address)
  says: the code has setSecretSigner
  for:
  - evidence-1
- id: signer
  call: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  fn: secretSigner()(address)
  is: '0x85cf4b775baa4822003c6ca480daecbf8aec4e45'
  says: the stored secret signer at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x85cf4b775baa4822003c6ca480daecbf8aec4e45'
  is: empty
  says: the secret signer's account has no code at the block
  for:
  - what
- id: set-other
  call: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  fn: setSecretSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: OnlyOwner methods called by non-owner.
  says: only the owner can set the secret signer
  for:
  - evidence-1
  - justification
  - what
- id: set-owner
  call: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  fn: setSecretSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xf69753083f111ffe43d0d7855213f82b49327c25'
  is: []
  says: the owner can set a new secret signer at the block
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  fn: owner()(address)
  is: '0xf69753083f111ffe43d0d7855213f82b49327c25'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  nonce: '0xf69753083f111ffe43d0d7855213f82b49327c25'
  is: 178
  says: the owner is an account that has sent 178 transactions
  for:
  - action
- id: placebet-tx
  tx: '0xea736ba0838b4d0388c4463c697aad68feb8b69fed69bda257bd2ac0c6fc107c'
  to: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  ok: true
  says: a placeBet transaction to this contract succeeded
  for:
  - evidence-2
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  is: 3000000000000000
  says: the contract holds 0.003 ETH
  for:
  - what
  - whose
- id: jackpot
  call: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  fn: jackpotSize()(uint128)
  is: 3000000000000000
  says: the jackpot is 0.003 ETH, all the balance
  for:
  - what
  - whose
- id: locked
  call: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  fn: lockedInBets()(uint128)
  is: 0
  says: 'no bet funds are locked: no bets are open'
  for:
  - what
  - whose
- id: signer-2019
  call: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  fn: secretSigner()(address)
  is: '0x85cf4b775baa4822003c6ca480daecbf8aec4e45'
  at: 7587754
  says: the same secret signer was stored when the 2019 bet was placed
  for:
  - evidence-2
- id: no1271
  bytecode: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no1271-legacy
  bytecode: '0xc6e72cb925900b1b0a731d2c4d7e082696608a42'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6e72cb9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the card must state the dormancy: no bet has been placed since 2019 (last recorded recovery
    at block 8,117,051), though the live owner, also the croupier, could restart it'
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Dice2Win-type game: a bet is accepted only with an ECDSA signature from the stored
    secret signer; the owner (also the croupier, a live EOA) can replace it with setSecretSigner: migration notice,
    INFORMATIONAL (PQ-17), down from the study''s LOW. Holds 0.003 ETH, all jackpot, no bets open. Bytecode evidence,
    a candidate. The refuter objected that the card should call the game dormant, since its last signed bet was
    in 2019: overruled, because no guard shuts the signed path (a correctly signed bet is still accepted), so under
    the rule for signed paths it is open, not dormant, and the card states no activity, which no check could back.
    No edit.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Revert string, owner-only setSecretSigner (reverts for others, succeeds from owner EOA), stored EOA signer, 0.003 ETH jackpot and lockedInBets 0 all re-read at the block"
  claims: "90fffe89f32ba67b3a1ee31fea684ab4c8251f420f82799ed083bffc14c2eb1c"
related: []
---

## What happens

This dice game accepts a bet only with an ECDSA signature from its stored secret signer key. If that key's account takes real code, new bets fail; an EIP-7702 delegation keeps working. The owner can replace the key. It holds 0.003 ETH, all of it its jackpot, with no bets open.

## Evidence

- The [contract's code](https://etherscan.io/address/0xc6e72cb925900b1b0a731d2c4d7e082696608a42#code) is unverified; it rejects a bet with "ECDSA signature is not valid." and has an owner-only setSecretSigner.
- A [bet placed in 2019](https://etherscan.io/tx/0xea736ba0838b4d0388c4463c697aad68feb8b69fed69bda257bd2ac0c6fc107c) with a signature from the stored signer succeeded.

## Reviewer notes

### Mechanism

Unverified bytecode of the Dice2Win type (selectors placeBet, settleBet, setSecretSigner, setCroupier, secretSigner, croupier). placeBet hashes the commit with the 'Ethereum Signed Message' prefix, calls the recovery with all remaining gas (PUSH1 0, DUP7, GAS, CALL), and reverts with 'ECDSA signature is not valid.' unless the result equals secretSigner. secretSigner is 0x85cf4b77...e45, an account with no code and nonce 0 (presumed live). setSecretSigner is owner-only: from another address it reverts with 'OnlyOwner methods called by non-owner.', from the owner 0xf6975308...c25 (an EOA, nonce 178, also the croupier) it succeeds. settleBet and refundBet take no signature (croupier caller check and reveal), so open bets would not be stuck; lockedInBets is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the only call of the recovery's shape forwards GAS (bytes 6000865af1), and the other CALL pays winnings with a 2,300-gas stipend to the gambler.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) appears in the code, and the comparison is with the stored address only.
- Ruled out: a signature another party relies on later: the signature is checked only when the bet is placed; settlement uses the croupier's call and the reveal, not a signature.
- Ruled out: an owner nobody can reach: the owner is an EOA with 178 transactions, and setSecretSigner from it does not revert.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
