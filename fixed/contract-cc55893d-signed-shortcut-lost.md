---
id: contract-cc55893d-signed-shortcut-lost
format: 2
title: Aurus Token's unused signed transfer would refuse holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only if the owner opens signed transfers would a holder with real code lose them; transfer still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc55893d98a35714a7147a17b3629f0d7b9f7abb'
  code: bytecode
  code_url: https://etherscan.io/address/0xcc55893d98a35714a7147a17b3629f0d7b9f7abb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x75ba85f3c236b826f7b5921903a9e2853d9b02c6'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before opening signed transfers, tell holders whose accounts take real code to use transfer instead.
evidence_level: bytecode
checks:
- id: gate
  call: '0xcc55893d98a35714a7147a17b3629f0d7b9f7abb'
  fn: betaDelegatedTransfer(bytes,address,uint256,uint256,uint256,uint256)(bool)
  args:
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '0'
  - '0'
  - '99999999'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Beta feature only accepts whitelisted delegates
  says: a signed transfer from a caller that is not a whitelisted delegate is refused at the block
  for:
  - evidence-1
  - what
- id: sel
  selector: '0xcc55893d98a35714a7147a17b3629f0d7b9f7abb'
  fn: betaDelegatedTransfer(bytes,address,uint256,uint256,uint256,uint256)
  says: the code has the signed transfer function
  for:
  - evidence-1
- id: typehash
  bytecode: '0xcc55893d98a35714a7147a17b3629f0d7b9f7abb'
  has: 4265746144656c6567617465645472616e73666572286164647265737320746f
  says: the code holds the EIP-712 type string BetaDelegatedTransfer(address to, ...)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xcc55893d98a35714a7147a17b3629f0d7b9f7abb'
  has: 6572726f722064657465726d696e696e672066726f6d20616464726573732066
  says: the code reverts with 'error determining from address from signature' when the recovery fails
  for:
  - what
- id: badsig
  bytecode: '0xcc55893d98a35714a7147a17b3629f0d7b9f7abb'
  has: 696e73756666696369656e742066756e6473206f7220626164207369676e6174
  says: the code debits the recovered holder, reverting 'insufficient funds or bad signature'
  for:
  - what
- id: whitelister
  call: '0xcc55893d98a35714a7147a17b3629f0d7b9f7abb'
  fn: betaDelegateWhitelister()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no delegate whitelister is set at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xcc55893d98a35714a7147a17b3629f0d7b9f7abb'
  fn: owner()(address)
  is: '0x75ba85f3c236b826f7b5921903a9e2853d9b02c6'
  says: the token's owner at the block
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x75ba85f3c236b826f7b5921903a9e2853d9b02c6'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x75ba85f3c236b826f7b5921903a9e2853d9b02c6'
  is: 12
  says: the owner has sent 12 transactions
  for:
  - notes
- id: setwlowner
  call: '0xcc55893d98a35714a7147a17b3629f0d7b9f7abb'
  data: '0x97d60d560000000000000000000000000000000000000000000000000000000000000002'
  from: '0x75ba85f3c236b826f7b5921903a9e2853d9b02c6'
  is: 0x
  says: setBetaDelegateWhitelister called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setwldeny
  call: '0xcc55893d98a35714a7147a17b3629f0d7b9f7abb'
  data: '0x97d60d560000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: only Whitelister or Owner
  says: anyone else is refused setting the whitelister
  for:
  - what
- id: transfer
  call: '0xcc55893d98a35714a7147a17b3629f0d7b9f7abb'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x75ba85f3c236b826f7b5921903a9e2853d9b02c6'
  is: 'true'
  says: a holder moves its own balance by a direct call with no signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cc55893d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Aurus Token (Au), Paxos-style code with a signed transfer through a whitelisted delegate;
    no whitelister or delegate is set at the block, but the owner (a live EOA) can set one, so the card states it
    as dormant. No ERC-1271 path; plain transfer stays open. A migration notice (PQ-19, INFORMATIONAL, was LOW);
    a candidate on bytecode evidence. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every card check that ran passes; only the source fetch for this unverified address could not run (Blockscout HTTP 500, Sourcify 404)."
  claims: "61d1183995a2423d40ea5c2c5e5ef618ce6be4a82c11e25b2b7ce3f76bd496a4"
related: []
---

## What happens

Aurus Token has a signed transfer: a whitelisted delegate submits a holder's ECDSA signature and the token debits the recovered holder. No whitelister or delegate is set at the block; the owner can set one. A holder whose account takes real code would lose it; transfer still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0xcc55893d98a35714a7147a17b3629f0d7b9f7abb#code) signs BetaDelegatedTransfer and refuses callers that are not whitelisted delegates.
- Its [read functions](https://etherscan.io/address/0xcc55893d98a35714a7147a17b3629f0d7b9f7abb#readContract) show no delegate whitelister set; the owner, an account without code, can set one.

## Reviewer notes

### Mechanism

Unverified code of the Paxos token template. betaDelegatedTransfer (0x21ab11f7) and the batch (0x1b670561) first require the caller to be a whitelisted delegate (revert 'Beta feature only accepts whitelisted delegates'), require a 65-byte signature, check the deadline, build an EIP-712 BetaDelegatedTransfer hash, recover the signer ('error determining from address from signature' on zero), check its sequence number and debit it ('insufficient funds or bad signature'). betaDelegateWhitelister is zero; setBetaDelegateWhitelister accepts the whitelister or the owner ('only Whitelister or Owner'), and a call from the owner succeeds at the block. The owner 0x75ba...02c6 is an account without code, nonce 12. transfer moves the caller's own balance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: none of the code's revert strings or selectors name one; judged from bytecode only.
- Ruled out: a path closed for good: the owner is live and can set a whitelister, which can whitelist delegates.
- Ruled out: unused implementation: no proxy points here in the scan, and initialize() reverts 'already initialized'; owner and supply are set (1,000 Au).
- Ruled out: a break with nobody migrating: no replay or real recovery is listed for this address, and no transaction called it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
