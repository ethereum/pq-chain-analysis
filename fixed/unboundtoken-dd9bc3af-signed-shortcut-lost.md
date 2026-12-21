---
id: unboundtoken-dd9bc3af-signed-shortcut-lost
format: 2
title: UnboundToken permit and signed delegation stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: The token has no supply at the block; a holder would lose only the signed paths, and the direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  name: UnboundToken
  code: verified
  code_url: https://etherscan.io/address/0xdd9bc3af0a5781feb713638f667b1a6d8e45c733#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If holders appear, tell them permit and signed delegation stop once an account takes real code; a direct
  approve or delegate call works.
evidence_level: source
checks:
- id: permit
  source: '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 56
  - 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature with ECDSA and requires the signer to equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: delegatesig
  source: '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 153
  - 160
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 175
  has: ecrecover(hash, v, r, s); if (signer == address(0))
  says: the library recovers with the ecrecover precompile and treats a zero answer as an invalid signature
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: approve
  source: '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 133
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets the caller's own allowance by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate
  source: '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 137
  - 139
  has: function delegate(address delegatee) public virtual {
  says: delegate moves the caller's own votes by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no tokens in circulation at the block
  for:
  - evidence-3
  - justification
  - what
- id: vesting
  call: '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  fn: vesting()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the vesting address was never set
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: mint
  source: '0xdd9bc3af0a5781feb713638f667b1a6d8e45c733'
  file: contracts/UnboundToken.sol
  lines:
  - 34
  - 39
  has: function mint(MintParams[] memory params) external onlyGovernance {
  says: the code still holds a mint that creates new tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-dd9bc3af-2, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UnboundToken: permit and delegateBySig recover through the ECDSA precompile with no ERC-1271 selector
    in the runtime, so a holder whose account takes real code loses both signed paths and keeps direct approve and
    delegate; nothing locks, INFORMATIONAL PQ-19 migration notice. Dormant at the block (no supply, vesting unset,
    no ETH) with a live governance mint behind a 1-of-3 Safe, stated as the neutral ''could still be set up later''
    fact. Card verified after two agreeing refuters.'
- who: "reader-139"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds. The source reads show permit and delegateBySig recover through the ECDSA library's ecrecover precompile with no ERC-1271 selector anywhere in the 18,961-byte runtime, while approve and delegate do the same acts by direct call with no signature: exactly the surviving-direct shape a PQ-19 migration notice describes. The state reads at the block (supply 0, vesting unset, ETH 0) and the existing onlyGovernance mint back the dormancy sentence and its sanctioned 'could still be set up later' framing, which is stated as a neutral fact with no access claim. Severity INFORMATIONAL with impact liveness fits: nothing locks and the loser is the signer itself. Both refuters agreed, and the second verified the governance contract is live, so the setup sentence is not stale. No open questions remain."
  claims: "c952abe0fa614171acf1b742ef4f07e2b8aa39cf390523ef4e8dd3aa6e94a248"
related: []
---

## What happens

The token has no supply and could still be set up later. Its code lets a holder approve a spender by permit or a direct call, and delegate votes by signature or directly. A holder whose account takes real code loses the signed paths and keeps the direct calls; a delegated account still recovers.

## Evidence

- [permit](https://etherscan.io/address/0xdd9bc3af0a5781feb713638f667b1a6d8e45c733#code) recovers the signature with ECDSA and requires the recovered address to equal the holder named in the call; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xdd9bc3af0a5781feb713638f667b1a6d8e45c733#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0xdd9bc3af0a5781feb713638f667b1a6d8e45c733#code) act for the caller and take no signature; at the block the token has no supply, its vesting address is unset, and it holds no ETH.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol, lines 41-60) checks the deadline (line 50), hashes the EIP-712 permit struct over the holder's stored nonce (line 52), recovers the signer through the ECDSA library (line 56) and requires the recovered address to equal the holder named in the call (line 57) before it sets that holder's allowance (line 59). delegateBySig (ERC20Votes.sol, lines 144-161) checks the expiry (line 152), recovers the signer the same way (lines 153-158), requires the signer's nonce (line 159) and moves that signer's vote delegation (line 160). approve (ERC20.sol, lines 132-134) and delegate (ERC20Votes.sol, lines 137-139) do the same acts for the caller with no signature. The library calls the ecrecover precompile (ECDSA.sol, line 173) and treats a zero answer as an invalid signature; nothing in the code asks the holder's account, and neither isValidSignature selector is in the runtime code. Under EIP-8151 the precompile returns no address for an account with real code, so permit and delegateBySig refuse that holder's signatures; an EIP-7702 delegation still recovers. UnboundToken.sol adds no other signature path. State at the block: totalSupply is 0, the vesting address is unset, and the contract holds no ETH; the code keeps a mint that creates new tokens, so the card states the dormancy instead of a closed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig, through the ECDSA library they call.
- Ruled out: a break with nobody migrating: the precompile call carries all gas (no fixed amount), and each signature is checked in the same call that uses it, so no party holds a signature this contract re-checks later; no transaction of this address is on record to replay.
- Ruled out: the guards on both signed paths: a deadline or expiry the caller's own input sets, and a per-holder nonce a fresh signature meets; there is no pause, cap or phase on either path, and no setter can open or shut them.
- Ruled out: the path being closed for good: supply is zero at the block, but the code still holds a mint that creates new tokens and nothing disables them, so the card states the dormancy instead of a closed path.
- Ruled out: a project for the header: Unbound Finance's live UNB token sits at another address (0x8db253a1943dddf1af9bcf8706ac9a0ce939d922), and nothing here ties this deployment to that team, so no project is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
