---
id: contract-1487b764-rotate-signer-before-migrating
format: 2
title: Betting contract refuses new bets once its secret signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Bets stop only if the signer key's account takes real code; the owner can install a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  code: bytecode
  code_url: https://etherscan.io/address/0x1487b7645553085b3cef8a8ae81b93011989f3c0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x580f8c4cb7ebff3f49a12edb5e70248d5f1258a1'
value:
  usd: 7
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the secret signer with setSecretSigner before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: placebet-sel
  selector: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  fn: placeBet(uint256,uint256,uint256,uint256,bytes32,bytes32)
  says: the code has placeBet
  for:
  - evidence-1
  - what
- id: recover-cmp
  bytecode: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff16600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614151561115a57
  says: after the ecrecover call, the recovered address is compared with storage slot 2 and the code continues only
    on a match
  for:
  - evidence-1
  - justification
  - what
- id: revert-msg
  bytecode: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  has: 4543445341207369676e6174757265206973206e6f742076616c69642e
  says: the mismatch branch reverts with 'ECDSA signature is not valid.'
  for:
  - evidence-1
  - what
- id: signer
  call: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  fn: secretSigner()(address)
  is: '0x3435a306f5a2722e823dae47a354f03c78a3ae7d'
  says: the stored secret signer at the block
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  slot: 2
  is: '0x3435a306f5a2722e823dae47a354f03c78a3ae7d'
  says: slot 2, which the recovery is compared with, holds the secret signer
  for:
  - notes
- id: signer-eoa
  code: '0x3435a306f5a2722e823dae47a354f03c78a3ae7d'
  is: empty
  says: the secret signer has no code at the block
  for:
  - evidence-2
- id: setter-sel
  selector: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  fn: setSecretSigner(address)
  says: the code has setSecretSigner
  for:
  - action
  - evidence-2
- id: setter-guard
  bytecode: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  has: 5b6000809054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16141515611f9b57
  says: setSecretSigner's body starts by requiring the caller to be the address in slot 0 (the owner)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-store
  bytecode: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  has: 5b80600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: after the owner check, setSecretSigner writes its argument into slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  fn: owner()(address)
  is: '0x580f8c4cb7ebff3f49a12edb5e70248d5f1258a1'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0x580f8c4cb7ebff3f49a12edb5e70248d5f1258a1'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x580f8c4cb7ebff3f49a12edb5e70248d5f1258a1'
  is: 1189
  says: the owner key has sent transactions, so it is live
  for:
  - action
- id: no-1271
  selector: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call for a signer with code
  for:
  - what
- id: locked
  call: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  fn: lockedInBets_()(uint256)
  is: '58200000000000000'
  says: pending bets locked at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  is: '3752795108671385'
  says: the contract's ETH balance at the block
  for:
  - what
- id: jackpot
  call: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  fn: lockedInJackpot_()(uint256)
  is: '12000000000000000'
  says: ETH locked for the jackpot at the block
  for:
  - what
- id: afford
  bytecode: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163160055460065401111515156113cb57
  says: placeBet continues only if lockedInBets_ plus lockedInJackpot_ (slots 5 and 6, after adding the new bet)
    is at most the contract's balance
  for:
  - what
- id: afford-msg
  bytecode: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  has: 43616e6e6f74206166666f726420746f206c6f73652074686973206265742e
  says: otherwise it reverts with 'Cannot afford to lose this bet.'
  for:
  - what
- id: fallback-dispatch
  bytecode: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  has: '608060405260043610610133576000'
  says: a call with less than 4 bytes of calldata jumps to 0x133
  for:
  - what
- id: fallback-stop
  bytecode: '0x1487b7645553085b3cef8a8ae81b93011989f3c0'
  has: 5b005b34801561014157
  says: at 0x133 the code stops without checking the value, so plain ETH transfers are accepted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1487b764, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card speaks as if bets were taken; at the block 0.0702 ETH is locked in bets and
    jackpot against 0.00375 ETH held, so ordinary bets revert ''Cannot afford to lose this bet.'' and nothing called
    it in 90 days; the card should state it is dormant until someone funds it, and that new signed bets then stop
    if the signer migrates (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified betting contract: placeBet accepts a bet only if the signature recovers the secret
    signer in slot 2; the owner (live EOA) can swap it with setSecretSigner. INFORMATIONAL PQ-17 notice, not LOW.
    Refuter objected that ordinary bets cannot pass now (balance below locked bets and jackpot): reader had what-2
    reworded with bytecode and call checks to say bets fail until anyone funds the contract. Bytecode evidence,
    so a candidate.'
- who: "reader-48"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: placeBet compares the recovered signer with the stored slot-2 key, the ERC-1271 selector is genuinely absent from the runtime code, and the card reads the affordability guard at the block and says the funding fallback reopens bets"
  claims: "b5ca587cc9002db2a34baf8c399224712a8cb101a2c4a7e66405c24a0e5abfda"
related: []
---

## What happens

Bets here need an ECDSA signature from a stored secret signer key, which the owner can replace. It holds less than its pending bets and jackpot, so ordinary bets fail until it is funded, which anyone can do. New bets then stop if the signer moves to real code; an EIP-7702 delegation still works.

## Evidence

- [Bytecode](https://etherscan.io/address/0x1487b7645553085b3cef8a8ae81b93011989f3c0#code): placeBet recovers the signer and reverts with "ECDSA signature is not valid." unless it is the stored key.
- [secretSigner](https://etherscan.io/address/0x1487b7645553085b3cef8a8ae81b93011989f3c0#readContract) is an account without code; setSecretSigner lets the owner, also without code, replace it.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. placeBet (0x5e83b463) hashes the commit block and commit with the Ethereum signed-message prefix, calls the ecrecover precompile forwarding all gas, and compares the result with storage slot 2 (secretSigner()); a mismatch reverts with 'ECDSA signature is not valid.' (code offsets 0x1018-0x115a). A second function (selector 0x8595f971, name unknown) does the same comparison at 0x16a0-0x176a and logs an event. setSecretSigner(address) (0xd702087f, body at 0x1eb1) requires msg.sender to equal slot 0 (owner()), else reverts 'OnlyOwner methods called by non-owner.', then writes the argument to slot 2. At the block the owner is an account without code that has sent 1,189 transactions, and the secret signer is an account without code with nonce 11. Under EIP-8151 a secret signer whose account takes real code recovers to nothing, so placeBet reverts for every player until the owner installs a new key. After the signature, placeBet adds the bet's possible win and jackpot fee to lockedInBets_ and lockedInJackpot_ and requires their sum to be at most the balance (0x1337), which fails at the block for ordinary bets; the fallback (calldata under 4 bytes, 0x133) stops without a value check, so anyone can fund the contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector isValidSignature(bytes32,bytes) is absent and the only call besides the two precompile calls is the payout transfer.
- Ruled out: a fixed gas amount: both recoveries pass GAS to the call (6000865af1 before CALL), so the higher recovery price does not break them.
- Ruled out: settleBet and refundBet: they check the croupier caller or the bet's age, not a signature, so pending bets settle without the secret signer.
- Ruled out: the dossier's example transaction 0xd92db592... is a placeBet that failed (status 0); it is not cited.
- Ruled out: a closed path: lockedInBets_ (0.0582 ETH) plus lockedInJackpot_ (0.012 ETH) exceed the 0.00375 ETH balance, and placeBet requires their sum, after adding the new bet, to be at most the balance including the bet's value, so an ordinary bet reverts 'Cannot afford to lose this bet.'; a near-certain bet of about 6.65 ETH or more, or anyone sending ETH to the payable fallback, reopens it. An eth_call of placeBet cannot show that revert: the signature check runs first, so a call without the secret signer's key reverts 'ECDSA signature is not valid.'. No activity claim is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
