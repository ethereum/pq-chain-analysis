---
id: crossl2proverv2-95cceae7-fixed-signer
format: 2
title: 'CrossL2ProverV2: its signer cannot be replaced and must not take real code'
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, message receivers lose the proof and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  name: CrossL2ProverV2
  code: verified
  code_url: https://etherscan.io/address/0x95cceae71605c5d97a0ac0ea13013b058729d075#code
  copies: 2
  family: eec603a312c7d7fcc50f0a9ff0e128c3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18802
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: reader-oif
  bytecode: "0x008c3800f3ad9b3b662d002e90cc00000000ee17"
  has: "95cceae71605c5d97a0ac0ea13013b058729d075"
  says: "the proof reader of the Open Intents escrow holds this prover in its code"
  for:
  - notes
- id: exit-oif
  source: "0x00fc00edbe7c003b006f870068c548940000223e"
  file: "src/input/escrow/InputSettlerEscrow.sol"
  line: 443
  has: "_validateTimestampHasPassed(order.expires);"
  says: "in that escrow anyone can refund an order to its user once it expires, with no proof"
  for:
  - notes
- id: reader-eco
  call: "0xec0ded087ee6c55991bb4d4567ca1134c5353ed6"
  fn: "CROSS_L2_PROVER_V2()(address)"
  is: "0x95cceae71605c5d97a0ac0ea13013b058729d075"
  says: "the proof reader of the Eco portal names this prover"
  for:
  - notes
- id: exit-eco
  source: "0xec000769a73b70e16f361a442292500b3bcf4a85"
  file: "contracts/IntentSource.sol"
  lines:
  - 892
  - 893
  has: "if (block.timestamp < reward.deadline) {"
  says: "in that portal an unproven intent is refunded to its creator once its deadline has passed"
  for:
  - notes
- id: reader-controllers
  call: "0xe3e234465757d0dfb294e8c3d61eaabd13c61332"
  fn: "PROVER()(address)"
  is: "0x95cceae71605c5d97a0ac0ea13013b058729d075"
  says: "the message adapter of four token controllers names this prover"
  for:
  - notes
- id: exit-controllers
  source: "0x3b55a4c0691d4d62719d0bfaa435010fbf2f135f"
  file: "contracts/modules/chain-abstraction/AssetController.sol"
  line: 324
  has: "function resendTransfer(bytes32 transferId, address adapter, bytes memory options) public payable"
  says: "any account can send a stuck transfer again through another adapter"
  for:
  - notes
- id: other-adapter-1
  call: "0xe356197f27282699f2c1d464aef8da18488c610d"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args:
  - "0x5ef37628d45c80740fb6db7ed9c0a753b4f85263"
  is: "100000000000000000000000000"
  says: "this controller also takes transfers from its LayerZero adapter"
  for:
  - notes
- id: other-adapter-2
  call: "0x3b55a4c0691d4d62719d0bfaa435010fbf2f135f"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args:
  - "0x5ef37628d45c80740fb6db7ed9c0a753b4f85263"
  is: "200000000000"
  says: "this controller also takes transfers from its LayerZero adapter"
  for:
  - notes
- id: other-adapter-3
  call: "0x4f65f6e8b436289513b5f3ce96b2d2f032fc207c"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args:
  - "0x5ef37628d45c80740fb6db7ed9c0a753b4f85263"
  is: "200000000000"
  says: "this controller also takes transfers from its LayerZero adapter"
  for:
  - notes
- id: other-adapter-4
  call: "0x3c3dc44fabc3a516e6a329734aee36da49f3ba21"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args:
  - "0x5ef37628d45c80740fb6db7ed9c0a753b4f85263"
  is: "200000000000"
  says: "this controller also takes transfers from its LayerZero adapter"
  for:
  - notes
- id: recover
  source: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  file: CrossL2ProverV2.sol
  line: 1238
  has: ECDSA.recover(
  says: _verifySequencerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  file: CrossL2ProverV2.sol
  line: 1241
  has: ) != SEQUENCER
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  file: CrossL2ProverV2.sol
  line: 1226
  has: SEQUENCER = sequencer_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  fn: SEQUENCER()(address)
  is: '0x4632e987c6f31d6351e39324dec6f1404af56209'
  says: A signer fixed at deployment is 0x4632e987c6f31d6351e39324dec6f1404af56209 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4632e987c6f31d6351e39324dec6f1404af56209'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xc7dfc994d518d3d2183b7f1ea6da862450276d941b2c34495889d792d1177da6'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x95cceae71605c5d97a0ac0ea13013b058729d075'
  file: 'CrossL2ProverV2.sol'
  line: 1463
  has: 'function validateEvent(bytes calldata proof)'
  says: 'any contract asks the prover; the sequencer is never called'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: message receivers need the key's signature and lose the proof; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "4aac1a2c857ccf5517af4c9d15114ce765b867e9c2103e38ce5df92dba703dd5"
related: []
---

## What happens

CrossL2ProverV2 checks an ECDSA signature in _verifySequencerSignature and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. The verified source has no function that replaces the signer. Message receivers can't make the key vouch.

## Evidence

- [_verifySequencerSignature](https://etherscan.io/address/0x95cceae71605c5d97a0ac0ea13013b058729d075#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x95cceae71605c5d97a0ac0ea13013b058729d075#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x4632…6209](https://etherscan.io/address/0x4632e987c6f31d6351e39324dec6f1404af56209), an account without code.

## Reviewer notes

### Mechanism

_verifySequencerSignature (CrossL2ProverV2.sol, line 1233) recovers a signer on line 1238 and tests it on line 1241 against a signer fixed at deployment (SEQUENCER() returns 0x4632e987c6f31d6351e39324dec6f1404af56209). Neither isValidSignature selector is in the code, so that account is never asked. SEQUENCER is written on line 1226 of CrossL2ProverV2.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Message receivers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

Who reads it. Search: every contract's code and storage changes to block 26,700,000, and the calls it received. 45 contracts hold this address; six asked it for proofs since block 25,000,000. Two read proofs for the Open Intents escrow 0x00fc00ed, three for Eco's portals (0xec000769, 0xec000064), one for the token controllers 0xe356197f, 0x3b55a4c0, 0x4f65f6e8 and 0x3c3dc44f. In each the users have their own exit: an order or intent goes back to its user after its deadline, and anyone can send a controller's transfer again through LayerZero. Everclear's gateway 0x712ebe2d names the prover too, but takes its messages from Hyperlane. So no reader locks funds for good (the census on #6070).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2026-11-18, recovering 0x4632…6209; 18,802 transactions called the address in the 90 days before the block.

### Questions

- A solver that has paid a user and can't prove it before the deadline loses what it paid, while the user is refunded as well. Does that count as a reader's loss? No owner can switch the prover in these proof readers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: #6070: its readers were searched and named; each gives its users their own exit.
