---
id: squiggles-ba07cd47-fixed-signer
format: 2
title: 'Squiggles: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba07cd4712a308be5f117292a07beff94a7fe0cf'
  name: Squiggles
  code: verified
  code_url: https://etherscan.io/address/0xba07cd4712a308be5f117292a07beff94a7fe0cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d51111cd97febf363a228c242ebbe68ab1c604a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xba07cd4712a308be5f117292a07beff94a7fe0cf'
  file: Squiggles.sol
  line: 1406
  has: return signingAuthority == ecrecover(data, v, r, s);
  says: isValidMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xba07cd4712a308be5f117292a07beff94a7fe0cf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba07cd4712a308be5f117292a07beff94a7fe0cf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xba07cd4712a308be5f117292a07beff94a7fe0cf'
  file: Squiggles.sol
  line: 1340
  has: address public signingAuthority = 0x0450E0181D7818ee4679BF06b3340eD306b93B19;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xba07cd4712a308be5f117292a07beff94a7fe0cf'
  fn: signingAuthority()(address)
  is: '0x0450e0181d7818ee4679bf06b3340ed306b93b19'
  says: A signer fixed at deployment is 0x0450e0181d7818ee4679bf06b3340ed306b93b19 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0450e0181d7818ee4679bf06b3340ed306b93b19'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: whitelist-condition
  source: '0xba07cd4712a308be5f117292a07beff94a7fe0cf'
  file: Squiggles.sol
  line: 1425
  has: 'require(whitelistActive, "Squiggles/sale-inactive");'
  says: whitelistBuy needs whitelistActive before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: whitelist-off
  call: '0xba07cd4712a308be5f117292a07beff94a7fe0cf'
  fn: whitelistActive()(bool)
  is: 'false'
  says: whitelistActive is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: whitelist-setter
  source: '0xba07cd4712a308be5f117292a07beff94a7fe0cf'
  file: Squiggles.sol
  lines:
  - 1372
  - 1373
  has: 'function setWhitelistActive(bool newStatus) external onlyOwner { whitelistActive = newStatus;'
  says: The owner can turn the whitelist sale on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xba07cd4712a308be5f117292a07beff94a7fe0cf'
  fn: owner()(address)
  is: '0x0d51111cd97febf363a228c242ebbe68ab1c604a'
  says: The owner can reopen the path
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x0d51111cd97febf363a228c242ebbe68ab1c604a'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x0d51111cd97febf363a228c242ebbe68ab1c604a'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
- id: "who-sends"
  source: "0xba07cd4712a308be5f117292a07beff94a7fe0cf"
  file: "Squiggles.sol"
  line: 1433
  has: "_safeMint(msg.sender, quantity);"
  says: "whitelistBuy acts for its sender: allowlisted buyers send it with the signature"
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistBuy needs whitelistActive (off, Squiggles.sol:1425), signingAuthority fixed at line 1340 and codeless; owner can setWhitelistActive"
  claims: "706f1165f2153538b7c14676fc6c59cea3f91945884f53bcf2dfdabd052ead3d"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "77becbf54b352b0d3e39e677477e48107a468007dcbe4cad879a4caf59a47df5"
related: []
---

## What happens

Squiggles's signed whitelistBuy is dormant: the whitelist sale is off. The owner can reopen it; then the stored signer's ECDSA signature is needed and fails if that account takes real code. Allowlisted buyers cannot make it vouch; a 7702 delegation still works. The signer is fixed in the code.

## Evidence

- [whitelistBuy](https://etherscan.io/address/0xba07cd4712a308be5f117292a07beff94a7fe0cf#code) needs whitelistActive on before its ECDSA signature against the stored signer is accepted.
- [setWhitelistActive](https://etherscan.io/address/0xba07cd4712a308be5f117292a07beff94a7fe0cf#code) reopens the path; only the owner can call it.
- whitelistActive is off; the owner is [0x0d51…604a](https://etherscan.io/address/0x0d51111cd97febf363a228c242ebbe68ab1c604a), an account without code.

## Reviewer notes

### Mechanism

isValidMessage (Squiggles.sol, line 1404) recovers a signer on line 1406 and tests it on line 1406 against a signer fixed at deployment (signingAuthority() returns 0x0450e0181d7818ee4679bf06b3340ed306b93b19). Neither isValidSignature selector is in the code, so that account is never asked. signingAuthority is written on line 1340 of Squiggles.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the whitelist purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistActive is off and whitelistBuy (line 1425) needs it before the signature is checked. The owner, an account without code that has sent transactions, can reopen it with setWhitelistActive (line 1372); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the whitelist flag that is off and the owner's setWhitelistActive that reopens it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
