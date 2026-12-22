---
id: indelibleapes-27a1145a-fixed-signer
format: 2
title: Holder mints here fail if reopened after the fixed key takes real code
status: confirmed
severity: INFORMATIONAL
justification: The holder phase is over; if reopened, holders submit a fixed key's signature and cannot make that
  key vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  name: IndelibleApes
  code: verified
  code_url: https://etherscan.io/address/0x27a1145a3bdd8e360507d520458f41be5fafb8f1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Run any new holder phase before the deployer's account takes real code; the public mint needs no signature
  but names no tokens.
evidence_level: source
checks:
- id: key
  source: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  file: IndelibleApes.sol
  line: 2317
  has: address public constant DEPLOYER = 0x85AA289721DF554BA55DA756dD2278093B2d6FDD;
  says: the signer is a constant
  for:
  - evidence-1
  - justification
  - what
- id: hm
  source: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  file: IndelibleApes.sol
  lines:
  - 2345
  - 2389
  has: if (phase != Phase.HOLDERS) {
  says: the holder sends the mint with the signature, in the holder phase
  for:
  - evidence-1
  - justification
  - what
- id: msg
  source: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  file: IndelibleApes.sol
  lines:
  - 2350
  - 2352
  has: abi.encode(msg.sender, tokens)
  says: the signed message names the caller and the tokens
  for:
  - evidence-1
- id: compare
  source: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  file: IndelibleApes.sol
  lines:
  - 2354
  - 2356
  has: if (message.toEthSignedMessageHash().recover(signature) != DEPLOYER) {
  says: the recovered signer must be the deployer, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  file: IndelibleApes.sol
  line: 2370
  has: 'DEPLOYER.call{value: msg.value}("");'
  says: the payment goes to the deployer in the same call
  for:
  - whose
- id: public
  source: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  file: IndelibleApes.sol
  lines:
  - 2391
  - 2420
  has: if (phase != Phase.PUBLIC) {
  says: the public mint takes no signature
  for:
  - action
  - what
- id: setphase
  source: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  file: IndelibleApes.sol
  lines:
  - 2338
  - 2343
  has: phase = _phase;
  says: the deployer sets the phase
  for:
  - action
  - what
- id: phase
  call: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  fn: phase()(uint8)
  is: 2
  says: the contract is in its public phase
  for:
  - evidence-2
  - justification
  - what
- id: hsup
  call: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  fn: holderSupply()(uint256)
  is: 991
  says: holders have taken 991 tokens
  for:
  - what
- id: psup
  call: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  fn: totalSupply()(uint256)
  is: 578
  says: the public has taken 578 tokens
  for:
  - notes
- id: keycode
  code: '0x85aa289721df554ba55da756dd2278093b2d6fdd'
  is: empty
  says: the deployer's account has no code
  for:
  - notes
- id: setcall
  call: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  data: '0xc03afb590000000000000000000000000000000000000000000000000000000000000001'
  from: '0x85aa289721df554ba55da756dd2278093b2d6fdd'
  is: 0x
  says: the deployer's call that reopens the holder phase succeeds
  for:
  - what
- id: used
  tx: '0x85273e29f2842f5b75ae96827760fe4f8aa18a85a2e861532644a9ba172cf00a'
  to: '0x27a1145a3bdd8e360507d520458f41be5fafb8f1'
  ok: true
  says: a holder mint of July 2023 went through
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-27a1145a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it says what to do after the deployer''s account took real code; a notice must say what
    to do before, starting with a verb. Proposed: ''Run any new holder phase before the deployer''s account takes
    real code; the public mint costs more and names no token numbers.''; action: the public phase is offered as
    a replacement without saying it is not equivalent: holders cannot name their token numbers there and pay 0.0069
    ETH instead of 0.0012 ETH. (the card was edited after this answer)'
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: IndelibleApes: holder mints need a signature of the constant deployer key, and holders submit
    it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: the contract is
    in its public phase and the deployer can reopen the holder phase. Refuter disagreed on the action; corrected.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: IndelibleApes: holder mints need a signature of the constant deployer key, and holders submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-pa"
  claims: "6a780145bddcc6c6b6de1adc85620d4efce60fdf84ac0db829b67c5d4b2ae949"
related: []
---

## What happens

This contract records Indelible Apes mints for holders who sent a signature of the fixed deployer key. It is now in its public phase, which needs no signature; the deployer can reopen the holder phase. If the deployer's account has real code then, holder mints fail: holders cannot make it vouch.

## Evidence

- [holdersMint](https://etherscan.io/address/0x27a1145a3bdd8e360507d520458f41be5fafb8f1#code) reverts unless the signature over the caller and the tokens recovers to the constant deployer.
- [A holder mint](https://etherscan.io/tx/0x85273e29f2842f5b75ae96827760fe4f8aa18a85a2e861532644a9ba172cf00a) went through in July 2023; the [phase](https://etherscan.io/address/0x27a1145a3bdd8e360507d520458f41be5fafb8f1#readContract) is now 2, public.

## Reviewer notes

### Mechanism

holdersMint (lines 2345-2389) runs only in the HOLDERS phase. It hashes the caller and the token list, recovers the signer with OpenZeppelin ECDSA and requires it to equal DEPLOYER, a constant (2317, 2354). An empty recovery reverts in the library. There is no setter and the address is not a proxy. The holder is the caller, so the deployer cannot send the mint for it, and the holder cannot make the deployer's account vouch: third-party.

State: dormant. phase is 2, where only mint (2391-2420) runs, without a signature. The deployer, an account without code that has sent 1,632 transactions, can set the phase back with setPhase (2338-2343); the call succeeds from it at the block. Holders have taken 991 and the public 578 of 10,000. The contract keeps counters and events and sends each payment straight to the deployer. The last holder mint found is of 26 July 2023 (a lead from XATU).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared.
- Ruled out: a setter or upgrade for the key: DEPLOYER is a constant.
- Ruled out: closed for good: the phase is stored, the deployer can change it and the cap is not reached.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that pays and mints.
- Ruled out: locked funds: payments leave in the same call. Tokens held here were not read.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
