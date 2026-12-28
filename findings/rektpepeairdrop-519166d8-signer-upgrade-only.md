---
id: rektpepeairdrop-519166d8-signer-upgrade-only
format: 2
title: RektPepe airdrop claims stop if the constant signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the airdrop and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x519166d8db6902a7dc9620410551c8f28866f746'
  name: RektPepeAirdrop
  code: verified
  code_url: https://etherscan.io/address/0xb65f2723f179e1b57afd21c707999b9a1f0a6f78#code
  proxy_of: '0xb65f2723f179e1b57afd21c707999b9a1f0a6f78'
  copies: 1
  upgradeable: 'yes'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before the signer account takes real code, upgrade the airdrop to an implementation that trusts a new signer
  key.
evidence_level: source
checks:
- id: signer-const
  source: '0xb65f2723f179e1b57afd21c707999b9a1f0a6f78'
  file: contracts/Airdrop.sol
  line: 17
  has: address public constant signer = 0x8740928E2b362B2E0D1F61aEeECDE5aeA98c65A6;
  says: the signer is a constant
  for:
  - evidence-2
  - justification
  - what
- id: claim-body
  source: '0xb65f2723f179e1b57afd21c707999b9a1f0a6f78'
  file: contracts/Airdrop.sol
  line: 37
  has: function claim(
  says: claim is defined here
  for:
  - evidence-1
  - what
- id: claim-recover
  source: '0xb65f2723f179e1b57afd21c707999b9a1f0a6f78'
  file: contracts/Airdrop.sol
  line: 44
  has: _hashedMessage.toEthSignedMessageHash().recover(_signature) == signer,
  says: claim requires the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: claim-hash
  source: '0xb65f2723f179e1b57afd21c707999b9a1f0a6f78'
  file: contracts/Airdrop.sol
  line: 49
  has: require(msgHash == _hashedMessage, "InvalidSignature");
  says: the signed hash must match the claimant and amount
  for:
  - evidence-1
- id: claim-deadline
  source: '0xb65f2723f179e1b57afd21c707999b9a1f0a6f78'
  file: contracts/Airdrop.sol
  line: 51
  has: require(block.timestamp < deadline, "Time has expired");
  says: claim checks the deadline
  for:
  - evidence-1
- id: upgrade-auth
  source: '0xb65f2723f179e1b57afd21c707999b9a1f0a6f78'
  file: contracts/Airdrop.sol
  line: 33
  has: function _authorizeUpgrade(
  says: upgrade authorization
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-owner
  source: '0xb65f2723f179e1b57afd21c707999b9a1f0a6f78'
  file: contracts/Airdrop.sol
  line: 35
  has: ) internal override onlyOwner {}
  says: only the owner authorizes an upgrade
  for:
  - action
- id: impl-slot
  storage: '0x519166d8db6902a7dc9620410551c8f28866f746'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b65f2723f179e1b57afd21c707999b9a1f0a6f78'
  says: the proxy runs RektPepeAirdrop
  for:
  - what
- id: signer-code
  code: '0x8740928e2b362b2e0d1f61aeeecde5aea98c65a6'
  is: delegation
  says: the signer holds an EIP-7702 delegation
  for:
  - what
- id: deadline-slot
  storage: '0x519166d8db6902a7dc9620410551c8f28866f746'
  slot: '0xc9'
  is: '0x0000000000000000000000008740928e2b362b2e0d1f61aeeecde5aea98c65a6'
  says: the deadline slot holds the signer address
  for:
  - what
- id: owner
  call: '0x519166d8db6902a7dc9620410551c8f28866f746'
  fn: owner()(address)
  is: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  says: the owner is set
  for:
  - evidence-2
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - what
- id: "who-sends"
  source: "0xb65f2723f179e1b57afd21c707999b9a1f0a6f78"
  file: "contracts/Airdrop.sol"
  line: 37
  has: "function claim("
  says: "claim doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-519166d8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RektPepeAirdrop proxy, running implementation 0xb65f2723: claim (Airdrop.sol 37) recovers the
    signature and requires it to equal the constant signer 0x8740928e (44, declared at 17). No function writes the
    signer; _authorizeUpgrade (33) is onlyOwner (35), so only an upgrade can replace the key. The signer holds an
    EIP-7702 delegation at block 26438999, which EIP-8151 still recovers. The deadline slot 0xc9 holds the signer
    address as a number, far in the future, so the claim window is open. INFORMATIONAL PQ-17 notice, not LOW. Draft
    written by the reader from the verified source; the refuter agreed with no objection, and the card check accepted
    it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (Airdrop.sol 37) requires the recovered signature to equal the constant signer (44, declared at 17); no function writes it, and _authorizeUpgrade is onlyOwner (33, 35), so only an upgrade can replace the key"
  claims: "56c1a23b9444490f5b10e57d2029960cf382f6a49db10b3756c41de1af5b87e9"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only airdrop claims stop; no deposits (0.486 rektPepe is the airdrop's own stock); signer is a constant, only an owner upgrade replaces it, so third-party holds."
  claims: "a8452d8099df5659c957fa692dd9e74267ce477df55a5d6e3a341cf996471538"
related: []
---

## What happens

This airdrop pays a claim only when a signer key fixed in the code signed the claimant and amount. If its account takes real code, claims are refused until the owner upgrades, and claimants can't make it vouch. The EIP-7702 delegation it has keeps working. The deadline is far in the future.

## Evidence

- [claim](https://etherscan.io/address/0xb65f2723f179e1b57afd21c707999b9a1f0a6f78#code) recovers the signature and requires it to equal the constant signer, then checks the signed hash and the deadline.
- The signer is a [constant](https://etherscan.io/address/0xb65f2723f179e1b57afd21c707999b9a1f0a6f78#code), and _authorizeUpgrade lets the owner replace the implementation.

## Reviewer notes

### Mechanism

claim (Airdrop.sol, line 37) recovers the signature with ECDSA and requires the recovered address to equal the constant signer 0x8740928E2b362B2E0D1F61aEeECDE5aeA98c65A6 (44, declared at 17). It then checks that the hash is keccak256(abi.encodePacked(_user, _amount)) (48-49), that block.timestamp is before deadline (51), and that the user has not claimed (53), and transfers the tokens (61). No function writes the signer. _authorizeUpgrade (33) is onlyOwner (35), so the owner can upgrade the proxy to code with another signer. At block 26438999 the signer holds an EIP-7702 delegation (0xef0100...), the deadline slot 0xc9 holds the signer address, and the proxy holds 0.486 rektPepe. Under EIP-8151 the recovery fails once the signer account takes real code, so claims stop until an upgrade. Amended text: claimants need the key's signature and lose the airdrop when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: the signer is a constant, and no function assigns it.
- Ruled out: the claim window closed: the stored deadline is the signer address as a number, far above the block timestamp.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
