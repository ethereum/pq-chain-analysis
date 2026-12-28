---
id: mintpass-116fe233-fixed-signer
format: 2
title: MSO Mintpass burn approvals stop if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pass users lose the signed burn and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x116fe2334fca73afee28c71f68b3ee6b679858b2'
  name: Mintpass
  code: verified
  code_url: https://etherscan.io/address/0x116fe2334fca73afee28c71f68b3ee6b679858b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4483793e42a66f0681a32b44b21b05f7baed1457'
value:
  usd: 1805
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the MSO signer key a plain account (an EIP-7702 delegation keeps working); a new signer needs a new
  contract.
evidence_level: source
checks:
- id: recover
  source: '0x116fe2334fca73afee28c71f68b3ee6b679858b2'
  file: contracts/Mintpass.sol
  line: 199
  has: address recoveredAddress = ECDSA.recover(_signedMessageHash, _signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: const
  source: '0x116fe2334fca73afee28c71f68b3ee6b679858b2'
  file: contracts/Mintpass.sol
  line: 189
  has: address private constant MSO_SIGNER_WALLET = 0xD806dCbC945778273992a6054CB23955DADa429A;
  says: the signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: burn
  source: '0x116fe2334fca73afee28c71f68b3ee6b679858b2'
  file: contracts/Mintpass.sol
  line: 180
  has: _burn(_target, MINTPASS, _amount);
  says: useAndBurn burns the target's passes
  for:
  - what
- id: selfburn
  source: '0x116fe2334fca73afee28c71f68b3ee6b679858b2'
  file: contracts/Mintpass.sol
  line: 166
  has: _burn(msg.sender, MINTPASS, _amount);
  says: holders burn their own passes directly
  for:
  - what
- id: withdraw
  source: '0x116fe2334fca73afee28c71f68b3ee6b679858b2'
  file: contracts/Mintpass.sol
  line: 117
  has: payable(msg.sender).transfer(address(this).balance);
  says: owner-only withdraw sends the ETH to the owner
  for:
  - whose
- id: owner
  call: '0x116fe2334fca73afee28c71f68b3ee6b679858b2'
  fn: owner()(address)
  is: '0x4483793e42a66f0681a32b44b21b05f7baed1457'
  says: the owner
  for:
  - whose
- id: signereoa
  code: '0xd806dcbc945778273992a6054cb23955dada429a'
  is: empty
  says: the signer is a plain account
  for:
  - action
- id: open
  call: '0x116fe2334fca73afee28c71f68b3ee6b679858b2'
  fn: paused()(bool)
  is: 'false'
  says: not paused
  for:
  - notes
- id: "who-sends"
  source: "0x116fe2334fca73afee28c71f68b3ee6b679858b2"
  file: "contracts/Mintpass.sol"
  line: 172
  has: "function useAndBurn("
  says: "any account can send it; the signature names the sender, so a contract that burns passes brings it"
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
- who: r-116fe233, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MSO Mintpass: useAndBurn (contracts burning holders'' passes) needs the signature of MSO_SIGNER_WALLET,
    a constant with no setter; holders still burn their own passes directly: liveness. Moved to fixed-signer, PQ-17,
    INFORMATIONAL. Refuter agreed.'
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed burn approval is a refused act; holders can burn their own passes and sale ETH goes to the owner; the signer is a constant; all 9 checks pass."
  claims: "87d871cf19b20fb6bdd1fa41499818d3d86455f0f0f8070e85d11c1e203d4cfe"
related: []
---

## What happens

MSO Mintpass lets a contract burn holders' passes through useAndBurn only with an ECDSA signature by a signer fixed in the code. If that signer's account takes real code, no contract can be approved. Pass users cannot make it vouch. Holders can still burn their own passes.

## Evidence

- [signatureIsValid](https://etherscan.io/address/0x116fe2334fca73afee28c71f68b3ee6b679858b2#code) recovers the signature with ECDSA and compares it with a constant signer.

## Reviewer notes

### Mechanism

useAndBurn (line 172) requires signatureIsValid, which recovers an ECDSA signature over (msg.sender, this) and compares it with the constant MSO_SIGNER_WALLET (lines 189-201); it then burns the target's passes (180). No function changes the signer. The public sale is open at the block (not paused, 4,695 of 4,700 left); sale ETH leaves through owner-only withdraw to the owner, a Safe-style proxy. Amended text: pass users need the key's signature and lose the signed burn when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: signatureIsValid uses ECDSA.recover only.
- Ruled out: funds tied to the signer: withdraw goes to the owner, not the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
