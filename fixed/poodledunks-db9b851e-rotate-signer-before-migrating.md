---
id: poodledunks-db9b851e-rotate-signer-before-migrating
format: 2
title: PoodleDunks signer key needs replacing before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from a signer account that takes real code stop being accepted; the owner can replace
  the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  name: PoodleDunks
  code: verified
  code_url: https://etherscan.io/address/0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4#code
  copies: 1
  admin: '0xb8f645dac8b34edf02b08b47f7533a05dc90d656'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  file: PoodleDunks.sol
  line: 471
  has: return hash.toEthSignedMessageHash().recover( signature );
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  file: PoodleDunks.sol
  line: 475
  has: return extracted == _signer;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  file: PoodleDunks.sol
  line: 480
  has: require( isAuthorizedSigner( extracted ), "Signature verification failed" );
  says: a recovered address that differs from the stored signer is refused
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  file: PoodleDunks.sol
  line: 461
  has: function setSigner( address signer ) external onlyOwner{
  says: setSigner replaces the stored signer and is owner-only
  for:
  - action
  - evidence-2
  - justification
- id: ownerguard
  source: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  file: PoodleDunks.sol
  line: 140
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  fn: owner()(address)
  is: '0xb8f645dac8b34edf02b08b47f7533a05dc90d656'
  says: the owner address
  for:
  - action
  - justification
- id: ownercode
  code: '0xb8f645dac8b34edf02b08b47f7533a05dc90d656'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0xb8f645dac8b34edf02b08b47f7533a05dc90d656'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: signer
  storage: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  slot: '0x8'
  is: '0xb95f0ca4dad9608e051dfbb4dbb7ed18db038e2e'
  says: the stored signer is this address
  for:
  - what
- id: signercode
  code: '0xb95f0ca4dad9608e051dfbb4dbb7ed18db038e2e'
  is: empty
  says: the stored signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0xb95f0ca4dad9608e051dfbb4dbb7ed18db038e2e'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - notes
- id: free
  call: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  fn: isFreesaleActive()(bool)
  is: false
  says: the claim flag is false
  for:
  - what
- id: pre
  call: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale flag is false
  for:
  - what
- id: main
  call: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  fn: isMainsaleActive()(bool)
  is: false
  says: the main sale flag is false
  for:
  - what
- id: ver
  call: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  fn: isVerified()(bool)
  is: false
  says: the signature switch is false
  for:
  - what
- id: gateclaim
  source: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  file: PoodleDunks.sol
  line: 1341
  has: require( isFreesaleActive, "Claim is not active" );
  says: claim requires the claim flag
  for:
  - notes
- id: gatemint
  source: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  file: PoodleDunks.sol
  line: 1375
  has: if( isVerified )
  says: presale mint asks the signature only while the switch is on
  for:
  - notes
- id: setactive
  source: '0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4'
  file: PoodleDunks.sol
  line: 1415
  has: function setActive(bool isFreesaleActive_, bool isPresaleActive_, bool isMainsaleActive_, bool isVerified_)
    external onlyDelegates{
  says: the flags can be switched by a delegate
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xdb9b851e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: ECDSA signatures are checked against a stored signer the owner can replace
    with setSigner; dormant at the block (sale flags and the signature switch false; a delegate can reopen it);
    refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (PoodleDunks.sol:478-480) compares the recovered address to _signer; claim (1352) and presale (1376) call it; setSigner (461) is owner-only; flags false and stated dormant."
  claims: "a0302b44891846429c106bfe4df013619a5538f317b19ff6c90c438c95213ec2"
related: []
---

## What happens

PoodleDunks accepts a signed claim or presale mint only if ECDSA recovers the stored signer. A signer account that takes real code stops being recovered, and an EIP-7702 delegation is not covered here. Today the claim, presale and main sale flags are all false and the signature switch is false.

## Evidence

- [verifySignature](https://etherscan.io/address/0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4#code) recovers the signer with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xdb9b851e8972ba0c179bf8a9246a815411ef1ce4#code) lets the owner replace the stored signer.

## Reviewer notes

### Mechanism

recover and compare show the signature is recovered and matched to the stored signer; verify requires the match. setter and ownerguard show the owner replaces the signer; owner and ownernonce show the owner account is an externally owned account that has sent transactions. signer, signercode and signernonce show the stored signer has no code and has sent nothing. free, pre, main, ver and gateclaim, gatemint show the state of the guards.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: verify and recover show the recovered address alone is compared (compare).
- Ruled out: a closed path: setActive can reopen it (setactive).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
