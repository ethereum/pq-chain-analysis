---
id: depositaddress-11b3f026-fixed-signer
format: 2
title: DepositAddress refunds lock if its fixed refund signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the refund signer moves its account to real code; the signer cannot be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11b3f026db143322f9d576d6428885c4be5f815e'
  name: DepositAddress
  code: verified
  code_url: https://etherscan.io/address/0x11b3f026db143322f9d576d6428885c4be5f815e#code
  copies: 23
  family: 1ce9fe77926c0211fae684ddb7ddb043
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Have the paying wallet take any refund with refundTo before its refund signer's account takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x11b3f026db143322f9d576d6428885c4be5f815e'
  has: 363d3d373d3d3d363d73a5da6cdef7b5955075b9a1157296b0e79783964b5af43d82803e903d91602b57fd5bf3
  says: the address is a minimal clone delegating every call to the DepositAddress implementation fixed in its own
    code
  for:
  - justification
  - name
  - upgradeable
- id: name-src
  source: '0xa5da6cdef7b5955075b9a1157296b0e79783964b'
  file: src/DepositAddress.sol
  line: 32
  has: contract DepositAddress {
  says: the implementation is DepositAddress
  for:
  - name
- id: args
  bytecode: '0x11b3f026db143322f9d576d6428885c4be5f815e'
  has: 000000000000000000000000d855a21a3c5e5f48f358788a4af3667faeb0faae0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f6ecb8a916825c5fb3f7ea251053bd42b9248cbe
  says: the clone's immutable args hold a zero refund address followed by a non-zero refund signer
  for:
  - evidence-2
  - what
- id: args-comment
  source: '0xa5da6cdef7b5955075b9a1157296b0e79783964b'
  file: src/DepositAddress.sol
  lines:
  - 22
  - 23
  has: '/// @dev Deployed by DepositAddressFactory as a CREATE2 clone whose immutable args are

    ///      `abi.encode(token, burnAddress, refundAddress, refundSigner, feeRecipient, fee, referrer, referralBps)`.'
  says: the refund signer is part of the clone's immutable args, fixed at deployment
  for:
  - justification
- id: wallet-signer
  source: '0xa5da6cdef7b5955075b9a1157296b0e79783964b'
  file: src/DepositAddress.sol
  lines:
  - 28
  - 31
  has: A wallet names a signer instead, a key of its
  says: the refund signer is a key of the paying wallet, and refunds go back to the payer
  for:
  - action
  - whose
- id: flush
  source: '0xa5da6cdef7b5955075b9a1157296b0e79783964b'
  file: src/DepositAddress.sol
  lines:
  - 41
  - 45
  has: function flush() external {
  says: flush is permissionless and wraps the underlying balance into the burn address
  for:
  - what
- id: refund-scope
  source: '0xa5da6cdef7b5955075b9a1157296b0e79783964b'
  file: src/DepositAddress.sol
  lines:
  - 62
  - 64
  has: zERC20 minted here by a rage exit, underlying that cannot be wrapped, or a
  says: 'refunds cover what flush cannot take: zERC20 minted by a rage exit, unwrappable underlying, a wrong token'
  for:
  - what
- id: refund-closed
  source: '0xa5da6cdef7b5955075b9a1157296b0e79783964b'
  file: src/DepositAddress.sol
  lines:
  - 66
  - 67
  has: require(refundAddress != address(0), NotRefundable());
  says: the unsigned refund reverts when the clone has no refund address
  for:
  - evidence-2
  - what
- id: refundto
  source: '0xa5da6cdef7b5955075b9a1157296b0e79783964b'
  file: src/DepositAddress.sol
  lines:
  - 75
  - 76
  has: "function refundTo(address asset, address to, uint256 deadline, bytes calldata signature) external {\n  \
    \      (ZERC20 token,,, address refundSigner,,,,) = _args();"
  says: refundTo reads the refund signer from the immutable args
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0xa5da6cdef7b5955075b9a1157296b0e79783964b'
  file: src/DepositAddress.sol
  lines:
  - 81
  - 82
  has: "address signer = ECDSA.recover(digest, signature);\n        require(signer == refundSigner, WrongSigner(signer));"
  says: refundTo accepts only an ECDSA signature that recovers to the stored refund signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xa5da6cdef7b5955075b9a1157296b0e79783964b'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271-shifted
  bytecode: '0xa5da6cdef7b5955075b9a1157296b0e79783964b'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - what
- id: zeth
  call: '0xc544e6df95e76078ae19f11b9f7afaef8ef62d14'
  fn: underlyingAsset()(address)
  args: []
  is: '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  says: the clone's token wraps native ETH
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x11b3f026db143322f9d576d6428885c4be5f815e'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - what
- id: zeth-bal
  call: '0xc544e6df95e76078ae19f11b9f7afaef8ef62d14'
  fn: balanceOf(address)(uint256)
  args:
  - '0x11b3f026db143322f9d576d6428885c4be5f815e'
  is: '0'
  says: the address holds no zETH at the block
  for:
  - what
- id: signer-code
  code: '0xf6ecb8a916825c5fb3f7ea251053bd42b9248cbe'
  is: empty
  says: the refund signer has no code at the block
  for:
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-11b3f026, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17, INFORMATIONAL, funds-locked): this DepositAddress clone''s only signed
    path, refundTo, accepts only an ECDSA signature from the refund signer fixed in the clone''s code, and nothing
    can replace it; the unsigned refund reverts because the refund address is zero, so if that signer''s account
    takes real code, what flush cannot take is locked. It holds nothing at the block; the signer has no code and
    nonce 0. The author dropped proxy_of (a clone has no slot or getter to back it); the clone bytecode check names
    the implementation. The refuter agreed on every part. The filed card contract-11b45cd4 on the same code uses
    rotate-signer-before-migrating; listed for the owners.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DepositAddress.sol:75-84 recovers with ECDSA.recover against refundSigner from the clone's immutable args (no setter, no 1271); refund (66-67) reverts as refundAddress is 0"
  claims: "56907d9d7f7f3e70c2265bab9e5147b3de3fef6cc2f695e44e3a1f424c35ca8c"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the refund signer's ECDSA recovery covers only what the permissionless flush cannot take, the unsigned refund is closed here, and the signer is code-less at the block"
  claims: "3f855d205b96631155f7a3d2ea8ebba602490dd19fb159fa975c60c475017161"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the paying wallet loses; it (or anyone) sends refundTo (src/DepositAddress.sol:75, open to any caller), calling the refund signer's wallet first so it vouches; the signer is the payer's own key (lines 28-31), and the payout sends all gas (line 105), so nothing else locks."
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the refund signer's ECDSA recovery covers only what the permissionless flush cannot take, the unsigned refund is closed here, and the signer is code-less at the block"
  claims: "3f855d205b96631155f7a3d2ea8ebba602490dd19fb159fa975c60c475017161"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the paying wallet loses; it (or anyone) sends refundTo (src/DepositAddress.sol:75, open to any caller), calling the refund signer's wallet first so it vouches; the signer is the payer's own key (lines 28-31), and the payout sends all gas (line 105), so nothing else locks."
- who: "skylenet:T-01a2bd51-1456-749d-95db-52eea9b75d1c, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refundTo is ECDSA-only against the immutable refund signer; refund reverts (zero refund address), flush pays only burn/fee/referral, no ERC-1271."
  claims: "ef82121f8d31a0437e0e086e0ba8098f52badcb0f2fb6284a9ff490d254ec8b5"
related: []
---

## What happens

This deposit address wraps the ETH it receives into a burn address by a public flush; it holds nothing now. What flush cannot take leaves only by refundTo, signed by a refund signer fixed in its code. If that signer's account takes real code, refunds lock; an EIP-7702 delegation still works.

## Evidence

- [refundTo](https://sourcify.dev/#/lookup/0xa5da6cdef7b5955075b9a1157296b0e79783964b) pays the recipient a signature names, accepting only an ECDSA signature of the clone's fixed refund signer.
- [refund](https://sourcify.dev/#/lookup/0xa5da6cdef7b5955075b9a1157296b0e79783964b), the unsigned refund, reverts here: this address has a refund signer and no refund address.

## Reviewer notes

### Mechanism

The address is a 301-byte clone with immutable args that delegates every call to DepositAddress 0xa5da6cde (verified on Sourcify), a fixed address in its own code with no storage slot. Its args decode as (token zETH 0xc544e6df, burnAddress 0xd855a21a, refundAddress 0, refundSigner 0xf6ecb8a9, feeRecipient 0x83440756, fee, referrer 0, referralBps 0), so its refund mode is the signer (lines 22-31: exactly one of the two is set). refundTo (lines 75-84) recovers a signature over the chain, this address, the asset, the recipient and a deadline with OpenZeppelin ECDSA.recover and requires it to equal the stored refund signer; there is no ERC-1271 branch. Under EIP-8151 a signer with real code recovers nothing, so refundTo can never pass. The signer sits in the clone's immutable args and the implementation has no setter, so it cannot be replaced. refund (lines 65-69) reverts NotRefundable because the refund address is zero. flush (line 45) stays permissionless but only wraps the underlying (native ETH for zETH) into the burn address; zETH minted here by a rage exit or a wrong token (lines 62-64) leave only by refundTo. At the block the address holds no ETH and no zETH, and the refund signer has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f is in the implementation's runtime code, and refundTo calls only ECDSA.recover (lines 81-82).
- Ruled out: a fixed gas amount: ECDSA.recover forwards the gas left to the precompile; nothing breaks with nobody migrating.
- Ruled out: a direct path for the signer: refund pays only a refund address, which is zero here, and flush pays only the burn address, fee recipient and referrer; so the old root issue (a signed shortcut beside a direct call) does not fit.
- Ruled out: the signer already having real code: its code is empty at the block.
- Ruled out: 22 other clones run the same implementation with their own args; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: moved back to fixed/ as it was: the refund signer is the paying wallet's own key (DepositAddress.sol lines 28-31), so whoever loses can make it vouch (#6198).
