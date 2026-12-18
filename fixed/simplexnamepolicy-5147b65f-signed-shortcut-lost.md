---
id: simplexnamepolicy-5147b65f-signed-shortcut-lost
format: 2
title: Name buyers lose signed terms acceptance if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a buyer moves to code without ERC-1271; each signed acceptance has a direct twin.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5147b65f547b766dbaf520127e8f59834475021e"
  name: "SimplexNamePolicy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5147b65f547b766dbaf520127e8f59834475021e#code
  proxy_of: "0xf0f7f7769ea2bb6b7d41af8c7a2424f45eb87b50"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc4b3697eb385981fcb58517b8868b2b955af0b9e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have buyers whose accounts will take real code accept the terms by the direct functions, or answer ERC-1271.
evidence_level: source
checks:
- id: consume
  source: "0xf0f7f7769ea2bb6b7d41af8c7a2424f45eb87b50"
  file: project/contracts/simplex/SimplexNamePolicy.sol
  lines: [636, 637]
  has: "if (!SignatureChecker.isValidSignatureNow(signer, digest, sig))"
  says: every WithSig function checks the acceptor's signature
  for: [what, evidence-1]
- id: ecdsa-first
  source: "0xf0f7f7769ea2bb6b7d41af8c7a2424f45eb87b50"
  file: npm/@openzeppelin/contracts@4.9.3/utils/cryptography/SignatureChecker.sol
  lines: [25, 28]
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: that SignatureChecker (4.9) tries ecrecover first and falls back to ERC-1271
  for: [what, evidence-1]
- id: withsig
  source: "0xf0f7f7769ea2bb6b7d41af8c7a2424f45eb87b50"
  file: project/contracts/simplex/SimplexNamePolicy.sol
  lines: [264, 287]
  has: "_acceptForCommitment(commitment, acceptedTermsHash, generalTermsHash, acceptor);"
  says: commitUnderGeneralTermsWithSig records the acceptance for the signer
  for: [what]
- id: direct
  source: "0xf0f7f7769ea2bb6b7d41af8c7a2424f45eb87b50"
  file: project/contracts/simplex/SimplexNamePolicy.sol
  lines: [257, 261]
  has: "_acceptForCommitment(commitment, acceptedTermsHash, generalTermsHash, msg.sender);"
  says: commitUnderGeneralTerms records the same acceptance for the caller, with no signature
  for: [justification, action, evidence-2]
- id: direct-call
  call: "0x5147b65f547b766dbaf520127e8f59834475021e"
  fn: commitUnderGeneralTerms(bytes32,bytes32)()
  args: ["0x3333333333333333333333333333333333333333333333333333333333333333", "0x70e0396b0a83f6c4e624b2e43d537b7c9816c6868bf705080237d93f5aa2541d"]
  from: "0x000000000000000000000000000000000000dead"
  is: ""
  says: a direct acceptance goes through at the block
  for: [justification, action, evidence-2]
- id: withsig-foreign
  call: "0x5147b65f547b766dbaf520127e8f59834475021e"
  data: "0xc50f972f333333333333333333333333333333333333333333333333333333333333333370e0396b0a83f6c4e624b2e43d537b7c9816c6868bf705080237d93f5aa2541d000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x8baa579f"
  says: a signature that is not the acceptor's reverts InvalidSignature
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WithSig functions use OZ 4.9 SignatureChecker, ECDSA first (lines 636-637); direct twins such as commitUnderGeneralTerms record the same acceptance (257-261)"
  claims: "03ac27249372fc39f79fabf4616cf72a9102cea3e9ea4366dc6231754e0dd23f"
related: []
---

## What happens

This name policy records a buyer's acceptance of its terms either from the buyer's call or from the buyer's signature, checked with ecrecover first and ERC-1271 second. If the buyer's account takes code that does not answer ERC-1271, the signed acceptances stop working; the direct ones still do.

## Evidence

- [The WithSig functions](https://etherscan.io/address/0xf0f7f7769ea2bb6b7d41af8c7a2424f45eb87b50#code) check the buyer's signature with OpenZeppelin 4.9's SignatureChecker, ECDSA first.
- [commitUnderGeneralTerms](https://etherscan.io/address/0xf0f7f7769ea2bb6b7d41af8c7a2424f45eb87b50#code) and its siblings record the same acceptance for the caller directly.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy of SimplexNamePolicy 0xf0f7f776. Six WithSig functions (commit, claim and renewal acceptance under the general or community terms, lines 264-478) call _consumeIntent (lines 624-641), which requires SignatureChecker.isValidSignatureNow(acceptor, ...); OpenZeppelin 4.9 tries ECDSA first and falls back to ERC-1271 (lines 25-28). Each has a direct twin that records the acceptance for msg.sender (for example lines 257-262). Under EIP-8151 a buyer with real code keeps only the direct calls unless its code answers ERC-1271.

### Checks

- Header facts at block 26,590,000; row 476 of the post-snapshot proxy rows (#524), family `0xaf085438`, alone in its family.
- eth_getCode at block 26,590,000: 1,581 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xf0f7f7769ea2bb6b7d41af8c7a2424f45eb87b50
- EIP-1967 admin slot at block 26,590,000: 0xc4b3697eb385981fcb58517b8868b2b955af0b9e
- Sourcify/Blockscout for 0x5147b65f547b766dbaf520127e8f59834475021e: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xf0f7f7769ea2bb6b7d41af8c7a2424f45eb87b50: verified, name SimplexNamePolicy
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation (task #561).
