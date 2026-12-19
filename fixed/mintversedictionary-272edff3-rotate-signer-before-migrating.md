---
id: mintversedictionary-272edff3-rotate-signer-before-migrating
format: 2
title: 'MintverseDictionary: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist phase is off. If the owner turns it on, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2'
  name: MintverseDictionary
  code: verified
  code_url: https://etherscan.io/address/0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5413099566046903628b91b3556b0b1a53b95596'
value:
  usd: 541
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2'
  file: contracts/MintverseDictionary.sol
  line: 143
  has: address recoveredAddr = ECDSA.recover(_hashTypedDataV4(keccak256(abi.encode(keccak256("MINT(address addressFor
  says: verifyMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2'
  file: contracts/MintverseDictionary.sol
  line: 144
  has: return owner() == recoveredAddr;
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2'
  fn: owner()(address)
  is: '0x5413099566046903628b91b3556b0b1a53b95596'
  says: Its owner is 0x5413099566046903628b91b3556b0b1a53b95596 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5413099566046903628b91b3556b0b1a53b95596'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2'
  file: 'contracts/MintverseDictionary.sol'
  line: 112
  has: 'require(mintWhitelistEnable == true, "Can''t mint - WL mint phase hasn''t enable");'
  says: 'mintWhitelistDictionary, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2'
  fn: 'mintWhitelistEnable()(bool)'
  is: false
  says: 'At the block mintWhitelistEnable() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2'
  file: 'contracts/MintverseDictionary.sol'
  lines:
  - 353
  - 361
  has: 'function setWLMintPhase('
  says: 'The owner can turn it on with setWLMintPhase'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2'
  fn: 'owner()(address)'
  is: '0x5413099566046903628b91b3556b0b1a53b95596'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(mintWhitelistEnable == true, \"Can''t mint - WL mint phase hasn''t enable\")) that fails at the block ( fn: 'mintWhitelistEnable()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setWLMintPhase('). Every claim is backed by a check that passed on the node."
  claims: "7b6a9ef58bdaa596a86aff81c3114e0e42bfac73fdd5901777a6a274bf5e5cf8"
related: []
---

## What happens

MintverseDictionary checks the signer's ECDSA signature for whitelist mints, but the whitelist phase is off. The owner can turn it on; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyMint](https://etherscan.io/address/0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setWLMintPhase](https://etherscan.io/address/0x272edff3514fbfdb8d505fc7c5e0141b1425f2c2#code) change the signer and turn the whitelist phase on, which is off; only the owner can call them.
- The signer at the block is [0x5413…5596](https://etherscan.io/address/0x5413099566046903628b91b3556b0b1a53b95596), an account without code.

## Reviewer notes

### Mechanism

verifyMint (contracts/MintverseDictionary.sol, line 134) recovers a signer on line 143 and tests it on line 144 against its owner (owner() returns 0x5413099566046903628b91b3556b0b1a53b95596). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintWhitelistEnable() is false, so mintWhitelistDictionary, the signed entry, reverts at line 112. The owner, an account without code that has sent transactions, can turn it on with setWLMintPhase (line 353); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
