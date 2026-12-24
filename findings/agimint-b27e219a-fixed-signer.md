---
id: agimint-b27e219a-fixed-signer
format: 2
title: AGIMint's fixed gate signer must not move its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb27e219a28dcde18278355e41c5bdc8828eec459'
  name: AGIMint
  code: verified
  code_url: https://etherscan.io/address/0xb27e219a28dcde18278355e41c5bdc8828eec459#code
  copies: 2
  family: 0f8a21842505beec1ed6ac7be389278f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3442
impact: liveness
unfixed: third-party
action: Keep the gate signer's account free of real code (an EIP-7702 delegation keeps working) until the mint is
  over.
evidence_level: source
checks:
- id: req
  source: '0xb27e219a28dcde18278355e41c5bdc8828eec459'
  file: src/AGIMint.sol
  lines:
  - 576
  - 579
  has: if (err != ECDSA.RecoverError.NoError || got != who) revert BadSignature();
  says: the voucher must recover to the expected signer, with no other route
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xb27e219a28dcde18278355e41c5bdc8828eec459'
  file: src/AGIMint.sol
  line: 334
  has: _requireSigner(digest, sig, gateSigner);
  says: the paid mint needs the gate signer's voucher
  for:
  - what
  - whose
- id: free
  source: '0xb27e219a28dcde18278355e41c5bdc8828eec459'
  file: src/AGIMint.sol
  line: 378
  has: _requireSigner(digest, sig, gateSigner);
  says: the free mint needs the gate signer's voucher
  for:
  - what
  - whose
- id: imm
  source: '0xb27e219a28dcde18278355e41c5bdc8828eec459'
  file: src/AGIMint.sol
  line: 68
  has: address public immutable gateSigner;
  says: the gate signer is fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0xb27e219a28dcde18278355e41c5bdc8828eec459'
  file: src/AGIMint.sol
  line: 172
  has: gateSigner = c.gateSigner;
  says: it is set once, in the constructor
  for:
  - justification
- id: gate
  call: '0xb27e219a28dcde18278355e41c5bdc8828eec459'
  fn: gateSigner()(address)
  is: '0x5e20fd76f74934ad46843e6018f0fa5fc71a28f1'
  says: the gate signer
  for:
  - action
- id: gatecode
  code: '0x5e20fd76f74934ad46843e6018f0fa5fc71a28f1'
  is: empty
  says: the gate signer has no code today
  for:
  - what
- id: paused
  call: '0xb27e219a28dcde18278355e41c5bdc8828eec459'
  fn: paused()(bool)
  is: 'false'
  says: minting is not paused
  for:
  - what
- id: ren
  call: '0xb27e219a28dcde18278355e41c5bdc8828eec459'
  fn: renounced()(bool)
  is: 'true'
  says: pause was given up for good
  for:
  - what
- id: minted
  call: '0xb27e219a28dcde18278355e41c5bdc8828eec459'
  fn: totalMinted()(uint256)
  is: '19946'
  says: '19,946 of 444,000 shares are minted: the sale is open'
  for:
  - what
- id: "who-sends"
  source: "0xb27e219a28dcde18278355e41c5bdc8828eec459"
  file: "src/AGIMint.sol"
  line: 332
  has: "bytes32 digest = _digest(keccak256(abi.encode(MINT_TYPEHASH, msg.sender, agentId, nonce, deadline)));"
  says: "mint acts for its sender: the user sends it with the signature"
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
- who: RefuterB53a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AGIMint: the sale is open (19,946 of 444,000) and cannot be paused (renounced); both mints need
    a voucher from an immutable gate signer with no setter or ERC-1271 route, so they stop for good if that account
    takes code: a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "758b09fb3e2e5c2db1725b0f4f107b8deed86ed0983e459ebd30e12779a83d38"
related: []
---

## What happens

AGIMint's paid mint and free mint each need a voucher signed with ECDSA by a gate signer fixed at deployment. If that account takes real code, both mints stop for good. Minters cannot make it vouch; an EIP-7702 delegation keeps working. The mint is running, and it can no longer be paused.

## Evidence

- [_requireSigner](https://etherscan.io/address/0xb27e219a28dcde18278355e41c5bdc8828eec459#code) recovers the voucher with ECDSA and requires the immutable gateSigner.

## Reviewer notes

### Mechanism

mint (line 334) and mintFree (line 378) call _requireSigner(digest, sig, gateSigner). _requireSigner (lines 576-579) recovers the signature with OpenZeppelin's ECDSA.tryRecover and reverts unless the result equals gateSigner. gateSigner is immutable (line 68), set once in the constructor (line 172). At the block 19,946 of 444,000 shares are minted, paused is false and renounced is true, so the treasury can no longer pause; the gate signer has no code. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a gate signer with code: _requireSigner has none (lines 576-579).
- Ruled out: a setter for gateSigner: it is immutable (line 68).
- Ruled out: refund as a second exit: it is closed once the pool opens, and opened() is true at the block; it does not depend on the gate signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
