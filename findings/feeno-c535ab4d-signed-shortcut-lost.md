---
id: feeno-c535ab4d-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose FeeNo's relayed batches
status: confirmed
severity: INFORMATIONAL
justification: Only the owner sends execute, so a user with real code cannot vouch; the user can still make the
  calls directly.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc535ab4d7b235b8fadb96a6c2597f09022518c8e'
  name: FeeNo
  code: verified
  code_url: https://etherscan.io/address/0xc535ab4d7b235b8fadb96a6c2597f09022518c8e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x192d1e2cc71ce4bee60e500cb6f32b1941042607'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users whose accounts take real code to send their calls directly instead of signing batches for execute.
evidence_level: source
checks:
- id: execute
  source: '0xc535ab4d7b235b8fadb96a6c2597f09022518c8e'
  file: contracts/FeeNo.sol
  lines:
  - 71
  - 77
  has: ) external onlyOwner {
  says: execute can be sent only by the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc535ab4d7b235b8fadb96a6c2597f09022518c8e'
  file: contracts/FeeNo.sol
  line: 82
  has: address userAddress = message.recover(userSig);
  says: the user is recovered from the batch signature with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0xc535ab4d7b235b8fadb96a6c2597f09022518c8e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 79
  - 80
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: recovery uses ecrecover and reverts when it returns nothing
  for:
  - what
- id: fromsigner
  source: '0xc535ab4d7b235b8fadb96a6c2597f09022518c8e'
  file: contracts/FeeNo.sol
  lines:
  - 88
  - 91
  has: require(firstArg == userAddress,
  says: a transferFrom in the batch must take tokens from the signer
  for:
  - evidence-2
  - what
  - whose
- id: forward
  source: '0xc535ab4d7b235b8fadb96a6c2597f09022518c8e'
  file: contracts/FeeNo.sol
  line: 94
  has: messages[i].to.functionCallWithValue(messages[i].data, messages[i].value);
  says: each signed message is a plain call to a target, which the user can make itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xc535ab4d7b235b8fadb96a6c2597f09022518c8e'
  fn: owner()(address)
  is: '0x192d1e2cc71ce4bee60e500cb6f32b1941042607'
  says: the owner who alone sends execute at the block
  for:
  - justification
  - what
- id: owner-eoa
  code: '0x192d1e2cc71ce4bee60e500cb6f32b1941042607'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: guard-transferfrom-only
  source: '0xc535ab4d7b235b8fadb96a6c2597f09022518c8e'
  file: contracts/FeeNo.sol
  line: 88
  has: if (funcSig == IERC20(address(0)).transferFrom.selector) {
  says: the signer guard applies only to calls with the transferFrom selector
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c535ab4d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the code only requires a transferFrom to take tokens from the signer (lines 86-92 check
    that selector alone); the card should say ''a transferFrom in the batch may take tokens only from that user'',
    not that it may pull tokens only from that user (the card was edited after this answer)'
- who: reader-188, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: FeeNo: the owner relays a batch of calls a user signed (execute, owner-only; the user is recovered
    by ECDSA at line 82 before any call runs; no ERC-1271); the signed batch registers nothing, and the user can
    still make the same calls directly, so the author moved it from PQ-21 to PQ-19 signed-shortcut-lost, INFORMATIONAL,
    unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): the owner, an EOA, sends the checking
    call. Correction by the reader on the refuter''s objection: what-1 now says only a transferFrom in the batch
    must take tokens from the signer (the guard at line 88 covers that selector alone), with the refuter''s guard-transferfrom-only
    check added; what-2 and what-3 were shortened to fit 300 characters. Refuter otherwise agreed.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. FeeNo: the owner relays a batch of calls a user signed (execute, owner-only; the user is recovered by ECDSA at line 82 before any call runs; no ERC-1271); the signed batch registers nothing, and the user can still make the same calls directly, so the author moved it from PQ-21 to PQ-19 signed-shortcut-lost, INFORMATIONAL, unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the owner, an EOA, sends the checking call. Correction by the reader on the refuter's objection: what-1 now says only a transferFrom in the batch must take tokens from the signer (the guard at line 88 covers that selector alone), with the refuter's guard-transferfrom-only check added; what-2 and what-3 were shortened to fit 300 characters. Refuter otherwise agreed."
  claims: "becc2e688cc47d2a074a157a65d247f87bc5dc78b39a30f29e9581459f453ab6"
related: []
---

## What happens

The owner relays a batch of calls a user signed; a transferFrom in it may take tokens only from that user. A user whose account takes real code no longer signs; an EIP-7702 delegation still works. Only the owner sends the call, so the user's code cannot vouch; the user can still make the calls.

## Evidence

- [execute](https://etherscan.io/address/0xc535ab4d7b235b8fadb96a6c2597f09022518c8e#code) is owner-only and recovers the user from the batch's ECDSA signature before running any call.
- [execute](https://etherscan.io/address/0xc535ab4d7b235b8fadb96a6c2597f09022518c8e#code) lets a transferFrom take tokens only from the signer and forwards each call as given.

## Reviewer notes

### Mechanism

execute (FeeNo.sol, lines 71-99) is onlyOwner. It hashes the batch with the nonce, deadline and contract address, recovers the user with OpenZeppelin ECDSA.recover (line 82; ecrecover and a zero-address revert, ECDSA.sol lines 79-80), and bumps that user's nonce (line 83). Each message is then called from this contract (line 94); a transferFrom must name the signer as its source (lines 88-91), so the contract spends only the signer's approved tokens. It then pays the block's miner from its own balance. executeSimulation (lines 101-132) is the same, owner-only and gated by a SIMULATION slot that is zero at the block. The owner is an account without code at the block. No ERC-1271 path exists. Under the amended text only the signer's own code can vouch, and it cannot run before the owner's execute call recovers the signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: execute only calls ECDSA.recover (line 82).
- Ruled out: a gas finding: OpenZeppelin ECDSA.recover calls ecrecover with all gas, no fixed amount (ECDSA.sol line 79).
- Ruled out: the old root issue (entry by own signature only): execute runs a user's arbitrary calls, not a registration, and each call stays open to the user directly.
- Ruled out: a rated signature-rechecked finding: the signature is checked in the same call that uses it.
- Ruled out: a proxy: the tool reads no proxy slots and no DELEGATECALL; the code is fixed.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
