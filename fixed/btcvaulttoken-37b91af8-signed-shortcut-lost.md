---
id: btcvaulttoken-37b91af8-signed-shortcut-lost
format: 2
title: Sova Prime BTC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  name: BtcVaultToken
  code: verified
  code_url: https://etherscan.io/address/0x37b91af8cfb6858416550a4a301d0ebda70bde52#code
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
- id: name
  call: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  fn: name()(string)
  is: Sova Prime BTC
  says: the vault share token is named Sova Prime BTC
  for:
  - what
- id: supply
  call: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist at the block
  for:
  - what
- id: no-1271
  bytecode: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-fn
  selector: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 469
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 215
  has: function approve(address spender, uint256 amount)
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-body
  source: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  file: src/token/BtcVaultToken.sol
  lines:
  - 71
  - 95
  has: function depositCollateral(address token, uint256 amount, address receiver)
  says: depositCollateral takes a supported collateral from any caller and mints shares
  for:
  - evidence-3
  - what
- id: collaterals
  call: '0x2442c6bd31b2e9bfaef7d63c13e062cae002a0cd'
  fn: getSupportedCollaterals()(address[])
  is:
  - '0xA11e418F06818E8f2E5af10c1a329088CF9b3BB4'
  - '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  - '0xcbB7C0000aB88B473b1f5aFd9ef808440eed33Bf'
  says: the vault's strategy accepts sovaBTC, WBTC and cbBTC
  for:
  - evidence-3
  - what
- id: strategy
  call: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  fn: strategy()(address)
  is: '0x2442c6bd31b2E9bfaEF7d63C13e062CAE002a0cd'
  says: the vault's strategy is 0x2442c6bd...
  for:
  - notes
- id: hooks-transfer
  call: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  fn: getHooksForOperation(bytes32)(address[])
  args:
  - '0x22e88b5eba316b174ad850666cd779e6e8ea04ebe64bb30f03875fc21841c4f0'
  is: []
  says: no transfer hooks are registered
  for:
  - notes
- id: transfer-hook-body
  source: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  file: src/token/tRWA.sol
  lines:
  - 383
  - 386
  has: HookInfo[] storage opHooks = operationHooks[OP_TRANSFER];
  says: _beforeTokenTransfer runs the registered transfer hooks
  for:
  - notes
- id: sim-deposit
  call: '0x37b91af8cfb6858416550a4a301d0ebda70bde52'
  fn: depositCollateral(address,uint256,address)(uint256)
  args:
  - '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  - '100000000'
  - '0x00000000000000000000000000000000000000AA'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599':
      stateDiff:
        '0xd6f751104ddfead9549c96fabdbd4d2fc6876c8cd9a49ea4a821de938f71a011': '0x0000000000000000000000000000000000000000000000000000000005f5e100'
        '0x8c636b82f2c18b29b656bba169cbbf9c099236a502f6dbb8a9ea58c15d0247c4': '0x0000000000000000000000000000000000000000000000000000000005f5e100'
  is: 1000000000000000000
  says: an arbitrary address given 1 WBTC and an allowance deposits it and gets 1e18 shares
  for:
  - evidence-3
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
- who: r-37b91af8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BtcVaultToken (Sova Prime BTC, 0x37b91af8) uses Solady ERC20 permit: it calls ecrecover with
    all the gas and reverts unless the result is the holder. It has no ERC-1271 path. A direct approve does the
    same thing without a signature. No admin can change this, since the token is not upgradeable. At block 26438999
    totalSupply is 0, so the path is dormant, not closed. depositCollateral is open to any caller for the strategy''s
    collaterals (sovaBTC, WBTC, cbBTC), and no transfer or deposit hooks are registered. A simulated 1 WBTC deposit
    minted 1e18 shares. Rated INFORMATIONAL as a PQ-19 migration notice: a holder whose account takes real code
    loses permit, while an EIP-7702 delegation keeps working. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20.sol confirms permit's recovery check and direct approve; pinned supply, collateral and deposit checks support the stated dormant path. No duplicate is filed."
  claims: "23a7a5b8be7ef07d0fa197a8f42b2eb67bcfcafdfa67ce60d380b875f7d6e668"
related: []
---

## What happens

Sova Prime BTC vault shares let a holder approve a spender with an ECDSA-signed permit or a direct approve call. No shares exist at the block, but anyone can deposit WBTC, cbBTC or sovaBTC for shares. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x37b91af8cfb6858416550a4a301d0ebda70bde52#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x37b91af8cfb6858416550a4a301d0ebda70bde52#code) sets the caller's own allowance without a signature.
- [depositCollateral](https://etherscan.io/address/0x37b91af8cfb6858416550a4a301d0ebda70bde52#code) mints shares to anyone who deposits a collateral the strategy supports.

## Reviewer notes

### Mechanism

BtcVaultToken inherits Solady's ERC20. permit (lib/solady/src/tokens/ERC20.sol, line 389) builds the EIP-712 digest and calls the ecrecover precompile with all gas (line 448); the recovered address must equal the holder (line 454), else it reverts with InvalidPermit before the nonce and allowance are written. When the precompile returns nothing, as under EIP-8151 for an account with real code, the check compares the holder with the digest and reverts. approve (line 186) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the code. At block 26,438,999 totalSupply() is 0, so no holder has shares yet. depositCollateral (BtcVaultToken.sol, lines 71-95) is open to any caller for a token the strategy 0x2442c6bd... supports; that strategy lists sovaBTC, WBTC and cbBTC, no transfer hooks are registered, and a simulated 1 WBTC deposit from an arbitrary address with a stubbed WBTC balance and allowance mints 1e18 shares. The signed path is therefore dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 389-469).
- Ruled out: another signed function: no function in the vault's own source recovers a signature; only the inherited permit does.
- Ruled out: a closed path: totalSupply() is 0 at the block, but depositCollateral is open to any caller and a simulated WBTC deposit mints shares, and no transfer hooks are registered.
- Ruled out: a guard on permit: between its entry and the recovery there is only the deadline and a Permit2 spender rule (lines 389-448).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
