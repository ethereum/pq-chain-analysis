---
id: tetherusdtbinding-fae121e3-rotate-signer-before-migrating
format: 2
title: 'TetherUSDTBinding: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  name: TetherUSDTBinding
  code: verified
  code_url: https://etherscan.io/address/0xfae121e37d6329bc78fa7055a1426f6f5a586774#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2b34bf0041f7171cff270c7518b5fbec2311f3cd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  file: contracts/TetherUSDTBinding.sol
  line: 119
  has: address signer = ECDSA.recover(ethSignedMessageHash, _signature);
  says: processJSONAndSendTetherRequest recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  file: contracts/TetherUSDTBinding.sol
  line: 121
  has: require(signer == owner(), "Invalid signature");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  fn: owner()(address)
  is: '0x2b34bf0041f7171cff270c7518b5fbec2311f3cd'
  says: Its owner is 0x2b34bf0041f7171cff270c7518b5fbec2311f3cd at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2b34bf0041f7171cff270c7518b5fbec2311f3cd'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: entry
  selector: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  fn: processJSONAndSendTetherRequest(string,bytes)
  says: the code has processJSONAndSendTetherRequest, the function the signed path enters through
  for:
  - notes
- id: guard-1a
  call: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  fn: owner()(address)
  is: '0x2b34bf0041f7171cff270c7518b5fbec2311f3cd'
  says: 'guard: msg.sender == owner() holds at the block'
  for:
  - notes
- id: guard-1
  source: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  file: contracts/TetherUSDTBinding.sol
  line: 112
  has: require(msg.sender == owner(), "Only owner can process JSON");
  says: 'guard: msg.sender == owner() holds at the block'
  for:
  - notes
- id: guard-2a
  call: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  fn: bindingActive()(bool)
  is: true
  says: 'guard: bindingActive holds at the block'
  for:
  - notes
- id: guard-2
  source: '0xfae121e37d6329bc78fa7055a1426f6f5a586774'
  file: contracts/TetherUSDTBinding.sol
  line: 114
  has: require(bindingActive, "Binding is not active");
  says: 'guard: bindingActive holds at the block'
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
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm the active owner-signature path, no ERC-1271 fallback, and owner-only signer rotation; no duplicate or equivalent unsigned request path exists."
  claims: "bf03b5c61458846e21478acd84ac7d8b93678ef2ad171c53dd39dd0bd12c33c9"
related: []
---

## What happens

TetherUSDTBinding accepts a call to processJSONAndSendTetherRequest only with an ECDSA signature of its owner. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. transferOwnership changes the signer.

## Evidence

- [processJSONAndSendTetherRequest](https://etherscan.io/address/0xfae121e37d6329bc78fa7055a1426f6f5a586774#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0xfae121e37d6329bc78fa7055a1426f6f5a586774#code) changes the signer; only the owner can call it.
- The signer at the block is [0x2b34…f3cd](https://etherscan.io/address/0x2b34bf0041f7171cff270c7518b5fbec2311f3cd), an account without code.

## Reviewer notes

### Mechanism

processJSONAndSendTetherRequest (contracts/TetherUSDTBinding.sol, line 108) recovers a signer on line 119 and tests it on line 121 against its owner (owner() returns 0x2b34bf0041f7171cff270c7518b5fbec2311f3cd). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through processJSONAndSendTetherRequest is open at the block: msg.sender == owner() (contracts/TetherUSDTBinding.sol, line 112; owner is 0x2b34bf0041f7171cff270c7518b5fbec2311f3cd); bindingActive (contracts/TetherUSDTBinding.sol, line 114; bindingActive is True) hold. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
