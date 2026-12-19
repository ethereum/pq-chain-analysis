---
id: aavev2stablecoincellar-ffa52f10-signed-shortcut-lost
format: 2
title: Cellar share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  name: AaveV2StablecoinCellar
  project: sommelier
  code: verified
  code_url: https://etherscan.io/address/0xffa52f103e4f79dc67d71c31569194cfb2361b98#code
  copies: 2
  family: bc1972ccb31a84417a9bd262f53ad54d
  upgradeable: 'no'
  admin: '0x69592e6f9d21989a043646fe8225da2600e5a0f7'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to set allowances with approve; permit stops working for them.
evidence_level: source
checks:
- id: recover
  source: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 141
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ecrecover
  for:
  - evidence-1
  - what
- id: permit
  source: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  lines:
  - 143
  - 145
  has: recoveredAddress == owner
  says: permit requires the recovered address to be the holder named in the call, then sets that holder's allowance
    for the spender
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  lines:
  - 71
  - 77
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  file: contracts/AaveV2StablecoinCellar.sol
  line: 262
  has: _mint(receiver, shares);
  says: shares are minted to the depositors who receive them
  for:
  - whose
- id: no-1271
  selector: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-3
  - what
- id: never-entered
  call: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  fn: lastTimeEnteredPosition()(uint256)
  is: '0'
  says: the cellar has never entered an Aave position
  for:
  - evidence-3
  - what
- id: open
  call: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  fn: isShutdown()(bool)
  is: 'false'
  says: the cellar is not shut down, so deposits are not blocked by the shutdown flag
  for:
  - evidence-3
  - what
- id: max-deposit
  call: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '50000000000'
  says: a new depositor can deposit up to 50,000 USDC (6 decimals) at the block
  for:
  - evidence-3
  - what
- id: asset
  call: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the cellar's asset is USDC
  for:
  - evidence-3
  - what
- id: name
  call: '0xffa52f103e4f79dc67d71c31569194cfb2361b98'
  fn: name()(string)
  is: Sommelier Aave V2 Stablecoin Cellar LP Token
  says: the token names Sommelier as its team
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
- who: r-ffa52f10, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sommelier Aave V2 Stablecoin Cellar: permit accepts only an ECDSA signature recovering to the
    holder, approve still works. Idle (no shares, never entered Aave) but not shut down: anyone can deposit up to
    50,000 USDC. INFORMATIONAL PQ-19 notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: solmate permit requires ecrecover == owner (ERC20.sol:141-145) and approve sets allowance[msg.sender] directly (ERC20.sol:71-77); the cellar overrides neither, and supply/open/maxDeposit checks hold."
  claims: "2ee3e64fd3534b26e6060b58c2654d4b61c13a2b6a8685f631247f0815f23747"
related: []
---

## What happens

The cellar's shares have a permit that sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. No shares exist at the block, though deposits are open.

## Evidence

- [permit](https://etherscan.io/address/0xffa52f103e4f79dc67d71c31569194cfb2361b98#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xffa52f103e4f79dc67d71c31569194cfb2361b98#code) sets the caller's own allowance directly, with no signature.
- [The cellar](https://etherscan.io/address/0xffa52f103e4f79dc67d71c31569194cfb2361b98#readContract) has a share supply of 0 and is not shut down; up to 50,000 USDC can be deposited.

## Reviewer notes

### Mechanism

The share token is solmate's ERC20. permit (ERC20.sol, lines 119-148) builds the EIP-712 digest with the holder's nonce, calls ecrecover with all remaining gas, requires the recovered address to be non-zero and equal to the owner argument, and sets allowance[owner][spender]. The cellar does not override approve or permit. approve (lines 71-77) sets allowance[msg.sender][spender] with no signature, so a holder whose account has real code can grant the same allowance by a direct call. The allowance lets a spender move shares (transferFrom) or redeem them for the holder's USDC (withdraw/redeem spend it at AaveV2StablecoinCellar.sol lines 389-393). Shares are minted to depositors (line 262). At the block totalSupply is 0, lastTimeEnteredPosition is 0, isShutdown is false and maxDeposit is 50,000 USDC, so the cellar is idle but anyone can deposit and then use permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount.
- Ruled out: implementation code behind proxies: the constructor set the owner (the Gravity bridge contract, which has code) and limits at this address; not a proxy, no upgrade function (tool facts).
- Ruled out: the study lists one other direct copy of this code by the same deployer; it was not identified here. A later Sommelier cellar 0x7bad5df5e11151dc5ee1a648800057c5c934c0d5 with the same token name runs different code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
