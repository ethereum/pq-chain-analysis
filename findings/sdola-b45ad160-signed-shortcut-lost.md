---
id: sdola-b45ad160-signed-shortcut-lost
format: 2
title: sDOLA holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  name: sDola
  code: verified
  code_url: https://etherscan.io/address/0xb45ad160634c528cc3d2926d9807104fa3157305#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sDOLA holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  fn: approve(address,uint256)
  says: the runtime code has approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  fn: symbol()(string)
  is: sDOLA
  says: the share token's symbol is sDOLA
  for:
  - what
- id: supply
  call: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  fn: totalSupply()(uint256)
  is: '12727749623280276922312814'
  says: holders own about 12.7 million sDOLA shares at the block
  for:
  - what
  - whose
- id: assets
  call: '0xb45ad160634c528cc3d2926d9807104fa3157305'
  fn: totalAssets()(uint256)
  is: '18211575544783235687621471'
  says: the shares are backed by about 18.2 million DOLA deposited by holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b45ad160, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: sDOLA (Staked Dola, verified, about 12.7M sDOLA backed by about 18.2M DOLA staked in DolaSavings):
    solmate''s permit uses ecrecover and requires the holder, with no ERC-1271 check; approve stays open. A PQ-19
    migration notice, INFORMATIONAL (added at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the holder (ERC20.sol:130,154), no 1271 path; approve (ERC20.sol:68) sets the caller's allowance directly; sDola adds no signed path"
  claims: "c980008c6519836298544f31347ed64324ffb7ef484060650867b0e8cec3af4e"
related: []
---

## What happens

The sDOLA vault share lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb45ad160634c528cc3d2926d9807104fa3157305#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb45ad160634c528cc3d2926d9807104fa3157305#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) checks the deadline, builds the EIP-712 Permit digest with the holder's nonce and recovers the signer with ecrecover (line 130). The recovered address must be nonzero and equal the holder (line 154), and then the allowance is set (line 156). approve (line 68) sets the caller's own allowance with no signature. The allowance is what transferFrom, withdraw and redeem spend for another account. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegated account still recovers. sDola (src/sDola.sol) adds no other signed function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit has no such branch (lines 116-160).
- Ruled out: another signed function: src/sDola.sol and the solmate ERC4626 mixin have no ecrecover; permit is the only recovery.
- Ruled out: an unused address: totalSupply() is about 12.7 million sDOLA and totalAssets() about 18.2 million DOLA at block 26,438,999; the DOLA sits staked in DolaSavings, so the tool's held value at this address is $0.
- Ruled out: a protocol-change effect with nobody migrating: permit forwards all gas to ecrecover (no fixed gas amount in the solidity call), so nothing breaks unless a holder moves to real code.
- Ruled out: the unused sibling deployment 0x2142c7c0 with the same gov, DolaSavings and DOLA asset is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
