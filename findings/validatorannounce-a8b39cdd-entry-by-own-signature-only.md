---
id: validatorannounce-a8b39cdd-entry-by-own-signature-only
format: 2
title: Validators that move their accounts to real code can no longer announce
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves its account to real code; it can announce its locations first.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8b39cdd6def7d646c2bb7d40e32007140c837f5'
  name: ValidatorAnnounce
  code: verified
  code_url: https://etherscan.io/address/0xa8b39cdd6def7d646c2bb7d40e32007140c837f5#code
  copies: 15
  family: 9a5c64c0c569c2286bfe4ea178811cda
  upgradeable: 'no'
  admin: '0xf3131903bd938b274c556ef68fbabe54e445f19e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Announce every storage location a validator will use before moving that validator's account to real code.
evidence_level: source
checks:
- id: notice
  source: '0xa8b39cdd6def7d646c2bb7d40e32007140c837f5'
  file: contracts/isms/multisig/ValidatorAnnounce.sol
  line: 15
  has: Stores the location(s) of validator signed checkpoints
  says: the contract stores where validators publish their signed checkpoints
  for:
  - what
- id: recover
  source: '0xa8b39cdd6def7d646c2bb7d40e32007140c837f5'
  file: contracts/isms/multisig/ValidatorAnnounce.sol
  line: 74
  has: address _signer = ECDSA.recover(_announcementDigest, _signature);
  says: announce recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa8b39cdd6def7d646c2bb7d40e32007140c837f5'
  file: contracts/isms/multisig/ValidatorAnnounce.sol
  line: 75
  has: require(_signer == _validator, "!signature");
  says: the recovered signer must be the validator named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: store
  source: '0xa8b39cdd6def7d646c2bb7d40e32007140c837f5'
  file: contracts/isms/multisig/ValidatorAnnounce.sol
  lines:
  - 78
  - 81
  has: storageLocations[_validator].push(_storageLocation);
  says: a matching signature adds the validator and its location
  for:
  - action
  - what
- id: validators
  call: '0xa8b39cdd6def7d646c2bb7d40e32007140c837f5'
  fn: getAnnouncedValidators()(address[])
  is:
  - '0x24e9121965A747Ed340e67DD70FE4b69f994450b'
  - '0xac95089333d232976D0e9F6bDd45F1e79301a1A7'
  - '0x601518ecd47D119c00372db0dcC09Bab6C3392e3'
  says: three validators have announced
  for:
  - evidence-2
- id: v1
  code: '0x24e9121965a747ed340e67dd70fe4b69f994450b'
  is: empty
  says: the first validator's account has no code
  for:
  - evidence-2
- id: v2
  code: '0xac95089333d232976d0e9f6bdd45f1e79301a1a7'
  is: empty
  says: the second validator's account has no code
  for:
  - evidence-2
- id: v3
  code: '0x601518ecd47d119c00372db0dcc09bab6c3392e3'
  is: empty
  says: the third validator's account has no code
  for:
  - evidence-2
- id: owner
  call: '0xa8b39cdd6def7d646c2bb7d40e32007140c837f5'
  fn: owner()(address)
  is: '0xf3131903bd938b274c556ef68fbabe54e445f19e'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0xf3131903bd938b274c556ef68fbabe54e445f19e'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: mailbox
  call: '0xa8b39cdd6def7d646c2bb7d40e32007140c837f5'
  fn: mailbox()(address)
  is: '0xbc9de608366cb445db704894ecd15e6f1581ab67'
  says: the mailbox this contract names
  for:
  - notes
- id: mailboxcode
  code: '0xbc9de608366cb445db704894ecd15e6f1581ab67'
  is: contract
  says: the mailbox holds code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a8b39cdd, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hyperlane-style ValidatorAnnounce: announce lists a validator''s storage location only when the
    validator''s own ECDSA signature recovers to it, with no ERC-1271 or direct path; listed locations stay, and
    an EIP-7702 delegation keeps working. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-21).
    Refuter agreed. Reader''s correction: the author marked it confirmed with whose empty; it stays a candidate
    with whose as an open question (only the question changed; the refuter''s answer stands).'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "111188f685714195e0ec25de2f4131b3aa1233f9bc75d37a1c44596df11f06d2"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: announce is the only writer of the validator set and its locations, requiring ECDSA.recover to equal the validator (lines 74-75); three validators are listed and none has code."
  claims: "111188f685714195e0ec25de2f4131b3aa1233f9bc75d37a1c44596df11f06d2"
related: []
---

## What happens

This contract lists where a bridge's validators publish their signed checkpoints. A validator is listed only with its own ECDSA signature over the location. A validator whose account moves to real code can no longer announce a location; an EIP-7702 delegation keeps working.

## Evidence

- [announce](https://etherscan.io/address/0xa8b39cdd6def7d646c2bb7d40e32007140c837f5#code) recovers the signature with ECDSA and requires the signer to be the validator named.
- [Three validators](https://etherscan.io/address/0xa8b39cdd6def7d646c2bb7d40e32007140c837f5#readContract) have announced; none of their accounts has code.

## Reviewer notes

### Mechanism

announce (ValidatorAnnounce.sol, lines 59-84) marks the (validator, location) pair as used, builds an eth-signed digest of the domain hash (local domain, mailbox, HYPERLANE_ANNOUNCEMENT) and the location, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal the _validator argument. It then adds the validator to the set and appends the location. Anyone may submit the call; only the validator's signature decides. The contract holds no funds; relayers read the listed locations off chain. Under EIP-8151 the recovery of an account with real code returns nothing, so such a validator cannot list a new location; locations already listed stay.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an ERC-1271 or code-size path: announce calls only ECDSA.recover (line 74) and compares with _validator (line 75).
- Ruled out: a direct path: the verified source has no other function that adds a validator or a location; the owner, an account without code, can only set the hook and the security module (MailboxClient.sol, lines 90-106).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards the gas it needs; no gas constant.
- Ruled out: unused address: three validators are listed at the block, and the mailbox it names holds code.
- Ruled out: the validators' checkpoint signatures are checked by the bridge's security module, not here; any issue there is another contract's card.

### Questions

- Whose money rides on this registry? It holds no ETH; what the announced validators secure lives in the bridge's security module, which no check here reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
