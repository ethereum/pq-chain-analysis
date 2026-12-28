---
id: 8sian-198478f8-fixed-signer
format: 2
title: 'This contract: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the signed mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  name: _8SIAN_
  code: verified
  code_url: https://etherscan.io/address/0x198478f870d97d62d640368d111b979d7ca3c38f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 215
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  file: Main collection.sol
  line: 1350
  has: return PRIVATE_SIGNER == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  file: Main collection.sol
  line: 1330
  has: address private PRIVATE_SIGNER = 0xB1b9B90F65Cde3cA10bf469D16A7BC5Ef4Ccd48e;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xb1b9b90f65cde3ca10bf469d16a7bc5ef4ccd48e'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: private-mint-cap
  source: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  file: Main collection.sol
  lines: [1374, 1377]
  has: _tokensMinted.current() + tokenQuantity <= M_8SIAN_MAX
  says: A signed private mint must fit under the collection cap
  for: [what, evidence-1, justification, notes]
- id: claim-mint-cap
  source: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  file: Main collection.sol
  lines: [1390, 1393]
  has: _tokensMinted.current() + tokenQuantity <= M_8SIAN_MAX
  says: A signed free claim must fit under the same cap
  for: [what, evidence-1, justification, notes]
- id: minted
  call: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  fn: totalSupply()(uint256)
  is: 8888
  says: The lifetime mint counter is 8,888
  for: [what, evidence-1, justification, notes]
- id: cap
  call: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  fn: M_8SIAN_MAX()(uint256)
  is: 8888
  says: The collection cap is 8,888
  for: [what, evidence-1, justification, notes]
- id: free-claims-minted
  call: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  fn: claimTokensMinted()(uint256)
  is: 986
  says: The contract has minted 986 free claims
  for: [evidence-2, notes]
- id: free-claims-reserve
  call: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  fn: M_8SIAN_FREE_CLAIM_RESERVE()(uint256)
  is: 986
  says: The free-claim reserve is 986
  for: [evidence-2, notes]
- id: claim-switch
  call: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  fn: claimFreeLive()(bool)
  is: true
  says: The free-claim switch is already on
  for: [evidence-2, notes]
- id: reserve-setter
  source: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  file: Main collection.sol
  lines: [1472, 1474]
  has: M_8SIAN_FREE_CLAIM_RESERVE = newCount;
  says: The owner can raise the free-claim reserve
  for: [what, evidence-2, notes]
- id: cap-setter
  source: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  file: Main collection.sol
  lines: [1480, 1482]
  has: M_8SIAN_MAX = newCount;
  says: The owner can raise the collection cap
  for: [what, evidence-2, notes]
- id: owner
  call: '0x198478f870d97d62d640368d111b979d7ca3c38f'
  fn: owner()(address)
  is: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  says: Ownership has not been renounced
  for: [what, evidence-2, notes]
- id: owner-code
  code: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: empty
  says: The owner is an account without code
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0x198478f870d97d62d640368d111b979d7ca3c38f"
  file: "Main collection.sol"
  line: 1385
  has: "_safeMint(msg.sender, _tokensMinted.current());"
  says: "privateMint acts for its sender: allowlisted buyers send it with the signature"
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
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signed branches have exhausted the collection cap, and the owner can raise both that cap and the free reserve."
  claims: "dd8192570497510a0e3c0c4eb450c9636d057e78370c18a89e4518d4fb9a1e70"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "19a13af456100de68fb35baf298b2e2b72aa8d7d88b26ed16cc3e288f3a93889"
related: []
---

## What happens

8SIAN's signed private mints and free claims have no supply left. The owner can raise the limits. If signed minting reopens, the fixed signer's move to real code makes its signatures fail. Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [Private mints and free claims](https://etherscan.io/address/0x198478f870d97d62d640368d111b979d7ca3c38f#code) share the exhausted 8,888-token cap and use a signer fixed at deployment.
- The owner can [raise both caps](https://etherscan.io/address/0x198478f870d97d62d640368d111b979d7ca3c38f#code) to reopen free claims. All 986 places in the current free-claim reserve are used.
- The fixed signer is [0xb1b9…d48e](https://etherscan.io/address/0xb1b9b90f65cde3ca10bf469d16a7bc5ef4ccd48e), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (Main collection.sol, line 1345) recovers a signer on line 1350 and tests it on line 1350 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. PRIVATE_SIGNER is written on line 1330 of Main collection.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Both signed mint paths require a positive mint to fit under the collection cap (1377 and 1393). totalSupply reads the mint counter (1493–1495), already 8,888 of 8,888. Free claims are enabled but have used all 986 places. The owner can raise both limits; unsigned public mint charges for a public allocation and does not provide free claims.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: recorded the sold-out signed mint paths and the owner's ability to reopen free claims.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
