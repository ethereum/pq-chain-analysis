---
id: kaitoclaimer-000fae22-rotate-signer-before-migrating
format: 2
title: Claim signatures depend on a signer key that must rotate before real code
status: candidate
severity: INFORMATIONAL
justification: Claim signatures stop counting if the signer's account takes real code; setSigner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000fae22d1662d826a0f289af25ad7902129927a'
  name: KaitoClaimer
  code: verified
  code_url: https://etherscan.io/address/0x000fae22d1662d826a0f289af25ad7902129927a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4846f7ba8cedccc4fc7cbabc9756d48395b83e3b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before its account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x000fae22d1662d826a0f289af25ad7902129927a'
  file: contracts/KaitoClaimer.sol
  line: 16
  has: contract KaitoClaimer is Ownable, ReentrancyGuardTransient {
  says: the contract is named KaitoClaimer
  for:
  - name
- id: claimfn
  source: '0x000fae22d1662d826a0f289af25ad7902129927a'
  file: contracts/KaitoClaimer.sol
  line: 111
  has: function claim(address wallet, uint256 amount, bytes calldata signature) external nonReentrant {
  says: the signed function is claim
  for:
  - evidence-1
  - what
- id: claimrec
  source: '0x000fae22d1662d826a0f289af25ad7902129927a'
  file: contracts/KaitoClaimer.sol
  lines:
  - 111
  - 140
  has: if (ECDSA.recoverCalldata(hash, signature) != signer) revert InvalidSignature();
  says: claim compares the address the signature recovers to with signer
  for:
  - evidence-1
  - justification
  - what
- id: send
  source: '0x000fae22d1662d826a0f289af25ad7902129927a'
  file: contracts/KaitoClaimer.sol
  line: 138
  has: SafeTransferLib.safeTransfer(animeToken, msg.sender, amount);
  says: claim transfers tokens to the caller
  for:
  - what
- id: setsig
  source: '0x000fae22d1662d826a0f289af25ad7902129927a'
  file: contracts/KaitoClaimer.sol
  lines:
  - 179
  - 182
  has: function setSigner(address newSigner) external onlyOwner {
  says: setSigner is guarded by onlyOwner and replaces signer
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x000fae22d1662d826a0f289af25ad7902129927a'
  fn: signer()(address)
  is: '0xe44fc122cb7CaD68f94dC479009B7574fad56304'
  says: the signer at the block
  for:
  - action
  - what
- id: scode
  code: '0xe44fc122cb7cad68f94dc479009b7574fad56304'
  is: empty
  says: the signer address holds no code
  for:
  - what
- id: snonce
  nonce: '0xe44fc122cb7cad68f94dc479009b7574fad56304'
  is: 0
  says: the signer has sent no transactions
  for:
  - what
- id: owner
  call: '0x000fae22d1662d826a0f289af25ad7902129927a'
  fn: owner()(address)
  is: '0x4846f7Ba8cedcCC4Fc7CBAbC9756d48395b83E3b'
  says: the owner at the block
  for:
  - notes
- id: ocode
  code: '0x4846f7ba8cedccc4fc7cbabc9756d48395b83e3b'
  is: contract
  says: the owner address holds code
  for:
  - notes
- id: paused
  call: '0x000fae22d1662d826a0f289af25ad7902129927a'
  fn: paused()(bool)
  is: 'false'
  says: paused reads false
  for:
  - what
- id: pausedsrc
  source: '0x000fae22d1662d826a0f289af25ad7902129927a'
  file: contracts/KaitoClaimer.sol
  line: 113
  has: if (paused) revert Paused();
  says: claim reverts when paused is set
  for:
  - what
- id: ready
  call: '0x000fae22d1662d826a0f289af25ad7902129927a'
  fn: readyForClaim()(bool)
  is: 'true'
  says: readyForClaim reads true
  for:
  - what
- id: readysrc
  source: '0x000fae22d1662d826a0f289af25ad7902129927a'
  file: contracts/KaitoClaimer.sol
  lines:
  - 143
  - 149
  has: function readyForClaim() public view returns (bool) {
  says: readyForClaim is the readiness check claim requires
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x000fae22, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claim signatures stop counting if the signer''s account takes real code;
    setSigner can replace the key first. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares ECDSA.recoverCalldata with signer (KaitoClaimer.sol:111-140); setSigner is onlyOwner (179-182); paused false and readyForClaim true at the block."
  claims: "48c39d5b67323d60f4418aa774f1a68fbd26b78a13492816c9d6b56a52b86d56"
related: []
---

## What happens

claim sends tokens to the caller when its signature recovers to the stored signer. The signer account has no code and has sent no transactions; setSigner, an owner-only function, replaces it. At the block paused reads false and readyForClaim reads true.

## Evidence

- [claim](https://etherscan.io/address/0x000fae22d1662d826a0f289af25ad7902129927a#code) compares the address its signature recovers to with the stored signer.

## Reviewer notes

### Mechanism

claimfn and claimrec: claim recovers the signature with ECDSA.recoverCalldata and compares the result with signer, then send pays the caller. setsig: setSigner replaces signer and is guarded by onlyOwner; owner and ocode read the owner at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 branch in claim: claimrec covers the whole claim function (lines 111 to 140).

### Questions

- The owner address holds code at the block (ocode); how that account calls setSigner is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
