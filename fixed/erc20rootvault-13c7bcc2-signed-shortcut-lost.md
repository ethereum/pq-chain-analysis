---
id: erc20rootvault-13c7bcc2-signed-shortcut-lost
format: 2
title: Mellow LP token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the gasless approval is lost; holders still approve by a direct call and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13c7bcc2126d6892eefd489ad215a1a09f36aa9f'
  name: ERC20RootVault
  project: mellow
  code: verified
  code_url: https://etherscan.io/address/0xcfff8da37a14edddb503c3df3e988ff224c6cfd6#code
  proxy_of: '0xcfff8da37a14edddb503c3df3e988ff224c6cfd6'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcfff8da37a14edddb503c3df3e988ff224c6cfd6'
  file: src/utils/ERC20Token.sol
  line: 92
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: owner-eq
  source: '0xcfff8da37a14edddb503c3df3e988ff224c6cfd6'
  file: src/utils/ERC20Token.sol
  line: 93
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: the recovered address must equal the named owner, with no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xcfff8da37a14edddb503c3df3e988ff224c6cfd6'
  file: src/utils/ERC20Token.sol
  lines:
  - 34
  - 35
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xcfff8da37a14edddb503c3df3e988ff224c6cfd6'
  file: src/utils/ERC20Token.sol
  line: 81
  has: require(deadline >= block.timestamp, ExceptionsLibrary.TIMESTAMP);
  says: the only guard on permit before the signature check is the signer's deadline
  for:
  - what
- id: mellow
  source: '0xcfff8da37a14edddb503c3df3e988ff224c6cfd6'
  file: src/vaults/ERC20RootVault.sol
  line: 87
  has: 'Mellow Lp Token '
  says: the verified source names the token a Mellow LP token
  for:
  - project
  - what
- id: supply
  call: '0x13c7bcc2126d6892eefd489ad215a1a09f36aa9f'
  fn: totalSupply()(uint256)
  is: 37804410190859217
  says: the LP supply at the block
  for:
  - what
- id: zero
  call: '0x13c7bcc2126d6892eefd489ad215a1a09f36aa9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 10000000000
  says: the first deposit's LP tokens sit at address(0)
  for:
  - what
- id: hold1
  call: '0x13c7bcc2126d6892eefd489ad215a1a09f36aa9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f6e8ae52b3ec8caf5c7b719b8f739b26d32174e'
  is: 33580386585772079
  says: one account holds most of the LP supply
  for:
  - what
- id: hold2
  call: '0x13c7bcc2126d6892eefd489ad215a1a09f36aa9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x69f836c5c8c33fb3fb19406fe463dc6af71c6ac4'
  is: 4224013605087138
  says: a second account holds the rest of the LP supply
  for:
  - what
- id: hold1-eoa
  code: '0x8f6e8ae52b3ec8caf5c7b719b8f739b26d32174e'
  is: empty
  says: the first LP holder has no code
  for:
  - notes
- id: hold2-eoa
  code: '0x69f836c5c8c33fb3fb19406fe463dc6af71c6ac4'
  is: empty
  says: the second LP holder has no code
  for:
  - notes
- id: lpname
  call: '0x13c7bcc2126d6892eefd489ad215a1a09f36aa9f'
  fn: name()(string)
  is: Mellow Lp Token 262
  says: the clone's LP token name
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
- who: r-13c7bcc2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mellow ERC20RootVault clone (LP token 262): permit accepts only ECDSA, no ERC-1271; a holder whose
    account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 (re-rated from LOW: a migration
    notice); live. Refuter agreed; after verification checks of the holders'' code and the LP name were added.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only with owner equality (ERC20Token.sol:81-93), approve (34-35) gives the same allowance directly; holder balances and supply match node reads"
  claims: "97ac6ae1f4d0d9a273700aaeda51306afdc077189bfc332b3c36daf82caeec1a"
related: []
---

## What happens

This Mellow vault's LP token takes an ECDSA permit from the holder; a direct approve sets the same allowance. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Permit is live: only a deadline guards it, and two accounts hold the LP tokens.

## Evidence

- [permit](https://etherscan.io/address/0xcfff8da37a14edddb503c3df3e988ff224c6cfd6#code) recovers the signer with ecrecover and requires it to equal the owner; approve needs no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte clone of ERC20RootVault (0xcfff...cfd6), initialized as Mellow Lp Token 262, which inherits ERC20Token. ERC20Token.permit (lines 72-98) requires only that the deadline has not passed (line 81), builds the EIP-712 digest, recovers it with ecrecover (line 92) and requires the result to be non-zero and equal to the named owner (line 93) before setting the allowance. There is no ERC-1271 branch. approve (lines 34-38) sets the same allowance for msg.sender without a signature, and withdraw burns the caller's own LP tokens without a signature. At the block the LP supply is 37,804,410,190,859,217 units: 10,000,000,000 sit at address(0) from the first deposit, and two accounts without code hold the rest (33,580,386,585,772,079 and 4,224,013,605,087,138).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Token.sol lines 72-98); CommonLibrary.recoverSigner is defined but no source file calls it.
- Ruled out: unused implementation: this address is an initialized clone with its own state (nft 262, its own LP supply and holders).
- Ruled out: path closed: permit has no pause, flag or phase; only the signer's deadline and nonce guard it.
- Ruled out: a rated issue: the code calls ecrecover with all gas, and the dossier lists no replay of this address that fails under EIP-8151 alone.
- Ruled out: what the address holds: wstETH 0, WETH 0, ETH 0 and the ERC-1155 it was sent 0 at the block; it owns subvault NFTs 259, 260 and 261, where the vault's tokens sit. The card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
