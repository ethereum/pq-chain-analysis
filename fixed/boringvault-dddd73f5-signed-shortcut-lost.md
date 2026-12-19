---
id: boringvault-dddd73f5-signed-shortcut-lost
format: 2
title: pUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdddd73f5df1f0dc31373357beac77545dc5a6f3f'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0xdddd73f5df1f0dc31373357beac77545dc5a6f3f#code
  copies: 27
  family: 94042787139162a3d7728d64a19688f5
  upgradeable: 'no'
  admin: '0xa08a0dc480bd60d1d56c8eec6c722125eafea982'
value:
  usd: 339399
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xdddd73f5df1f0dc31373357beac77545dc5a6f3f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdddd73f5df1f0dc31373357beac77545dc5a6f3f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xdddd73f5df1f0dc31373357beac77545dc5a6f3f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xdddd73f5df1f0dc31373357beac77545dc5a6f3f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xdddd73f5df1f0dc31373357beac77545dc5a6f3f'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdddd73f5df1f0dc31373357beac77545dc5a6f3f'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xdddd73f5df1f0dc31373357beac77545dc5a6f3f'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: supply
  call: '0xdddd73f5df1f0dc31373357beac77545dc5a6f3f'
  fn: totalSupply()(uint256)
  is: '13878699441'
  says: 'the token has a supply here: it is in use'
  for:
  - what
- id: symbol
  call: '0xdddd73f5df1f0dc31373357beac77545dc5a6f3f'
  fn: symbol()(string)
  is: pUSD
  says: the token's symbol is pUSD
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner match (ERC20.sol:130,154); no isValidSignature in source; direct approve (line 68) remains, matching PQ-19; token has supply."
  claims: "94323c2611570535005350e19bdafd14062a58fd00fb973059447546fee2ec1f"
related: []
---

## What happens

The Plume USD token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xdddd73f5df1f0dc31373357beac77545dc5a6f3f#code) recovers the signer with ECDSA and requires it to equal the holder; the holder's account is never asked.
- [approve](https://etherscan.io/address/0xdddd73f5df1f0dc31373357beac77545dc5a6f3f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) recovers the signer with ecrecover on line 130 and requires it to equal the holder (line 154) before setting the allowance. approve (line 68) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 27 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused address: totalSupply() is nonzero at the block.
- Ruled out: the parent card's token is a different deployment (name earnETH); this address is Plume USD, same solmate ERC20 lines.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
