---
id: airnoderrp-f0a346aa-rotate-signer-before-migrating
format: 2
title: Airnode responses are refused once an airnode's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an airnode moves its account to real code; requesters can name a new airnode in new
  requests.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0a346aa4be63bbedaf3b64277be9e2d99a059e8'
  name: AirnodeRrp
  code: verified
  code_url: https://etherscan.io/address/0xf0a346aa4be63bbedaf3b64277be9e2d99a059e8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Give requesters a new airnode address before moving an airnode's account to real code, and fail its pending
  requests.
evidence_level: source
checks:
- id: recover
  source: '0xf0a346aa4be63bbedaf3b64277be9e2d99a059e8'
  file: contracts/rrp/AirnodeRrp.sol
  lines:
  - 245
  - 251
  has: .recover(signature) == airnode,
  says: fulfill recovers the response signer with ECDSA and requires it to equal the airnode
  for:
  - evidence-1
  - justification
  - what
- id: params
  source: '0xf0a346aa4be63bbedaf3b64277be9e2d99a059e8'
  file: contracts/rrp/AirnodeRrp.sol
  lines:
  - 234
  - 244
  has: == requestIdToFulfillmentParameters[requestId],
  says: the airnode, sender, fulfill address and function must match those stored for the request
  for:
  - evidence-1
  - what
- id: request
  source: '0xf0a346aa4be63bbedaf3b64277be9e2d99a059e8'
  file: contracts/rrp/AirnodeRrp.sol
  lines:
  - 147
  - 187
  has: requestIdToFulfillmentParameters[requestId] = keccak256(
  says: makeFullRequest takes the airnode as an argument and stores it with the request
  for:
  - action
  - justification
  - what
- id: fail
  source: '0xf0a346aa4be63bbedaf3b64277be9e2d99a059e8'
  file: contracts/rrp/AirnodeRrp.sol
  lines:
  - 277
  - 297
  has: emit FailedRequest(airnode, requestId, errorMessage);
  says: fail closes a request from the sponsor wallet without a signature
  for:
  - action
  - what
- id: ecdsa
  source: '0xf0a346aa4be63bbedaf3b64277be9e2d99a059e8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf0a346aa4be63bbedaf3b64277be9e2d99a059e8'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f0a346aa, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AirnodeRrp deployment (bytecode differs from API3''s AirnodeRrpV0): fulfill delivers a response
    only when the airnode named in the request signs it with ECDSA, with no ERC-1271 path, so an airnode whose account
    takes real code loses fulfillment; the sponsor wallet can still close requests with fail, and new requests can
    name another airnode. Use at the block not established. PQ-17 migration notice, re-rated from LOW to INFORMATIONAL.
    The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfill requires ECDSA recover == the request's airnode (AirnodeRrp.sol:245-251), each request names its airnode (147-187), fail needs no signature (277-297)"
  claims: "8d3cad7333d7ecd34a7bfced8098438dd45ef0443f126f5be2974df2a2d6a6ff"
related: []
---

## What happens

This contract delivers an oracle response to the requester only when the airnode address named in the request signs it with ECDSA. If that airnode's account takes real code, its responses are refused; it can still mark requests failed. An EIP-7702 delegation keeps working.

## Evidence

- [fulfill](https://etherscan.io/address/0xf0a346aa4be63bbedaf3b64277be9e2d99a059e8#code) recovers the signer of the response with ECDSA and requires it to be the request's airnode.

## Reviewer notes

### Mechanism

makeFullRequest and makeTemplateRequest store, per request, a hash of the airnode the requester chose, the sponsor wallet, the fulfill address and function (AirnodeRrp.sol 147-187, 74-115). fulfill (226-266) requires msg.sender to be that sponsor wallet and that ECDSA recover of keccak(requestId, data) as an eth-signed message equals the airnode (245-251), then calls the requester back. OpenZeppelin ECDSA calls the ecrecover precompile with all gas (ECDSA.sol 170). fail (277-297) lets the sponsor wallet close a request without a signature. Nothing in the contract stores a long-lived signer: each new request names its airnode, so an operator rotates by having requesters use a new airnode address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an airnode with code: fulfill has none (lines 245-251), and the sources contain no isValidSignature.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas (ECDSA.sol line 170).
- Ruled out: a signature checked later by another party: the airnode signs the response that is checked in the same fulfill call, so it is not a rechecked signature.
- Ruled out: a proxy or upgrade: the address runs its own code (16,037 bytes) and holds 0 ETH at the block; requester callbacks and sponsor withdrawals pass value through.
- Ruled out: recent use: no logs from this address in blocks 26,437,000 to 26,438,999 nor in the 2,000 blocks after its deployment at block 13,519,271 by 0x47adcdcaa250c257c6e4db6dd091c6a6739333c9; wider use was not scanned. API3's AirnodeRrpV0 at 0xa0ad79d995ddeeb18a14eaef56a549a04e3aa1bd runs different code (another code hash) and is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: no long-lived signer at all (each request names a fresh airnode); the mechanical pass's probed fail(...) call is the sponsor's unsigned close path, not a setter. Holds.
