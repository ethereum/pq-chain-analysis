---
id: contract-8f8e8b3c-rotate-signer-before-migrating
format: 2
title: 'Users'' LOOM locks in a gateway if its one validator takes real code'
status: confirmed
severity: CRITICAL
justification: 'Depositors can''t make the validator vouch; if it takes real code, their tokens lock and nobody else can change it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  code: bytecode
  code_url: https://etherscan.io/address/0x8f8e8b3c4de76a31971fe6a87297d8f703be8570#code
  copies: 1
  upgradeable: 'no'
  admin: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
value:
  usd: 59
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Add a new validator key with addValidator, then remove the old one, before the validator's account moves
  to real code.
evidence_level: bytecode
checks:
- id: wsig
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 5b600160a060020a03811660009081526003602052604090205490915060ff161515610535576040805160e560020a62461bcd02815260206004820152602160248201527f4d657373616765206e6f74207369676e656420627920612076616c696461746f60448201
  says: withdrawERC20 requires the recovered address to be set in the validator mapping (slot 3), else reverts
  for:
  - evidence-1
  - what
- id: wpay
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 7fa9059cbb00000000000000000000000000000000000000000000000000000000815233
  says: after the check, withdrawERC20 calls the token's transfer to the caller
  for:
  - evidence-1
  - what
- id: len66
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 5b600080600080600085516042141515610f7657
  says: the withdrawal signature must be 66 bytes (a mode byte, r, s, v)
  for:
  - evidence-1
  - what
- id: ecall
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 60019360a0808501949193601f19840193928390039091019190865af1
  says: the withdrawal signature is recovered by calling precompile 1 with all remaining gas
  for:
  - what
- id: thr
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 60045460055460ff610100830481169216028115156112c457fe5b04885110151515
  says: a validator change needs at least numValidators (slot 5) times the two threshold bytes of slot 4 signatures
  for:
  - evidence-3
  - justification
  - what
- id: each
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 82600160a060020a031681600160a060020a03161180156114c05750600160a060020a03811660009081526003602052604090205460ff165b151561
  says: each signature of a validator change must recover, in ascending order, to an address set in the validator
    mapping
  for:
  - evidence-3
  - justification
  - what
- id: eachmsg
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 7f4e6f74207369676e656420627920656e6f7567682076616c696461746f727300
  says: otherwise it reverts 'Not signed by enough validators'
  for:
  - evidence-3
- id: addtag
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 7f6164640000000000000000000000000000000000000000000000000000000000
  says: addValidator signs a message tagged 'add'
  for:
  - action
  - evidence-3
- id: addwrite
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 5b600160a060020a038b16600081815260036020908152604091829020805460ff19166001908117909155600580549091019055
  says: addValidator sets the new address in the validator mapping and increments numValidators
  for:
  - action
  - evidence-3
  - justification
- id: remtag
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 7f72656d6f76650000000000000000000000000000000000000000000000000000
  says: removeValidator signs a message tagged 'remove'
  for:
  - action
  - evidence-3
- id: rem1
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 5b600554600110610dd257600080fd
  says: removeValidator reverts unless more than one validator remains before the removal
  for:
  - action
  - evidence-3
  - justification
- id: nonceinc
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: '600680546001019055'
  says: each validator change increments the change nonce in slot 6
  for:
  - evidence-2
- id: nvalid
  call: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: numValidators()(uint256)
  is: '1'
  says: the gateway has one validator
  for:
  - evidence-2
  - justification
  - what
- id: vslot
  storage: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  slot: '0xbe53b25f8adc1be288f3aa8d92594aa4ebd57f760e4b0a4a102f2ac784b7c210'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x8efd82f00b86702186d7ce5849de1d565ad2ec75 is set in the validator mapping (slot 3)
  for:
  - action
  - evidence-2
  - what
- id: vcode
  code: '0x8efd82f00b86702186d7ce5849de1d565ad2ec75'
  is: empty
  says: the validator's account has no code at the block
  for:
  - evidence-2
- id: vnonce
  call: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: nonce()(uint256)
  is: '0'
  says: 'the change nonce is 0: no validator was added or removed after deployment'
  for:
  - evidence-2
- id: slot4
  storage: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000403'
  says: 'the threshold bytes are 3 and 4: three quarters of the validators, rounded down'
  for:
  - evidence-3
- id: bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  is: '100000000000000000'
  says: the gateway holds 0.1 BNB
  for:
  - what
- id: no1271
  selector: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask a validator through ERC-1271
  for:
  - what
- id: rds
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 505af11580156105b1573d6000803e3d6000fd5b505050506040513d60208110156105c757600080fd5b
  says: after the token transfer, withdrawERC20 reverts when the token returns fewer than 32 bytes
  for:
  - what
- id: bnb-noret
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  data: '0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  is: 0x
  says: BNB's transfer, called by the gateway, succeeds but returns no data
  for:
  - what
- id: "x-held-a4e8"
  call: "0xa4e8c3ec456107ea67d3075bf9e3df3a75823db0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"]
  says: "the gateway holds 378 LOOM"
  is: 378238784441298126377
  at: 26700000
  for:
  - what
  - justification
  - notes
- id: "x-deposit-tx"
  tx: "0x0aed61d105f4da37475521ec4d8d9a291cfa28f3af0e0e605b06f0449e7b456c"
  to: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  ok: "true"
  says: "a user account called depositERC20 with 3 LOOM"
  for:
  - whose
  - what
  - justification
  - notes
- id: "x-pay-all"
  call: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  data: "0x2cd2e930000000000000000000000000000000000000000000000014811e1a74531f06290000000000000000000000000000000000000000000000000000000000000060000000000000000000000000a4e8c3ec456107ea67d3075bf9e3df3a75823db000000000000000000000000000000000000000000000000000000000000000420013acaf9100195568ca6e8e938d50a7b6b0413aaed8ac87319a71ad4a62e7c7244fc50d78f2549df4bc21dcf5763c7966aa5b39e5f9aa6a20914104ff72b52c8a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x"
  override: {"0x8f8e8b3c4de76a31971fe6a87297d8f703be8570": {"stateDiff": {"0x2448bee2c31fccd4e40469904d6c0f6fa0b541bd7e4f62c9554b7580a874792e": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  says: "a withdrawal of the whole 378 LOOM to a fresh caller passes when a test key's validator slot is set"
  at: 26700000
  for:
  - what
  - justification
  - notes
- id: "x-pay-all-no"
  call: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  data: "0x2cd2e930000000000000000000000000000000000000000000000014811e1a74531f06290000000000000000000000000000000000000000000000000000000000000060000000000000000000000000a4e8c3ec456107ea67d3075bf9e3df3a75823db000000000000000000000000000000000000000000000000000000000000000420013acaf9100195568ca6e8e938d50a7b6b0413aaed8ac87319a71ad4a62e7c7244fc50d78f2549df4bc21dcf5763c7966aa5b39e5f9aa6a20914104ff72b52c8a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Message not signed by a validator"
  says: "the same withdrawal reverts without a validator slot, as deployed"
  at: 26700000
  for:
  - what
  - justification
  - notes
- id: "x-sel-toggle"
  selector: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  fn: "toggleToken(address)"
  says: "the owner can toggle a token"
  at: 26700000
  for:
  - notes
- id: "x-sel-allow"
  selector: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  fn: "toggleAllowAnyToken(bool)"
  says: "the owner can toggle allowing any token"
  at: 26700000
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f8e8b3c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the 0.1 BNB cannot be withdrawn today either (BNB''s transfer returns no data, withdrawERC20
    requires 32 bytes), so migration locks nothing withdrawable now; the card should say withdrawals of other tokens
    stop and that the BNB is not withdrawable through withdrawERC20 regardless (the card was edited after this answer)'
- who: reader-42, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token gateway, judged from bytecode (candidate): withdrawERC20 pays only on an ECDSA
    signature from a stored validator, and it has one (an account without code, never changed); no ERC-1271. The
    validator rotates by signing addValidator, then removeValidator. A migration notice: INFORMATIONAL PQ-17 (was
    LOW). Reader''s corrections on the refuter''s objections (upheld): the 0.1 BNB held cannot be withdrawn either
    way (the token returns no data and withdrawERC20 then reverts), so what-2 now says so and impact is liveness,
    not funds-locked; added the refuter''s two checks. whose stays empty; who holds the validator key is open.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks wsig/wpay/len66 show withdrawERC20 pays only on a stored validator's ECDSA; nvalid=1, vslot, vcode empty; thr/each/addwrite/rem1 show addValidator/removeValidator allow rotation"
  claims: "7b21e6d2ec9296ab679295df00111ba172be3107e0e00e03d0d6d3890971159e"
- who: "skylenet:T-01a2bf16-6f09-7421-9abd-d8b79264237a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One validator, 378 LOOM, withdrawal/add/remove and owner-path checks match."
  claims: "d1bc7221b2ccba5fe39ecf5cdc48ae59ea9cdd2ffb1ef34da3d1152b5ea40df9"
related: []
---

## What happens

This gateway holds 378 LOOM that users deposited, and pays a withdrawal only on an ECDSA signature of its one validator, who also signs new ones in. If its account takes real code, the tokens lock for good, and depositors can't make it vouch. An EIP-7702 delegation keeps working.

## Evidence

- [withdrawERC20](https://etherscan.io/address/0x8f8e8b3c4de76a31971fe6a87297d8f703be8570#code) recovers one signature and pays the caller only if the recovered address is a validator.
- [0x8efd…ec75](https://etherscan.io/address/0x8efd82f00b86702186d7ce5849de1d565ad2ec75) is the only validator, an account without code, and the list has never changed.
- [addValidator and removeValidator](https://etherscan.io/address/0x8f8e8b3c4de76a31971fe6a87297d8f703be8570#code) change the list on signatures of three quarters of the validators, at least one.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. withdrawERC20(amount, sig, token) hashes the caller, the caller's nonce, the gateway and keccak(amount, token), takes a 66-byte signature (a mode byte, then r, s, v; mode 0 the raw hash, 1 and 2 with an Ethereum message prefix), recovers it with the precompile (all gas forwarded), and requires the recovered address to be set in the validator mapping (slot 3), else reverts 'Message not signed by a validator'. It then transfers the token to the caller and increments the caller's nonce. addValidator and removeValidator hash 'add' or 'remove' with the address, bind it to the gateway and the change nonce (slot 6), and require arrays of v, r, s at least numValidators * 3 / 4 long (slot 4 holds 3 and 4), non-empty, each recovering to a validator in strictly ascending order. Anyone can submit them; there is no caller check. removeValidator keeps at least one validator. The owner is treated as a validator only for toggleToken and toggleAllowAnyToken (checkValidator ORs the owner), not for withdrawals or validator changes. At the block there is one validator, 0x8efd…ec75, an account without code; the change nonce is 0, so no validator was ever added or removed after deployment. If that account takes real code, recovery returns nothing, no withdrawal and no validator change can pass, and nothing else moves the tokens. The depositor sends the withdrawal and brings the signature. The owner's functions toggle tokens and hand over ownership; none moves tokens. Unfixed: third-party. Rated CRITICAL: others' funds would lock for good, and no update path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: the selectors 0x1626ba7e and 0x20c13b0b are absent and the recovered address is only looked up in the mapping.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before CALL), so nothing breaks with nobody migrating.
- Ruled out: an owner path around the validator: the owner functions are toggleToken, toggleAllowAnyToken, transferOwnership and renounceOwnership; none moves tokens or changes validators.
- Ruled out: a signature already relied on (rated): the signed withdrawal names no validator, so a rotated key can sign the same withdrawal again; the dossier shows no calls in the 90 days to the block.
- Not established: who holds the validator key 0x8efd…ec75. It does not change the rating: the depositors don't.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: the open questions were answered or stated as not established, so the card can be confirmed (#6034).
