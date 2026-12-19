---
id: wu-tiger-clan-pass-0eb5293c-rotate-signer-before-migrating
format: 2
title: 'Wu_Tiger_Clan_Pass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off. If the owner turns it on, a signer with real code breaks it; the signer can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3'
  name: Wu_Tiger_Clan_Pass
  code: verified
  code_url: https://etherscan.io/address/0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeaa2ba68582e4460bc6540ee9187ac6cdede940d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3'
  file: contracts/WuTigerPass.sol
  line: 134
  has: return hash.toEthSignedMessageHash().recover(signature) == owner();
  says: verifyOwnerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3'
  fn: owner()(address)
  is: '0xeaa2ba68582e4460bc6540ee9187ac6cdede940d'
  says: Its owner is 0xeaa2ba68582e4460bc6540ee9187ac6cdede940d at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xeaa2ba68582e4460bc6540ee9187ac6cdede940d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-guard
  source: '0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3'
  file: 'contracts/WuTigerPass.sol'
  line: 89
  has: 'require(presaleActive, "Presale is not active");'
  says: 'presaleMint needs presaleActive, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-off
  call: '0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3'
  fn: 'presaleActive()(bool)'
  is: 'false'
  says: 'presaleActive is false at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: presale-setter
  source: '0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3'
  file: 'contracts/WuTigerPass.sol'
  lines:
  - 115
  - 116
  has: 'function setPresaleActive(bool _active) external onlyOwner { presaleActive = _active;'
  says: 'The owner can turn the presale on'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3'
  fn: 'owner()(address)'
  is: '0xeaa2ba68582e4460bc6540ee9187ac6cdede940d'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - notes
  - evidence-3
- id: owner-code
  code: '0xeaa2ba68582e4460bc6540ee9187ac6cdede940d'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - notes
  - evidence-3
- id: owner-nonce
  nonce: '0xeaa2ba68582e4460bc6540ee9187ac6cdede940d'
  min: 1
  says: 'The owner''s transaction count at the block'
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: presaleActive false; owner EOA can setPresaleActive; presaleMint checks the owner's signature, changeable by transferOwnership; no 1271"
  claims: "e1f353a08da4d9fe8532f8daa6b80442a85388e76c2f2420d864b25418573c97"
related: []
---

## What happens

WuTigerPass's presale, its signed mint, is dormant: presaleActive is false. The owner can turn it on; then presale mints need a signature from the owner's own key and fail if that account takes real code. EIP-7702 delegations still work.

## Evidence

- [presaleMint](https://etherscan.io/address/0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3#code) needs presaleActive, then checks a signature from the owner's key.
- [setPresaleActive](https://etherscan.io/address/0x0eb5293ce29e95bc466166397e0e3dfdfe9f55e3#code) turns the presale on; only the owner can call it, and transferOwnership changes the signing key.
- The presale is off; the owner is [0xeaa2…940d](https://etherscan.io/address/0xeaa2ba68582e4460bc6540ee9187ac6cdede940d), an account without code.

## Reviewer notes

### Mechanism

verifyOwnerSignature (contracts/WuTigerPass.sol, line 133) recovers a signer on line 134 and tests it on line 134 against its owner (owner() returns 0xeaa2ba68582e4460bc6540ee9187ac6cdede940d). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive is false and presaleMint (line 89) needs it. The owner, an account without code that has sent transactions, can turn it on with setPresaleActive (line 115); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states presaleActive off and the owner's setPresaleActive that reopens it; migration notice and rating stand.
