---
id: unit-bc4c5dff-signed-shortcut-lost
format: 2
title: UNIT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc4c5dff630a86b864bebf48f55faa626ef12323'
  name: UNIT
  code: verified
  code_url: https://etherscan.io/address/0x5ac2fc72bb0e19c87c53b9430a9584a53147b907#code
  proxy_of: '0x5ac2fc72bb0e19c87c53b9430a9584a53147b907'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe27a02eb1e818fd9691e70144484d836a3ed3630'
value:
  usd: 9
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x5ac2fc72bb0e19c87c53b9430a9584a53147b907'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 62
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and sets the allowance only when the recovered address is the holder
    named in the call
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-selector
  selector: '0x5ac2fc72bb0e19c87c53b9430a9584a53147b907'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token's code has the permit function
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x5ac2fc72bb0e19c87c53b9430a9584a53147b907'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 152
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the allowance of the caller itself, by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x5ac2fc72bb0e19c87c53b9430a9584a53147b907'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x5ac2fc72bb0e19c87c53b9430a9584a53147b907'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0xbc4c5dff630a86b864bebf48f55faa626ef12323'
  fn: totalSupply()(uint256)
  is: '136577617000000000000000000'
  says: the token's supply is 136,577,617 UNIT
  for:
  - evidence-3
- id: not-paused
  call: '0xbc4c5dff630a86b864bebf48f55faa626ef12323'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - evidence-3
- id: pair
  call: '0xbc4c5dff630a86b864bebf48f55faa626ef12323'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8fdca99B4cac8F1EC559fc259c58f041A5B8BA8F'
  is: '17327496633886936040734829'
  says: the Uniswap pair that trades UNIT holds about 17.3 million of it
  for:
  - whose
- id: moved
  logs: '0xbc4c5dff630a86b864bebf48f55faa626ef12323'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26409000
  min: 1
  says: transfers of UNIT appear in the 30,000 blocks before the block
  for:
  - evidence-3
  - whose
- id: ecrecover-inline
  source: '0x5ac2fc72bb0e19c87c53b9430a9584a53147b907'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is an inline precompile call with no gas cap, so the higher price alone does not fail it
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bc4c5dff, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UNIT token, the live proxy of implementation 0x5ac2fc72 (its own row settled removed as an implementation
    never used alone): permit recovers the holder with ECDSA and never asks the holder''s account, so a holder whose
    account takes real code loses permit while direct approve still works. INFORMATIONAL PQ-19 notice, not LOW;
    whose users (holders'' allowances; about 17.33M UNIT pooled in the pair the token names with lpPair, which the
    refuter verified). State reads go through the proxy, source checks through the implementation, both ERC-1271
    selectors literally absent, nothing else in the code recovers a signature. No team named: neither source names
    one. Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: permit recovers the holder with ECDSA only and never asks the holder's account, the direct approve path exists in the same code, and the token is live with supply and recent transfers at the block"
  claims: "6446b822b6b444d250daaae91a780543907ae349310e4dc67e7f24ba389f893c"
related: []
---

## What happens

UNIT lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; the token recovers with ECDSA and never asks the holder's account. Direct approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x5ac2fc72bb0e19c87c53b9430a9584a53147b907#code) recovers the signer with ECDSA and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x5ac2fc72bb0e19c87c53b9430a9584a53147b907#code) sets the caller's own allowance with no signature.
- The token is live: [136,577,617 UNIT](https://etherscan.io/address/0xbc4c5dff630a86b864bebf48f55faa626ef12323) in supply, not paused, moved in the days before the block.

## Reviewer notes

### Mechanism

The proxy at this address is a TransparentUpgradeableProxy; its implementation slot names the UNIT token, an OpenZeppelin v5 upgradeable ERC20 with the permit extension. permit (ERC-2612) builds the typed Permit digest from the owner, spender, value, the owner's stored nonce and the deadline, hashes it with the domain separator and recovers the signer with ECDSA.recover, an inline ecrecover precompile call with no gas cap. It reverts ERC2612InvalidSigner unless the recovered address equals the owner named in the call, then sets that owner's allowance. Under EIP-8151 the recovery returns nothing when the signer's account holds real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve sets the allowance of the caller from msg.sender, no signature involved, so the same act stays open. The only recover call in the verified source is inside the ECDSA library permit uses; the token has no other signed function. State at the block: the token is not paused, its supply is 136,577,617 UNIT, its Uniswap V2 pair holds about 17.33 million of it, and transfers appear in the 30,000 blocks before the block. The proxy admin 0xe27a02eb1e818fd9691e70144484d836a3ed3630 is a ProxyAdmin contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder whose account has code: neither isValidSignature selector (final or legacy) is in the code, and the permit body calls no account.
- Ruled out: another signed path: the only recover call in the verified source is inside the ECDSA library permit uses; the token has no other signed function.
- Ruled out: an unused address: the card's address is the token in use - it has a supply of 136,577,617 UNIT, its Uniswap pair holds about 17.33 million, and it transferred in the 30,000 blocks before the block.
- Ruled out: a closed path: the token is not paused, and permit has no window or cap to lapse; the signed path is live.
- Ruled out: a rated finding beside the notice: the recovery is an inline precompile call with no gas cap, so nothing fails on activation day, and permit reverts rather than misreading a failed recovery.
- Ruled out: a rechecked-signature shape: permit checks the signature in the same call that sets the allowance; nobody relies on it first.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
