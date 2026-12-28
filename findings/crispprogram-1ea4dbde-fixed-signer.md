---
id: crispprogram-1ea4dbde-fixed-signer
format: 2
title: 'Interfold CRISP program: input signer is fixed and stops if it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, voters lose the published vote and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ea4dbdec0f2f1e9235915847fc59ef4045eee28'
  name: CRISPProgram
  code: verified
  code_url: https://etherscan.io/address/0x1ea4dbdec0f2f1e9235915847fc59ef4045eee28#code
  copies: 1
  admin: '0x652a31c669f9ab37f6040f279139a75d04f2679e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new program with a new input signer before the signer's account takes real code.
evidence_level: source
checks:
- id: rec
  source: '0x1ea4dbdec0f2f1e9235915847fc59ef4045eee28'
  file: project/contracts/CRISPProgram.sol
  has: ECDSA.recover(inputAvailabilityDigest(e3Id, id, availabilityAttestationExpiresAt), availabilityAttestation)
    != inputAvailabilitySigner
  says: the attestation's ECDSA signer must be the input signer
  line: 729
  for:
  - evidence-1
  - justification
  - what
- id: imm
  source: '0x1ea4dbdec0f2f1e9235915847fc59ef4045eee28'
  file: project/contracts/CRISPProgram.sol
  has: address public immutable inputAvailabilitySigner;
  says: the signer is immutable
  line: 187
  for:
  - action
  - evidence-1
  - justification
  - what
- id: asg
  source: '0x1ea4dbdec0f2f1e9235915847fc59ef4045eee28'
  file: project/contracts/CRISPProgram.sol
  has: inputAvailabilitySigner = _inputAvailabilitySigner;
  says: set in the constructor
  line: 344
  for:
  - action
  - what
- id: signer
  call: '0x1ea4dbdec0f2f1e9235915847fc59ef4045eee28'
  fn: inputAvailabilitySigner()(address)
  is: '0x34655732db9bbfa627021d18d786eff7bde211f7'
  says: the signer
  for:
  - what
- id: scode
  code: '0x34655732db9bbfa627021d18d786eff7bde211f7'
  is: empty
  says: the signer has no code
  for:
  - what
- id: "who-sends"
  source: "0x1ea4dbdec0f2f1e9235915847fc59ef4045eee28"
  file: "project/contracts/CRISPProgram.sol"
  line: 709
  has: "function publishInput(uint256 e3Id, bytes memory data) external {"
  says: "publishInput doesn't limit who sends it: any account can bring the signature"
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
reviews:
- who: r-1ea4dbde, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ''Interfold CRISP program: input signer is fixed and stops if it takes real code''. Each vote published
    to this program needs an availability attestation signed with ECDSA by one input signer fixed at deployment.
    If that account takes real code, no vote can be published; an EIP-7702 delegation keeps working. The signer
    has no code today. Deploy a new program with a new input signer before the signer''s account takes real code.
    INFORMATIONAL PQ-17 (confirmed), moved from the old INFORMATIONAL entry. Refuter agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publishInput requires ECDSA.recover == immutable inputAvailabilitySigner (lines 187, 344, 729); owner setters do not change it; signer no code; voters lose, unfixed third-party"
  claims: "d66453039828aef60e9282960843b57da0c1052bc08d7ec878f6c52e57468884"
related: []
---

## What happens

Each vote published to this program needs an availability attestation signed with ECDSA by one input signer fixed at deployment. If that account takes real code, no vote can be published. Voters cannot make it vouch; an EIP-7702 delegation keeps working. The signer has no code today.

## Evidence

- [publishInput](https://etherscan.io/address/0x1ea4dbdec0f2f1e9235915847fc59ef4045eee28#code) reverts unless the ECDSA signer of the attestation is the immutable inputAvailabilitySigner.

## Reviewer notes

### Mechanism

publishInput recovers the attestation's signer with ECDSA.recover and reverts unless it equals inputAvailabilitySigner, an immutable set in the constructor. The owner's setters change the Merkle root, the verifier and the Interfold binding, not this signer. Amended text: voters need the key's signature and lose the published vote when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: none.
- Ruled out: a setter for the signer: it is immutable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
