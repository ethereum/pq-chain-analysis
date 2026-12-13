---
id: pendleerc4626noredeemwithadaptersy-9ed34a80-signed-shortcut-lost
format: 2
title: SY-sUSDS holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ed34a80979c727b4753c61a0a5f9bdc7ccacff1'
  name: PendleERC4626NoRedeemWithAdapterSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x1d6ab4b3ac55aadcfbb792b61911657806329afc#code
  proxy_of: '0x1d6ab4b3ac55aadcfbb792b61911657806329afc'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not a permit, once their accounts take real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x1d6ab4b3ac55aadcfbb792b61911657806329afc'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the Permit hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1d6ab4b3ac55aadcfbb792b61911657806329afc'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 52
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner, then the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x1d6ab4b3ac55aadcfbb792b61911657806329afc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x1d6ab4b3ac55aadcfbb792b61911657806329afc'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x1d6ab4b3ac55aadcfbb792b61911657806329afc'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Adapter/extensions/PendleERC4626NoRedeemWithAdapterSY.sol
  line: 9
  has: contract PendleERC4626NoRedeemWithAdapterSY is SYBaseUpg
  says: the verified contract is Pendle's SY wrapper
  for:
  - project
  - what
- id: backing
  source: '0x1d6ab4b3ac55aadcfbb792b61911657806329afc'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Adapter/extensions/PendleERC4626NoRedeemWithAdapterSY.sol
  line: 55
  has: require(_selfBalance(yieldToken) >= totalSupply() + amountSharesOut
  says: the vault shares it holds back the SY its holders own
  for:
  - whose
- id: supply
  call: '0x9ed34a80979c727b4753c61a0a5f9bdc7ccacff1'
  fn: totalSupply()(uint256)
  args: []
  is: '950603157432685107'
  says: SY held by its holders at the block
  for:
  - whose
- id: held
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ed34a80979c727b4753c61a0a5f9bdc7ccacff1'
  is: '950603157432685107'
  says: the sUSDS the address holds equals the SY supply
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9ed34a80, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-19: SY-sUSDS permit is ECDSA-only beside a direct approve; refuter agreed;
    project backed by the verified contract name line'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers via ECDSA and requires signer==owner (PendleERC20PermitUpg.sol:51-54) beside direct approve (PendleERC20Upg.sol:144-146): PQ-19 fits; no ERC-1271 path"
  claims: "947e6fd82c0dfa47cfe15528861138fd83e89d371099be4ced14e0e10f789527"
related: []
---

## What happens

Pendle's SY Savings USDS token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses the permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x1d6ab4b3ac55aadcfbb792b61911657806329afc#code) recovers the signer with ECDSA and requires it to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x1d6ab4b3ac55aadcfbb792b61911657806329afc#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs PendleERC4626NoRedeemWithAdapterSY. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 139), requires signer == owner and calls _approve. approve (PendleERC20Upg.sol, lines 144-147) calls _approve for msg.sender with no signature. At block 26,438,999 the token is not paused, its supply is 950,603,157,432,685,107 units and it holds the same amount of sUSDS, which the deposit check (line 55 of the SY) keeps at or above the supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-55); it only compares the recovered address with owner.
- Ruled out: breaking by itself: permit forwards all gas to ecrecover through Solidity's built-in, with no fixed gas amount.
- Ruled out: the address not in use: the proxy is initialized (name SY Savings USDS) and has a non-zero supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
