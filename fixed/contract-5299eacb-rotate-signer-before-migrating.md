---
id: contract-5299eacb-rotate-signer-before-migrating
format: 2
title: Price feed stops updating if its oracle signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if oracle signers move their accounts to real code; the owner can replace their keys
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5299eacba73379598e0fea93046d00c711461403'
  code: bytecode
  code_url: https://etherscan.io/address/0x5299eacba73379598e0fea93046d00c711461403#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfed0095d94510448f56582aac2c2fd65e04cc4f0'
value:
  usd: 92
  basis: held
activity:
  txs_90d: 996
impact: liveness
action: Replace an oracle's signing key with setConfig before that oracle's account moves to real code.
evidence_level: bytecode
checks:
- id: tv
  call: '0x5299eacba73379598e0fea93046d00c711461403'
  fn: typeAndVersion()(string)
  is: AccessControlledOCR2Aggregator 1.0.0
  says: the code names itself an OCR2 aggregator
  for:
  - what
- id: desc
  call: '0x5299eacba73379598e0fea93046d00c711461403'
  fn: description()(string)
  is: TYTL/FMV
  says: the feed's description
  for:
  - what
- id: tx
  tx: '0x842a9756a5ab9c62924e3245355c45bf083266965ab25c56c22e40087014af2a'
  to: '0x5299eacba73379598e0fea93046d00c711461403'
  ok: true
  says: a real transmit to this feed with two oracle signatures succeeded
  for:
  - evidence-1
  - what
- id: sigerr
  call: '0x5299eacba73379598e0fea93046d00c711461403'
  data: '0xb1dc65a4000192e3184c1c0a912b5266ea16e6564272ac5cbff341f0a788ff1a43d5dea9000000000000000000000000000000000000000000000000000000000158b403851a5330b18e3ba4a2ddd3f391386bfcd757b4c37f4cac6c39b6614a51ff500200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000006aeba4d6000301020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000010db8b158cfa670000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000634b4fc000000000000000000000000000000000000000000000000000000000634b4fc000000000000000000000000000000000000000000000000000000000634b4fc000000000000000000000000000000000000000000000000000000000634b4fc00000000000000000000000000000000000000000000000000000000000000026048b06e1e3ee33946e0a4c7983d3540f5f3aa76d849ef00398e000a531cb4ed55356f659d4530718c5cd114e2baae0331eac6388641583ccc96b57a6c908ed9000000000000000000000000000000000000000000000000000000000000000230f53623feaa6c11ed7c87f72198bd09bee8395d828ca8dec87a802b0e4c5199003e74ae24042563fd0cb4babafe2a7af7d9b788c3f4ca55bdbc2f95c2e65528'
  from: '0xc23e8343bb10cd218de89cdd4cd6173c56b3e7b9'
  reverts_with: signature error
  says: the same report with a changed epoch, from its transmitter, recovers addresses outside the signer set and
    is refused
  for:
  - evidence-1
  - justification
  - what
- id: setcfg
  call: '0x5299eacba73379598e0fea93046d00c711461403'
  data: '0xe3d0e71200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000c23e8343bb10cd218de89cdd4cd6173c56b3e7b9000000000000000000000000e14743025740ae158e057a42961fb23132fd4da2000000000000000000000000d89090455b43409905f77d468c6625d91eba4eed000000000000000000000000387b8de3fb392b0bd1b1d174757354ef2c18e3a60000000000000000000000000000000000000000000000000000000000000031010000000000000000000000000000000000000000000000010000ffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xfed0095d94510448f56582aac2c2fd65e04cc4f0'
  is: 0x
  says: the owner can install four new signer addresses with setConfig
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setcfgother
  call: '0x5299eacba73379598e0fea93046d00c711461403'
  data: '0xe3d0e71200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000c23e8343bb10cd218de89cdd4cd6173c56b3e7b9000000000000000000000000e14743025740ae158e057a42961fb23132fd4da2000000000000000000000000d89090455b43409905f77d468c6625d91eba4eed000000000000000000000000387b8de3fb392b0bd1b1d174757354ef2c18e3a60000000000000000000000000000000000000000000000000000000000000031010000000000000000000000000000000000000000000000010000ffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only callable by owner
  says: any other address cannot call setConfig
  for:
  - evidence-2
- id: owner
  call: '0x5299eacba73379598e0fea93046d00c711461403'
  fn: owner()(address)
  is: '0xfed0095d94510448f56582aac2c2fd65e04cc4f0'
  says: the feed's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  code: '0xfed0095d94510448f56582aac2c2fd65e04cc4f0'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xfed0095d94510448f56582aac2c2fd65e04cc4f0'
  is: 18
  says: the owner has sent 18 transactions
  for:
  - justification
- id: s1
  code: '0x6b9778849751ade3128c3600c58c5b2d3f5ee643'
  is: empty
  says: a recovered signer has no code
  for:
  - notes
- id: s2
  code: '0x9c58195d2f2888fc538da0b5785ea4f4d7f8efca'
  is: empty
  says: a recovered signer has no code
  for:
  - notes
- id: s3
  code: '0x7a6ccf846f1c51282ddad492feb638690b586198'
  is: empty
  says: a recovered signer has no code
  for:
  - notes
- id: no1271
  selector: '0x5299eacba73379598e0fea93046d00c711461403'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: transmitsel
  selector: '0x5299eacba73379598e0fea93046d00c711461403'
  fn: transmit(bytes32[3],bytes,bytes32[],bytes32[],bytes32)
  says: the code has the transmit function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5299eacb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified OCR2 price feed (typeAndVersion AccessControlledOCR2Aggregator 1.0.0, description
    TYTL/FMV), live at the block. transmit recovers each oracle signature with ecrecover and reverts with ''signature
    error'' unless the address is in the stored signer set; there is no ERC-1271 path. setConfig, owner-only, replaces
    the signers; the owner is an account without code that has sent transactions. Signers that move to real code
    stop counting until the owner rotates them: PQ-17, INFORMATIONAL (was LOW), impact liveness. Fix: setConfig
    before an oracle migrates. Evidence is bytecode and simulated calls at the block (a bumped-epoch report refused,
    setConfig from the owner accepted and from others refused), so the card stays a candidate. whose and project
    left empty: nothing on chain shows them. Refuter agreed, no objection; it read the three recovered signers as
    active in the signer mapping. No correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sigerr shows transmit refuses signatures outside the signer set; setcfg/setcfgother/owner show only the codeless owner can install new signers; no 1271 path"
  claims: "c3b798bcec5bcaf876a50f29c72caa48bd4deae2dd1195abe9c4f6fe005e4538"
related: []
---

## What happens

This OCR2 price feed (TYTL/FMV) accepts a new answer only with ECDSA signatures from oracles in its stored signer set. If enough signers move their accounts to real code, updates stop until the owner installs new keys; an EIP-7702 delegation keeps working.

## Evidence

- The [feed](https://etherscan.io/address/0x5299eacba73379598e0fea93046d00c711461403#code) rejects a report whose signatures recover to addresses outside its signer set ("signature error").
- The [owner](https://etherscan.io/address/0xfed0095d94510448f56582aac2c2fd65e04cc4f0), an account with no code, can install a new signer set with setConfig; others cannot.

## Reviewer notes

### Mechanism

transmit (selector 0xb1dc65a4) is sent by a registered transmitter with a report and its signatures. The feed checks the transmitter, then recovers each signature with ecrecover and reverts with 'signature error' unless the recovered address is a registered signer. A real transmit's calldata replayed as a call at block 26,438,999 from its own transmitter, with the epoch bumped so the signed digest changes, reverts with 'signature error'; from another sender it reverts with 'unauthorized transmitter'. setConfig (0xe3d0e712) replaces signers and transmitters: called by the owner with four new signer addresses and the current transmitters it succeeds, from any other address it reverts with 'Only callable by owner'. The owner is an account without code that has sent 18 transactions. The feed was live at the block: its latest transmission is round 1463 and transmitters sent 333 transactions in the two weeks before the block. The three signers recovered in that window have no code. The code is unverified; typeAndVersion names it AccessControlledOCR2Aggregator 1.0.0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the runtime code holds no isValidSignature(bytes32,bytes) selector, and a recovered address outside the set reverts.
- Ruled out: a fixed gas amount for the recovery: the scanner found no constant gas on the call, and no replay of this code fails under EIP-8151 alone (the dossier lists none).
- Ruled out: signers already with code: the three signers recovered in the last two weeks have no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
