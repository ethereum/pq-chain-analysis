---
id: trueprofilelogic-d0466448-rotate-signer-before-migrating
format: 2
title: TrueProfile signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signing key's account takes real code; the owner can allow a new key and re-sign once
  refunds are off.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0466448fb6bf17beaf9325974b7f71c6937609b'
  name: TrueProfileLogic
  code: verified
  code_url: https://etherscan.io/address/0xd0466448fb6bf17beaf9325974b7f71c6937609b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7677a8b90ce31c525ff8e92dcefeadb057c0394a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Turn refunds off (setStopRepaying) or fund the contract, then allow a new key and re-sign its proofs before
  keys move.
evidence_level: source
checks:
- id: add
  source: '0xd0466448fb6bf17beaf9325974b7f71c6937609b'
  file: TrueProfileLogic.sol
  lines:
  - 350
  - 351
  has: require(accessAllowed[ecrecover(_key, _v, _r, _s)]
  says: a new proof is accepted only if its recovered ECDSA signer is allowed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: isvalid
  source: '0xd0466448fb6bf17beaf9325974b7f71c6937609b'
  file: TrueProfileLogic.sol
  lines:
  - 379
  - 388
  has: return accessAllowed[ecrecover(_key, v, r, s)];
  says: a stored proof is valid only if its signature recovers to an allowed address at read time
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0xd0466448fb6bf17beaf9325974b7f71c6937609b'
  file: TrueProfileLogic.sol
  lines:
  - 89
  - 99
  has: function allowAccess(address _address) public ownership {
  says: the owner can allow and deny signer addresses
  for:
  - action
  - justification
- id: owner
  call: '0xd0466448fb6bf17beaf9325974b7f71c6937609b'
  fn: owner()(address)
  is: '0x7677a8b90ce31c525ff8e92dcefeadb057c0394a'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownereoa
  code: '0x7677a8b90ce31c525ff8e92dcefeadb057c0394a'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: ownernonce
  nonce: '0x7677a8b90ce31c525ff8e92dcefeadb057c0394a'
  is: 6
  says: the owner account has sent transactions
  for:
  - notes
- id: current
  call: '0xddf251ffd75478892a721e196eacc6e38e8ac4dd'
  fn: accessAllowed(address)(bool)
  args:
  - '0xd0466448fb6bf17beaf9325974b7f71c6937609b'
  is: 'true'
  says: the proof storage still allows this logic contract to write
  for:
  - what
- id: inuse
  storage: '0xd0466448fb6bf17beaf9325974b7f71c6937609b'
  slot: 2
  is: '0x0000000000000000000000000000000000000000000000000000000000014ed4'
  says: the repayable call counter stands at 85,716
  for:
  - what
- id: repay
  source: '0xd0466448fb6bf17beaf9325974b7f71c6937609b'
  file: TrueProfileLogic.sol
  lines:
  - 140
  - 148
  has: msg.sender.transfer(repayal);
  says: unless stopRepaying, every repayable call refunds its caller by transfer
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd0466448fb6bf17beaf9325974b7f71c6937609b'
  is: '0'
  says: the contract holds no ETH to pay the refund
  for:
  - action
- id: stoprepay
  storage: '0xd0466448fb6bf17beaf9325974b7f71c6937609b'
  slot: 3
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stopRepaying is false
  for:
  - action
- id: setstop
  source: '0xd0466448fb6bf17beaf9325974b7f71c6937609b'
  file: TrueProfileLogic.sol
  line: 187
  has: function setStopRepaying(bool _stopRepaying) public ownership {
  says: the owner can turn refunds off
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-d0466448, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: addTrueProof reverts today (repayable refunds via transfer from a 0-ETH balance, stopRepaying
    false); the action must first say: fund the contract or call setStopRepaying(true); justification: ''re-sign
    that key''s proofs'' needs the same step; the owner can do it, so the rating stays INFORMATIONAL (the card was
    edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TrueProfileLogic (verified): addTrueProof stores a proof only when its ECDSA signer is on accessAllowed,
    and isValidSignatureTrueProof re-recovers stored proofs on every read; the owner (a live account) edits accessAllowed.
    Moved fixed-signer MEDIUM -> rotate-signer-before-migrating INFORMATIONAL PQ-17 (migration notice; not PQ-15,
    since the owner can already deny a key and void its proofs without anyone migrating). Candidate: which keys
    are allowed at the block (logs only). Reader corrections from the refuter: addTrueProof refunds its caller and
    the contract holds no ETH, so the action and justification now say to turn refunds off (setStopRepaying) or
    fund it first (refuter''s checks added); from the verifier: the call count in the notes is 85,716.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addTrueProof and isValidSignatureTrueProof check accessAllowed[ecrecover] (TrueProfileLogic.sol:350,379-388); owner EOA can allowAccess a new key"
  claims: "e342a2f07b319b0c1eae576cb887aa0b1d794162cbe5b69ae6847d9e3a09dcfc"
related: []
---

## What happens

TrueProfile stores signed proofs and treats one as valid when its ECDSA signer is on the allowed list. If a signer's account takes real code, its new proofs are refused and its stored proofs read as invalid; an EIP-7702 delegation keeps working.

## Evidence

- [addTrueProof and isValidSignatureTrueProof](https://etherscan.io/address/0xd0466448fb6bf17beaf9325974b7f71c6937609b#code) recover the signer with ECDSA and look it up in the allowed list.

## Reviewer notes

### Mechanism

addTrueProof (lines 350-355) requires accessAllowed[ecrecover(key,v,r,s)] and stores the signature in TrueProfileStorage (0xddf251ff..., slot 6), which still lists this logic as allowed at the block. isValidSignatureTrueProof (379-388) re-recovers the stored signature on every read and returns accessAllowed of the result, so once a signer's account has real code all its proofs read invalid. accessAllowed is a mapping the owner edits with allowAccess/denyAccess (89-99); the owner is an EOA with nonce 6. addTrueProof replaces a proof at the same key, so a new key can re-sign. The repayable guard counter (slot 2) is 0x14ed4, i.e. 85,716 repayable calls since deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed signer: the signers are in the accessAllowed mapping, which the owner edits with allowAccess and denyAccess (lines 89-99); the issue is a replaceable key, not a fixed one.
- Ruled out: an ERC-1271 path for signers with code: addTrueProof and isValidSignatureTrueProof have none (lines 350-388).
- Ruled out: a rated finding for proofs others rely on: the owner can deny a signer and any allowed sender can revoke a proof without migrating, so the signer side can already take a proof back.
- Ruled out: a fixed gas amount: ecrecover is called with all gas (Solidity built-in), no constant gas.
- Ruled out: funds at risk: the contract holds 0 ETH and the gas refunds come from its own balance.

### Questions

- Which addresses are on the accessAllowed list at the block (only AccessAllowed logs or allowAccess transactions show it), and does any of them already have real code?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
