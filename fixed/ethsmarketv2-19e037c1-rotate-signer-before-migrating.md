---
id: ethsmarketv2-19e037c1-rotate-signer-before-migrating
format: 2
title: Ethscriptions market stops if its verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier's account moves to real code, and the owner can set a new verifier
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19e037c1bc535013de1098c122f64987df7ca5c9'
  name: EthsMarketV2
  code: verified
  code_url: https://etherscan.io/address/0x0c5db018f3ba934c7e28cf47db621942dfdfbf38#code
  proxy_of: '0x0c5db018f3ba934c7e28cf47db621942dfdfbf38'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5dc78b0a0e559b688352e87d49a2ec356e85edf3'
value:
  usd: 23
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new verifier with setVerifier before the current verifier's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0c5db018f3ba934c7e28cf47db621942dfdfbf38'
  file: EthsMarketV2.sol
  lines:
  - 2202
  - 2203
  has: 'require(signer == authorized_verifier,"Error: invalid signature");'
  says: orderBuy recovers the signature with ECDSAUpgradeable and requires the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x0c5db018f3ba934c7e28cf47db621942dfdfbf38'
  file: EthsMarketV2.sol
  lines:
  - 2295
  - 2296
  has: address signer = ECDSAUpgradeable.recover(messageHash, _signature);
  says: withdrawn recovers the signature with ECDSAUpgradeable and requires the stored verifier
  for:
  - evidence-1
  - what
- id: lib
  source: '0x0c5db018f3ba934c7e28cf47db621942dfdfbf38'
  file: EthsMarketV2.sol
  line: 476
  has: '@openzeppelin/contracts-upgradeable@4.9.3/utils/cryptography/ECDSAUpgradeable.sol'
  says: the signature library is OpenZeppelin 4.9.3 ECDSA, which only calls ecrecover
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x0c5db018f3ba934c7e28cf47db621942dfdfbf38'
  file: EthsMarketV2.sol
  line: 615
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with Solidity's ecrecover, no ERC-1271
  for:
  - notes
- id: setter
  source: '0x0c5db018f3ba934c7e28cf47db621942dfdfbf38'
  file: EthsMarketV2.sol
  lines:
  - 2143
  - 2145
  has: authorized_verifier = _s;
  says: setVerifier, owner only, replaces the verifier key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x19e037c1bc535013de1098c122f64987df7ca5c9'
  fn: owner()(address)
  is: '0x5dc78b0a0e559b688352e87d49a2ec356e85edf3'
  says: the owner who can call setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x5dc78b0a0e559b688352e87d49a2ec356e85edf3'
  is: 233
  says: the owner has a nonce of 233, a live key
  for:
  - justification
- id: ownercode
  code: '0x5dc78b0a0e559b688352e87d49a2ec356e85edf3'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: verifier
  call: '0x19e037c1bc535013de1098c122f64987df7ca5c9'
  fn: authorized_verifier()(address)
  is: '0x9176f87ed24e16a04bda07c9104e1e729c2f6aa7'
  says: the verifier key set at the block
  for:
  - evidence-2
- id: vcode
  code: '0x9176f87ed24e16a04bda07c9104e1e729c2f6aa7'
  is: empty
  says: the verifier has no code today, so its signatures count
  for:
  - evidence-2
- id: impl
  storage: '0x19e037c1bc535013de1098c122f64987df7ca5c9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000c5db018f3ba934c7e28cf47db621942dfdfbf38'
  says: the proxy runs EthsMarketV2 at 0x0c5db018
  for:
  - notes
- id: fee
  source: '0x0c5db018f3ba934c7e28cf47db621942dfdfbf38'
  file: EthsMarketV2.sol
  line: 2206
  has: payable(_seller).transfer(_price - protocel_fee_get(_price,_discount));
  says: the seller is paid in the same call and the contract keeps the protocol fee
  for:
  - whose
- id: sendfee
  source: '0x0c5db018f3ba934c7e28cf47db621942dfdfbf38'
  file: EthsMarketV2.sol
  lines:
  - 2308
  - 2311
  has: function send_protocol_fee(address _rec) external onlyOwner{
  says: the owner sends out the held fees without a signature
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x19e037c1bc535013de1098c122f64987df7ca5c9'
  is: '12760000000000000'
  says: the proxy holds 0.01276 ETH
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
- who: r-19e037c1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthsMarketV2 proxy (copy of removed implementation 0x0c5db018): orderBuy and withdrawn need the
    stored verifier''s OpenZeppelin 4.9.3 ECDSA signature, no ERC-1271; the owner, a plain account, can replace
    it with setVerifier or upgrade. LOW to INFORMATIONAL migration notice (PQ-17); live. Refuter agrees; verify_card
    accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: orderBuy and withdrawn recover with OZ 4.9.3 ECDSA and require the stored verifier (recover, withdraw, lib); the owner, a plain account, can setVerifier (setter, owner)"
  claims: "041935be334f6d211956e31fdc798f2c1dd39a283cbe1927f0ab19c81aa8babe"
related: []
---

## What happens

This marketplace settles purchases and withdrawals of ethscriptions only when one stored verifier key signs them with ECDSA. If that key's account moves to real code, both stop until the owner sets a new verifier; an EIP-7702 delegation keeps working.

## Evidence

- [orderBuy and withdrawn](https://etherscan.io/address/0x0c5db018f3ba934c7e28cf47db621942dfdfbf38#code) recover the signature with OpenZeppelin 4.9.3 ECDSA and require the stored verifier.
- The [owner](https://etherscan.io/address/0x5dc78b0a0e559b688352e87d49a2ec356e85edf3) can replace the verifier with setVerifier; today the verifier is an account without code.

## Reviewer notes

### Mechanism

The proxy delegates to EthsMarketV2 (implementation slot read at the block). orderBuy (lines 2180-2230) requires msg.sender to be the buyer and a timestamp under timeFrame (120 s) old, then recovers the signature over the order with ECDSAUpgradeable.recover (OpenZeppelin 4.9.3, a bare ecrecover with no ERC-1271 path) and requires it to equal authorized_verifier (lines 2202-2203); it pays the seller the price minus the protocol fee and keeps the fee. withdrawn (lines 2283-2306) recovers the verifier's signature the same way (lines 2295-2296) and requires msg.sender to be the named owner. The timestamp is an argument, so no window, phase or pause closes either path: both are live while the verifier signs. setVerifier (lines 2143-2145, onlyOwner) replaces the key; the owner can also upgrade (_authorizeUpgrade, onlyOwner). The fees leave only through send_protocol_fee (onlyOwner, lines 2308-2312), which needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: the contract uses only ECDSAUpgradeable.recover (lines 2202, 2295) and the library has no isValidSignature.
- Ruled out: a direct path (signed-shortcut pattern): neither the verifier nor anyone else can settle a purchase or a withdrawal without the verifier's signature; it is a stored key the owner replaces, so a rotation notice.
- Ruled out: a key already unusable: authorized_verifier is 0x9176f87ed24e16a04bda07c9104e1e729c2f6aa7, an account without code and a nonce of 0, presumed live; the owner 0x5dc78b0a0e559b688352e87d49a2ec356e85edf3 has no code and a nonce of 233.
- Ruled out: a failure with nobody migrating: the recovery is Solidity's ecrecover, which forwards all remaining gas; no gas amount is fixed.
- Ruled out: a signature another party holds and acts on later: the verifier's signature is used in the same call that settles the order, so not a re-checked signature.
- Ruled out: locked funds: the 0.01276 ETH held are protocol fees the owner sends out with send_protocol_fee without any signature; sellers are paid in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
