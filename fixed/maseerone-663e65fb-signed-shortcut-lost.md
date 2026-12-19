---
id: maseerone-663e65fb-signed-shortcut-lost
format: 2
title: CANA token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for holders with real code; approving by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  name: MaseerOne
  project: maseer
  code: verified
  code_url: https://etherscan.io/address/0x663e65fb596f7690a6710965ca640cbb7270e0ea#code
  copies: 4
  family: 8e0a199ea39267d19c9e81b0d3f7d952
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve spenders by a direct call instead of signing a permit.
evidence_level: source
checks:
- id: name
  call: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  fn: symbol()(string)
  is: CANA
  says: the token's symbol is CANA
  for:
  - what
- id: ecrec
  source: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  file: src/MaseerToken.sol
  line: 105
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: owner-cmp
  source: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  file: src/MaseerToken.sol
  line: 129
  has: recoveredAddress != owner) revert InvalidSigner(recoveredAddress, owner);
  says: permit reverts unless the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: approve-direct
  source: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  file: src/MaseerOne.sol
  line: 382
  has: function approve(address usr, uint256 wad) public override pass(msg.sender) pass(usr) returns (bool) {
  says: approve takes no signature and needs only the caller and spender to pass compliance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-set
  source: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  file: src/MaseerToken.sol
  line: 54
  has: allowance[msg.sender][usr] = wad;
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - what
- id: permit-guard
  source: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  file: src/MaseerOne.sol
  line: 404
  has: pass(msg.sender) pass(owner) pass(spender)
  says: permit runs the same compliance checks on the caller, owner and spender
  for:
  - evidence-2
- id: holder-own
  source: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  file: src/MaseerToken.sol
  line: 62
  has: balanceOf[msg.sender] -= wad;
  says: balances belong to their holders, who move them themselves
  for:
  - whose
- id: supply0
  call: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: mint-closed
  call: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  fn: mintable()(bool)
  is: 'false'
  says: minting by purchase is closed at the block
  for:
  - what
- id: team
  source: '0x663e65fb596f7690a6710965ca640cbb7270e0ea'
  file: src/MaseerOne.sol
  line: 2
  has: Copyright (c) 2025 Maseer LTD
  says: the verified source names Maseer LTD as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-663e65fb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Maseer CANA token: permit ecrecover only, approve stays; PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Maseer CANA token: permit ecrecover only, approve stays; PQ-19 INFORMATIONAL. Refuter agreed."
  claims: "6362a4631a7ab067c1c86a52695e632f979ee51e638c6bd274c7c2d8f6dac667"
related: []
---

## What happens

This CANA token lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. At this block no tokens exist and minting by purchase is closed.

## Evidence

- [permit](https://etherscan.io/address/0x663e65fb596f7690a6710965ca640cbb7270e0ea#code) recovers the signer with ecrecover and requires it to equal the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x663e65fb596f7690a6710965ca640cbb7270e0ea#code) sets the caller's allowance with no signature, under the same compliance checks as permit.

## Reviewer notes

### Mechanism

permit (MaseerOne lines 396-406) runs the compliance checks pass(msg.sender), pass(owner) and pass(spender), then MaseerToken.permit (lines 92-135), which recovers the EIP-712 digest with the ecrecover precompile directly (no signature library), reverts unless the recovered address equals owner, and sets allowance[owner][spender]. There is no ERC-1271 branch, so under EIP-8151 an owner whose account has real code cannot permit. approve (MaseerOne lines 378-384, MaseerToken lines 49-59) sets allowance[msg.sender][usr] by a direct call under pass(msg.sender) and pass(usr), the same act without a signature. At the block totalSupply is 0 and mintable() is false, so no holder exists yet; the market feed act is a separate contract, and an issuer can also mint through issue(), so tokens can appear later.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the runtime code holds neither the 0x1626ba7e nor the 0x20c13b0b selector, and permit calls ecrecover directly.
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and the signature is used in the same call that checks it, so nothing breaks with nobody migrating.
- Ruled out: other copies of this code: the study counts four addresses with this code; each copy in use is its own row and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
