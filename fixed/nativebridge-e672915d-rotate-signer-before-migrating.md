---
id: nativebridge-e672915d-rotate-signer-before-migrating
format: 2
title: Bridge refunds stop if a backend or market maker key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer key's account moves to real code, and the owner can authorise a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  name: NativeBridge
  code: verified
  code_url: https://etherscan.io/address/0xe672915d92983b1d642339eaad0ddd0f6807fc74#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Authorise new keys with setSigner or setMarketMakerSigner before a backend or market maker key's account
  moves to real code.
evidence_level: source
checks:
- id: refmm
  source: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  file: src/periphery/NativeBridge.sol
  line: 587
  has: _verifyMMSignature(mmStructHash, mmSignature);
  says: a refund first checks the market maker's signature
  for:
  - evidence-1
  - what
- id: refbe
  source: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  file: src/periphery/NativeBridge.sol
  line: 591
  has: _verifySignature(refundStructHash, refundSignature);
  says: a refund then checks the backend signer's signature
  for:
  - evidence-1
  - what
- id: mmver
  source: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  file: src/periphery/NativeBridge.sol
  lines:
  - 665
  - 667
  has: require(marketMakerSigners[recoveredSigner], ErrorsLib.InvalidSignature());
  says: the market maker signature is recovered with ECDSA and must come from an authorised key
  for:
  - evidence-1
  - justification
  - what
- id: bever
  source: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  file: src/periphery/NativeBridge.sol
  lines:
  - 674
  - 676
  has: require(signers[recoveredSigner], ErrorsLib.InvalidSignature());
  says: the backend signature is recovered with ECDSA and must come from an authorised key
  for:
  - evidence-1
  - justification
  - what
- id: sets
  source: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  file: src/periphery/NativeBridge.sol
  lines:
  - 436
  - 439
  has: signers[signer] = isSigner;
  says: the owner authorises or revokes backend keys with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setmm
  source: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  file: src/periphery/NativeBridge.sol
  lines:
  - 446
  - 449
  has: marketMakerSigners[signer] = isSigner;
  says: the owner authorises or revokes market maker keys with setMarketMakerSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lock
  source: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  file: src/periphery/NativeBridge.sol
  line: 200
  has: IERC20(quote.sellerToken).safeTransferFrom(msg.sender, address(this), quote.sellerTokenAmount);
  says: the tokens the bridge holds are users' order deposits
  for:
  - whose
- id: owner
  call: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  fn: owner()(address)
  is: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: threshold
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
  - evidence-2
- id: safeowners
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getOwners()(address[])
  is:
  - '0x3F1DC467a002504030c0402E1B544A447Be9D1E1'
  - '0x6044EEf7179034319E2C8636ea885B37cBFa9aBa'
  - '0xb3e1859E64A0001f7812017652F7Ca0087398621'
  - '0x861c373ea4e04b1736e2aEaDf68cd42fC0aF28EE'
  - '0x011C99220db1b61d535e4615710cAcf158f9911f'
  says: the Safe has five owners
  for:
  - notes
- id: besigner
  call: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  fn: signers(address)(bool)
  args:
  - '0x03f00297c1cba2d732cd8f40a1ea5b7c5d8aa865'
  is: true
  says: backend key 0x03f00297 is authorised at the block
  for:
  - notes
- id: mmsigner
  call: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  fn: marketMakerSigners(address)(bool)
  args:
  - '0x6e082210bdf8faf46f166386a1fc992f2ca26e00'
  is: true
  says: market maker key 0x6e082210 is authorised at the block
  for:
  - notes
- id: notpaused
  call: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: tx
  tx: '0x2160d02994b9ce0af124a42246e02c4bef88e1e5f83ab635331c55bfdaefa80a'
  to: '0xe672915d92983b1d642339eaad0ddd0f6807fc74'
  ok: true
  says: a refund call to this bridge succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e672915d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: NativeBridge refunds need a market maker key and a backend key, and
    the 3-of-5 owner Safe can authorise new ones. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _refund (NativeBridge.sol:574-598) needs ECDSA signatures from an authorised market maker key and backend key (664-677); owner-only setSigner/setMarketMakerSigner (436-451) replace them"
  claims: "c28bd12468137d28ad0d2b85bd4508753f2be2ef30a8b2975361a5aa705412b8"
related: []
---

## What happens

This bridge refunds a user's unfilled order only when a stored market maker key and a stored backend key both sign the refund. If either key's account moves to real code, refunds stop until the owner authorises a new key; an EIP-7702 delegation keeps working.

## Evidence

- [_refund](https://etherscan.io/address/0xe672915d92983b1d642339eaad0ddd0f6807fc74#code) checks a market maker signature, then a backend signature, each against a list of authorised keys.
- [setSigner and setMarketMakerSigner](https://etherscan.io/address/0xe672915d92983b1d642339eaad0ddd0f6807fc74#code) let the owner, a 3-of-5 Safe, authorise or revoke either kind of key.
- A [refund](https://etherscan.io/tx/0x2160d02994b9ce0af124a42246e02c4bef88e1e5f83ab635331c55bfdaefa80a) through this signed path succeeded on this contract.

## Reviewer notes

### Mechanism

initiate (line 200) pulls the user's seller token into the bridge and records the order. refund and refundFor run _refund (lines 574-598): after the refund buffer, _verifyMMSignature (lines 664-668) recovers an EIP-712 signature with ECDSA and requires marketMakerSigners[recovered]; _verifySignature (lines 673-677) does the same against signers[recovered]; then the order's tokens go back to the user. refundExternalBridge uses the same two checks (lines 622, 635) and externalBridge needs a backend signature (line 321). setSigner and setMarketMakerSigner (lines 436-451) are onlyOwner; the owner is a Safe 1.3.0 with threshold 3 of 5 owners. At the block the bridge is not paused, backend key 0x03f00297 and market maker key 0x6e082210 (the two keys the study's table recovered here) are authorised and have no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: both checks call ECDSA.recover and read a mapping, nothing else (lines 664-677).
- Ruled out: an owner path that returns locked tokens without signatures: the admin functions (lines 436-520) set keys, routers, chains, the buffer and the pause, and move no tokens.
- Ruled out: a market maker claim through claim/batchClaim: it checks msg.sender against the quote's signer and recovers nothing here, so it is not part of this notice.
- Ruled out: a gas fault that breaks by itself: OpenZeppelin ECDSA forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
