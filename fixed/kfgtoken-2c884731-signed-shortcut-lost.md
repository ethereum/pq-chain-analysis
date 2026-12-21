---
id: kfgtoken-2c884731-signed-shortcut-lost
format: 2
title: KFG holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  name: KFGToken
  code: verified
  code_url: https://etherscan.io/address/0x2c8847318dbc756c01360dfd304223f4f42c1b70#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-wrap
  source: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  file: contracts/KFGToken.sol
  lines:
  - 173
  - 175
  has: super.permit(owner, spender, value, deadline, v, r, s);
  says: the token's permit adds a pause check and calls the library permit
  for:
  - what
- id: recover
  source: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero recovery is treated as an invalid signature
  for:
  - what
- id: approve-wrap
  source: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  file: contracts/KFGToken.sol
  lines:
  - 165
  - 167
  has: return super.approve(spender, amount);
  says: the token's approve adds pause and blacklist checks and calls the library approve
  for:
  - evidence-2
- id: approve-body
  source: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 139
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  fn: totalSupply()(uint256)
  is: 98000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  fn: symbol()(string)
  is: KFG
  says: the token's symbol is KFG
  for:
  - what
- id: unpaused
  call: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: name
  source: '0x2c8847318dbc756c01360dfd304223f4f42c1b70'
  file: contracts/KFGToken.sol
  line: 19
  has: contract KFGToken is ERC20, ERC20Permit, AccessControl, ReentrancyGuard, Pausable {
  says: the verified contract at this address is named KFGToken
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2c884731, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KFGToken (KFG) at 0x2c884731. permit calls OpenZeppelin ERC20Permit: it recovers the signer with
    ECDSA.recover, which reverts on a zero recovery, and requires the signer to equal the holder before setting
    the allowance. The code has no ERC-1271 selector (neither 1626ba7e nor 20c13b0b). Under EIP-8151, a holder whose
    account takes real code loses permit, while an EIP-7702 delegation still recovers. A direct approve call stays
    open; it adds pause and blacklist checks. At block 26438999 the token is live: totalSupply is 98,000,000 KFG
    and paused() is false. Admin or compliance roles can pause both permit and approve. Rated INFORMATIONAL migration
    notice, PQ-19 signed-shortcut-lost. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve support PQ-19; paused() is false at block 26438999, no ERC-1271 fallback exists, and no duplicate is filed."
  claims: "d79a00a8263f4f077bc259d6620cff4d30ce666f932d99386ca2b8ff91fdaded"
related: []
---

## What happens

The KFG token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call; it is not paused. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2c8847318dbc756c01360dfd304223f4f42c1b70#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2c8847318dbc756c01360dfd304223f4f42c1b70#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

KFGToken.permit (contracts/KFGToken.sol, line 173) adds whenNotPaused and calls ERC20Permit.permit, which builds the EIP-712 digest, recovers the signer with ECDSA.recover (ERC20Permit.sol, line 64) and requires it to equal the holder (line 65) before setting the allowance. ECDSA.recover reverts when ecrecover returns the zero address (ECDSA.sol, lines 139-141), so under EIP-8151 a permit signed by a holder whose account has real code reverts; a delegated account still recovers. KFGToken.approve (line 165) sets the caller's own allowance directly; it adds whenNotPaused and blacklist checks on the caller and the spender. Nothing in the code calls the holder's account: neither isValidSignature selector is present. paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except permit through the ECDSA library.
- Ruled out: an unused contract: totalSupply() at this address is 98,000,000 KFG (98,000,000,000,000,000,000,000,000 base units).
- Ruled out: a closed path: paused() is false at the block, so permit is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
