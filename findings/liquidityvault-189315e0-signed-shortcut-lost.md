---
id: liquidityvault-189315e0-signed-shortcut-lost
format: 2
title: 'Unused vault: share permit would stop for holders with real code'
status: confirmed
severity: INFORMATIONAL
justification: No shares exist; once someone deposits, holders with real code lose only permit, not approve or withdraw.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  name: LiquidityVault
  code: verified
  code_url: https://etherscan.io/address/0x189315e016f5c5d2c00feae374ca1741bf8b0000#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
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
  source: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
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
  source: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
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
  source: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  file: src/LiquidityVault.sol
  line: 184
  has: if (shares == 0 || shares > balanceOf[msg.sender]) revert Nothing();
  says: withdraw burns the caller's own shares with no signature
  for:
  - justification
- id: gate
  source: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  file: src/LiquidityVault.sol
  line: 141
  has: if (!HOOK.live()) revert NotLive();
  says: deposit, the only function that mints shares to a user, reverts unless the hook is live
  for:
  - evidence-2
  - what
- id: placed-set
  source: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  file: src/LiquidityVault.sol
  lines:
  - 142
  - 144
  has: placed = true;
  says: the first deposit sets placed, and no line clears it
  for:
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  file: src/LiquidityVault.sol
  line: 175
  has: _mint(msg.sender, shares);
  says: deposit mints the depositor's shares
  for:
  - what
- id: vault-name
  call: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  fn: name()(string)
  is: Liquidity OS Vault
  says: the share token is named Liquidity OS Vault
  for:
  - what
- id: hook
  call: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  fn: HOOK()(address)
  is: '0xf532aA9cAE8cDD2b5783EB2AabA3e701548218c4'
  says: the vault's hook
  for:
  - evidence-2
  - what
- id: wired
  call: '0xf532aa9cae8cdd2b5783eb2aaba3e701548218c4'
  fn: vault()(address)
  is: '0x189315e016f5C5d2C00fEAE374CA1741Bf8B0000'
  says: the hook names this address as its vault
  for:
  - what
- id: live
  call: '0xf532aa9cae8cdd2b5783eb2aaba3e701548218c4'
  fn: live()(bool)
  is: true
  says: the hook's pool is open
  for:
  - evidence-2
  - what
- id: live-before
  call: '0xf532aa9cae8cdd2b5783eb2aaba3e701548218c4'
  fn: live()(bool)
  at: 26082956
  is: false
  says: the pool was not open at block 26,082,956
  for:
  - what
- id: live-at
  call: '0xf532aa9cae8cdd2b5783eb2aaba3e701548218c4'
  fn: live()(bool)
  at: 26082957
  is: true
  says: the pool is open from block 26,082,957
  for:
  - what
- id: placed
  call: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  fn: placed()(bool)
  is: false
  says: no deposit has ever gone through
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  is: '0'
  says: the vault holds no ETH
  for:
  - notes
- id: token
  call: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  fn: TOKEN()(address)
  is: '0xfeb79b04C3C82267c3Fe16B54CF804cA0f6bb550'
  says: the vault's second asset is LIQUIDITY
  for:
  - notes
- id: token-bal
  call: '0xfeb79b04c3c82267c3fe16b54cf804ca0f6bb550'
  fn: balanceOf(address)(uint256)
  args:
  - '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  is: '0'
  says: the vault holds no LIQUIDITY
  for:
  - notes
- id: deploy-before
  code: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  at: 26082560
  is: empty
  says: no code at the address at block 26,082,560
  for:
  - notes
- id: deploy-at
  code: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  at: 26082561
  is: contract
  says: the code is there from block 26,082,561
  for:
  - notes
- id: no-proxy
  storage: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x189315e016f5c5d2c00feae374ca1741bf8b0000'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: other-hook
  call: '0x7428ebf8a4424dd7103ad6a039b806aac4260000'
  fn: HOOK()(address)
  is: '0x58c18d2F28ce8d3ebc1517f5E56520cdD9FC18C4'
  says: the other vault's hook
  for:
  - notes
- id: other-live
  call: '0x58c18d2f28ce8d3ebc1517f5e56520cdd9fc18c4'
  fn: live()(bool)
  is: false
  says: the other vault's pool is not open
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
- who: r-189315e0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiquidityOS LiquidityVault 0x1893 (added in review; same verified source as 0x7428): share permit
    is solmate ecrecover-only; approve and withdraw stay open (PQ-19). Dormant: the hook went live at block 26,082,957
    (false at N-1), so anyone can deposit, but placed() is false and totalSupply 0: no shares yet. whose empty.
    INFORMATIONAL, liveness. The refuter agreed (a simulated first deposit mints shares, so the path is open).'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only permit beside direct approve and withdraw; pinned reads show live deposits, placed=false and zero supply, and no duplicate is filed."
  claims: "6b70d16147ecd60c523ec0c49406f9cc23239c4bb419519c06bead295b9172a1"
related: []
---

## What happens

This Liquidity OS vault has been open to deposits since its pool opened at block 26,082,957, but nobody has made one, so no shares exist. Anyone can still deposit; holders whose accounts take real code then lose permit and keep approve. An EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x189315e016f5c5d2c00feae374ca1741bf8b0000#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.
- [deposit](https://etherscan.io/address/0x189315e016f5c5d2c00feae374ca1741bf8b0000#code) is open while the hook is live, which it is; placed() is false, so no deposit has ever gone through.

## Reviewer notes

### Mechanism

The vault's shares are a solmate ERC20. permit (ERC20.sol lines 116-160) recovers the signer with the built-in ecrecover, all gas forwarded (line 130), and requires a non-zero result equal to the owner named in the call (line 154); under EIP-8151 ecrecover returns zero for an owner with real code, so permit reverts with INVALID_SIGNER. There is no ERC-1271 branch. approve (lines 68-69) sets the caller's own allowance and withdraw burns the caller's own shares (LiquidityVault.sol line 184), so a holder with real code still acts by direct calls. Shares are minted only by deposit (lines 155 and 175), which reverts with NotLive unless HOOK.live() (line 141) and sets placed on its first success (line 144); nothing clears placed. State at the block: the vault's code is there from block 26,082,561; HOOK() is 0xf532aa9cae8cdd2b5783eb2aaba3e701548218c4, whose vault() is this address and whose live() turned true at block 26,082,957 (false at 26,082,956). placed() is false and totalSupply() is 0, so no deposit has ever succeeded; deposit needs no role, so anyone holding ETH and LIQUIDITY can make the first one. The vault holds no ETH and no LIQUIDITY.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (ERC20.sol lines 116-160).
- Ruled out: a rated issue: the recovery forwards all gas, and no other party holds a permit that the vault checks later.
- Ruled out: a closed path: the hook is live and deposit has no other guard than live() and its slippage checks (lines 140-175), so anyone can mint the first shares.
- Ruled out: a removal as an unused implementation: this is a standalone contract (constructor sets its immutables, EIP-1967 implementation slot empty, no upgradeTo), wired by its hook as the vault.
- Ruled out: the other vault from the same verified source, 0x7428ebf8a4424dd7103ad6a039b806aac4260000, has its own card; its hook is not live at the block, while this one's is, so this address is not a retired copy of it.
- Ruled out: the LIQUIDITY token 0xfeb79b04c3c82267c3fe16b54cf804ca0f6bb550 is a separate contract; its own permit is not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
