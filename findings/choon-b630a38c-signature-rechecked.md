---
id: choon-b630a38c-signature-rechecked
format: 2
title: Voucher payees lose NOTES if the voucher signer's account takes real code
status: confirmed
severity: HIGH
justification: Voucher payees lose their NOTES if the signer's account takes real code; the admin can replace the
  key first.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  name: Choon
  code: verified
  code_url: https://etherscan.io/address/0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7d7e227c80d14fd82d22998bd76e38fec9487c9a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Settle open vouchers before rotating the key; the admin multisig can setAuthority, or deploy code that checks
  the signer through ERC-1271.
evidence_level: source
checks:
- id: recover
  source: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  file: Choon.sol
  line: 272
  has: signature_address = ecrecover(hash, v, r, s);
  says: ecverify recovers the voucher signer with ecrecover only
  for:
  - evidence-1
  - what
- id: compare
  source: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  file: Choon.sol
  lines:
  - 242
  - 243
  has: address signer = ecverify(message_hash, sig); return (signer == choonAuthority);
  says: the recovered address must equal the stored authority key
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  file: Choon.sol
  line: 275
  has: require(signature_address != 0x0);
  says: a recovery that returns no address makes remit fail
  for:
  - justification
  - what
- id: src-vouchers
  source: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  file: Choon.sol
  lines:
  - 160
  - 163
  has: state channel on the streaming service distributes cryptographically signed vouchers to artists on demand
  says: the source says a state channel distributes signed vouchers to artists who cash them into NOTES through
    this contract
  for:
  - action
  - evidence-1
  - justification
  - what
- id: remit
  source: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  file: Choon.sol
  line: 235
  has: Notes(notesContract).transfer(receiver, owed);
  says: remit pays the voucher beneficiary in NOTES
  for:
  - action
  - justification
  - what
- id: setter
  source: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  file: Choon.sol
  lines:
  - 212
  - 214
  has: function setAuthority(address _authority) onlyAdmin external { choonAuthority = _authority; }
  says: setAuthority replaces the stored authority key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  file: Choon.sol
  lines:
  - 188
  - 192
  has: modifier onlyAdmin() { require(msg.sender == admin); _; }
  says: only the stored admin can call setAuthority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shutdown
  source: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  file: Choon.sol
  lines:
  - 216
  - 221
  has: function shutdown() onlyAdmin external { active = false;
  says: shutdown, only admin, stops remit and sends the contract's whole NOTES balance to the admin
  for:
  - notes
- id: authority
  storage: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  slot: '1'
  is: '0x000000000000000000000000b55256d522b142e36e2bc7b13637f0dca40b87c5'
  says: the stored voucher authority is 0xb55256d522b142e36e2bc7b13637f0dca40b87c5 at the block
  for:
  - action
  - evidence-1
  - evidence-3
  - what
- id: authority-code
  code: '0xb55256d522b142e36e2bc7b13637f0dca40b87c5'
  is: empty
  says: the voucher authority's account has no code at the block
  for:
  - evidence-3
  - what
- id: admin
  storage: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  slot: '2'
  is: '0x0000000000000000000000007d7e227c80d14fd82d22998bd76e38fec9487c9a'
  says: the admin stored at slot 2 is 0x7d7e227c80d14fd82d22998bd76e38fec9487c9a at the block
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: admin-owners
  call: '0x7d7e227c80d14fd82d22998bd76e38fec9487c9a'
  fn: getOwners()(address[])
  is:
  - '0x5048530259e5c9084c3e015c2ab19861891251b5'
  - '0xfcf7a2794d066110162addce3085dfd6221d4ddd'
  - '0x6dff5b49b19d9bd2992d7695713ca86f1b385634'
  says: the admin is a multisig with three owner accounts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-threshold
  call: '0x7d7e227c80d14fd82d22998bd76e38fec9487c9a'
  fn: required()(uint256)
  is: '2'
  says: two of the three owners must confirm a multisig call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-submit
  selector: '0x7d7e227c80d14fd82d22998bd76e38fec9487c9a'
  fn: submitTransaction(address,uint256,bytes)
  says: the admin multisig can submit a call to any target
  for:
  - action
  - what
- id: admin-exec
  selector: '0x7d7e227c80d14fd82d22998bd76e38fec9487c9a'
  fn: executeTransaction(uint256)
  says: the admin multisig executes confirmed calls
  for:
  - action
  - what
- id: admin-txs
  call: '0x7d7e227c80d14fd82d22998bd76e38fec9487c9a'
  fn: transactionCount()(uint256)
  is: '66'
  says: the admin multisig has submitted 66 transactions
  for:
  - notes
- id: owner1-code
  code: '0x5048530259e5c9084c3e015c2ab19861891251b5'
  is: empty
  says: admin owner 0x5048530259e5c9084c3e015c2ab19861891251b5 has no code
  for:
  - notes
- id: owner2-code
  code: '0xfcf7a2794d066110162addce3085dfd6221d4ddd'
  is: empty
  says: admin owner 0xfcf7a2794d066110162addce3085dfd6221d4ddd has no code
  for:
  - notes
- id: owner3-code
  code: '0x6dff5b49b19d9bd2992d7695713ca86f1b385634'
  is: empty
  says: admin owner 0x6dff5b49b19d9bd2992d7695713ca86f1b385634 has no code
  for:
  - notes
- id: owner1-nonce
  nonce: '0x5048530259e5c9084c3e015c2ab19861891251b5'
  is: '7'
  says: admin owner 0x5048530259e5c9084c3e015c2ab19861891251b5 has sent 7 transactions
  for:
  - notes
- id: owner2-nonce
  nonce: '0xfcf7a2794d066110162addce3085dfd6221d4ddd'
  is: '267'
  says: admin owner 0xfcf7a2794d066110162addce3085dfd6221d4ddd has sent 267 transactions
  for:
  - notes
- id: owner3-nonce
  nonce: '0x6dff5b49b19d9bd2992d7695713ca86f1b385634'
  is: '17'
  says: admin owner 0x6dff5b49b19d9bd2992d7695713ca86f1b385634 has sent 17 transactions
  for:
  - notes
- id: active
  storage: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  slot: '4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the contract is active at the block
  for:
  - what
- id: notes-address
  storage: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  slot: '0'
  is: '0x0000000000000000000000005e6364d4534f780ae053b93b45c8b8840e683eb7'
  says: the stored notesContract is 0x5e6364d4534f780ae053b93b45c8b8840e683eb7 at the block
  for:
  - what
- id: notes-symbol
  call: '0x5e6364d4534f780ae053b93b45c8b8840e683eb7'
  fn: symbol()(string)
  is: NOTES
  says: the payout token calls itself NOTES
  for:
  - what
- id: notes-balance
  call: '0x5e6364d4534f780ae053b93b45c8b8840e683eb7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  is: '1764927444323233333380200'
  says: the contract holds about 1.76 million NOTES at the block
  for:
  - what
- id: notes-open
  call: '0x5e6364d4534f780ae053b93b45c8b8840e683eb7'
  fn: activeGroup(address)(bool)
  args:
  - '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  is: true
  says: the NOTES token lets Choon transfer its balance
  for:
  - what
- id: notes-activated
  call: '0x5e6364d4534f780ae053b93b45c8b8840e683eb7'
  fn: activated()(bool)
  is: true
  says: the NOTES token is activated
  for:
  - what
- id: no-1271
  bytecode: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent from the runtime code
  for:
  - action
  - evidence-1
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b630a38c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: Choon pays off-chain vouchers redeemed later on chain; the payee holds a signature it
    relied on and the authority signer cannot cancel it (only the separate admin multisig can pause, rotate or shut
    down), so ''Choosing between patterns'' step 2 makes this PQ-15 (voided-by-migration), not PQ-17 (migration-notice).;
    severity: INFORMATIONAL is only for migration notices; a payee''s voucher stopping payment when the signer''s
    account takes real code is a rated PQ-15 finding, LOW here because th (the card was edited after this answer)'
- who: reader-130, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'moved: Moved to root issue signature-rechecked (PQ-15, LOW, funds-loss): Choon pays NOTES against off-chain
    vouchers that a state channel distributes to artists, who hold them until redemption (Choon.sol lines 160-163).
    remit recovers the voucher signer with ecrecover and accepts only the stored authority key (lines 242-243, 272,
    275), with no ERC-1271 path. Under EIP-8151 an authority account with real code stops recovering, so a payee
    holding a voucher loses it unless it redeems first; the signer cannot cancel vouchers, and the live 2-of-3 admin
    multisig can replace the key by setAuthority (onlyAdmin) or shut down, a setting that makes this LOW. Refuter
    disagreed with the PQ-17 notice and every objection was resolved: pattern/issue/severity/impact changed to PQ-15
    signature-rechecked LOW funds-loss; title, justification and what-1 now state the payee voucher loss and off-chain
    vouchers; action says settle open vouchers before rotating and move to ERC-1271 or a new deployment; mechanism/ruled_out
    updated; src-vouchers check added. Refuter-before-edit kept; no other correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show off-chain artist vouchers recovered with ecrecover against stored authority; admin multisig can setAuthority, no ERC-1271; vouchers fail if signer takes code."
  claims: "b1272effc0f875e2c94cc9295d46326aac09d8583f3272b505bc85c2749ee92d"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: remit pays only when ecrecover (all gas, Choon.sol 272) returns choonAuthority (242-243); the payee cannot make that key's code vouch; the admin multisig can setAuthority"
  claims: "693dd970a89fa0747cc912f671a71ee4eba4ea8b4333e96c88264e234caca721"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "21ecdb020a8e653ccb20e069ccd819e4034250057b80646dd8123779ed4ec176"
related: []
---

## What happens

Choon pays artists' NOTES vouchers its authority key signs with ECDSA. If its account takes real code, payees' vouchers stop paying; the admin multisig can replace it. Neither amended rule helps: only the key's own code could vouch, which the payee cannot force; warming changes only the price.

## Evidence

- [Choon.sol](https://etherscan.io/address/0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28#code) says a state channel distributes signed vouchers to artists, and recovers each voucher signature with ecrecover against the stored authority key.
- [setAuthority](https://etherscan.io/address/0xb630a38cb8b5f3a00df576415e5efd20b7cd5e28#code) replaces that key and requires the caller to be the admin, a 2-of-3 multisig.
- The voucher authority [0xb552…87c5](https://etherscan.io/address/0xb55256d522b142e36e2bc7b13637f0dca40b87c5) is an account with no code at the block.

## Reviewer notes

### Mechanism

remit (Choon.sol line 227) requires verifyBalanceProof, which hashes the prefix, receiver and balance and recovers the signer in ecverify with ecrecover (line 272), rejecting a zero address (line 275); it returns true only when the signer equals choonAuthority (line 243), read from slot 1. setAuthority (line 212) writes choonAuthority, and onlyAdmin (line 190) requires msg.sender to be admin, read from slot 2: the contract 0x7d7e227c80d14fd82d22998bd76e38fec9487c9a, a 2-of-3 multisig (getOwners returns three EOAs with nonces 7, 267 and 17; required returns 2; submitTransaction and executeTransaction selectors are in its code). active (slot 4) is 1, and the NOTES token at slot 0 has activated() true and activeGroup[Choon] true, so remit's transfer succeeds. The source says a state channel distributes signed vouchers to artists who cash them here (lines 160-163); payees hold vouchers off-chain until remit. Under EIP-8151 ecrecover returns no address for an account with real code, so any voucher the signer's key signed fails and a payee holding one loses it unless it redeems first; setAuthority can install a new key whose vouchers work, and a 7702 delegation still recovers.

Rated HIGH (R4, the owner, 2026-12-25): voucher payees lose their NOTES without the update.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code, and verifyBalanceProof compares the recovered address only with the stored choonAuthority.
- Ruled out: The admin's setting can replace the key: setAuthority writes choonAuthority (lines 212-214) and onlyAdmin (lines 188-192) admits only the admin, the live 2-of-3 multisig at slot 2 (three EOA owners).
- Ruled out: The key is set and is not a contract: slot 1 holds 0xb55256d522b142e36e2bc7b13637f0dca40b87c5 and its account has no code.
- Ruled out: The signed path is open at the block: active (slot 4) is 1, the NOTES token's activated() and activeGroup[Choon] are true, and the contract holds 1,764,927.44 NOTES.
- Ruled out: This address is in use: no proxy slots or DELEGATECALL, and it is active and holds the NOTES.
- Ruled out: No fixed gas amount: ecverify calls ecrecover directly (line 272) with the gas Solidity forwards, so this is not a fixed-gas finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): voucher payees lose their NOTES without the update.

