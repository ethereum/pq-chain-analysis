---
id: tokenplatform-2327115f-rotate-signer-before-migrating
format: 2
title: TokenPlatform's signer must replace its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the authority's account takes real code; it can replace its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2327115f60531740593a9e3061a53f1196262316'
  name: TokenPlatform
  code: verified
  code_url: https://etherscan.io/address/0x2327115f60531740593a9e3061a53f1196262316#code
  copies: 5
  family: 8a100b448e6e1b76365bb411329a2477
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the authority key with setAuthority, and accept it from the new key, before that account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2327115f60531740593a9e3061a53f1196262316'
  file: contracts/SignatureManager.sol
  line: 219
  has: address signedBy = ecrecover(makePrefixedHash(currentMessage, sig, offset),
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: chain
  source: '0x2327115f60531740593a9e3061a53f1196262316'
  file: contracts/SignatureManager.sol
  lines:
  - 243
  - 247
  has: if (signedBy == authority) {
  says: an accepted chain of signatures ends at the stored authority key
  for:
  - evidence-1
  - what
- id: stored
  source: '0x2327115f60531740593a9e3061a53f1196262316'
  file: contracts/Policy.sol
  line: 30
  has: address public authority;
  says: the trusted key is kept in the contract's storage
  for:
  - evidence-1
- id: rotate
  source: '0x2327115f60531740593a9e3061a53f1196262316'
  file: contracts/Policy.sol
  lines:
  - 43
  - 48
  has: function setAuthority(address _newAuthority)
  says: the current authority names a new key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: accept
  source: '0x2327115f60531740593a9e3061a53f1196262316'
  file: contracts/Policy.sol
  lines:
  - 50
  - 54
  has: function acceptAuthority() external {
  says: the new key installs itself by calling acceptAuthority
  for:
  - action
  - evidence-3
  - what
- id: subjects
  source: '0x2327115f60531740593a9e3061a53f1196262316'
  file: contracts/Policy.sol
  line: 60
  has: require(subjectSet[msg.sender]);
  says: only a contract registered as a subject can ask for an approval
  for:
  - what
- id: fast
  source: '0x2327115f60531740593a9e3061a53f1196262316'
  file: contracts/Policy.sol
  lines:
  - 86
  - 89
  has: return true;
  says: a request made for the authority itself passes without a signature
  for:
  - notes
- id: authority
  call: '0x2327115f60531740593a9e3061a53f1196262316'
  fn: authority()(address)
  is: '0xb525C05C3aaF6CC7e305947ED11041ec65eA36C8'
  says: the key the platform trusts at the block
  for:
  - evidence-2
- id: pending
  call: '0x2327115f60531740593a9e3061a53f1196262316'
  fn: newAuthority()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no key replacement is pending at the block
  for:
  - notes
- id: keycode
  code: '0xb525c05c3aaf6cc7e305947ed11041ec65ea36c8'
  is: empty
  says: the trusted key's account holds no code at the block
  for:
  - evidence-2
- id: keynonce
  nonce: '0xb525c05c3aaf6cc7e305947ed11041ec65ea36c8'
  is: 183
  says: 'the trusted key is live: it has sent 183 transactions'
  for:
  - evidence-2
- id: allgas
  bytecode: '0x2327115f60531740593a9e3061a53f1196262316'
  has: 6020604051602081039080840390855afa
  says: the recovery call forwards all gas, so no fixed amount is given to it
  for:
  - notes
- id: slot
  storage: '0x2327115f60531740593a9e3061a53f1196262316'
  slot: '0x2'
  is: '0x000000000000000000000000b525c05c3aaf6cc7e305947ed11041ec65ea36c8'
  says: this address's own storage holds the authority key
  for:
  - notes
- id: addsubject
  source: '0x2327115f60531740593a9e3061a53f1196262316'
  file: contracts/Policy.sol
  line: 68
  has: function addSubject(address subject) public onlyAuthority {
  says: the live authority can register a subject itself, so the path can be reopened
  for:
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
- who: r-2327115f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenPlatform approves actions for the contracts registered with it only on a signature that
    recovers to its stored authority key, and setAuthority/acceptAuthority replace that key. The study filed the
    row LOW; a notice that breaks only when the authority moves its own account to real code is INFORMATIONAL under
    PQ-17, and the refuter agreed on every part. The fix is to install a new authority before the current one takes
    real code. The refuter showed a stranger cannot call setAuthority and the pending key can accept, so the rotation
    path is live. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the platform checks signatures against one stored authority key, the key is an account with no code, and setAuthority with acceptAuthority replaces it."
  claims: "39f3198e23488daafb69e10b9b1cf2e3db077819329ee0ac4c7f2bfd9f02c54c"
related: []
---

## What happens

The platform approves signed actions for registered contracts, checking signatures against one stored authority key. If that key's account takes real code, its signatures stop recovering and the approvals it gives others fail. The key is replaceable: setAuthority names a new one, which accepts.

## Evidence

- The [verified source](https://etherscan.io/address/0x2327115f60531740593a9e3061a53f1196262316#code) recovers each signature with ECDSA and accepts the chain only when it ends at the stored authority key.
- The authority at the block is [0xb525…36c8](https://etherscan.io/address/0xb525C05C3aaF6CC7e305947ED11041ec65eA36C8): an account with no code that has sent 183 transactions.
- [setAuthority and acceptAuthority](https://etherscan.io/address/0x2327115f60531740593a9e3061a53f1196262316#code) let the current authority name a new key, and the new key accepts it.

## Reviewer notes

### Mechanism

A contract registered as a subject calls tryAuthorize(action, hash, sender, sig) or authorize(...) on this platform (Policy.sol 78-102). The call requires subjectSet[msg.sender], returns true without any signature when the sender is the authority itself, and otherwise runs tryCheckAndUseSignatureImpl, checkSignatureImpl and checkSignatureChain. That loop recovers each signature with ecrecover (SignatureManager.sol 219) and accepts when a signature recovers to the stored authority, which must be the last of the chain (243-247). The authority sits in storage, written by the constructor through initSingleAuthorityPolicy (Policy.sol 33-36). setAuthority (43-48, onlyAuthority) names a new key and acceptAuthority (50-54) installs it when the new key calls. Under EIP-8151 ecrecover returns nothing once the recovered account has real code, so the authority's signatures stop validating; the holder can replace the key first.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: The key is set and can sign: authority() is 0xb525…36c8 at the block, an account with no code that has sent 183 transactions, so its ECDSA signatures recover to it today.
- Ruled out: No replacement is pending: newAuthority() is zero at the block, so the current key is the one that has to act.
- Ruled out: This is not a proxy's implementation with no state of its own: slot 2 of this address holds the authority key, so the platform's own storage is the one in use here.
- Ruled out: A request made for the authority itself passes without any signature (Policy.sol 86-89); that keeps the authority's own actions open, but not the signatures it gives other parties.
- Ruled out: No ERC-1271 path: the code compares the recovered address with the stored authority and never asks a contract for a signature (SignatureManager.sol 219-247).
- Ruled out: The recovery is given all gas (GAS STATICCALL in the runtime code), so no fixed amount is handed to it and nothing fails on activation day with nobody migrating.
- Ruled out: The signature is checked in the same call that uses it, the registered contract presenting it, so this is not a signature another party relied on at an earlier step.
- Ruled out: The signed path is not closed: the live authority can register a subject itself with addSubject (Policy.sol 68-71), so a contract can be served again at any time.
- Ruled out: The study's tables hold no call to this address in the 90 days before the block and no recovery; whether any contract is registered as a subject is not established here, and the card does not depend on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
