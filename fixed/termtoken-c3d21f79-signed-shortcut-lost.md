---
id: termtoken-c3d21f79-signed-shortcut-lost
format: 2
title: TERM permit and signed delegation stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the two signed paths only by moving that account to real code; the direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  name: TermToken
  project: term-finance
  code: verified
  code_url: https://etherscan.io/address/0x839b00c12b3892764c7ca1f73896325b34de9204#code
  proxy_of: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegation by signature stop once their account takes real code; approve and
  delegate still work.
evidence_level: source
checks:
- id: slot
  storage: '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000839b00c12b3892764c7ca1f73896325b34de9204'
  says: the proxy's implementation slot names the verified TermToken code the card cites
  for:
  - evidence-3
- id: supply
  call: '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: the token's outstanding supply is 100,000,000 TERM at the block
  for:
  - evidence-3
  - what
  - whose
- id: decimals
  call: '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  fn: decimals()(uint8)
  is: 18
  says: TERM has 18 decimals
  for:
  - what
- id: not-paused
  call: '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  fn: paused()(bool)
  is: false
  says: the token's transfers are not paused at the block
  for:
  - evidence-3
  - what
- id: self-balance
  call: '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  is: 0
  says: the token contract holds none of its own supply; the outstanding TERM is held elsewhere
  for:
  - whose
- id: recent-transfers
  logs: '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: the token's Transfer logs in the 2,000 blocks before the block hold no event
  for:
  - notes
- id: inherit
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: src/TermToken.sol
  line: 15
  has: ERC20PermitUpgradeable, ERC20VotesUpgradeable
  says: the token inherits OpenZeppelin's permit and votes extensions
  for:
  - what
- id: team
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: src/TermToken.sol
  line: 13
  has: devops@termfinance.io
  says: the verified source names Term Finance's security contact, devops@termfinance.io
  for:
  - project
- id: team-repo
  ref: https://github.com/term-finance/term-token-contracts/blob/8e762fcc0cf490c9b6b3cb581d6a560ee349b990/src/TermToken.sol#L13
  says: Term Finance's own token repository holds this source and security contact at this commit
  for:
  - project
- id: permit-recover
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 68
  has: revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must equal the owner the call names
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: permit then sets that owner's allowance for the spender
  for:
  - what
- id: ecrecover
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, called with all the gas the call has
  for:
  - what
- id: ecdsa-revert
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 163
  - 167
  has: revert ECDSAInvalidSignature();
  says: a recovery that returns the zero address reverts the whole call
  for:
  - action
  - what
- id: delbysig-recover
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 173
  - 183
  has: address signer = ECDSA.recover(
  says: delegation by signature recovers the signer with the same ECDSA after its expiry check
  for:
  - evidence-2
  - what
- id: delbysig-act
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 182
  - 183
  has: _delegate(signer, delegatee);
  says: the delegation then moves the recovered signer's votes
  for:
  - evidence-2
  - what
- id: delegate
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 157
  - 159
  has: _delegate(account, delegatee);
  says: the direct delegate call moves the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-erc1271
  bytecode: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-erc1271-legacy
  bytecode: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the recovery only for empty code or a 7702 delegation indicator, empty output otherwise
  for:
  - action
  - justification
  - what
- id: mint-flag
  call: '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  fn: mintingNotPaused()(bool)
  is: false
  says: 'minting is paused at the block: the flag the admin''s mint requires is false'
  for:
  - notes
- id: burn-flag
  call: '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  fn: burningNotPaused()(bool)
  is: false
  says: 'burning is paused at the block: the flag the admin''s burn requires is false'
  for:
  - notes
- id: upgrade
  source: '0x839b00c12b3892764c7ca1f73896325b34de9204'
  file: src/TermToken.sol
  lines:
  - 110
  - 114
  has: onlyRole(UPGRADER_ROLE)
  says: upgrades need the UPGRADER_ROLE, which neither signed path needs
  for:
  - notes
- id: usdt-dust
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  is: 1352873
  says: the token contract holds 1.352873 USDT at the block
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
- who: r-0xc3d21f79, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TermToken proxy 0xc3d21f79 (PQ-19, INFORMATIONAL): the proxy runs verified OZ5 ERC20Permit+Votes
    code with neither signed function overridden; permit and delegateBySig both recover with the ecrecover precompile
    and require the signer to equal the named owner, with no ERC-1271 selector in the code, so under EIP-8151 a
    holder whose account takes real code loses both signed paths while approve and delegate (caller-acting, unsigned)
    still work. 100,000,000 TERM outstanding and transfers not paused; the token contract itself holds none of the
    supply (1.35 USDT stranded is the tool''s only value line), and the mint/burn pauses gate only the admin''s
    mint and burn. Refuter agreed, no corrections. Settled re-rated from LOW to INFORMATIONAL: a migration notice
    - the loss needs the holder''s own move of its account to code, and both direct paths stay open.'
- who: "reader-52"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: inherited OZ5 permit and delegateBySig recover to the named owner, no ERC-1271 path, unsigned approve and delegate survive."
  claims: "d81b8cf780ea1749d39c630c931718c7243702d0ef00e3f8a18193236e26e2f9"
related: []
---

## What happens

TermToken is live: 100,000,000 TERM outstanding, and transfers are not paused. A holder approves a spender by signed permit or delegates votes by signature, or calls approve and delegate directly. An account that takes real code loses both signed paths; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x839b00c12b3892764c7ca1f73896325b34de9204#code) recovers the signer with ECDSA and requires it to equal the owner the call names; the code holds no path that asks the owner's account.
- [delegateBySig](https://etherscan.io/address/0x839b00c12b3892764c7ca1f73896325b34de9204#code) recovers the signer the same way and moves its votes; approve and delegate act on the caller with no signature.
- [TermToken](https://etherscan.io/address/0xc3d21f79c3120a4ffda7a535f8005a7c297799bf#code) is live: 100,000,000 TERM outstanding and transfers not paused.

## Reviewer notes

### Mechanism

The proxy runs verified TermToken code, which inherits OpenZeppelin 5's ERC20PermitUpgradeable and ERC20VotesUpgradeable and overrides neither signed function (src/TermToken.sol, 15; only nonces, 135-142). permit (ERC20PermitUpgradeable.sol, 49-72) checks the deadline (58), spends the owner's nonce (62), recovers the signer with the ecrecover precompile (66; ECDSA.sol, 142) and requires it to equal the owner named in the call (67-68) before setting the allowance (71). delegateBySig (VotesUpgradeable.sol, 165-183) recovers the same way (176) and moves the recovered signer's votes (182-183). Under EIP-8151 the precompile returns empty output when the recovered account's raw code is real; a 7702 delegation indicator still recovers. OpenZeppelin reads the empty output as the zero address and reverts (ECDSA.sol, 142-144, 166-167), so both calls fail for a holder whose account takes real code. The direct calls stay open: approve (ERC20Upgradeable.sol, 155-159) and delegate (VotesUpgradeable.sol, 157-160) act on the caller with no signature. At the block: 100,000,000 TERM (18 decimals) outstanding, transfers not paused, minting and burning paused (flags false; the admin's mint and burn revert, lines 83 and 95); upgrades need the UPGRADER_ROLE (110-114). The tool's $1 value line is 1.352873 USDT stranded in the token contract; the notice is about the outstanding TERM, which the contract holds none of (line 122).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, legacy 0x20c13b0b) is in the code, and both paths branch on nothing but the deadline or expiry, the nonce and the signer match.
- Ruled out: A fixed-gas recovery: the precompile is the compiler's ecrecover call (ECDSA.sol, 142), which forwards all the gas it is given; no constant limits it in this source.
- Ruled out: Closed for good: the token is live (supply outstanding, transfers not paused), so both signed paths are reachable; the minting and burning pauses gate only the admin's mint and burn.
- Ruled out: A signature checked after the fact: both paths check the signature and act on it in the same call; nothing stores it for later.
- Ruled out: A replay or a sender's gas limit: the dossier lists no replays or traced recoveries for this address, and the notice rests on the code paths.
- Ruled out: A wrong address for the money: the tool's $1 value line is 1.352873 USDT stranded in the token contract; the outstanding TERM is held outside it.
- Ruled out: A quiet token: the Transfer logs in the 2,000 blocks before the block hold none, so recent activity is not established.
- Ruled out: An unused implementation: the card is the proxy's, the address holders call; the row counts one copy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
