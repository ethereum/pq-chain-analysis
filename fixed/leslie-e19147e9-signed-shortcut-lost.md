---
id: leslie-e19147e9-signed-shortcut-lost
format: 2
title: LESLIE holders whose accounts take real code lose permit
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
  address: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  name: LESLIE
  project: ethistory
  code: verified
  code_url: https://etherscan.io/address/0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6#code
  copies: 3
  family: 1d2e0d57b066a357c9b3818879bb8a2f
  upgradeable: 'no'
  admin: '0xc4dcac188919d8abfadc33df8ab4890e4dab9ca3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell the token's holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: source
checks:
- id: permit-recovers
  source: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  file: LESLIE.sol
  line: 990
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-matches-owner
  source: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  file: LESLIE.sol
  line: 991
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approves
  source: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  file: LESLIE.sol
  lines:
  - 993
  - 994
  has: _approve(owner, spender, value);
  says: a matching signature bumps the nonce and sets the spender's allowance
  for:
  - notes
- id: approve-direct
  source: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  file: LESLIE.sol
  lines:
  - 393
  - 395
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
- id: no-erc1271
  selector: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-erc1271-legacy
  selector: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: permit-fn
  selector: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: symbol
  call: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  fn: symbol()(string)
  is: LESLIE
  says: the token's symbol is LESLIE, the contract the card speaks of
  for:
  - what
- id: supply
  call: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token's whole supply is 1,000,000,000 units at the block
  for:
  - what
- id: holder-balance
  call: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4dcac188919d8abfadc33df8ab4890e4dab9ca3'
  is: 1000000000000000000000000000
  says: one address holds the whole supply at the block
  for:
  - what
- id: holder-code
  code: '0xc4dcac188919d8abfadc33df8ab4890e4dab9ca3'
  is: empty
  says: 'the address holding the whole supply has no code: an EOA, not a contract or a delegation'
  for:
  - what
- id: team-name
  source: '0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6'
  file: LESLIE.sol
  line: 1015
  has: Ethistory mascots
  says: the token names its project Ethistory in the constructor
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe19147e9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LESLIE, a standard EIP-2612 permit token: permit recovers the signature with ECDSA, requires
    it to equal the owner named in the call, and never asks the owner''s account, so a holder whose account takes
    real code loses permit while a direct approve keeps working; an EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost)
    re-rated LOW to INFORMATIONAL as a migration notice: neither ERC-1271 selector is in the code, permit has no
    pause, gate or owner switch, and the only ecrecover in the source is permit''s. At the block the whole 1,000,000,000-unit
    supply sits in one codeless address (the token''s owner), so nothing is lost today; the row counts 2 more addresses
    on this code whose state is theirs to read. Author and refuter agree; the only fix was mechanical, adding the
    missing return type to one of the refuter''s checks so its own answer validated.'
- who: "reader-123"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source backs every claim: permit recovers with ECDSA and requires signer==owner (LESLIE.sol:990-991), no ERC-1271, direct approve (393-395); all node checks in brief.md returned ok."
  claims: "e5885a914f0fa0384c98bbf0275b2b0720822bd8c856a54835b1d0d671caac31"
related: []
---

## What happens

The LESLIE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block the whole supply sits in one address, whose account has no code.

## Evidence

- [permit](https://etherscan.io/address/0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6#code) recovers the signer with ECDSA and requires it to equal the owner named in the call, never the owner's account.
- [approve](https://etherscan.io/address/0xe19147e9d56e9b7c8b7520f33e36f56cd96d79b6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (line 970) checks the deadline, builds the EIP-712 digest from Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline) under the domain of "Ethistory mascots" version "1" (lines 974-987), recovers the signature with ECDSA (line 990) and requires the recovered address to equal the owner named in the call (line 991); it then bumps the owner's nonce and sets the spender's allowance (lines 993-994). approve (lines 393-395) sets the caller's own allowance with no signature, and increaseAllowance and decreaseAllowance set allowances by direct calls too. No function asks the holder's account: neither isValidSignature selector is in the code, and the source has no extcodesize or staticcall. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts with "ECDSA: invalid signature" for that holder; an account holding an EIP-7702 delegation still recovers. State at block 26,438,999: totalSupply() is 1,000,000,000 units, balanceOf(0xc4dcac188919d8abfadc33df8ab4890e4dab9ca3) is the same amount, and that address (owner() at the block) has no code, so the whole supply sits in one EOA and no holder's account has code today. The address is not a proxy and not upgradeable; the owner has no function that changes permit or the signature check, so the only remedy is holders approving directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit's source has no such branch (lines 970-994).
- Ruled out: another signed function left out of this card: the ECDSA library's recover is the only ecrecover in the source, and only permit calls it.
- Ruled out: an unused or empty address: the token answers as LESLIE with a supply of 1,000,000,000 units at this address at the block.
- Ruled out: a closed path: permit has no pause, gate or owner switch in its source, and the address is not a proxy.
- Ruled out: a fixed gas amount before the precompile: permit calls the ecrecover opcode with no gas constant beside it, so nothing here fails on activation day by itself; the dossier lists no replay of this contract.
- Ruled out: the row counts 2 more addresses on this code; this card's facts were read here, and those copies' state is theirs to read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
