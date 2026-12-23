---
id: cusdo-ad55aebc-signed-shortcut-lost
format: 2
title: cUSDO holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0'
  name: cUSDO
  code: verified
  code_url: https://etherscan.io/address/0xb9413a34f68072a362b6a58f46c6af36c4e5d890#code
  proxy_of: '0xb9413a34f68072a362b6a58f46c6af36c4e5d890'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb9413a34f68072a362b6a58f46c6af36c4e5d890'
  says: the proxy runs the cUSDO implementation at 0xb9413a34
  for:
  - notes
- id: permit-fn
  selector: '0xb9413a34f68072a362b6a58f46c6af36c4e5d890'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb9413a34f68072a362b6a58f46c6af36c4e5d890'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xb9413a34f68072a362b6a58f46c6af36c4e5d890'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb9413a34f68072a362b6a58f46c6af36c4e5d890'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb9413a34f68072a362b6a58f46c6af36c4e5d890'
  file: contracts/tokens/cUSDO.sol
  line: 167
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb9413a34f68072a362b6a58f46c6af36c4e5d890'
  file: contracts/tokens/cUSDO.sol
  lines:
  - 169
  - 173
  has: if (signer != owner) {
  says: the recovered address must be the holder before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb9413a34f68072a362b6a58f46c6af36c4e5d890'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: symbol
  call: '0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0'
  fn: symbol()(string)
  is: cUSDO
  says: the token's symbol is cUSDO
  for:
  - what
- id: asset
  call: '0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0'
  fn: asset()(address)
  is: '0x8238884ec9668ef77b90c6dff4d1a9f4f4823bfe'
  says: the vault's asset is the USDO token
  for:
  - what
- id: supply
  call: '0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0'
  fn: totalSupply()(uint256)
  is: 9602943879449364135107656
  says: holders own about 9.6M cUSDO shares
  for:
  - whose
- id: held
  call: '0x8238884ec9668ef77b90c6dff4d1a9f4f4823bfe'
  fn: balanceOf(address)(uint256)
  args:
  - '0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0'
  is: 10247261358162939247726739
  says: the vault holds about 10.2M USDO that back its shares
  for:
  - whose
- id: notpaused
  call: '0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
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
- who: r57-ad55aebc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: cUSDO proxy running 0xb9413a34: permit accepts only the holder''s ECDSA signature (cUSDO.sol
    167-171), no ERC-1271; direct approve unrestricted; not paused. Re-rated LOW to INFORMATIONAL, PQ-19; value
    0 because USDO is unpriced in tools/tokens.json (the vault holds about 10.25M USDO for about 9.6M shares). Refuter
    agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cUSDO permit (lines 167-171) ECDSA against holder, no 1271; approve direct; not paused"
  claims: "e87cf6aa3d5fa4955d8b04646cf60823e38c2a8a6e41f749ec43635b9808aa7b"
related: []
---

## What happens

The cUSDO token, a vault share over USDO, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb9413a34f68072a362b6a58f46c6af36c4e5d890#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb9413a34f68072a362b6a58f46c6af36c4e5d890#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running cUSDO at 0xb9413a34. permit (contracts/tokens/cUSDO.sol, lines 152-174) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA (line 167) and reverts unless it equals owner (line 169) before _approve. approve (ERC20Upgradeable, lines 141-144) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the implementation code, so a holder with real code has no signed path. Under EIP-8151 the recovery returns no address for such an account; an EIP-7702 delegated account still recovers. The token is not paused at the block and holds about 10.2M USDO for about 9.6M shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation code, and permit has no such branch.
- Ruled out: another signed function: permit is the only recovery in cUSDO.sol; deposit, withdraw and redeem act on msg.sender or an allowance.
- Ruled out: an unused address: totalSupply is about 9.6M shares and paused() is false at the block.
- Ruled out: a fixed gas amount or a failure under EIP-8151 alone: the recovery goes through the ECDSA library with all gas forwarded; nothing breaks unless a holder moves to real code.
- Ruled out: value: the tool counts $0 because USDO is not in its priced list; the address holds 10,247,261 USDO, which back the holders' shares. The header value is left as the tool read it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
