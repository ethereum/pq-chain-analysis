---
id: contract-75462291-wallets-fixed-signers
format: 2
title: Fixed multisig signers must stay without real code or the wallet locks
status: candidate
severity: INFORMATIONAL
justification: Signers are fixed and each spend needs their ECDSA signatures; once enough take real code the wallet
  cannot move funds.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc'
  code: bytecode
  code_url: https://etherscan.io/address/0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc#code
  copies: 213
  family: fa5970196b3fb18066d8763e51894a06
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the wallet's funds to a new wallet before enough of its signers' accounts move to real code; its signers
  cannot be replaced.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc'
  has: 40805160008152602080820180845289905260ff8416828401526060820186905260808201859052915160019260a0808401939192601f1981019281900390910190855afa
  says: the runtime calls the ecrecover precompile (STATICCALL to address 1) on a hash, v, r, s
  for:
  - evidence-1
  - justification
  - what
- id: s0
  call: '0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x9460D4914114fA878817Cd94572e3C24B54d2D87'
  says: first stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: s1
  call: '0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x98e62842fE44A0a71De5e7Eeb1b06270330BCffd'
  says: second stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: s2
  call: '0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xb4eB31b61dB91C90C62ac320c6E084D53988AF57'
  says: third stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: s3
  call: '0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - what
- id: setup-spent
  call: '0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc'
  fn: addSigners(address[])
  args:
  - - '0x9460D4914114fA878817Cd94572e3C24B54d2D87'
    - '0x98e62842fE44A0a71De5e7Eeb1b06270330BCffd'
    - '0xb4eB31b61dB91C90C62ac320c6E084D53988AF57'
  from: '0x770d818df6edbbd9c6a7deadf2cc3b387dc89136'
  reverts: true
  says: the creator cannot call addSigners any more
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setup-signer
  call: '0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc'
  fn: addSigners(address[])
  args:
  - - '0x9460D4914114fA878817Cd94572e3C24B54d2D87'
    - '0x98e62842fE44A0a71De5e7Eeb1b06270330BCffd'
    - '0xb4eB31b61dB91C90C62ac320c6E084D53988AF57'
  from: '0x98e62842fE44A0a71De5e7Eeb1b06270330BCffd'
  reverts: true
  says: a signer cannot call addSigners either
  for:
  - action
  - evidence-2
  - justification
  - what
- id: flag
  storage: '0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the setup flag and safe-mode byte are both zero
  for:
  - what
- id: callergate
  bytecode: '0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc'
  has: 33610bcf56
  says: 'the four signature-gated paths pass CALLER to the signers-array lookup, a plain storage read with no
    recovery, so a signer submits the spend'
  for:
  - what
- id: payout
  bytecode: '0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc'
  has: 156108fc02
  says: 'the ETH payout computes the 2,300-gas transfer stipend for the destination the signed operation names'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-75462291, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: a signer with real code still counts as msg.sender (isSigner(CALLER), no code-size test);
    only its signature stops counting; title/justification/action: the wallet needs the caller to be a signer plus
    a signature from a different signer, so it works while one signer without code remains; lock needs every signer
    without code gone, so ''before any'' is wrong; what-1: omit nothing; say it is 2-of-3 (sender is one signer,
    signature from another); dormant: no calls in 90 days and about 1 USD he (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified BitGo-style 2-of-3 wallet (this row stands for 213 addresses on this code; this card
    is this address only; holds about 0.00065 ETH, no call in 90 days): three fixed signers in storage; addSigners
    is creator-only, its setup flag is spent (reverts for the creator and for a signer) and it is the only writer
    of the signer array; ecrecover with no ERC-1271 path: moved from rotate-signer-before-migrating to wallets-fixed-signers,
    INFORMATIONAL PQ-17, candidate (unverified). Refuter disagreed; I corrected the card: the refuter showed that
    a signer with real code still counts as the caller (isSigner(CALLER), no code test) and only its signature stops
    counting, so the wallet works while enough signers without real code remain and ''before any signer migrates''
    overstated it. The title now reads ''Fixed multisig signers must stay without real code or the wallet locks'',
    the justification and action say ''once enough take real code'' and ''before enough of its signers move'', and
    the third sentence says a signer with real code ''can no longer sign''; the 2-of-3 shape (sender one signer,
    signature another) rests on the author''s and the refuter''s bytecode reading and is not on the card. Dormancy
    is in the header (0 transactions in 90 days). The other 212 wallets on this code were not read.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s account first in the same transaction, whose code vouches for the second signature; the ETH payout computes the 2,300-gas transfer stipend for a destination the signed operation names, which the signers can point at an account that accepts it, so nothing else locks'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: I checked the move's three elements. Who submits: the spend paths gate on isSigner(CALLER), a plain storage read with no recovery (callergate), so a migrated signer still submits and calls the co-signer's wallet first in the same transaction to vouch for the second signature. Signers are provably fixed: addSigners reverts for the creator and for a signer and its setup flag is spent, with no delegatecall. Nothing else locks: the recipient is named by the signed operation, so the signers can always direct the payout to a receivable destination. The card's own payout check shows a 2,300-gas stipend rather than the all-remaining-gas the fixed note claims, but that changes no outcome."
  claims: "29b6f45dfe3368ae3468189c41c07e226c4b9cb961a858c0412b34906deffc1d"
related: []
---

## What happens

The wallet moves funds on ECDSA signatures from its three stored signers. The signers are fixed: the one-time setup call is spent and nothing else replaces them. A signer whose account takes real code can no longer sign for the wallet; an EIP-7702 delegation keeps working.

## Evidence

- [Runtime code](https://etherscan.io/address/0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc#code) recovers signatures with the ecrecover precompile; the three signers are in storage.
- [The setup call](https://etherscan.io/address/0x75462291e6fcf7250cd7c6feaea678b59ec7c0fc#readContract) addSigners reverts for its creator and for a signer at the pinned block.

## Reviewer notes

### Mechanism

Unverified BitGo-style 2-of-3 wallet, read from bytecode. Spend path: calls the ecrecover precompile (STATICCALL to address 1 with hash, v, r, s), then loops over the signers array (slot 1, three entries) and requires a match. addSigners(address[]) (0xe8906a2d) needs the caller to be the creator in slot 0, the length to be 3 and a flag (byte 1 of slot 2) to be set; it clears the flag. The spend paths gate on isSigner(CALLER) (CALLER passed to the signers-array scan), a plain storage read, and the ETH payout computes the 2,300-gas transfer stipend for a destination the signed operation names. Flag is 0 at the block, so it reverts. The only writes to the signers array are in that function. No delegatecall, no proxy slots.

### Checks

- Header facts: this address alone, at block 26,438,999; 213 addresses run this code.
- Ruled out: a replace or upgrade path: addSigners reverts from the creator and from a signer; the code has no delegatecall.
- Ruled out: an ERC-1271 path for signers with real code: the recovery loop has none (read from bytecode, not verified source).
- Ruled out: Not read: the spend functions' lines (unverified); the claim that sender and signer must be two different signers rests on my reading of the bytecode.
- Ruled out: The wallet holds about 1 USD of ETH and no call in 90 days: dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
