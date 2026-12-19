---
id: voodollz-11f01af6-rotate-signer-before-migrating
format: 2
title: 'Voodollz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11f01af6471354cf42768d85e57bf959273b8439'
  name: Voodollz
  code: verified
  code_url: https://etherscan.io/address/0x11f01af6471354cf42768d85e57bf959273b8439#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfffb8c8d2d06b6db5c8ea97fc30fc0a14ddf8346'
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
  source: '0x11f01af6471354cf42768d85e57bf959273b8439'
  file: contracts/Voodollz.sol
  line: 57
  has: address signer = recoverSigner(msg.sender, _signature);
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x11f01af6471354cf42768d85e57bf959273b8439'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x11f01af6471354cf42768d85e57bf959273b8439'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x11f01af6471354cf42768d85e57bf959273b8439'
  file: contracts/Voodollz.sol
  line: 59
  has: require(signer == owner(), "Not authorized to mint");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x11f01af6471354cf42768d85e57bf959273b8439'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x11f01af6471354cf42768d85e57bf959273b8439'
  fn: owner()(address)
  is: '0xfffb8c8d2d06b6db5c8ea97fc30fc0a14ddf8346'
  says: Its owner is 0xfffb8c8d2d06b6db5c8ea97fc30fc0a14ddf8346 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xfffb8c8d2d06b6db5c8ea97fc30fc0a14ddf8346'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-modifier
  source: '0x11f01af6471354cf42768d85e57bf959273b8439'
  file: Voodollz.sol
  line: 56
  has: function presaleMint(uint256 _amount, bytes memory _signature) public payable whenPresaled whenNotPaused {
  says: presaleMint runs only during the presale
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-condition
  source: '0x11f01af6471354cf42768d85e57bf959273b8439'
  file: Presalable.sol
  line: 20
  has: require(_presaled, "Sale closed");
  says: The presale modifier reverts while the presale is closed
  for:
  - what
  - evidence-1
  - notes
- id: presale-closed
  call: '0x11f01af6471354cf42768d85e57bf959273b8439'
  fn: presaled()(bool)
  is: false
  says: The presale is closed at the block
  for:
  - what
  - evidence-3
  - notes
- id: presale-setter
  source: '0x11f01af6471354cf42768d85e57bf959273b8439'
  file: Voodollz.sol
  lines:
  - 131
  - 132
  has: function presale() public onlyOwner { _presale();
  says: The owner can reopen the presale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x11f01af6471354cf42768d85e57bf959273b8439'
  fn: owner()(address)
  is: '0xfffb8c8d2d06b6db5c8ea97fc30fc0a14ddf8346'
  says: The owner, whose signature presaleMint checks, is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: shut-condition
  source: '0x11f01af6471354cf42768d85e57bf959273b8439'
  file: 'Presalable.sol'
  line: 20
  has: 'require(_presaled, "Sale closed");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x11f01af6471354cf42768d85e57bf959273b8439'
  fn: 'presaled()(bool)'
  is: false
  says: 'presaled at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x11f01af6471354cf42768d85e57bf959273b8439'
  file: 'Voodollz.sol'
  lines: [131, 132]
  has: 'function presale() public onlyOwner { _presale();'
  says: 'the owner can turn it on with presale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x11f01af6471354cf42768d85e57bf959273b8439'
  fn: 'owner()(address)'
  is: '0xfffb8c8d2d06b6db5c8ea97fc30fc0a14ddf8346'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presaleMint checks a recovered ECDSA signer against owner() with no ERC-1271 path (Voodollz.sol:57-59); transferOwnership can replace it; the owner 0xfffb\u20268346 has no code."
  claims: "e31a6d19acd418e6a68e52fc88bdc53024fb75b6981ab19048a8378197591b65"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint needs the presale (Voodollz.sol:56, Presalable.sol:20) and presaled() is false at the block; the owner can reopen it with presale (line 131)."
  claims: "d8c2d26ee07a796df8a0944cbda99b533259b1ac883d1fa84fba5f829cecefbb"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaled() read; Presalable.sol:20); the owner can reopen it with presale (line 131); recovery against the signer, no 1271 selector."
  claims: "1632ea94509eb6f2c976a98dc9f197a3aa27c4515099bbbfebf88f39b6ccd10d"
related: []
---

## What happens

Voodollz's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: the presale is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presaleMint](https://etherscan.io/address/0x11f01af6471354cf42768d85e57bf959273b8439#code) runs only during the presale, then recovers the signature with ECDSA and accepts only the owner.
- At the block the presale is off; the owner can turn it on with [presale](https://etherscan.io/address/0x11f01af6471354cf42768d85e57bf959273b8439#code).
- The presale is closed; the owner is [0xfffb…8346](https://etherscan.io/address/0xfffb8c8d2d06b6db5c8ea97fc30fc0a14ddf8346), an account without code.

## Reviewer notes

### Mechanism

presaleMint (contracts/Voodollz.sol, line 56) recovers a signer on line 57 and tests it on line 59 against its owner (owner() returns 0xfffb8c8d2d06b6db5c8ea97fc30fc0a14ddf8346). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaled() is false and presaleMint needs it (Voodollz.sol:56, Presalable.sol:20). The owner, an account without code that has sent transactions, can reopen it with presale (line 131); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: presaled() is false, so presaleMint's whenPresaled modifier reverts at line 20. The owner, an account without code that has sent transactions, can turn it on with presale (line 131); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed presale and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
