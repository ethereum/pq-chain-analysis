---
id: vpool-ca7c607c-signed-shortcut-lost
format: 2
title: vamsETH holders whose accounts take real code lose permit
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
  address: '0xca7c607c590ad16007ccbbba9d26f4df656a36c2'
  name: VPool
  code: verified
  code_url: https://etherscan.io/address/0x91f92f75e547db066c39dea4d4a8b45f4b8ede4a#code
  proxy_of: '0x91f92f75e547db066c39dea4d4a8b45f4b8ede4a'
  copies: 4
  family: 46057608cef810f3b6c96c4686207a15
  upgradeable: 'yes'
  admin: '0xe647951b8e67247643abd45b5acb80096f561624'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x91f92f75e547db066c39dea4d4a8b45f4b8ede4a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x91f92f75e547db066c39dea4d4a8b45f4b8ede4a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x91f92f75e547db066c39dea4d4a8b45f4b8ede4a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x91f92f75e547db066c39dea4d4a8b45f4b8ede4a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x91f92f75e547db066c39dea4d4a8b45f4b8ede4a'
  file: vesper-pools/contracts/pool/PoolERC20Permit.sol
  line: 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x91f92f75e547db066c39dea4d4a8b45f4b8ede4a'
  file: vesper-pools/contracts/pool/PoolERC20Permit.sol
  line: 57
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x91f92f75e547db066c39dea4d4a8b45f4b8ede4a'
  file: vesper-pools/contracts/pool/PoolERC20.sol
  line: 101
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xca7c607c590ad16007ccbbba9d26f4df656a36c2'
  fn: totalSupply()(uint256)
  is: '12975069365882675953307'
  says: the token has a supply at the pinned block
  for:
  - what
- id: supply-early
  call: '0xca7c607c590ad16007ccbbba9d26f4df656a36c2'
  fn: totalSupply()(uint256)
  at: 24000000
  is: '2786824019285535049390'
  says: the supply was lower at block 24,000,000, so it moved
  for:
  - what
- id: symbol
  call: '0xca7c607c590ad16007ccbbba9d26f4df656a36c2'
  fn: symbol()(string)
  is: vamsETH
  says: the token's symbol is vamsETH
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (PoolERC20Permit.sol:56-57), no isValidSignature selector, direct approve (PoolERC20.sol:101) remains; own address, not a duplicate"
  claims: "8b6cb409b454ba3e2722cd80ff334c3e638d2c330a57f4ed8d564af8791e10f4"
related: []
---

## What happens

The vamsETH Pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its supply grew from block 24,000,000 to the pinned block.

## Evidence

- [permit](https://etherscan.io/address/0x91f92f75e547db066c39dea4d4a8b45f4b8ede4a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x91f92f75e547db066c39dea4d4a8b45f4b8ede4a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (vesper-pools/contracts/pool/PoolERC20Permit.sol, line 41) recovers the signer on line 56 and requires it to equal the holder (line 57) before setting the allowance. approve (PoolERC20.sol, line 101) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address is a proxy to the same implementation as the filed vamsUSD card, but is its own token (vamsETH Pool).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the implementation.
- Ruled out: an unused copy: the supply is non-zero and grew since block 24,000,000.
- Ruled out: the parent's facts (symbol, supply) do not apply: this is vamsETH, with its own supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
