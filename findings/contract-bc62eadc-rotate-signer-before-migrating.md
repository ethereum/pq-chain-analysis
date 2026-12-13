---
id: contract-bc62eadc-rotate-signer-before-migrating
format: 2
title: Price feed stalls if its signer key moves to real code before rotation
status: candidate
severity: INFORMATIONAL
justification: Its signature check fails only if the signer key's account takes real code; the admin can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  code: bytecode
  code_url: https://etherscan.io/address/0xbc62eadcb2ca74519c50f092edcb694a904f3db6#code
  copies: 3
  family: 26b2555280761fc280758138f8010d9d
  upgradeable: 'no'
  admin: '0x94d58e48e92d8010a4b5b3ab0da63d2f7ea28157'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the signer with setSigner before the signing key's account takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: upd
  selector: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  fn: updatePrice(uint256,uint256,bytes)
  says: the code has the updatePrice function that takes a signed price
  for:
  - evidence-1
  - what
- id: signer
  call: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  fn: signer()(address)
  is: '0xbdb30eeecfc12f96c322ba90e9e1a014f2e3dc09'
  says: the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0xbdb30eeecfc12f96c322ba90e9e1a014f2e3dc09'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: setsel
  selector: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  fn: setSigner(address)
  says: the code has a setSigner function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotated
  bytecode: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  has: 6296f2c03e939addc50f67bbb5731c01fd0fa8f5bb6e94466c4dc09428dbdf3b
  says: the code emits SignerRotated(address,address), the event of a signer replacement
  for:
  - action
  - evidence-1
- id: setadmin
  call: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x94d58e48e92d8010a4b5b3ab0da63d2f7ea28157'
  is: ''
  says: the admin can call setSigner without a revert
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setother
  call: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xaef1b631'
  says: another caller is refused by setSigner
  for:
  - action
  - evidence-2
  - what
- id: admin
  call: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  fn: admin()(address)
  is: '0x94d58e48e92d8010a4b5b3ab0da63d2f7ea28157'
  says: the admin that can replace the signer
  for:
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x94d58e48e92d8010a4b5b3ab0da63d2f7ea28157'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
- id: adminnonce
  nonce: '0x94d58e48e92d8010a4b5b3ab0da63d2f7ea28157'
  is: 108
  says: the admin has sent 108 transactions, so its key is live
  for:
  - evidence-2
- id: valid
  call: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  fn: validUntil()(uint256)
  is: '1794716046'
  says: the stored price is valid until timestamp 1,794,716,046
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's timestamp is later than validUntil
  for:
  - what
- id: stale
  call: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  fn: read()(uint256)
  reverts_with: '0xabe81c93'
  says: read() reverts because the price has expired
  for:
  - what
- id: peek
  call: '0xbc62eadcb2ca74519c50f092edcb694a904f3db6'
  fn: peek()(uint256,bool)
  is:
  - '0'
  - 'false'
  says: peek() reports no valid price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc62eadc-rs, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: not ''breaks only if the signer migrates'' - the real update tx 0x0e77... runs
    out of gas under EIP-8151 alone; a rated breaks-at-activation finding (PQ-18, tight sender gas limit) is missing
    for this feed''s update path; what-2: the delegated-signer replay also fails (out of gas), so ''a delegation
    keeps working'' holds only with a higher gas limit; the card should say so (the card was edited after this answer)'
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (migration notice, candidate: unverified code, signer holder and
    project open). Refuter objections: justification now limited to the signature check; the activation gas failure
    of tx 0x0e77b7b6 is the router''s sender gas limit, on the row added for 0xf31ce8659c5b7563b2668fdd9c8b14ac2a9782c5,
    as when this oracle''s sender-gas-limits row was removed; the 7702-delegation sentence was dropped since the
    delegated replay also runs out of gas.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one stored signer replaceable by a live admin, a migration notice at INFORMATIONAL kept as a candidate with its open questions."
  claims: "9df30a0ad7edac97c8772a3a4d230f4ac4932454575f0070876a6f708c98be44"
related: []
---

## What happens

This price feed takes a new price only with an ECDSA signature from one stored signer key, which the admin can replace. If that key's account takes real code, new prices are refused until the admin sets another signer. At this block the last price has expired and read() reverts.

## Evidence

- The [bytecode](https://etherscan.io/address/0xbc62eadcb2ca74519c50f092edcb694a904f3db6#code) recovers the updatePrice signer with ECDSA and compares it with the stored signer, set by setSigner.
- Its [admin](https://etherscan.io/address/0x94d58e48e92d8010a4b5b3ab0da63d2f7ea28157), an account that has sent 108 transactions, can call setSigner; other callers are refused.

## Reviewer notes

### Mechanism

updatePrice(uint256 price, uint256 validUntil, bytes sig) (selector 0x24c668a2) requires a non-zero price and validUntil not in the past, hashes the message, calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL), requires a non-zero result equal to the signer in slot 1, then stores the price and validUntil and emits PriceUpdated with msg.sender. setSigner (0x6c19e783) and setAdmin (0x704b6c02) are admin-only (slot 0, revert 0xaef1b631 for others) and emit SignerRotated / AdminTransferred. read() reverts with 0xabe81c93 once validUntil has passed; peek() then returns (0, false). The code has no CALL, so it moves no ETH or tokens. The only update in the dossier's window (tx 0x0e77b7b6...7841, block 26,417,887) was pushed through contract 0xf31ce8659c5b7563b2668fdd9c8b14ac2a9782c5, which emitted PriceUpdated with that sender; that contract relies on this feed.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or second path for a signer with code: the runtime code has one STATICCALL (to the precompile) and no CALL, and the recovered address is only compared with slot 1 (decompiled reading).
- Ruled out: a fixed gas amount: the recovery forwards GAS (bytes 60015afa), so no constant below 6,100 is given to the precompile.
- Ruled out: the replay of tx 0x0e77b7b668d497d6786e2475a126ec228c9c8fec80fe6213dd609af71b997841 fails under EIP-8151 alone with OutOfGas at 297,288 gas, exactly the sender's gas limit, in a transaction sent to 0xf31ce8659c5b7563b2668fdd9c8b14ac2a9782c5; that is a sender-gas-limit issue of that contract (its senders set the limit), not a fixed amount here, and is not cited on this card.
- Ruled out: the key unset or already a contract: signer() is 0xbdb30eee...dc09, an account with no code and nonce 0 at the block.
- Ruled out: an admin unable to act: admin() is 0x94d58e48...8157, an account without code that has sent 108 transactions; an eth_call of setSigner from it succeeds, from another address it reverts.
- Ruled out: two more addresses run this code (the study's family); their state is not read here.

### Questions

- Who holds the signer key 0xbdb30eeecfc12f96c322ba90e9e1a014f2e3dc09 (it has never sent a transaction), and which project runs this feed? Neither the chain nor verified source names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
