---
id: contract-a2ab69a9-rotate-signer-before-migrating
format: 2
title: Public-round refunds need the operator key; rotate it before real code
status: candidate
severity: INFORMATIONAL
justification: Public-round refunds work until the operator's account takes real code; the owner can then set a
  new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  code: bytecode
  code_url: https://etherscan.io/address/0xa2ab69a98a30050afce7e9ecd39231223d74fd09#code
  proxy_of: '0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec'
  copies: 1
  upgradeable: 'yes'
  admin: '0x436e7d5ccbef0d1d9a7835dfd05799a8c3fce74c'
value:
  usd: 181
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new operator with modifyOperator before the current operator's account moves to real code.
evidence_level: bytecode
checks:
- id: bid-cmp
  bytecode: '0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec'
  has: 600060089054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610744
  says: the signed bid compares the recovered address with the operator stored at slot 0, byte 8
  for:
  - what
- id: refund-cmp
  bytecode: '0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec'
  has: 600060089054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610fd6
  says: the refund compares the recovered address with the operator stored at slot 0, byte 8
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed message is an Ethereum Signed Message hash, recovered with ECDSA
  for:
  - what
- id: no1271
  selector: '0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask a signer through ERC-1271
  for:
  - notes
- id: gas
  bytecode: '0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec'
  has: 855afa158015
  says: the recovery staticcall forwards all remaining gas
  for:
  - notes
- id: operator
  call: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  fn: operator()(address)
  is: '0x2eddcc62d8df5aaf2afcfa2a19ef75a611ed1b88'
  says: the stored operator key at the block
  for:
  - evidence-1
- id: operator-eoa
  code: '0x2eddcc62d8df5aaf2afcfa2a19ef75a611ed1b88'
  is: empty
  says: the operator account has no code at the block
  for:
  - notes
- id: operator-nonce
  nonce: '0x2eddcc62d8df5aaf2afcfa2a19ef75a611ed1b88'
  is: 0
  says: the operator key signs off chain and has sent no transaction
  for:
  - notes
- id: setop
  bytecode: '0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec'
  has: 5b6108b361130a565b80600060086101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: modifyOperator runs the owner check and writes a new operator at slot 0, byte 8
  for:
  - action
  - justification
  - what
- id: setop-owner
  call: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  data: '0x7c8862240000000000000000000000002eddcc62d8df5aaf2afcfa2a19ef75a611ed1b88'
  from: '0x436e7d5ccbef0d1d9a7835dfd05799a8c3fce74c'
  is: 0x
  says: the owner can call modifyOperator at the block
  for:
  - action
  - justification
  - what
- id: setop-other
  call: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  data: '0x7c8862240000000000000000000000002eddcc62d8df5aaf2afcfa2a19ef75a611ed1b88'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: anyone else is refused as not the owner
  for:
  - action
- id: owner
  call: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  fn: owner()(address)
  is: '0x436e7d5ccbef0d1d9a7835dfd05799a8c3fce74c'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  nonce: '0x436e7d5ccbef0d1d9a7835dfd05799a8c3fce74c'
  is: 9
  says: the owner is a key that has sent transactions
  for:
  - justification
- id: withdraw-owner
  call: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  data: '0xf3fef3a3000000000000000000000000436e7d5ccbef0d1d9a7835dfd05799a8c3fce74c0000000000000000000000000000000000000000000000000163a06b6e044000'
  from: '0x436e7d5ccbef0d1d9a7835dfd05799a8c3fce74c'
  is: 0x
  says: the owner can withdraw the ETH without any signature
  for:
  - notes
- id: end-spell
  storage: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000065b6b240'
  says: the signed round ended at 2024-01-28 20:00 UTC
  for:
  - what
- id: end-public
  storage: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000065b641c0'
  says: the public round ended at 2024-01-28 12:00 UTC
  for:
  - what
- id: closed-spell
  call: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  data: '0x070bc6f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004145c20af94f1f18ad1183821fbe1c987831462f30f504dad67f974ea2cf3f931e69a89dff78ecb91d20c90c2cc35f112f03a4732dcf66f5a4c0f4e8284fb8ef831c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Spellbook bid not started or ended
  says: the signed bid is closed at the block
  for:
  - what
- id: closed-public
  call: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  data: '0xb07b8764'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Public bid not started or ended
  says: the public bid is closed at the block
  for:
  - what
- id: refund-open
  call: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  data: '0xdfb9d4b10000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004145c20af94f1f18ad1183821fbe1c987831462f30f504dad67f974ea2cf3f931e69a89dff78ecb91d20c90c2cc35f112f03a4732dcf66f5a4c0f4e8284fb8ef831c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc55181317158d7929fdea67821f387f277c64c85'
  reverts_with: Incorrect signature
  says: the refund is open in time at the block and stops at the operator signature check
  for:
  - what
- id: bid-tx
  tx: '0x67c191b1007ddbc40736c0aa5e77abefe93aa4fd02d43934683265f03a8ccd89'
  to: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  ok: true
  says: a signed bid succeeded in January 2024
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  is: '100100000000000000'
  says: the contract holds 0.1001 ETH at the block
  for:
  - notes
- id: refund-slot9
  bytecode: '0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec'
  has: 5b6000600960003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002054
  says: the refund reads the caller's balance from the slot-9 mapping
  for:
  - evidence-1
  - justification
  - what
- id: refund-write9
  bytecode: '0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec'
  has: 6000600960003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168152602001908152602001600020819055
  says: the refund zeroes the caller's slot-9 balance before paying it
  for:
  - what
- id: public-slot9
  bytecode: '0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec'
  has: 34600960003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002081905550423373
  says: bidForPublic stores the bid value in the slot-9 mapping
  for:
  - evidence-1
  - what
- id: spell-slot8
  bytecode: '0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec'
  has: 5b34600860003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168152602001908152602001600020819055
  says: the signed bid stores the bid value in the slot-8 mapping
  for:
  - notes
- id: u-slot8
  storage: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  slot: '0x1267054a9bcc980dc39921ddd01298b0a26f50a02a33023b6226d77a2b602b34'
  is: '0x0000000000000000000000000000000000000000000000000214e8348c4f0000'
  says: the signed-round bidder 0xc551... has 0.15 ETH in slot 8
  for:
  - notes
- id: u-slot9
  storage: '0xa2ab69a98a30050afce7e9ecd39231223d74fd09'
  slot: '0x32d1d342ce0a45afbd54816b4c9cd41c2b3ad7bc044243bc6f2e36ad42279c93'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same bidder has nothing in slot 9
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a2ab69a9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the refund pays the public round''s bids (mapping slot 9, written only by bidForPublic),
    not the signed round''s bids (slot 8, which no refund reads); the card should say refunds of public-round bids
    need an operator signature (the card was edited after this answer)'
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: In-use auction proxy (unverified implementation): refunds of public-round bids need an ECDSA signature
    from the stored operator 0x2edd…1b88, and the live owner can replace that key with modifyOperator, so the issue
    is rotate-signer-before-migrating, INFORMATIONAL PQ-17, not signer-upgrade-only HIGH. The refuter objected that
    the refund reads only slot-9 (public-round) balances and that signed-round bids in slot 8 have no refund. The
    author confirmed this in the bytecode and on the node, rewrote the title, What happens, the justification and
    evidence-1, added six checks, and resubmitted. Impact is liveness, because the owner''s withdraw still moves
    ETH. Whose money it is stays open as a question.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: refunds read and zero only slot-9 public-round balances, and pay only when ECDSA recovery equals the operator at slot 0 byte 8; modifyOperator is owner-only and works from the live owner; the operator has no code; both rounds have ended; the contract holds 0.1001 ETH. No other card covers this address."
  claims: "c995918b4017fc7f75d66a9bb6a5d80483e830689be6523c1938b361bb3f0f07"
related: []
---

## What happens

This auction's two bidding rounds ended in January 2024; bids in one round needed an operator signature. A refund of a public-round bid also needs an operator signature, checked with ECDSA. If the operator's account takes real code, these refunds fail until the owner sets a new key.

## Evidence

- The [code](https://etherscan.io/address/0xfd3042fa646443cae702d6d9c5bfc30a25f4d3ec#code) pays refunds from the public-round balances, and only when the recovered signer is the stored operator.
- A [bid](https://etherscan.io/tx/0x67c191b1007ddbc40736c0aa5e77abefe93aa4fd02d43934683265f03a8ccd89) carried a 65-byte operator signature and succeeded.

## Reviewer notes

### Mechanism

The proxy runs unverified UUPS code (version 5.0.0 upgradeToAndCall, owner-only). Slot 0 packs two 4-byte tags and, at byte 8, the operator address (operator() returns it). The signed bid (selector 0x070bc6f0) and the refund (0xdfb9d4b1) hash the tag stored for that function with msg.sender, wrap it in the Ethereum Signed Message prefix, recover it with ECDSA (high-s rejected) through a staticcall that forwards all gas, and revert with 'Incorrect signature' unless the result equals the stored operator (offsets 0x6b5 and 0xf47). The refund reads and zeroes the caller's entry in the slot-9 mapping, which bidForPublic writes, and sends it with a 2,300-gas transfer; it reads no time. The signed bid writes the slot-8 mapping, which no refund reads. modifyOperator (0x7c886224) calls the onlyOwner check and writes the operator at slot 0, byte 8. The owner is an EOA with nonce 9; the operator is an EOA with nonce 0 that signs off chain. The owner's withdraw(address,uint256) also moves any ETH without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old root issue 'signer-upgrade-only': modifyOperator replaces the operator and the owner can call it at the block (call from the owner succeeds, from another address reverts OwnableUnauthorizedAccount).
- Ruled out: an ERC-1271 path for an operator with code: the final ERC-1271 selector is absent from the code, and the comparison is a plain address equality.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS (bytes 855afa158015 at 0x1d93).
- Ruled out: a closed path: both bidding rounds ended (slots 3 and 7, and both bid functions revert on time), but the refund has no time check and still reaches the signature check at the block.
- Ruled out: a rated finding for refund signatures a bidder may already hold: none is shown on chain, and the owner can void them at any time by replacing the operator, so migrating adds nothing.
- Ruled out: copies: the dossier lists none; the code family has one other address, which holds no value.
- Ruled out: a refund for signed-round bids: they are kept in the slot-8 mapping, which the refund does not read; the signed-round bidder 0xc551...4c85 has 0.15 ETH in slot 8 and nothing in slot 9, so only the owner's withdraw can return it, with no signature.

### Questions

- Which bidders still hold public-round balances (slot-9 mapping) at the block, and is the 0.1001 ETH theirs or auction proceeds? This needs the public-bid event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
