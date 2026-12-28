---
id: offchainresolver-5761b7b3-fixed-signer
format: 2
title: OffchainResolver signer accounts are set in its constructor
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, name users lose the lookup and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e#code
  copies: 4
  family: d59def091607eff23aa8888bf020545e
  upgradeable: 'no'
  admin: '0x6c37760972d7c3d6724ccbde94f8ebf87fd2ccda'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: "Keep the gateway signer's account plain, or move names to a resolver with a replaceable signer first."
evidence_level: source
checks:
- id: name
  source: '0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e'
  file: OffchainResolver.sol
  line: 12
  has: contract OffchainResolver is
  says: the verified source names the contract OffchainResolver
  for:
  - name
- id: head
  source: '0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e'
  file: OffchainResolver.sol
  line: 72
  has: function resolveWithProof(
  says: the callback function is declared here
  for:
  - evidence-1
  - what
- id: body
  source: '0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e'
  file: OffchainResolver.sol
  lines:
  - 72
  - 91
  has: ECDSA.recover(
  says: the whole function body recovers the signer with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e'
  file: OffchainResolver.sol
  line: 87
  has: require(signers[signer]
  says: the recovered address must be a true entry of signers
  for:
  - evidence-1
  - justification
  - what
- id: decl
  source: '0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e'
  file: OffchainResolver.sol
  line: 16
  has: mapping(address => bool) public signers;
  says: signers is a public mapping from address to bool
  for:
  - what
- id: ctor
  source: '0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e'
  file: OffchainResolver.sol
  line: 23
  has: signers[_signers[i]] = true;
  says: the constructor assigns each listed signer true
  for:
  - action
  - evidence-2
  - justification
  - what
  - action
- id: owner
  call: '0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e'
  fn: owner()(address)
  is: '0x6c37760972d7c3d6724ccbde94f8ebf87fd2ccda'
  says: the owner at the block
  for:
  - what
- id: signer-true
  call: '0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e'
  fn: signers(address)(bool)
  args:
  - '0x6c37760972d7c3d6724ccbde94f8ebf87fd2ccda'
  is: true
  says: the owner account is a stored signer
  for:
  - what
- id: owner-code
  code: '0x6c37760972d7c3d6724ccbde94f8ebf87fd2ccda'
  is: empty
  says: that account holds no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x6c37760972d7c3d6724ccbde94f8ebf87fd2ccda'
  is: 11
  says: that account has sent 11 transactions
  for:
  - what
- id: "who-sends"
  source: "0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e"
  file: "OffchainResolver.sol"
  line: 72
  has: "function resolveWithProof(bytes calldata response, bytes calldata extraData) external view returns (bytes memory) {"
  says: "anyone who looks a name up brings the gateway's signature"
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
- who: r-0x5761b7b3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A migration notice: signers are checked by ECDSA recovery; one whose account
    takes real code stops being accepted. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: head/body/cmp read resolveWithProof recovering with ECDSA.recover and require(signers[signer]); ctor reads the constructor assignment; owner, signer-true, owner-code, owner-nonce read the owner as a signer with no code and nonce 11. Source read: no isValidSignature, no other signers write, so fixed-signer PQ-17 fits. Card states what it reads and leaves other signers and expires as open questions of a candidate."
  claims: "ef7b448f168f9a7b5adeaf6ead3f3e4111b88e8f773f41dd95e60bd591daf4f3"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code"
  claims: "1ab915760f8221f850bf701ed0043d91bbda43a753c82aa13a531c32656dfef4"
related: []
---

## What happens

This ENS resolver accepts a gateway's answer only with an ECDSA signature of a key the constructor put in its signer set. If that account takes real code, answers are refused and name users can't make it vouch; an EIP-7702 delegation keeps working. No function changes the set.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e#code) recovers the signer with ECDSA.recover and requires signers[signer].
- [The constructor](https://etherscan.io/address/0x5761b7b3e47bc3634c96889cc25cdceeccbeae0e#code) sets signers from its argument list.

## Reviewer notes

### Mechanism

Checks head and body: the whole function body is one source read; it recovers with ECDSA.recover and has no other signer check. cmp compares the recovered address with the signers mapping (decl). ctor is the constructor line that assigns signers; the whole source was read for assignments and showed that one. owner, signer-true, owner-code and owner-nonce read the owner account: signers true, no code, nonce 11. Amended text: name users need the key's signature and lose the lookup when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: the whole function body (check body) contains ECDSA.recover and no isValidSignature call.
- No ENS name uses this resolver up to the block: no NewResolver event of the ENS registry names it since block 15,000,000. A name can still be set to it.
- The signers mapping has no list getter; the finding holds for whichever keys the constructor put in.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
