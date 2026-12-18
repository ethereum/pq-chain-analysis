---
id: contract-74560695-rotate-signer-before-migrating
format: 2
title: Payout balance waits on the operator's fixed owner key vouching
status: candidate
severity: INFORMATIONAL
justification: The balance and the owed payouts leave only on the fixed owner key's signature; users cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  code: bytecode
  code_url: https://etherscan.io/address/0x7456069551736c3ee9eaf129dfe4daef54ed63b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x81c7b27512ffbe8407b3b9527858d6d9189003b5'
value:
  usd: 7
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Pay the balance out through the payout, or have the owner's account vouch for its signatures, before it
  takes code that does not vouch.
evidence_level: bytecode
checks:
- id: code-contract
  code: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  is: contract
  bytes: 6013
  says: the address runs 6,013 bytes of real contract code at the block, with no delegation
  for:
  - notes
- id: owner
  call: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  fn: owner()(address)
  is: '0x81c7b27512ffbe8407b3b9527858d6d9189003b5'
  says: the owner address the code stores and checks signatures against
  for:
  - evidence-2
- id: ownercode
  code: '0x81c7b27512ffbe8407b3b9527858d6d9189003b5'
  is: empty
  says: 'the owner account holds no code at the block: its migration has not happened'
  for:
  - notes
- id: signer1
  code: '0x24edfe09b7660f3097ae00b9d04d76baf9920365'
  is: empty
  says: this stored signer key's account also holds no code at the block
  for:
  - notes
- id: signer2
  code: '0x14c8097fd7d6409c7899938010df1245dd79651a'
  is: empty
  says: this stored signer key's account also holds no code at the block
  for:
  - notes
- id: signer3
  code: '0xf116b6019d5dd2d1c61119597b7eb89080d4aac9'
  is: empty
  says: this stored signer key's account also holds no code at the block
  for:
  - notes
- id: signer4
  code: '0xab86ec6d6f77e511795701f2a98906c47338bfbc'
  is: empty
  says: this stored signer key's account also holds no code at the block
  for:
  - notes
- id: quorum
  call: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  fn: requiredSignatures()(uint256)
  is: 2
  says: the payout requires two signatures at the block
  for:
  - action
  - what
- id: signers
  call: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  fn: getMiners()(address[])
  is:
  - '0x81c7b27512ffbe8407b3b9527858d6d9189003b5'
  - '0x24edfe09b7660f3097ae00b9d04d76baf9920365'
  - '0x14c8097fd7d6409c7899938010df1245dd79651a'
  - '0xf116b6019d5dd2d1c61119597b7eb89080d4aac9'
  - '0xab86ec6d6f77e511795701f2a98906c47338bfbc'
  says: five signer keys are stored, the owner address among them
  for:
  - action
  - what
- id: minerflag
  storage: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  slot: '0x586f378e5a7fb103d321f7e75100fbdc8067fa76ab34b7b8a1c5a44592f3266e'
  is: 1
  says: the owner address is flagged in the stored signer mapping (key hash of the address with slot 2)
  for:
  - notes
- id: recover
  bytecode: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  has: '0x60015afa'
  says: 'the code''s single recovery call gives the precompile all remaining gas: PUSH1 1, GAS, STATICCALL'
  for:
  - evidence-1
  - justification
  - what
- id: minermapping
  bytecode: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  has: '0x5369676e6572206973206e6f7420612076616c6964206d696e6572'
  says: 'a recovered address that is not in the stored set is refused: ''Signer is not a valid miner'''
  for:
  - evidence-1
- id: ownerreq
  bytecode: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  has: '0x4f776e6572207369676e6174757265206973207265717569726564'
  says: 'the payout refuses to run unless the owner key is among the recovered signatures: ''Owner signature is
    required'''
  for:
  - action
  - evidence-2
  - what
- id: addsel
  selector: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  fn: addMiner(address)
  says: the owner can install a new signer key
  for:
  - action
  - justification
- id: remsel
  selector: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  fn: removeMiner(address)
  says: the owner can remove a signer key
  for:
  - action
  - justification
- id: notransfer
  selector: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  fn: transferOwnership(address)
  absent: true
  says: no function hands the owner role to another address
  for:
  - action
  - justification
  - what
- id: norenounce
  selector: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  fn: renounceOwnership()
  absent: true
  says: no function gives the owner role up
  for:
  - action
  - justification
  - what
- id: noerc1271
  bytecode: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  has: '0x1626ba7e'
  absent: true
  says: 'neither ERC-1271 selector appears in the code: a signer account holding a contract is never asked through
    it'
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  is: 3800000000000000
  says: the contract holds 3,800,000,000,000,000 wei (0.0038 ETH) at the block
  for:
  - action
  - evidence-3
  - what
- id: dep-all-a
  logs: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  topic: '0x70695abcaed847ba6e77f20ff3ff22fb2b78b11b67f5b19368912da6b924e0c7'
  from: 25006079
  to: 25028200
  count: 13
  says: 13 deposit events in blocks 25,006,079-25,028,200, the contract's creation weeks
  for:
  - evidence-3
  - whose
- id: dep-owner-a
  logs: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  topic: '0x70695abcaed847ba6e77f20ff3ff22fb2b78b11b67f5b19368912da6b924e0c7'
  topics:
  - '0x00000000000000000000000081c7b27512ffbe8407b3b9527858d6d9189003b5'
  from: 25006079
  to: 25028200
  count: 13
  says: all 13 of them name the owner address as depositor
  for:
  - evidence-3
  - whose
- id: dep-all-b
  logs: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  topic: '0x70695abcaed847ba6e77f20ff3ff22fb2b78b11b67f5b19368912da6b924e0c7'
  from: 25028201
  to: 25036656
  count: 2
  says: 2 more deposit events in blocks 25,028,201-25,036,656, the last activity
  for:
  - evidence-3
  - whose
- id: dep-owner-b
  logs: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  topic: '0x70695abcaed847ba6e77f20ff3ff22fb2b78b11b67f5b19368912da6b924e0c7'
  topics:
  - '0x00000000000000000000000081c7b27512ffbe8407b3b9527858d6d9189003b5'
  from: 25028201
  to: 25036656
  count: 2
  says: both name the owner address as depositor
  for:
  - evidence-3
  - whose
- id: nopayout
  logs: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  topic: '0x025bb3c80906ba4b70b10be84e0281cad98dd010db3e29d87cc8f87d8801f190'
  from: 25006079
  to: 25036656
  count: 0
  says: no payout event in the contract's whole active window
  for:
  - evidence-3
- id: added
  logs: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  topic: '0x174847fbc976d2d8ecaced95d821f1d0be15b9a507f3ca3c6732d7662af4207e'
  from: 25006079
  to: 25036656
  count: 5
  says: five add-key events, one per stored key
  for:
  - notes
- id: removed
  logs: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  topic: '0x5cc1994decde3269aa6e74a6ebaea65385d20e57613532d2a24a47233de42aa7'
  from: 25006079
  to: 25036656
  count: 0
  says: no remove-key event ever
  for:
  - notes
- id: probe
  call: '0x7456069551736c3ee9eaf129dfe4daef54ed63b7'
  data: '0x6efc8f3b00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not enough signatures
  says: 'called with no signatures, the payout function refuses: ''Not enough signatures'''
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-74560695, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the owner key cannot be moved to a fresh account — no function changes the owner (transferOwnership
    and renounceOwnership absent, only pause/unpause write the owner''s slot 1 and they keep its bits) and the payout
    requires a signature from owner() itself, so a fresh account is refused; the card should say: pay the balance
    out through the two-of-five payout before the owner account takes code, and rotate only the four replaceable
    signer keys with addMiner/removeMiner.; title: ''Payout signe (the card was edited after this answer)'
- who: reader-48, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract paying out only on two signatures from five stored keys, the owner key always
    required and no function able to replace it; deposits are the owner''s alone. INFORMATIONAL PQ-17 notice with
    impact funds-locked, not LOW: if the owner account takes real code, payouts stop for good and the balance locks.
    The refuter''s objections stood: the action told the holder to move the owner key, which no function allows,
    so the corrected action is to pay the balance out through the payout before that account takes code and rotate
    only the other signer keys; the title was corrected to match. Bytecode evidence, so the card stays a candidate.'
- who: "reader-48"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the payout requires a recovered signature from the owner key among two of five, no function replaces that key, and the fifteen deposits with no payout event show the balance sits there at the block"
  claims: "c3e0ca341f6c83358fd4db09d72a3584ea672d46c5f9e6eb867ba80a8bb52ae7"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: I checked the brief's node re-runs and the PQ-17 rule. The payout needs the owner key's signature among two of five (ownerreq, quorum, signers), no function replaces that key (transferOwnership and renounceOwnership absent, addMiner/removeMiner touch only the other keys), and the single recovery passes all remaining gas, so warming is irrelevant; the callers who submit payouts cannot make the owner's account vouch once it takes code that does not vouch, which is the pattern's own not-covered case ('a failed check that costs someone who cannot make the signer vouch'), matching the retained bridge-4b2a8376 finding, so unfixed: third-party holds. The balance, deposits and no-payout facts are node-read at the block."
  claims: "ffdebe7a91e3a5fe4b5da8a1df6ee8adb405d5d6bae0f81e633bf2e845f6e004"
related: []
---

## What happens

Payouts need two of its five stored keys to sign; the owner is always one of them. The contract's balance and the owed payouts leave only on those signatures, and the callers who submit them cannot make the owner's account vouch once it takes code that does not; no function changes the owner key.

## Evidence

- [Runtime bytecode](https://etherscan.io/address/0x7456069551736c3ee9eaf129dfe4daef54ed63b7#code) recovers each signature with the precompile given all remaining gas, then requires the recovered address to be one of the five stored keys.
- [The same bytecode](https://etherscan.io/address/0x7456069551736c3ee9eaf129dfe4daef54ed63b7#code) refuses to pay unless the owner key is among the recovered signatures: it reverts with 'Owner signature is required'.
- [Its last deposit](https://etherscan.io/tx/0x9ecc5364472588afd472d7a424014c25c1edc8cb6e525eae03f046f18807ead1) is one of 15, all naming the owner address; no payout event exists, and the contract holds 0.0038 ETH.

## Reviewer notes

### Mechanism

Slot 1 packs the owner address and a pause flag; slot 2 maps an address to a signer flag; slot 3 holds the required signature count, 2 at the block; slot 4 is the array of the five stored signer keys; slots 5-7 hold nonces, per-signer records and withdrawal records. The payout function (selector 0x6efc8f3b) takes a user, an amount, a fee, a nonce, further words, a caller-supplied message hash and three arrays (v, r, s). It requires a non-zero user and amount, equal array lengths, an unused nonce, and a caller hash matching a buffer built from the call's own arguments. It recovers each signature with the precompile at address 1 given all remaining gas (PUSH1 1, GAS, STATICCALL), refuses a zero recovery, refuses an address not flagged in the signer mapping, refuses a signer already recorded for that hash (the owner excepted), requires the owner among the recoveries, and at least the required count of valid ones. It marks the nonce used, records the withdrawal, pays the amount to the user and the fee to the caller (ETH or tokens) and emits a payout event. The deposit function (0xf89de287, payable) takes (bytes, uint256, uint256, address): it pulls ETH with the call or a token by transferFrom; its bytes argument is never verified - no recovery call on that path. The dispatch table holds 16 functions; none sweeps or rescues value, and none writes the owner bits of slot 1: the owner key is fixed from deployment. The five key accounts all hold no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas on the recovery: the single recovery call passes all remaining gas; no replay rows exist for this address.
- Ruled out: An ERC-1271 path for signers whose accounts hold code: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) appears in the code, and the only external calls are the recovery precompile, a token balanceOf and the payout transfers.
- Ruled out: A second value exit without signatures: the dispatch table's 16 functions include no sweep, rescue or owner withdrawal; the only transfers out are the two payout calls inside the signature-gated function.
- Ruled out: A replacement for the owner key: no selector writes the owner bits of slot 1, so submitting callers cannot revive the check (unfixed: third-party).
- Ruled out: Not-affected shapes: the address is a live standalone contract, not an unused implementation; nothing has called it since block 25,036,656 (2026-05-06), but the owner account is active and could restart it, so the notice stands with the dormancy stated.
- Ruled out: The fallback accepts a plain transfer with under 4 bytes of calldata silently and emits nothing; any such ETH would sit behind the same payout gate, and the balance is consistent with the 15 recorded deposits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
