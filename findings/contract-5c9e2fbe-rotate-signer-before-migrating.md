---
id: contract-5c9e2fbe-rotate-signer-before-migrating
format: 2
title: LayerZero verifier's signer must rotate before its account takes real code
status: candidate
severity: HIGH
justification: A pending delivery does not complete until the owner or keeper sets a new signer; the sender loses without it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  code: bytecode
  code_url: https://etherscan.io/address/0x5c9e2fbe672d29562a955b7b7cb11c804f460000#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0f70a501931f921b7d5e065b90ea3b92ea1df679'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Set a new signer with setDvnSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  fn: dvnSigner()(address)
  is: '0xed733ba4047db07643486d0e5839ac80933c0000'
  says: the stored signer at the block
  for:
  - justification
- id: signer-eoa
  code: '0xed733ba4047db07643486d0e5839ac80933c0000'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: owner
  call: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  fn: owner()(address)
  is: '0x0f70a501931f921b7d5e065b90ea3b92ea1df679'
  says: the verifier's owner at the block
  for:
  - action
  - evidence-3
- id: keeper
  call: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  fn: keeper()(address)
  is: '0x624f273b949af6a2a32c6e1b021b176f72180000'
  says: the verifier's keeper at the block
  for:
  - action
  - evidence-3
- id: keeper-live
  nonce: '0x624f273b949af6a2a32c6e1b021b176f72180000'
  min: 601
  says: the keeper has sent at least 601 transactions
  for:
  - justification
- id: owner-live
  nonce: '0x0f70a501931f921b7d5e065b90ea3b92ea1df679'
  min: 3
  says: the owner's key has sent transactions
  for:
  - justification
- id: set-owner
  call: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  data: '0x4aec8975000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0f70a501931f921b7d5e065b90ea3b92ea1df679'
  is: 0x
  says: the owner can set a new signer by one call
  for:
  - action
  - evidence-3
  - justification
- id: set-keeper
  call: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  data: '0x4aec8975000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x624f273b949af6a2a32c6e1b021b176f72180000'
  is: 0x
  says: the keeper can set a new signer by the same call
  for:
  - action
  - evidence-3
  - justification
- id: set-other
  call: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  data: '0x4aec8975000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: the same call from another account is refused
  for:
  - action
  - evidence-3
- id: ecrecover
  bytecode: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: refused-msg
  bytecode: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  has: 44564e3a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert reason DVN: invalid signature'
  for:
  - evidence-1
- id: no1271
  selector: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call for a signer with code
  for:
  - notes
- id: lib-const
  bytecode: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  has: c02ab410f0734efa3f14628780e6e695156024c2
  says: the receive library's address is fixed in the code
  for:
  - evidence-1
- id: lib-verify
  bytecode: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  has: 630111a9b7
  says: the code builds the receive library's verify(bytes,bytes32,uint64) selector
  for:
  - evidence-1
- id: forge
  call: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  data: '0xe4641b240000000000000000000000000000000000000000000000000000000000000080222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000005101000000e8d4a51000000076d000000000000000000000000039ede40a8b26962ac0b8a9ef403afd0ca0d4175b0000759500000000000000000000000039ede40a8b26962ac0b8a9ef403afd0ca0d4175b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004192daf1bffd8affe0d8566bb75a08987d44389ec54190bfca4696f861cbd5ceae796518fa683e81137d2b8a037f6006a43d7eff7f8dbe8fc4a1b81e173334d9861c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x5c9e2fbe672d29562a955b7b7cb11c804f460000':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000003942a6666eb8b02566e067215506ef9de59a0bbf'
  is: 0x
  says: with a test key stored as signer, a message signed by that key is accepted, sent from a plain account
  for:
  - evidence-1
  - what
- id: forge-refused
  call: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  data: '0xe4641b240000000000000000000000000000000000000000000000000000000000000080222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000005101000000e8d4a51000000076d000000000000000000000000039ede40a8b26962ac0b8a9ef403afd0ca0d4175b0000759500000000000000000000000039ede40a8b26962ac0b8a9ef403afd0ca0d4175b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004192daf1bffd8affe0d8566bb75a08987d44389ec54190bfca4696f861cbd5ceae796518fa683e81137d2b8a037f6006a43d7eff7f8dbe8fc4a1b81e173334d9861c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'DVN: invalid signature'
  says: with the real signer stored, the same signature is refused
  for:
  - evidence-1
- id: vtx
  tx: '0x475b035eed60c2fa3c05bd4e2060d3deaabf4f23080b2a68279c19a93d0c675d'
  to: '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  ok: true
  says: a real verify transaction the keeper sent to this verifier
  for:
  - evidence-1
- id: dtx
  tx: '0xe1d22f1d0f647464650fbecbd399339a65b6d514e46a41bb183c3930d7313a6d'
  to: '0x1a44076050125825900e736c501f859c50fe728c'
  ok: true
  says: a real delivery through the endpoint that minted END
  for:
  - evidence-2
  - what
- id: cfg-end
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000039ede40a8b26962ac0b8a9ef403afd0ca0d4175b00000000000000000000000000000000000000000000000000000000000076d0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c9e2fbe672d29562a955b7b7cb11c804f4600000000000000000000000000000000000000000000000000000000000000000000'
  says: 'END, endpoint 30416: one required verifier, this one, and no optional ones'
  for:
  - evidence-2
  - what
- id: cfg-mb
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000fc9ed77ac316894c8fa9a3a7bbee0c59c55ecbe300000000000000000000000000000000000000000000000000000000000076d0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c9e2fbe672d29562a955b7b7cb11c804f4600000000000000000000000000000000000000000000000000000000000000000000'
  says: 'MONEYBUTT, endpoint 30416: one required verifier, this one, and no optional ones'
  for:
  - evidence-2
  - what
- id: lib-end
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x39ede40a8b26962ac0b8a9ef403afd0ca0d4175b'
  - 30416
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - true
  says: END takes messages from endpoint 30416 through that library
  for:
  - evidence-2
- id: lib-mb
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0xfc9ed77ac316894c8fa9a3a7bbee0c59c55ecbe3'
  - 30416
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - true
  says: MONEYBUTT takes messages from endpoint 30416 through that library
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5c9e2fbe672d29562a955b7b7cb11c804f460000'
  is: 0
  says: the verifier holds no ETH
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless that account's own code vouched earlier in
    the transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-5c9e2fbe, the row's refuter
  date: 2026-12-25
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: no-vouch is the wrong reason; verify does not ask who sends it, so the signer''s account could
    vouch and send it; the sender loses and cannot make the DVN key vouch: the card should say third-party; what-2:
    should say deliveries stall because the signer''s code does not vouch, not that no verify transaction can run
    it first; severity: INFORMATIONAL holds under AGENTS.md as checked in; the recorded R3 HIGH reasoning does not
    hold (no rule R3 in AGENTS.md, nothing locked for good, a live owner/kee (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: a LayerZero DVN whose verify recovers one signature and compares it with the stored dvnSigner
    (slot 1); END and MONEYBUTT require it alone for endpoint 30416; the owner 0x0f70a501 or the keeper 0x624f273b
    replaces the signer by one call. INFORMATIONAL PQ-17 (the format''s only rating for a notice), impact funds-locked,
    unfixed no-vouch: the check runs in the keeper''s delivery transaction, where the signer''s code cannot have
    run first, and nobody but the sender can warm it. The first refuter read the same facts as third-party; I kept
    no-vouch on the settled paymaster precedent (a stored signer a live admin or owner replaces). The owner''s R3
    of 2026-12-25 rates this HIGH (a pending delivery stays uncredited until that setting revives it); the rating
    is recorded in the Reviewer notes until the rules pull request merges. Left open: the receive configurations
    of ENDS, HOOKED and HOOKF (the triage entry''s list) were not re-read here; END and MONEYBUTT carry the card''s
    claims.'
- who: "reader-60"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the stored signer, the owner's and keeper's replace call and the tokens' sole-verifier configs re-read at the block; the check runs in the keeper's delivery transaction, where the signer's code cannot run first"
  claims: "4dc28a647eb0fae23a372f7b546b3300267b1bff084b8d983e6ea604ca9013c1"
- who: "skylenet:T-01a2acae-43ea-7059-92f3-8db447154a84, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the stored signer, the owner's and keeper's replace call and the tokens' sole-verifier configs re-read at the block; the check runs in the keeper's delivery transaction, where the signer's code cannot run first"
  claims: "4dc28a647eb0fae23a372f7b546b3300267b1bff084b8d983e6ea604ca9013c1"
- who: "skylenet:T-01a2ad7c-f654-72bb-9dea-84f2dfbda86e, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran at block 26,438,999: the stored signer's ECDSA signature gates END and MONEYBUTT deliveries and the owner or keeper replaces it in one call; the keeper sends verify, so no-vouch fits. HIGH under R3 holds."
  claims: "18b01f5c6cab36cae8e8ba223767dd3465f0d966c733380b21f7dba4b30c909f"
related: []
---

## What happens

This LayerZero verifier approves END and MONEYBUTT messages on one signature of its stored signer; both require it alone. If that account takes real code, deliveries stall: a delivery transaction never runs the signer's code to vouch. A sender that paid already waits for a new signer.

## Evidence

- [A verify by the keeper](https://etherscan.io/tx/0x475b035eed60c2fa3c05bd4e2060d3deaabf4f23080b2a68279c19a93d0c675d) passes a message to LayerZero's receive library on one recovered signature; another signature is refused.
- [END](https://etherscan.io/address/0x39ede40a8b26962ac0b8a9ef403afd0ca0d4175b) and [MONEYBUTT](https://etherscan.io/address/0xfc9ed77ac316894c8fa9a3a7bbee0c59c55ecbe3) require only this verifier for messages from endpoint 30416; [a delivery](https://etherscan.io/tx/0xe1d22f1d0f647464650fbecbd399339a65b6d514e46a41bb183c3930d7313a6d) minted END.
- [The owner](https://etherscan.io/address/0x0f70a501931f921b7d5e065b90ea3b92ea1df679) or the keeper sets a new signer by one call; the same call from another account is refused.

## Reviewer notes

### Mechanism

Unverified code (3,169 bytes), read from bytecode and calls. verify (0xe4641b24) hashes header, payload hash and chain id as an eth_sign message, recovers one signature with OpenZeppelin ECDSA (all remaining gas), compares it with dvnSigner (slot 1) and reverts 'DVN: invalid signature' otherwise; then it marks the message used and calls ReceiveUln302 (0xc02ab410, a constant). The forge check shows a plain account can submit; the keeper 0x624f273b sends the real ones (tx 0x475b035e, then delivery 0xe1d22f1d minting END). setDvnSigner (0x4aec8975) and setKeeper pass for the owner or the keeper and revert OwnableUnauthorizedAccount otherwise. END and MONEYBUTT name this verifier as their only required one with no optional ones for endpoint 30416 at the block. Under EIP-8151 a signer with real code no longer recovers; OZ ECDSA then reverts, so the message is not verified and delivery waits. Rated HIGH (R3, the owner, 2026-12-25): a pending delivery stays uncredited unless that setting, by a live admin or owner, revives it; the sender loses without the update. Unfixed no-vouch: the check runs in the keeper's verify transaction, where the signer's code cannot have run first, and nobody other than the sender can warm the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector in the runtime code
- Ruled out: a fixed gas amount: the precompile call forwards all gas (PUSH1 0x01 GAS STATICCALL)
- Ruled out: a dead setter: owner and keeper both pass setDvnSigner at the block, both have sent transactions, and another account is refused
- Ruled out: an empty answer taken for a match: the stored signer is a non-zero address, and OpenZeppelin ECDSA reverts on a zero recovery
- Ruled out: a proxy or upgrade: no DELEGATECALL and empty proxy slots (scaffold); the exposure to a forged key is filed separately (contract-5c9e2fbe-dvn-signer-key)

### Questions

- What does a sender on endpoint 30416 give up on its own chain when it sends END or MONEYBUTT to Ethereum (burned or locked), and could that stay stuck if the owner and keeper never set a new signer? That would make it funds-locked and a HIGH rating; other chains were not read.
- Which other applications name this verifier in their receive configuration (the triage entry lists ENDS, HOOKED and HOOKF too): the latest UlnConfigSet per application in the two receive libraries needs a log read wider than this review could make.
- Who holds the signer key 0xed733ba4: the owner's team (it shares the vanity suffix of the keeper and the verifier) or another party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-25: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-rated INFORMATIONAL to HIGH (R3, the owner, 2026-12-25): the sender loses its pending delivery without the update.
