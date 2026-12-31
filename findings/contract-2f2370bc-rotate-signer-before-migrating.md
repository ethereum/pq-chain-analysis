---
id: contract-2f2370bc-rotate-signer-before-migrating
format: 2
title: Header signers must rotate their keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: For the key set, nothing breaks until a signer takes real code; the relayer's gas limit is a separate
  card.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  code: bytecode
  code_url: https://etherscan.io/address/0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 406
impact: liveness
unfixed: third-party
action: Rotate a signer's key out of the stored set, through a header the current signers approve, before moving
  its account to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  has: 638baa579f60e01b815260040160405180910390fd5b826001
  says: a seal that recovers the zero address reverts with InvalidSignature
  for:
  - what
- id: unknown-signer
  bytecode: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  has: 635e4b9f7560e01b815260040160405180910390fd5b868481
  says: a recovered signer not in the supplied validator list reverts with UnknownSigner
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  bytecode: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  has: 610d0f84600261253f565b610d1a84600361253f565b11
  says: the summed power of the recovered signers is tested against the total with factors 3 and 2
  for:
  - what
- id: set-match
  bytecode: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  has: 6002546103a98360a00151846101000151856101200151610966
  says: the supplied validator list and powers must hash to the commitment kept in storage slot 2
  for:
  - action
  - what
- id: rotate
  bytecode: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  has: 60025481146104f0576002819055
  says: when an accepted tip header carries a different validator set, its commitment overwrites storage slot 2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: commitment
  storage: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  slot: '0x2'
  is: '0x6d2fc55cfb79b981a1a593a669209dd34d88a61f075c0c0781741d922521da5a'
  says: the stored signer-set commitment at the block
  for:
  - notes
- id: no-rotation
  storage: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the list of set changes is empty: the signer set has never been replaced'
  for:
  - what
- id: anchored
  call: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  fn: hasReceiptsRoot(uint256)(bool)
  args:
  - 973671
  is: true
  says: the header at the stored tip, number 973,671, is stored
  for:
  - evidence-2
  - what
- id: tx
  tx: '0xf7833708c2d6727cfd2821b6120c04e2fc48a74c161d2aebef27bb363d614771'
  to: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  ok: true
  says: a header submission with ECDSA seals succeeded in block 26,357,668
  for:
  - evidence-2
- id: no-1271
  selector: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no-owner
  selector: '0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: signer-code
  code: '0x2e8462e383a1d516cfbf13d7cf4826ce77b4b91e'
  is: empty
  says: 'a signer recovered 137 times in the traced window has no code: an ECDSA key controls it'
  for:
  - notes
- id: search
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6c10cab2ea7b26dbf1ed227b0ca2cdb783940790/triage-questions/README.md
  says: "who reads the headers stored here, and what those contracts do on a message"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f2370bc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern/severity: real submissions fail under EIP-8151 alone at the relayer''s gas limit (OutOfGas
    at 310,230 and 309,230 gas); by patterns.md step 1 this is PQ-18, LOW, raise the gas limit, not an INFORMATIONAL
    PQ-17 notice; justification/title: ''works until a signer moves to real code'' is false; the card should say
    the relayer must raise its gas limit before activation, and rotate signers before migrating; what-2 (minor):
    a migrated signer''s seal makes the whole submission revert unless the rel (the card was edited after this answer)'
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified header store: block headers are accepted when ECDSA signers holding enough of a stored
    weighted set sign them; only a header the current signers approve can replace the set (never replaced). INFORMATIONAL
    PQ-17, candidate from bytecode. The refuter objected that the change alone breaks real submissions and that
    a migrated signer''s seal reverts the whole submission. Resolved by the reader: the out-of-gas failure at the
    relayer''s own limit is this address''s separate sender-gas-limits row (LOW PQ-18), so the justification now
    scopes this notice to the key set and names the gas card; what-2 now says a seal from a signer with real code
    reverts the submission and must be left out.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks pass: one ecrecover STATICCALL, set-commitment match on slot 2, rotation writes slot 2 and pushes slot 3 (0x45f-0x4bb), slot 3 empty; no CALLER/1271/owner path."
  claims: "9d2fe82eb9e5c53ddc2974d47aeec02caeaa7f98e68b38ac82dcfe455b50ee95"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the seal recovery with all gas, the stored set and its commitment, the set replaced only by a header the current signers approve, no owner or upgrade path and no ERC-1271 path, all re-read from the deployed code; the one contract that reads the headers pays nobody out on them; INFORMATIONAL: nobody's money waits on it"
  claims: "14d398965a2917312c8fe4bea9a3fa88121a6ceb23312de62e2be3d6acc8b10c"
related: []
---

## What happens

It stores block headers signed with ECDSA by enough of a stored signer set's voting power. A seal from a signer with real code makes a submission revert, so it must be left out (7702 delegation still works). A signed header carrying a new set replaces it; the set is unchanged since deployment.

## Evidence

- The [deployed code](https://etherscan.io/address/0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e#code) recovers each seal with ECDSA, rejects signers outside the stored set, and stores a new set a signed header carries.
- A [recent submission](https://etherscan.io/tx/0xf7833708c2d6727cfd2821b6120c04e2fc48a74c161d2aebef27bb363d614771) stores a header approved by recovered seals.

## Reviewer notes

### Mechanism

Unverified; read from the disassembly. Selector 0x2a940fa0 takes an RLP header and its seals. It requires the header not yet stored (AlreadyAnchored) and at or after epochStart (slot 1), and that the hash of the supplied validator list and powers equals the commitment in slot 2 (SetMismatch, code 0x38e-0x3c6). It then recovers each seal through precompile 0x01 with all remaining gas (0x189c), output slot pre-zeroed; a zero result reverts InvalidSignature, signers must be strictly ascending (DuplicateSigner) and in the stored list (UnknownSigner), and their summed power must pass a quorum test (x*3 > y*2, 0xd03-0xd1c). The header's roots are then stored in mapping slot 4. If the header is the new tip (slot 0) and its validator set hashes to a value other than slot 2, slot 2 is overwritten, epochStart becomes number+1 and the number is pushed to slot 3 (0x45f-0x4bb). Slot 3's length is 0 at the block, so no rotation has happened. No CALLER or ORIGIN opcode appears: anyone may relay. A relayer can drop the seal of a signer whose account has real code, so that signer only stops counting; if too many do, headers stop being accepted until the set rotates.

### Checks

- Who reads the headers: one contract, 0xc62826cc, for the message endpoint 0xcd0729ab and its application 0x6834000d (check `search`). None of the contracts seen behind them pays anyone out on a message, so nobody was found who loses money when no header is stored: INFORMATIONAL stays.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: the only STATICCALL is the ecrecover at 0x189c and selector 0x1626ba7e is absent.
- Ruled out: an owner or admin that could replace the set: no owner() selector, no CALLER or ORIGIN opcode, and slot 2 is written only at 0x46c, inside the signed-header path.
- Ruled out: a proxy or upgrade: the tool reads no proxy and upgradeable no.
- Ruled out: a separate rated issue: the replays of 0xf7833708... and 0x395789a0... fail under EIP-8151 alone with OutOfGas at the sender's gas limit (310,230 and 309,230 used), while the recovery forwards all gas. That is a sender-gas-limit issue of the relayer, not this notice; the reader may file it as its own finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: the signer set changes only by a header the current signers sign, and nothing upgrades the code. Moved from `fixed/` to `triage/`.
- 2026-12-29: the question is answered: one contract reads the headers, and nothing behind it was found that pays out on them (#6034).
- 2026-12-31: #6858: confirmed by a second reader (not the finder): the signer check, how the signer is replaced and what a claim or header is worth re-read; INFORMATIONAL stands.
