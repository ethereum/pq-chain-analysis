---
id: auditsign-34f1ab7f-entry-by-own-signature-only
format: 2
title: Audit signers whose accounts take real code cannot have signatures recorded
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the submitter sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd'
  name: auditSign
  code: verified
  code_url: https://etherscan.io/address/0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb9edd24591de55db94a0e7fb2939d8f2ef49bf3e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Have audit signers get their signatures recorded on chain before their accounts take real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd'
  file: /Users/marvinkruse/Git/misc/auditSign/contracts/auditSign.sol
  line: 170
  has: address signer = messageHash.recover(_signature);
  says: signAudit recovers the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd'
  file: /Users/marvinkruse/Git/misc/auditSign/contracts/auditSign.sol
  line: 171
  has: require(signer == _signer, "AUDITSIGN/WRONG-SIGNATURE");
  says: the recovered address must equal the signer named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-path
  source: '0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd'
  file: /Users/marvinkruse/Git/misc/auditSign/contracts/auditSign.sol
  lines:
  - 180
  - 183
  has: signatures[_ipfsHash].push(newSignature);
  says: the signature is recorded only after the recovery check, in signAudit
  for:
  - action
  - what
- id: only-signer
  source: '0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd'
  file: /Users/marvinkruse/Git/misc/auditSign/contracts/auditSign.sol
  line: 108
  has: require(hasSigningRights[msg.sender], "AUDITSIGN/NOT-AUTHORIZED");
  says: only an address with signing rights may submit
  for:
  - what
  - justification

- id: submitter
  source: '0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd'
  file: /Users/marvinkruse/Git/misc/auditSign/contracts/auditSign.sol
  lines:
  - 62
  - 63
  has: currently just our backend node
  says: the team's own backend submits signatures, not the signers
  for:
  - what
  - justification

- id: no-audits
  storage: '0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd'
  slot: '103'
  is: 0
  says: the audits array (slot 103 after the OpenZeppelin upgradeable gaps) has length 0
  for:
  - what
- id: audits-empty
  call: '0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd'
  fn: audits(uint256)(string,string,uint256)
  args:
  - 0
  reverts: true
  says: there is no first audit
  for:
  - what
- id: team
  source: '0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd'
  file: /Users/marvinkruse/Git/misc/auditSign/contracts/auditSign.sol
  lines:
  - 10
  - 11
  has: byterocket.dev
  says: the source says byterocket developed the contract
  for:
  - what
- id: record-line
  source: '0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd'
  file: /Users/marvinkruse/Git/misc/auditSign/contracts/auditSign.sol
  lines:
  - 180
  - 185
  has: signatures[_ipfsHash].push(newSignature);
  says: signAudit records the signature and pays the submitter nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34f1ab7f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/unfixed: ''the signer''s own code cannot vouch first'' is false; the vouch holds for the
    whole transaction whoever sends it, the submitter can run the signer''s wallet first, and the live owner EOA
    can grant the signer submit rights via modifySigningRights; the card should drop unfixed (fixed by vouch).;
    pattern: PQ-21 is Fixed by vouch and the card shows no valid no-vouch reason, so it belongs with the vouch-fixed
    cards.; action: signing before migrating is not enough, since the signature is (the card was edited after this
    answer)'
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: byterocket AuditSign records an audit signer''s signature only when it recovers with ECDSA to that
    signer; only a submitter it allows sends it (checks only-signer, submitter); no audit exists here yet. PQ-21
    INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): the
    signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules on the
    open-sender question (#3673). The action says to get signatures recorded on chain before migrating (the check
    runs at submission, line 170), as the refuter asked; the owner can give a signer submit rights (modifySigningRights,
    lines 86-91).'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. byterocket AuditSign records an audit signer's signature only when it recovers with ECDSA to that signer; only a submitter it allows sends it (checks only-signer, submitter); no audit exists here yet. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules on the open-sender question (#3673). The action says to get signatures recorded on chain before migrating (the check runs at submission, line 170), as the refuter asked; the owner can give a signer submit rights (modifySigningRights, lines 86-91)."
  claims: "d309cf792846db78f860766150d14bee06591355f83e4dca57c690ee83d3cb40"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the submitter sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "359338104bf3821ee2d8e1caeec4bc347924dd1f2c7910751b5bc9426cb104ce"
related: []
---

## What happens

byterocket's AuditSign records an audit signer's signature only when it recovers with ECDSA to that signer's address. A submitter it allows sends the call and earns nothing, so the signer's own code cannot run first to vouch. No audit has been created here.

## Evidence

- [signAudit](https://repo.sourcify.dev/contracts/full_match/1/0x34f1ab7fbdd7a4e22af79f7871e2201d2f8bd7fd/) recovers the signature and requires it to equal the named signer.

## Reviewer notes

### Mechanism

signAudit (auditSign.sol, lines 130-186) is onlySigner (line 108: msg.sender must hold signing rights, which the owner sets with modifySigningRights, lines 86-91). It rebuilds the personal-sign message from the IPFS hash, the signer's name and its address, recovers it with OpenZeppelin ECDSA (line 170; ECDSAUpgradeable line 59-60 reverts on a zero result) and requires the result to equal _signer (line 171), then pushes the signature (lines 180-183). signMultipleAudits and createAndSignAudit only loop over signAudit. Nothing else writes the signatures mapping. Under EIP-8151 a signer whose account has real code recovers nothing and the call reverts. A submitter sends the call and earns nothing (signAudit records the signature and pays the submitter nothing (checks only-signer, submitter, record-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. State at the block: audits length (slot 103) is 0 and audits(0) reverts, so no audit exists; owner is 0xb9ed...bf3e, an account without code (nonce 45), which can still grant rights and the submitter can create audits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with code: signAudit has none (lines 130-186), and ECDSAUpgradeable.recover only calls ecrecover.
- Ruled out: a direct path: no function records a signature without recover; the owner functions only set rights, the base URL and mirror contracts (lines 86-104).
- Ruled out: a rated issue: no signature is held by another party and checked later; the check and the record happen in the same call, and the recovery gets all gas.
- Ruled out: a proxy or unused implementation: the address is not a proxy and was initialized itself (initialized slot 0 is 1, owner set).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
