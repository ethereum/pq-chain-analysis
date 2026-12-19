---
id: fatzuki-703e54bb-rotate-signer-before-migrating
format: 2
title: 'Fatzuki: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhiteListMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x703e54bb5e5e03db13678af8fd6357348fa35d15'
  name: Fatzuki
  code: verified
  code_url: https://etherscan.io/address/0x703e54bb5e5e03db13678af8fd6357348fa35d15#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdeb2c6292c8b9562173b35c1ed815e543c19bce8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 160
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x703e54bb5e5e03db13678af8fd6357348fa35d15'
  file: contracts/Fatzuki.sol
  line: 261
  has: address addr = _ethSignedMessageHash.recover(signature);
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x703e54bb5e5e03db13678af8fd6357348fa35d15'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x703e54bb5e5e03db13678af8fd6357348fa35d15'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x703e54bb5e5e03db13678af8fd6357348fa35d15'
  file: contracts/Fatzuki.sol
  line: 262
  has: return signerAddress == addr;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x703e54bb5e5e03db13678af8fd6357348fa35d15'
  file: contracts/Fatzuki.sol
  line: 105
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x511a7839830ec7be9ddf9f653343229ebdad51b9'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x703e54bb5e5e03db13678af8fd6357348fa35d15'
  file: 'Fatzuki.sol'
  line: 217
  has: 'require(mintStatus == 1, "Invalid mint");'
  says: 'whiteListMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x703e54bb5e5e03db13678af8fd6357348fa35d15'
  fn: 'mintStatus()(uint8)'
  is: 2
  says: 'mintStatus at the block: whiteListMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x703e54bb5e5e03db13678af8fd6357348fa35d15'
  file: 'Fatzuki.sol'
  lines: [93, 94]
  has: 'function updateMintStatus(uint8 status) public onlyOwner { mintStatus = status;'
  says: 'the owner can set the state it needs with updateMintStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x703e54bb5e5e03db13678af8fd6357348fa35d15'
  fn: 'owner()(address)'
  is: '0xdeb2c6292c8b9562173b35c1ed815e543c19bce8'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whiteListMint is shut at the block (mintStatus() read; Fatzuki.sol:217); the owner can reopen it with updateMintStatus (line 93); recovery against the signer, no 1271 selector."
  claims: "44acfc59b004d6a4de55412a11c177d1ddc2e80bf0f44df941a3a9d22aac6241"
related: []
---

## What happens

Fatzuki's whiteListMint checks the stored signer's ECDSA signature and is shut at the block: mintStatus is not in the state whiteListMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x703e54bb5e5e03db13678af8fd6357348fa35d15#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and updateMintStatus](https://etherscan.io/address/0x703e54bb5e5e03db13678af8fd6357348fa35d15#code) change the signer and reopen whiteListMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x511a…51b9](https://etherscan.io/address/0x511a7839830ec7be9ddf9f653343229ebdad51b9), an account without code.

## Reviewer notes

### Mechanism

isAuthorized (contracts/Fatzuki.sol, line 253) recovers a signer on line 261 and tests it on line 262 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/Fatzuki.sol, line 105) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintStatus() is 2 at the block, so whiteListMint reverts (line 217). The owner, an account without code that has sent transactions, can set the state it needs with updateMintStatus (line 93); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
