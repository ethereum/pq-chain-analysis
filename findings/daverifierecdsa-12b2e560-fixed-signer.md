---
id: daverifierecdsa-12b2e560-fixed-signer
format: 2
title: 'Phylax DA verifier: its prover key is fixed and stops if it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the verifier lose the proof and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12b2e5606688b0b111d7eb961b24a5bc032b4c0f'
  name: DAVerifierECDSA
  code: verified
  code_url: https://etherscan.io/address/0x12b2e5606688b0b111d7eb961b24a5bc032b4c0f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new verifier with a new prover key and upgrade the StateOracle's DA_VERIFIER before the prover's account takes real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: rec
  source: '0x12b2e5606688b0b111d7eb961b24a5bc032b4c0f'
  file: src/verification/da/DAVerifierECDSA.sol
  has: return ECDSA.recoverCalldata(assertionId, proof) == DA_PROVER;
  says: the ECDSA signer must equal DA_PROVER
  line: 29
  for:
  - evidence-1
  - justification
  - what
- id: imm
  source: '0x12b2e5606688b0b111d7eb961b24a5bc032b4c0f'
  file: src/verification/da/DAVerifierECDSA.sol
  has: address public immutable DA_PROVER;
  says: the prover key is immutable
  line: 15
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prover
  call: '0x12b2e5606688b0b111d7eb961b24a5bc032b4c0f'
  fn: DA_PROVER()(address)
  is: '0x15766b20dde232eaebf14f03de0f46bfed8c2e6d'
  says: the prover
  for:
  - what
- id: pcode
  code: '0x15766b20dde232eaebf14f03de0f46bfed8c2e6d'
  is: empty
  says: the prover has no code
  for:
  - what
- id: pnonce
  nonce: '0x15766b20dde232eaebf14f03de0f46bfed8c2e6d'
  is: 0
  says: the prover has sent no transaction
  for:
  - what
- id: "who-sends"
  source: "0x12b2e5606688b0b111d7eb961b24a5bc032b4c0f"
  file: "src/verification/da/DAVerifierECDSA.sol"
  line: 28
  has: "function verifyDA(bytes32 assertionId, bytes calldata, bytes calldata proof) external view returns (bool verified) {"
  says: "any caller asks for the check and brings the prover's signature"
  for:
  - what
  - justification
  - notes
- id: reader
  call: '0xb5e1b58638e05a69c853def16837d651b7eeeaa2'
  fn: DA_VERIFIER()(address)
  is: '0x12b2e5606688b0b111d7eb961b24a5bc032b4c0f'
  says: Phylax's StateOracle reads this verifier as its DA_VERIFIER at the block
  for:
  - what
  - justification
- id: reader-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb5e1b58638e05a69c853def16837d651b7eeeaa2'
  is: '0'
  says: the StateOracle holds no ETH; it is an assertion registry, not a fund holder
  for:
  - what
  - justification
- id: reader-impl
  storage: '0xb5e1b58638e05a69c853def16837d651b7eeeaa2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009255dc50e47317af0d4d6c9e43946065f17244c8'
  says: the StateOracle is an upgradeable EIP-1967 proxy (implementation 0x9255…44c8)
  for:
  - action
  - notes
- id: reader-owner
  call: '0xb5e1b58638e05a69c853def16837d651b7eeeaa2'
  fn: owner()(address)
  is: '0x2913e84c4a9065dab453c6746b61fd5f99ace221'
  says: the StateOracle owner at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12b2e560, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ''Phylax DA verifier: its prover key is fixed and stops if it takes real code''. This verifier accepts
    an assertion''s data availability proof only when its ECDSA signer is the prover key fixed at deployment. If
    that account takes real code, every proof fails; an EIP-7702 delegation keeps working. The prover account has
    no code and has sent no transaction. Deploy a new verifier with a new prover key before the prover''s account
    takes real code. INFORMATIONAL PQ-17 (candidate), moved from the old INFORMATIONAL entry. Refuter agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyDA recovers with ECDSA.recoverCalldata and compares immutable DA_PROVER (lines 15, 21, 29), no setter; prover no code; StateOracle reads this as DA_VERIFIER and is upgradeable; readers lose, unfixed third-party"
  claims: "05bcf4b47b74ded699e32e8f729e4c15429be4c0b2b018b1b236e0c077a7775c"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyDA recovers with ECDSA.recoverCalldata and compares immutable DA_PROVER (lines 15, 21, 29), no setter; prover no code; StateOracle reads this as DA_VERIFIER and is upgradeable; readers lose, unfixed third-party"
  claims: "f105524dd590491d237d60c3442201d81bc0e3ff33d7687cc1de9eef234ce1e4"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyDA recovers with ECDSA.recoverCalldata and compares immutable DA_PROVER (lines 15, 21, 29), no setter; prover no code; StateOracle reads this as DA_VERIFIER and is upgradeable; readers lose, unfixed third-party"
  claims: "67e63113f0c1be2fa8a3144c0eec3ccfe5c7e85a3936a4c5e50ace4aa81ccbea"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyDA recovers with ECDSA.recoverCalldata and compares immutable DA_PROVER (lines 15, 21, 29), no setter; prover no code; StateOracle reads this as DA_VERIFIER and is upgradeable; readers lose, unfixed third-party"
  claims: "5b45de6a7bcce34104c3096049e907e98cf545f26b0c813e3c3644a139553680"
related: []
---

## What happens

This verifier accepts an assertion's data availability proof only when its ECDSA signer is the prover key fixed at deployment. If that account takes real code, every proof fails. Readers of the verifier cannot make it vouch. The prover account has no code and has sent no transaction.

## Evidence

- [verifyDA](https://etherscan.io/address/0x12b2e5606688b0b111d7eb961b24a5bc032b4c0f#code) returns true only when the ECDSA signer equals the immutable DA_PROVER.

## Reviewer notes

### Mechanism

verifyDA (lines 28-30) recovers the signer of the assertion id with solady ECDSA.recoverCalldata and compares it with DA_PROVER, an immutable set in the constructor (lines 15-21). No function changes it. Amended text: readers of the verifier need the key's signature and lose the proof when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): Phylax's StateOracle 0x9255dc50, behind the proxy 0xb5e1b586. It checks assertions, and its code has no CALL instruction, so it can't pay anything out. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: none.
- Ruled out: a setter for DA_PROVER: it is immutable.
- Who relies on it: the contract 0xb5e1b586 (a proxy) called verifyDA 273 times between blocks 25.2 and 26.3 million (execution traces), when projects registered assertions. No money passes through the check.
- The reader is Phylax's StateOracle 0xB5E1…eAA2: its DA_VERIFIER is this verifier (reader), it holds no ETH (reader-eth), and it is an upgradeable EIP-1967 proxy (reader-impl) whose owner 0x2913…e221 can replace the implementation (reader-owner); the verifier gates adding assertions, not funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
- 2026-12-28: why its reader pays nothing out: the code has no CALL (the census on #6127, #6135).
