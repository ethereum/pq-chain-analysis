---
id: l1resolver-d9357945-rotate-signer-before-migrating
format: 2
title: ENS resolver stops verifying answers if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer takes real code; the owner can then replace it with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7'
  name: L1Resolver
  project: woco
  code: verified
  code_url: https://etherscan.io/address/0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd26abfb5fbd37efbd876e87cb169286ef0f14ba2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setSigner with a new key before the gateway signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsalib
  source: '0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery uses the ecrecover precompile
  for:
  - what
- id: verifyrec
  source: '0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7'
  file: src/durin/lib/SignatureVerifier.sol
  line: 60
  has: address signer = ECDSA.recover(
  says: the gateway answer's signature is recovered with ECDSA
  for:
  - evidence-1
- id: compare
  source: '0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7'
  file: src/durin/L1Resolver.sol
  line: 260
  has: if (recovered != signer) revert InvalidSignature();
  says: an answer is refused unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: route
  source: '0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7'
  file: src/durin/L1Resolver.sol
  line: 435
  has: if (module == address(0)) {
  says: with no module, the lookup goes to the off-chain gateway and its signer
  for:
  - what
- id: dm
  call: '0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7'
  fn: defaultModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no default module is set
  for:
  - what
- id: setter
  source: '0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7'
  file: src/durin/L1Resolver.sol
  lines:
  - 314
  - 317
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7'
  fn: owner()(address)
  is: '0xd26abfb5fbd37efbd876e87cb169286ef0f14ba2'
  says: the owner address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerc
  code: '0xd26abfb5fbd37efbd876e87cb169286ef0f14ba2'
  is: contract
  says: the owner is a contract (a Safe proxy), not a dead address
  for:
  - action
  - evidence-2
  - what
- id: signerv
  call: '0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7'
  fn: signer()(address)
  is: '0xc45a8feb398c742cd4d574f39b69920e3e7dece6'
  says: the stored signer
  for:
  - what
- id: signerc
  code: '0xc45a8feb398c742cd4d574f39b69920e3e7dece6'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: configure
  source: '0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7'
  file: src/durin/L1Resolver.sol
  line: 198
  has: function configure(bytes32 node, address forOwner, Settings calldata s) external {
  says: name owners route their own names through this resolver
  for:
  - notes
- id: team
  source: '0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7'
  file: src/durin/L1Resolver.sol
  line: 42
  has: REBUILT BY WOCO
  says: the source says WoCo rebuilt this resolver
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d9357945, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ENS resolver stops verifying answers if its signer key moves to real code. Names without their own
    answer module are resolved off-chain; an answer counts only if ECDSA recovers it to the stored signer. If that
    signer''s account takes real code, answers stop verifying; an EIP-7702 delegation keeps working. The owner Safe
    can replace the signer. Call setSigner with a new key before the gateway signer''s account moves to real code.
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set
    to null (no check shows whose money it is).'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 42 of src/durin/L1Resolver.sol in the verified source reads \"VENDORED FROM DURIN, REBUILT BY WOCO FOR v2\""
  claims: "9452d11ee236a5bc1ad0d4b1bb5968780bfa2d6626cd99257cbdb2456aa3cb36"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: woco: L1Resolver.sol:42 reads \"REBUILT BY WOCO\"; all 12 checks and the header facts hold on the node"
  claims: "2a8bad593ee29b55afae402eb6971452bf688c3595c8353335ac5732475e349b"
related: []
---

## What happens

Names without their own answer module are resolved off-chain; an answer counts only if ECDSA recovers it to the stored signer. If that signer's account takes real code, answers stop verifying; an EIP-7702 delegation keeps working. The owner Safe can replace the signer.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7#code) rejects an answer whose recovered address is not the stored signer.
- [setSigner](https://etherscan.io/address/0xd9357945e2fc3ba586cbc1cdc2f79f0e512cffd7#code) lets the owner, a Safe, replace the signer.

## Reviewer notes

### Mechanism

resolveWithProof (L1Resolver.sol 249-264): when the module in extraData is zero, SignatureVerifier.verify (lines 51-65) recovers the signature with OpenZeppelin ECDSA.recover, which calls ecrecover, and the function reverts InvalidSignature unless the recovered address equals the stored signer (line 260). resolve() uses the built-in signer path when neither the name's settings nor defaultModule (zero at the block) name a module. setSigner (lines 314-317) is onlyOwner; the owner is a Safe 1.4.1 proxy. The signer is a plain account (no code, nonce 0) at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: SignatureVerifier.verify has none (lines 51-65); a signer with real code would not count.
- Ruled out: Owner path closed: renounceOwnership always reverts (lines 336-338) and pendingOwner is zero, so setSigner stays callable by the Safe.
- Ruled out: Gateway answers from a module are outside this check: they are judged by the name owner's module, not by the stored signer.
- Ruled out: Replays and recoveries: the dossier lists none for this address; no replay is cited.
- Team: line 42 of src/durin/L1Resolver.sol in the verified source reads "VENDORED FROM DURIN, REBUILT BY WOCO FOR v2".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
