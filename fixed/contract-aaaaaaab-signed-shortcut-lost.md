---
id: contract-aaaaaaab-signed-shortcut-lost
format: 2
title: APETH holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaaaaaabc6cbc3a1fd3a0fe0fdec43251c6562f5'
  code: bytecode
  code_url: https://etherscan.io/address/0xaaaaaaabc6cbc3a1fd3a0fe0fdec43251c6562f5#code
  proxy_of: '0xc72ba1d4cf333ce85bd8c20138218aff7c5113ff'
  copies: 2
  family: b32c05878eb34db2b9e80dec1bc4fb04
  upgradeable: 'yes'
value:
  usd: 13442
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: token-name
  call: '0xaaaaaaabc6cbc3a1fd3a0fe0fdec43251c6562f5'
  fn: symbol()(string)
  is: APETH
  says: the token's symbol is APETH
  for:
  - what
- id: supply
  call: '0xaaaaaaabc6cbc3a1fd3a0fe0fdec43251c6562f5'
  fn: totalSupply()(uint256)
  is: '7229171748922960721'
  says: the token has a supply at this address
  for:
  - notes
- id: permit-fn
  selector: '0xc72ba1d4cf333ce85bd8c20138218aff7c5113ff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation behind the proxy has the permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xc72ba1d4cf333ce85bd8c20138218aff7c5113ff'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - evidence-2
  - justification
  - what
- id: permit-recover
  call: '0xaaaaaaabc6cbc3a1fd3a0fe0fdec43251c6562f5'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000d2561bd9e84a47d27a92b8dc576aec0a43218889000000000000000000000000000000000000000000000000000000000000dead'
  says: 'permit with a test signature reverts naming the recovered address and the holder: they must be equal'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xaaaaaaabc6cbc3a1fd3a0fe0fdec43251c6562f5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a holder's direct approve call succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xc72ba1d4cf333ce85bd8c20138218aff7c5113ff'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc72ba1d4cf333ce85bd8c20138218aff7c5113ff'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aaaaaaab, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: APETH token behind an unverified implementation (bytecode): permit needs an ECDSA recovery equal
    to the owner, no ERC-1271, direct approve open; whose left unestablished; candidate INFORMATIONAL PQ-19; refuter
    agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts with recovered vs holder (ERC2612InvalidSigner), no 1271 selectors, direct approve call succeeds; all checks ok"
  claims: "6e4802140e6044a14de5d7d403dd2009be9edad99dd18c480727493e52f4b487"
related: []
---

## What happens

The APETH token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc72ba1d4cf333ce85bd8c20138218aff7c5113ff#code) recovers the signer with ECDSA and requires it to equal the holder; a test signature is refused with the recovered address.
- [approve](https://etherscan.io/address/0xc72ba1d4cf333ce85bd8c20138218aff7c5113ff#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The token is an EIP-1967 proxy (UUPS) to unverified code with ERC-2612 permit, OpenZeppelin-style. permit with a made-up signature reverts with ERC2612InvalidSigner(recovered, owner): the recovered address is compared with the holder. Neither isValidSignature selector is in the implementation, and its only staticcalls (read from bytecode) are the ecrecover precompile, proxiableUUID and a getPod read, so nothing asks the holder's account. approve sets the caller's allowance. The study's table shows no call to the proxy in 90 days. Judged from bytecode and from the live permit revert; no source is verified.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation (checks no-1271, no-1271-legacy), and the permit revert shows a plain recovered-versus-holder comparison.
- Ruled out: another signed function: the implementation's selectors hold permit as the only signature-taking function; the other staticcalls in its bytecode are proxiableUUID and getPod.
- Ruled out: an unused token: totalSupply() is non-zero at the block (check supply).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
