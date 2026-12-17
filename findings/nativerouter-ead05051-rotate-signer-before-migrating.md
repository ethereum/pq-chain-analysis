---
id: nativerouter-ead05051-rotate-signer-before-migrating
format: 2
title: Native router swaps stop if its widget fee signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Swaps stop when the widget fee signer's account takes real code; the owner can replace that signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  name: NativeRouter
  code: verified
  code_url: https://etherscan.io/address/0x94febdf8d9813928ea15bc99d80632d59c190810#code
  proxy_of: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  copies: 1
  upgradeable: 'yes'
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 1
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Call setWidgetFeeSigner to replace the fee signer with a key whose account has no code before that signer's
  account takes real code.
evidence_level: source
checks:
- id: code-proxy
  code: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  is: contract
  bytes: 680
  says: this address holds the 680-byte proxy code
  for:
  - evidence-3
- id: impl-slot
  storage: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000094febdf8d9813928ea15bc99d80632d59c190810'
  says: the EIP-1967 implementation slot points to the NativeRouter implementation
  for:
  - evidence-3
- id: getimpl
  call: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  fn: getImplementation()(address)
  is: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  says: getImplementation() returns the NativeRouter implementation
  for:
  - notes
- id: impl-code
  code: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  is: contract
  bytes: 22873
  says: the implementation holds the 22,873-byte NativeRouter code
  for:
  - evidence-3
- id: initialized
  storage: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  slot: '0x32'
  is: 1
  says: the proxy's initializer slot holds 1, so initialize cannot run again
  for:
  - evidence-3
- id: factory
  call: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  fn: factory()(address)
  is: '0x85b0F66E83515ff4e825DfCAa58E040E08278EF9'
  says: factory() is set at the proxy, so it is initialized
  for:
  - evidence-3
- id: weth
  call: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  fn: WETH9()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: WETH9() is set at the proxy, so it is initialized
  for:
  - evidence-3
- id: paused
  call: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  fn: paused()(bool)
  is: false
  says: swaps are not paused at the block
  for:
  - notes
- id: single-check
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: contracts/NativeRouter.sol
  lines:
  - 165
  - 167
  has: if (!verifyWidgetFeeSignature(params, params.widgetFeeSignature)) { revert InvalidWidgetFeeSignature(); }
  says: exactInputSingle requires a valid widget fee signature
  for:
  - evidence-1
  - justification
  - what
- id: input-check
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: contracts/NativeRouter.sol
  lines:
  - 215
  - 217
  has: if (!verifyWidgetFeeSignature(params, params.widgetFeeSignature)) { revert InvalidWidgetFeeSignature(); }
  says: exactInput requires a valid widget fee signature
  for:
  - evidence-1
  - justification
  - what
- id: rfq-check
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: contracts/NativeRouter.sol
  lines:
  - 487
  - 489
  has: if (!verifyRfqWidgetFeeSignature(quote)) { revert InvalidWidgetFeeSignature(); }
  says: tradeRFQT validates the RFQ quote with verifyRfqWidgetFeeSignature
  for:
  - evidence-1
  - justification
  - what
- id: wfs-rec
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: contracts/NativeRouter.sol
  lines:
  - 380
  - 383
  has: bytes32 digest = _hashTypedDataV4(getExactInputMessageHash(params)); address recoveredSigner = ECDSAUpgradeable.recover(digest,
    signature); return widgetFeeSigner == recoveredSigner;
  says: verifyWidgetFeeSignature recovers with ECDSA and compares the result with the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rfq-rec
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: contracts/NativeRouter.sol
  lines:
  - 523
  - 524
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, quote.widgetFeeSignature); return widgetFeeSigner
    == recoveredSigner;
  says: verifyRfqWidgetFeeSignature recovers the quote signature with ECDSA and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-recover
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 88
  - 92
  has: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered;
  says: ECDSA recover calls tryRecover and throws the recovery error
  for:
  - action
  - justification
  - what
- id: ecdsa-ecrecover
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: ECDSA recovery calls ecrecover and treats an empty result as an invalid signature
  for:
  - action
  - justification
  - what
- id: ecdsa-throw
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'an invalid recovery reverts with ECDSA: invalid signature'
  for:
  - action
  - justification
  - what
- id: set-fn
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: contracts/NativeRouter.sol
  line: 99
  has: function setWidgetFeeSigner(address _widgetFeeSigner) public onlyOwner {
  says: setWidgetFeeSigner replaces the stored signer and is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-write
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: contracts/NativeRouter.sol
  line: 103
  has: widgetFeeSigner = _widgetFeeSigner;
  says: setWidgetFeeSigner writes the stored widgetFeeSigner
  for:
  - action
  - evidence-2
  - what
- id: only-owner
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 55
  - 56
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  fn: widgetFeeSigner()(address)
  is: '0x5ef3bB5f92C66B6089c1B6df86f844F34a1041ae'
  says: the stored widgetFeeSigner at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5ef3bb5f92c66b6089c1b6df86f844f34a1041ae'
  is: empty
  says: the stored signer account holds no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x5ef3bb5f92c66b6089c1b6df86f844f34a1041ae'
  is: 0
  says: the stored signer account has never sent a transaction
  for:
  - notes
- id: owner
  call: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  fn: owner()(address)
  is: '0x83fc28e6962E41e38F7854308eFF827E3f6b906B'
  says: owner() at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  is: contract
  bytes: 171
  says: the owner is a 171-byte contract at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: safe-impl
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: masterCopy()(address)
  is: '0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552'
  says: the owner proxy's masterCopy is the Safe singleton
  for:
  - action
  - evidence-2
  - what
- id: safe-version
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner Safe reports version 1.3.0
  for:
  - action
  - evidence-2
  - what
- id: safe-threshold
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe requires 3 signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-owners
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getOwners()(address[])
  is:
  - '0x3F1DC467a002504030c0402E1B544A447Be9D1E1'
  - '0x6044EEf7179034319E2C8636ea885B37cBFa9aBa'
  - '0xb3e1859E64A0001f7812017652F7Ca0087398621'
  - '0x861c373ea4e04b1736e2aEaDf68cd42fC0aF28EE'
  - '0x011C99220db1b61d535e4615710cAcf158f9911f'
  says: the owner Safe has five owners at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-nonce
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: nonce()(uint256)
  is: 214
  says: the owner Safe has executed 214 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  has: 1626ba7e
  absent: true
  says: the implementation runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  has: 20c13b0b
  absent: true
  says: the implementation runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - what
- id: sweep-fn
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: contracts/NativeRouter.sol
  line: 386
  has: function sweepToken(address token, uint256 amountMinimum, address recipient) public payable onlyOwner {
  says: the owner can sweep token balances with sweepToken
  for:
  - whose
- id: sweep-xfer
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: contracts/NativeRouter.sol
  lines:
  - 392
  - 394
  has: if (balanceToken > 0) { TransferHelper.safeTransfer(token, recipient, balanceToken); }
  says: sweepToken sends the token's whole balance to the recipient the owner names
  for:
  - whose
- id: refund-eth
  source: '0x94febdf8d9813928ea15bc99d80632d59c190810'
  file: contracts/NativeRouter.sol
  lines:
  - 397
  - 400
  has: function refundETHRecipient(address recipient, uint256 amount) public payable onlyOwner
  says: the owner can send the router's ETH to a recipient
  for:
  - whose
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xead050515e10fdb3540ccd6f8236c46790508a76'
  is: 537363
  says: the router holds 537,363 USDT raw units at the block
  for:
  - whose
- id: pool-router-1
  call: '0x22b1a53ac4be63cdc1f47c99572290eff1edd802'
  fn: router()(address)
  is: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  says: a Native RFQ pool names this address as its router
  for:
  - evidence-3
- id: pool-router-2
  call: '0x363860d30cb88e5987174ccd4c875a25b6800f64'
  fn: router()(address)
  is: '0xead050515e10fdb3540ccd6f8236c46790508a76'
  says: a second Native RFQ pool names this address as its router
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ead05051-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NativeRouter proxy 0xead05051 (680 bytes; EIP-1967 implementation 0x94febdf8d9813928ea15bc99d80632d59c190810;
    initialized slot 0x32 = 1): exactInputSingle (NativeRouter.sol 165-167), exactInput (215-217) and tradeRFQT
    (413, 487-489) call verifyWidgetFeeSignature (376-384) / verifyRfqWidgetFeeSignature (511-524), recovering with
    OpenZeppelin ECDSA (empty recovery reverts) and comparing with stored widgetFeeSigner 0x5ef3...b5f (EOA, no
    code, nonce 0). setWidgetFeeSigner is owner-only, simulated from owner Safe 0x83fc28e6962e41e38f7854308eff827e3f6b906b
    (3-of-5, nonce 214) succeeds; swaps unpaused; two factory pools name the router; ~ priced tokens held, sweepable
    only by owner (WETH 0). No ERC-1271 selector. PQ-17 migration notice INFORMATIONAL fits. Refuter agreed; card
    check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: proxy 0xead05051 (680 bytes) has EIP-1967 implementation 0x94febdf8 (NativeRouter) and is initialized (slot 0x32 = 1); exactInputSingle (NativeRouter.sol 165-167), exactInput (215-217) and tradeRFQT (413, 487-489) all call verifyWidgetFeeSignature (376-384) / verifyRfqWidgetFeeSignature (511-524), which recover with OpenZeppelin ECDSA (empty recovery reverts) and compare with the stored widgetFeeSigner 0x5ef3...b5f (EOA, no code, nonce 0). setWidgetFeeSigner is owner-only and simulated from the owner Safe 0x83fc28e6962e41e38f7854308eff827e3f6b906b (3-of-5, nonce 214) succeeds; swaps unpaused; two factory pools name the router; the router holds ~$1 of priced tokens sweepable only by the owner (WETH 0). No ERC-1271 selector. PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "7cdca561637daef3093a8c63588da91aedee7e60f384765fd8af553f1bf8c395"
related: []
---

## What happens

Native router swaps require a widget fee signature recovered with ECDSA to the stored fee signer. The owner, a live Safe, can replace the signer with setWidgetFeeSigner. If the signer's account takes real code, recovery fails and swaps revert until replaced. An EIP-7702 delegation still works.

## Evidence

- [verifyWidgetFeeSignature](https://etherscan.io/address/0x94febdf8d9813928ea15bc99d80632d59c190810#code) recovers the widget fee signature with ECDSA and compares it with the stored signer; all three swap entry points require it.
- [setWidgetFeeSigner](https://etherscan.io/address/0x94febdf8d9813928ea15bc99d80632d59c190810#code) is owner-only and replaces the stored signer; the owner is a live 3-of-5 Safe.
- [The proxy](https://etherscan.io/address/0xead050515e10fdb3540ccd6f8236c46790508a76#code) is initialized and runs NativeRouter; the stored fee signer account holds no code at the block.

## Reviewer notes

### Mechanism

NativeRouter runs behind the EIP-1967 proxy at this address: the implementation slot holds 0x94febdf8d9813928ea15bc99d80632d59c190810. exactInputSingle (NativeRouter.sol lines 165-167), exactInput (lines 215-217) and tradeRFQT via _validateRFQTQuote (lines 413, 487-489) all require a widget fee signature. verifyWidgetFeeSignature (lines 376-384) and verifyRfqWidgetFeeSignature (lines 511-524) build an EIP-712 digest, recover it with ECDSAUpgradeable.recover and compare the result with the stored widgetFeeSigner. ECDSAUpgradeable.recover calls tryRecover (88-92), which calls ecrecover (139) and treats address(0) as InvalidSignature (140-142), reverting "ECDSA: invalid signature" (27). Under EIP-8151 ecrecover returns nothing for an account with real code, so a widgetFeeSigner account with real code makes swaps revert until replaced. setWidgetFeeSigner (NativeRouter.sol lines 99-105) is onlyOwner (OwnableUpgradeable.sol line 56) and writes widgetFeeSigner (line 103). At the block widgetFeeSigner() is 0x5ef3bB5f92C66B6089c1B6df86f844F34a1041ae (no code, nonce 0) and owner() is 0x83fc28e6962e41e38f7854308eff827e3f6b906b, a Safe 1.3.0 with threshold 3 of 5 and nonce 214.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation runtime code has neither 0x1626ba7e nor 0x20c13b0b; both checks compare ECDSAUpgradeable.recover with the stored signer.
- Ruled out: Unused implementation: this is the 680-byte proxy, not the implementation; its state is initialized (owner, signer, factory, WETH9 set), and two Native RFQ pools name it as router.
- Ruled out: Direct path: exactInputSingle, exactInput and tradeRFQT all require a widget fee signature; swapCallback is the pool callback and Multicall re-enters the same functions.
- Ruled out: Rechecked later: the widget fee signature is checked in the same call that performs the swap, not a signature another party acted on.
- Ruled out: Fixed gas: no gas limit is fixed in the code and the dossier lists no replay for this address.
- Ruled out: Key state: widgetFeeSigner is 0x5ef3bB5f92C66B6089c1B6df86f844F34a1041ae, no code and nonce 0 at the block (a key that never sent a transaction is presumed live), so the path is open today.
- Ruled out: Owner: owner() is a 171-byte Safe (version 1.3.0, threshold 3 of 5, nonce 214); setWidgetFeeSigner is reachable.
- Ruled out: Activity: no use data in the dossier; an initialized proxy with a live owner, so no dormancy claim is made.
- Ruled out: Value: the router holds 5 priced tokens worth about $1; the owner can sweep any token with sweepToken and ETH with refundETHRecipient, so whose is operator.
- Ruled out: EIP-7702: a delegation indicator still recovers under EIP-8151; only real code breaks the check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
