---
id: token-bbab78b3-signed-shortcut-lost
format: 2
title: USTAKE permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbab78b3c29cc9964a71c11706c27990646acf28'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xbbab78b3c29cc9964a71c11706c27990646acf28#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc372a446fb21850f344542d80a5ca1c6c275515'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not permit, once a holder's account runs real code.
evidence_level: source
checks:
- id: permit
  source: '0xbbab78b3c29cc9964a71c11706c27990646acf28'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbbab78b3c29cc9964a71c11706c27990646acf28'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: symbol
  call: '0xbbab78b3c29cc9964a71c11706c27990646acf28'
  fn: symbol()(string)
  args: []
  is: USTAKE
  says: the token at this address is USTAKE
  for:
  - what
- id: supply
  call: '0xbbab78b3c29cc9964a71c11706c27990646acf28'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: one billion tokens exist at the block
  for:
  - what
- id: trading
  call: '0xbbab78b3c29cc9964a71c11706c27990646acf28'
  fn: tradingOpen()(bool)
  args: []
  is: 'true'
  says: trading is open, so the launch gate blocks no transfer
  for:
  - what
- id: no1271
  selector: '0xbbab78b3c29cc9964a71c11706c27990646acf28'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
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
- who: r-bbab78b3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USTAKE token, OZ ERC20Permit ECDSA-only, in use (1B supply, trading open), direct approve remains:
    INFORMATIONAL notice, refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers via ECDSA and requires signer == owner (ERC20Permit.sol:59-62) with no ERC-1271; approve (ERC20.sol:120) is the direct twin. Supply, tradingOpen and the owner's ~780M balance match the node."
  claims: "d4a5d10571f8816a6b6a60fe83ffe37207084fe321d50cb0eb54c50bb84e539f"
related: []
---

## What happens

The USTAKE token's permit lets a holder approve a spender with an ECDSA signature. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call stays open. Its billion tokens exist and trading is open.

## Evidence

- [permit](https://etherscan.io/address/0xbbab78b3c29cc9964a71c11706c27990646acf28#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes a direct call.

## Reviewer notes

### Mechanism

The address runs Token (src/Token.sol) of the verified bundle: name uStakeDotPro, symbol USTAKE, VERSION 2. Token inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 42-65) hashes the EIP-712 permit, calls ECDSA.recover (ecrecover at ECDSA.sol line 190) and requires the result to equal owner before _approve; there is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder cannot use permit. approve (ERC20.sol lines 120-124) sets the caller's allowance with no signature. The launch gate in _update (Token.sol line 85) only blocks transfers before openTrading; tradingOpen is true at the block, and permit does not pass through _update. totalSupply is 1,000,000,000 USTAKE; the owner holds about 780 million and other addresses the rest.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 59-62), and the runtime code lacks the 0x1626ba7e selector.
- Ruled out: breaks by itself: ECDSA.recover forwards all gas to the precompile; no fixed gas amount.
- Ruled out: path closed: supply exists and trading is open at the block.
- Ruled out: wrong code: the address answers symbol USTAKE and openTrading's selector is in its code, so it is Token, not Vault or SwapHook of the same bundle; Permit2 and PositionManager permits live in other contracts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
