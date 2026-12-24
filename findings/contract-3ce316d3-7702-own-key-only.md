---
id: contract-3ce316d3-7702-own-key-only
format: 2
title: Account's funds lock if it takes its DeBox7702Account logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ce316d3b3d9a20f3e48e9da4d95892773e29f8e'
  code: decompiled
  code_url: code/0x39723c4382a4d5924acec3e229cfc0fd349b5fb9b1273f82cfd8b164385d3cc0.sol
  copies: 266
  family: '0xcb259538dd699e7e146ff7252f87a4fb13dda6628655068cd797ceda30196d8c'
  admin: '0xc248edad808faa531e7fd0b64ea5f97d122f0ab5'
value:
  usd: 542
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before giving this account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x3ce316d3b3d9a20f3e48e9da4d95892773e29f8e'
  is: delegation
  target: '0x14eb85c766a24fa18a2008d9d2ba69344830e938'
  says: the account's code is an EIP-7702 delegation to the unverified logic 0x14eb...e938
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x3ce316d3b3d9a20f3e48e9da4d95892773e29f8e'
  is: 417
  says: the account has nonce 417
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3ce316d3b3d9a20f3e48e9da4d95892773e29f8e'
  is: '295016346132764930'
  says: the account holds 0.295 ETH
  for:
  - evidence-3
- id: domain
  call: '0x3ce316d3b3d9a20f3e48e9da4d95892773e29f8e'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000003ce316d3b3d9a20f3e48e9da4d95892773e29f8e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000104465426f78373730324163636f756e7400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000676302e342e3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the account's EIP-712 domain names DeBox7702Account, version v0.4.0
  for:
  - what
- id: own
  bytecode: '0x14eb85c766a24fa18a2008d9d2ba69344830e938'
  has: 60018060a01b03163014
  says: the recovered signer is compared with ADDRESS, the account itself (pc 0x0f3d)
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
  - whose
- id: rec
  bytecode: '0x14eb85c766a24fa18a2008d9d2ba69344830e938'
  has: 60015afa
  says: the recovery calls the precompile with all remaining gas (pc 0x1578)
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x14eb85c766a24fa18a2008d9d2ba69344830e938'
  has: '30330361075357'
  says: the batch skips the signature only when CALLER equals ADDRESS (pc 0x05f9)
  for:
  - action
  - what
- id: relayer
  bytecode: '0x14eb85c766a24fa18a2008d9d2ba69344830e938'
  has: 61076733610e15565b1561025957
  says: any other caller must pass the isRelayer check (pc 0x075f)
  for:
  - evidence-1
  - what
- id: unauth
  bytecode: '0x14eb85c766a24fa18a2008d9d2ba69344830e938'
  has: 6282b42960e81b
  says: a failed relayer or signature check reverts Unauthorized()
  for:
  - evidence-1
  - what
- id: selfok
  call: '0x3ce316d3b3d9a20f3e48e9da4d95892773e29f8e'
  data: '0x3b9d435a00000000000000000000000000000000000000000000000000000000000000805ec00000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3ce316d3b3d9a20f3e48e9da4d95892773e29f8e'
  is: 0x
  says: an unsigned batch succeeds when the account calls itself
  for:
  - what
- id: owner
  call: '0x14eb85c766a24fa18a2008d9d2ba69344830e938'
  fn: owner()(address)
  is: '0xc248edad808faa531e7fd0b64ea5f97d122f0ab5'
  says: the logic's owner is 0xc248...0ab5, an immutable in the code
  for:
  - evidence-2
  - what
- id: setrel
  bytecode: '0x14eb85c766a24fa18a2008d9d2ba69344830e938'
  has: 7f000000000000000000000000c248edad808faa531e7fd0b64ea5f97d122f0ab56001600160a01b03163303610259577f00000000000000000000000014eb85c766a24fa18a2008d9d2ba69344830e938
  says: setRelayer needs the owner as caller and runs only at the logic itself
  for:
  - evidence-2
  - what
- id: richest
  code: '0xd73d44149deb8aabd4b53197654a286dedfda827'
  is: delegation
  target: '0x14eb85c766a24fa18a2008d9d2ba69344830e938'
  says: the family's richest account in the dossier delegates to the same logic
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
- id: owner-cannot-set
  call: '0x3ce316d3b3d9a20f3e48e9da4d95892773e29f8e'
  data: '0xecd8dc3a000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc248edad808faa531e7fd0b64ea5f97d122f0ab5'
  reverts_with: '0x72674b42'
  says: the logic's owner, setting a relayer through the account, is refused
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3ce316d3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 delegation to unverified ''DeBox7702Account'' v0.4.0 logic 0x14eb...e938 (267 accounts;
    richest 0xd73d...a827). A batch runs as a self-call, or from a listed relayer with a signature recovering to
    the account itself; isValidSignature accepts only the account''s own key; the fixed owner 0xc248...0ab5 can
    only manage relayers. As real code the account could neither sign nor send: INFORMATIONAL PQ-20, funds-locked,
    candidate (bytecode). Refuter agreed with no objection.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account logic runs a relayed batch only when the signature recovers to the account's own address. All 15 checks re-ran ok on the node at block 26,438,999."
  claims: "10dbaa1afdf68d24a647368a839c616b547611fc27be63ee869cc5774e11eded"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show recovery compared with ADDRESS, the self-call branch and relayer gate; owner-cannot-set call reverts; selfok passes; 0.295 ETH held under a live delegation"
  claims: "2d851aa4eb15808f9a5d7b6f3c08f37c4db358e3ebcae13678cac332dc7cc77e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relayed batches need a signature recovering to ADDRESS (own, relayer, unauth); the self path (self, selfok) dies under EIP-3607; the immutable owner can only set relayers (owner-cannot-set)"
  claims: "62d5f31fbc379ba0d06e2623471939ff28fcfaabd19ef0a917d77ac7e8db2a65"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 242 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "7e9e15b732dd164874e079de474a175c9e9cb4f91ea256d58f8a765037688477"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 266, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "72af9de7395fa6674644258e4aa5aa44a98693d4c247f535312467e5e4129f35"
related: []
---

## What happens

This account runs unverified DeBox7702Account logic through an EIP-7702 delegation, which keeps working. A batch runs when the account calls itself, or when a relayer the logic's owner listed submits the account's own signature. As real code it could neither sign nor send: its funds lock.

## Evidence

- The [account logic](https://etherscan.io/address/0x14eb85c766a24fa18a2008d9d2ba69344830e938#code) runs a relayed batch only when the signature recovers to the account's own address.
- Its owner, fixed in the code, can only list relayers; it cannot change whose key signs for the [account](https://etherscan.io/address/0x3ce316d3b3d9a20f3e48e9da4d95892773e29f8e).
- The [account](https://etherscan.io/address/0x3ce316d3b3d9a20f3e48e9da4d95892773e29f8e) has nonce 417 and holds 0.295 ETH.

## Reviewer notes

### Mechanism

EOA (nonce 417) delegated by EIP-7702 to unverified logic 0x14eb85c766a24fa18a2008d9d2ba69344830e938 (5,614 bytes; its EIP-712 domain, read through the account, is DeBox7702Account v0.4.0). Batch 0x3b9d435a (calls, nonce, deadline, signature) checks the deadline and a one-time nonce, then: when CALLER == ADDRESS (pc 0x05f9) it runs the calls without a signature; otherwise CALLER must be a relayer (isRelayer, read from the logic's own storage by STATICCALL, pc 0x075f; else Unauthorized() 0x82b42900), and the EIP-712 digest must recover (precompile with all gas, pc 0x157a) to ADDRESS (pc 0x0f3d). isValidSignature (0x1626ba7e) returns the magic value only when the hash, or its eth-signed form, recovers to ADDRESS. The owner 0xc248edad808faa531e7fd0b64ea5f97d122f0ab5 is an immutable (owner()); setRelayer 0xecd8dc3a and 0xa2c575fb require CALLER == owner and ADDRESS == the logic itself, and write only the relayer flags. No stored signer. As a delegation all of this keeps working; with this logic as real code the recovery returns nothing, nothing matches ADDRESS, and the account cannot send (EIP-3607), so the self path is gone too: its ETH locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 266 accounts delegate to this code (its copies list).
- Ruled out: a stored key or a key the admin can set: the only stored settings are the relayer flags, which the immutable owner 0xc248edad808faa531e7fd0b64ea5f97d122f0ab5 writes; a relayer only submits, the signature must still recover to ADDRESS.
- Ruled out: an ERC-1271 path for another key: isValidSignature compares the recovered address with ADDRESS only.
- Ruled out: breaks-by-itself: the recovery forwards all gas; the family replay 0x259b6d70a327af45f42625cacb7cd1cded2afb93d540f07ed30031150aa80f75 (another account, 0xd79ead367b8338a4107bec5a7f685631fe0f3d4e, not cited) succeeds under EIP-8151 and reverts only with the logic as real code there.
- Ruled out: unused-implementation: a live EOA (nonce 417, 0.295 ETH); its last calls in the dossier are self-sent batches. EIP-7702 accounts get no per-copy rows: this row carries the family's card.
- Ruled out: a relayer with a wrong signature was not called: new reverting calls with custom errors did not answer through the gateway; the bytecode checks back the relayer gate instead.
- Ruled out: old card: filed LOW, liveness; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked. No other filed card names this logic or its owner; findings/deboxtoken-32b77729-signed-shortcut-lost.md is a token, unrelated code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 267 -> 266, all accounts on the delegate at the block; keyed by it (#3670).
