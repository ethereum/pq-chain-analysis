---
id: shidobridge-3d64bd58-rotate-signer-before-migrating
format: 2
title: Shido bridge fee signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the fee signer's account takes real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d64bd587300af85ae54007d350bfd293dc24581'
  name: ShidoBridge
  code: verified
  code_url: https://etherscan.io/address/0x9ee44137984af40481663744d27c5ae79210991e#code
  proxy_of: '0x9ee44137984af40481663744d27c5ae79210991e'
  copies: 2
  family: c43de8b9c2d38727c18fb7e8c830d173
  upgradeable: 'yes'
  admin: '0xb2d43c872de4b2a5844bd229cf0dbce84fb54f92'
value:
  usd: 42686
  whose: users
  basis: held
activity:
  txs_90d: 434
impact: liveness
action: Set a new fee oracle with configFee before the current fee signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x9ee44137984af40481663744d27c5ae79210991e'
  file: contracts/ShidoBridge.sol
  line: 196
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x9ee44137984af40481663744d27c5ae79210991e'
  file: contracts/ShidoBridge.sol
  lines:
  - 80
  - 81
  has: 'require(signer == feeOracle, "ShidoBridge: invalid signature");'
  says: crossTo requires the recovered signer to be the stored feeOracle
  for:
  - evidence-1
  - justification
  - what
- id: cmp2
  source: '0x9ee44137984af40481663744d27c5ae79210991e'
  file: contracts/ShidoBridge.sol
  lines:
  - 140
  - 141
  has: 'require(signer == feeOracle, "ShidoBridge: invalid signature");'
  says: crossBack requires the recovered signer to be the stored feeOracle
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9ee44137984af40481663744d27c5ae79210991e'
  file: contracts/ShidoBridge.sol
  lines:
  - 298
  - 301
  has: function configFee(address _feeTo, address _feeOracle) external onlyOwner {
  says: the owner replaces feeOracle with configFee
  for:
  - action
  - evidence-2
  - justification
- id: deposit
  source: '0x9ee44137984af40481663744d27c5ae79210991e'
  file: contracts/ShidoBridge.sol
  lines:
  - 94
  - 95
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: the tokens it holds are users' deposits for bridging
  for:
  - whose
- id: oracle
  call: '0x3d64bd587300af85ae54007d350bfd293dc24581'
  fn: feeOracle()(address)
  is: '0x18e822bb42f90beb1b8feaee0b3ee1321ca1e5a6'
  says: the stored fee signer at the block
  for:
  - what
- id: owner
  call: '0x3d64bd587300af85ae54007d350bfd293dc24581'
  fn: owner()(address)
  is: '0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6'
  says: the owner who can call configFee
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6'
  is: 150
  says: 'the owner is live: it has sent 150 transactions'
  for:
  - action
  - what
- id: ownernonce-old
  nonce: '0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6'
  is: 107
  at: 25900000
  says: the owner sent 43 transactions since block 25,900,000
  for:
  - what
- id: paused
  call: '0x3d64bd587300af85ae54007d350bfd293dc24581'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d64bd58, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the bridge does not send tokens out only with a fee quote; payouts come from gateway
    messages (and rescueTokens) with no quote. Say: ''This bridge accepts a transfer to Shido (crossTo) or a burn
    back (crossBack) only with a fee quote signed by one stored fee signer, checked with ECDSA; payouts to users
    need no quote.'' (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Shido bridge proxy: crossTo and crossBack need a fee quote whose ecrecover result equals
    the stored feeOracle (an account with no code); configFee, owner only, replaces it, and the owner is live. A
    fee signer that takes real code makes both revert: a migration notice (PQ-17), re-rated from the old LOW to
    INFORMATIONAL. The refuter objected that the first sentence said tokens go out only with a fee quote, while
    payouts arrive by gateway messages (_wmbReceive) and rescueTokens with no quote; the reader agreed and rewrote
    it to say bridging out with crossTo and crossBack needs the quote. The replay failing under EIP-8151 alone is
    this address''s separate, already-filed sender gas-limit card. Not paused, in use.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: crossTo and crossBack require ecrecover signer == feeOracle (ShidoBridge.sol 81, 141, 196) with no other path; configFee (298) lets the live owner (nonce 150) replace it"
  claims: "7e88c3c275342f0eabc8c33159944592eb353daa7473892a25c6a9a545e343cb"
related: []
---

## What happens

Bridging out with crossTo and crossBack needs a fee quote signed by one stored fee signer, checked with ECDSA. If that signer's account takes real code, every crossTo and crossBack reverts; an EIP-7702 delegation keeps working. The bridge is in use and not paused.

## Evidence

- [crossTo](https://etherscan.io/address/0x9ee44137984af40481663744d27c5ae79210991e#code) recovers the quote's signer and requires it to equal feeOracle; crossBack does the same.
- [configFee](https://etherscan.io/address/0x9ee44137984af40481663744d27c5ae79210991e#code) lets the owner replace feeOracle at any time.

## Reviewer notes

### Mechanism

crossTo (ShidoBridge.sol 60-123) and crossBack (125-175) hash token, fee, chain, recipient and deadline, recover the signer with recoverSigner (178-197, plain ecrecover) and require it to equal the stored feeOracle (lines 81, 141). feeOracle is 0x18e822bb42f90beb1b8feaee0b3ee1321ca1e5a6 at the block, an account with no code and nonce 0 that signs off chain. configFee (298-302, onlyOwner) replaces it; the owner 0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6 is an account with an EIP-7702 delegation that sent 43 transactions between blocks 25,900,000 and 26,438,999. Inbound messages (wmbReceive) are checked by the gateway sender and trusted remotes, not by a signature here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or another path for a signer with code: recoverSigner is plain ecrecover and both functions require signer == feeOracle (lines 81, 141, 196).
- Ruled out: Unused or paused: paused() is false and owner nonce rose from 107 to 150 since block 25,900,000; the study's traces show 16 recoveries of the fee signer in two weeks.
- Ruled out: Replay 0xb5215cc1b68b8114b61cfae0924e081e10f0756144d8d415d8b991ec56264d9a fails under EIP-8151 alone, but it is a call to another contract (0x59f0123fe612cd1388d58b14d2c7d51e171877c4, selector 0x29ab3839) with a 291,342 gas limit; if it is a gas-limit failure it belongs to that contract's card, not this notice. Reader: please check.
- Ruled out: Old note's claim that inbound transfers depend on the key: wmbReceive (WmbApp.sol 72-82) checks no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
