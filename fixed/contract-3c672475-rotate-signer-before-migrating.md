---
id: contract-3c672475-rotate-signer-before-migrating
format: 2
title: Payment contract stops if its owner's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed payments work until the owner's account takes real code; the owner can hand the role to a
  new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c6724759a5f379952aedac23fb4621121fc46ea'
  code: bytecode
  code_url: https://etherscan.io/address/0x3c6724759a5f379952aedac23fb4621121fc46ea#code
  copies: 1
  upgradeable: 'no'
  admin: '0xac01573c2b0ba8239a15e6d20bc2f3933b76101d'
value:
  usd: 127
  basis: held
activity:
  txs_90d: 56
impact: liveness
action: Transfer ownership to a new key before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: tx
  tx: '0xe8eac8ff3265a75c2ed066cbc811795e4debd13c0d0fb16395fd65bacffbc0bc'
  to: '0x3c6724759a5f379952aedac23fb4621121fc46ea'
  ok: true
  says: a signed payment call to this contract succeeded
  for:
  - evidence-1
  - what
- id: signed-ok
  call: '0x3c6724759a5f379952aedac23fb4621121fc46ea'
  data: '0xa55a71b2000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000982150000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000054245cb7aa177963d6da8e590000000000000000000000000000000000000000000000000000003ca1777bc20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000006ac07bc56a4263c100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c5198dcbca76a86a9389b1a99b12138ee54f539a000000000000000000000000000000000000000000000000000000006ac089570000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bdd212e8683063a625b3485cec4f21a1234c05170000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000271000000000000000000000000000000000000000000000000000000000000000415ea78aca82bc8b67292666cada69b7fd59c118707a3e4999d55d37a34906786c4987a4bc78a26083a75b6459c051c707372e9e9fd84341d14934288504c854d91c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  at: 26109235
  is: 0x
  says: the signed payment succeeds when any address sends it
  for:
  - justification
  - what
- id: signed-bad
  call: '0x3c6724759a5f379952aedac23fb4621121fc46ea'
  data: '0xa55a71b2000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000982150000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000054245cb7aa177963d6da8e590000000000000000000000000000000000000000000000000000003ca1777bc20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000006ac07bc56a4263c100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c5198dcbca76a86a9389b1a99b12138ee54f539a000000000000000000000000000000000000000000000000000000006ac089570000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bdd212e8683063a625b3485cec4f21a1234c05170000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000271000000000000000000000000000000000000000000000000000000000000000415ea78acb82bc8b67292666cada69b7fd59c118707a3e4999d55d37a34906786c4987a4bc78a26083a75b6459c051c707372e9e9fd84341d14934288504c854d91c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  at: 26109235
  reverts_with: Invalid signature
  says: the same call with one byte of the signature changed is refused
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3c6724759a5f379952aedac23fb4621121fc46ea'
  fn: owner()(address)
  is: '0xac01573c2b0ba8239a15e6d20bc2f3933b76101d'
  says: the owner at the block
  for:
  - action
  - justification
- id: rotate
  selector: '0x3c6724759a5f379952aedac23fb4621121fc46ea'
  fn: transferOwnership(address)
  says: the owner can hand ownership to another key
  for:
  - action
  - evidence-2
  - justification
- id: ecrecover
  bytecode: '0x3c6724759a5f379952aedac23fb4621121fc46ea'
  has: 60015afa
  says: the ecrecover precompile is called with all remaining gas
  for:
  - what
- id: no1271
  selector: '0x3c6724759a5f379952aedac23fb4621121fc46ea'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 path
  for:
  - notes
- id: owner-compare
  bytecode: '0x3c6724759a5f379952aedac23fb4621121fc46ea'
  has: 73ffffffffffffffffffffffffffffffffffffffff805f541691160361219a57
  says: the recovered signer is compared with storage slot 0; a mismatch jumps to the Invalid signature revert at
    0x219a
  for:
  - what
- id: slot0
  storage: '0x3c6724759a5f379952aedac23fb4621121fc46ea'
  slot: '0x0'
  is: '0x000000000000000000000000ac01573c2b0ba8239a15e6d20bc2f3933b76101d'
  says: storage slot 0 holds the owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c672475-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payment contract: a payment goes through when its signature recovers, with ECDSA,
    to the owner kept in slot 0 (the bytecode compares the recovered address with slot 0 and reverts Invalid signature
    otherwise); the owner can hand ownership to a new key. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode
    evidence. The refuter agreed; the owner comparison was added after the card verifier found it unbacked.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that passes: the owner sent the cited tx, which moved USDT; the recovered signer is compared with slot 0, which holds the owner; transferOwnership exists. INFORMATIONAL PQ-17 follows because only the owner moving to real code breaks it, and the open question keeps the card a candidate."
  claims: "51eb903d669fe597d647087c3e70a077b19d29439ea6156e617da2df785512ef"
related: []
---

## What happens

This contract moves a payer's tokens to a merchant, minus a fee, when the call carries a valid signature; anyone can send the call. The signature must recover to the owner, with ECDSA, so payments stop if the owner's account moves to real code; an EIP-7702 delegation keeps working.

## Evidence

- [A signed payment](https://etherscan.io/tx/0xe8eac8ff3265a75c2ed066cbc811795e4debd13c0d0fb16395fd65bacffbc0bc) sent by the owner moved USDT from the payer to a merchant through this contract.
- [The contract's code](https://etherscan.io/address/0x3c6724759a5f379952aedac23fb4621121fc46ea#code) is unverified; it has transferOwnership and refuses a tampered signature with "Invalid signature".

## Reviewer notes

### Mechanism

Selector 0xa55a71b2 (and 0x0e88fb91) takes a payment order and a 65-byte signature, checks a time-bounded nonce, recovers the signer through the ecrecover precompile with all remaining gas (PUSH1 01 GAS STATICCALL), reverts 'Invalid signature' on mismatch, then pulls the payer's tokens to the merchant and the fee. The recovered address is compared with slot 0, which holds the owner (bytes 0x1d0b-0x1d2b). transferOwnership (0xf2fde38b) is owner-only (OwnableUnauthorizedAccount 0x118cdaa7).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards GAS, not a constant.
- Ruled out: a caller gate on the signed path: the same call from 0x...dEaD succeeds at block 26109235.
- Ruled out: ERC-1271: no isValidSignature selector 0x1626ba7e in the code.

### Questions

- Whether an owner-only function can make the same payment without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
