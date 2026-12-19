---
id: liquidityvault-7428ebf8-signed-shortcut-lost
format: 2
title: 'Unstarted vault: share permit would stop for holders with real code'
status: confirmed
severity: INFORMATIONAL
justification: No shares exist; if the pool opens, holders with real code lose only permit, not approve or withdraw.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  name: LiquidityVault
  code: verified
  code_url: https://etherscan.io/address/0x7428ebf8a4424dd7103ad6a039b806aac4260000#code
  copies: 2
  family: 299198da7f122e6a29269ae7e6ebec3a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If the pool is ever opened, tell share holders to use approve, not permit, once their accounts take real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the built-in ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit reverts with INVALID_SIGNER unless the recovered address is non-zero and equals the owner named in
    the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  file: src/LiquidityVault.sol
  line: 184
  has: if (shares == 0 || shares > balanceOf[msg.sender]) revert Nothing();
  says: withdraw burns the caller's own shares with no signature
  for:
  - justification
- id: gate
  source: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  file: src/LiquidityVault.sol
  line: 141
  has: if (!HOOK.live()) revert NotLive();
  says: deposit, the only function that mints shares to a user, reverts until the hook is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  file: src/LiquidityVault.sol
  line: 175
  has: _mint(msg.sender, shares);
  says: deposit mints the depositor's shares
  for:
  - notes
- id: vault-name
  call: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  fn: name()(string)
  is: Liquidity OS Vault
  says: the share token is named Liquidity OS Vault
  for:
  - what
- id: hook
  call: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  fn: HOOK()(address)
  is: '0x58c18d2F28ce8d3ebc1517f5E56520cdD9FC18C4'
  says: the vault's hook
  for:
  - evidence-2
  - what
- id: placed
  call: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  fn: placed()(bool)
  is: false
  says: no deposit has ever placed a position
  for:
  - what
- id: supply
  call: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist
  for:
  - justification
  - what
- id: live
  call: '0x58c18d2f28ce8d3ebc1517f5e56520cdd9fc18c4'
  fn: live()(bool)
  is: false
  says: the hook's pool has not been opened
  for:
  - evidence-2
  - justification
  - what
- id: wired
  call: '0x58c18d2f28ce8d3ebc1517f5e56520cdd9fc18c4'
  fn: vault()(address)
  is: '0x7428EBF8A4424dD7103ad6A039b806Aac4260000'
  says: the hook names this address as its vault
  for:
  - what
- id: launcher
  call: '0x58c18d2f28ce8d3ebc1517f5e56520cdd9fc18c4'
  fn: LAUNCHER()(address)
  is: '0x228DbF4926ab1EaBCc14dE0b5f2144c9646871c0'
  says: the hook's launcher
  for:
  - evidence-2
  - what
- id: open-gate
  source: '0x58c18d2f28ce8d3ebc1517f5e56520cdd9fc18c4'
  file: src/LiquidityOSHook.sol
  line: 197
  has: if (tx.origin != LAUNCHER) revert NotLauncher();
  says: the pool opens only in a transaction sent by the launcher
  for:
  - evidence-2
  - justification
  - what
- id: set-live
  source: '0x58c18d2f28ce8d3ebc1517f5e56520cdd9fc18c4'
  file: src/LiquidityOSHook.sol
  line: 201
  has: live = true;
  says: afterInitialize, when the pool opens, sets live
  for:
  - evidence-2
  - what
- id: launcher-code
  code: '0x228dbf4926ab1eabcc14de0b5f2144c9646871c0'
  is: delegation
  says: the launcher is an account with an EIP-7702 delegation, not real code
  for:
  - what
- id: launcher-nonce-before
  nonce: '0x228dbf4926ab1eabcc14de0b5f2144c9646871c0'
  at: 26083047
  is: 5
  says: the launcher had sent five transactions by block 26,083,047
  for:
  - notes
- id: launcher-nonce-last
  nonce: '0x228dbf4926ab1eabcc14de0b5f2144c9646871c0'
  at: 26083048
  is: 6
  says: its sixth and last transaction is at block 26,083,048
  for:
  - notes
- id: launcher-nonce
  nonce: '0x228dbf4926ab1eabcc14de0b5f2144c9646871c0'
  is: 6
  says: the launcher has sent nothing since block 26,083,048
  for:
  - notes
- id: deploy-before
  code: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  at: 26082510
  is: empty
  says: no code at the address at block 26,082,510
  for:
  - what
- id: deploy-at
  code: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  at: 26082511
  is: contract
  says: the code is there from block 26,082,511
  for:
  - what
- id: no-proxy
  storage: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: other-hook
  call: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  fn: HOOK()(address)
  is: '0xf532aA9cAE8cDD2b5783EB2AabA3e701548218c4'
  says: the other vault's hook
  for:
  - notes
- id: other-live
  call: '0xf532aa9cae8cdd2b5783eb2aaba3e701548218c4'
  fn: live()(bool)
  is: true
  says: the other deployment's pool is open
  for:
  - notes
- id: other-launcher
  call: '0xf532aa9cae8cdd2b5783eb2aaba3e701548218c4'
  fn: LAUNCHER()(address)
  is: '0x63C417f009BBFF1Ef9DF1AC5d71CAf70eee30F27'
  says: the other deployment's launcher is a different account
  for:
  - notes
- id: other-supply
  call: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  fn: totalSupply()(uint256)
  is: '0'
  says: the other vault has no shares either
  for:
  - notes
- id: other-permit
  source: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  file: src/LiquidityVault.sol
  line: 141
  has: if (!HOOK.live()) revert NotLive();
  says: the other vault runs the same verified vault source
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7428ebf8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiquidityOS LiquidityVault 0x7428: its shares'' solmate permit is ECDSA only; holders with real
    code keep approve and withdraw. Dormant: totalSupply 0 and the hook''s live() is false, but the launcher 0x228d
    (EIP-7702-delegated account, signed at block 26,083,048, holds the hook''s whole LIQUIDITY supply) can still
    open the pool. A second vault 0x1893...0000 from the same source, launched by an unlinked account, is not shown
    to supersede it. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit/approve code supports PQ-19; pinned reads show zero shares and a dormant pool that the delegated launcher can open; no duplicate is filed."
  claims: "1e7fc8716b06b09097bed7b1be9fa17cfe58843d2dfd5fb0383bbaddabf4094e"
related: []
---

## What happens

This Liquidity OS vault was deployed at block 26,082,511 and never started: its pool never opened, so nobody holds its shares. Its launcher can still open it; holders whose accounts take real code then lose permit and keep approve. An EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x7428ebf8a4424dd7103ad6a039b806aac4260000#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.
- [deposit](https://etherscan.io/address/0x7428ebf8a4424dd7103ad6a039b806aac4260000#code) reverts until the hook is live; the hook's live() is false and its pool opens only from the launcher's account.

## Reviewer notes

### Mechanism

The vault's shares are a solmate ERC20. permit (ERC20.sol lines 116-160) recovers the signer with the built-in ecrecover, all gas forwarded (line 130), and requires a non-zero result equal to the owner named in the call (line 154); under EIP-8151 ecrecover returns zero for an owner with real code, so permit reverts with INVALID_SIGNER. There is no ERC-1271 branch. approve (lines 68-69) sets the caller's own allowance, and withdraw burns the caller's shares (LiquidityVault.sol line 184), so a holder with real code still acts by direct calls. Shares are minted only by deposit (lines 155 and 175), which reverts with NotLive unless HOOK.live() (line 141). State at the block: HOOK() is 0x58c18d2f28ce8d3ebc1517f5e56520cdd9fc18c4, whose vault() is this address and whose live() is false; this vault's placed() is false and totalSupply() is 0. live is set only in the hook's afterInitialize (line 201), which requires tx.origin to be the immutable LAUNCHER (line 197). LAUNCHER is 0x228dbf4926ab1eabcc14de0b5f2144c9646871c0, an account with an EIP-7702 delegation; its nonce went from 5 at block 26,083,047 to 6 at block 26,083,048 and is 6 at the block, so it has sent nothing since block 26,083,048, but its key can still open the pool, after which anyone can deposit and hold shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (ERC20.sol lines 116-160).
- Ruled out: a rated issue: the recovery forwards all gas, and no other party holds a permit that the vault checks later.
- Ruled out: a closed path: the launcher 0x228dbf4926ab1eabcc14de0b5f2144c9646871c0 can still open the pool through the hook's afterInitialize, which sets live; it is an account with a delegation, not real code, so its key still signs.
- Ruled out: a removal as an unused implementation: this is a standalone contract (constructor sets its immutables, EIP-1967 implementation slot empty, no upgradeTo), wired by its hook as the vault.
- Ruled out: a retired copy: the same verified source runs at vault 0x189315e016f5c5d2c00feae374ca1741bf8b0000, whose hook 0xf532aa9cae8cdd2b5783eb2aaba3e701548218c4 is live and was launched by 0x63c417f009bbff1ef9df1ac5d71caf70eee30f27, a different account; no check links that account to this launcher (whose six transactions went to deployers, a batch contract and 0xf4f124207f46cc968589346b48805a34562da52e), so this address is not shown retired. That vault's totalSupply() is also 0; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
