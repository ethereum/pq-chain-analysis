---
id: oracle-cfd5b40f-fixed-gas-recovery
format: 2
title: Token rate oracle rejects every signed price update once EIP-8151 is live
status: confirmed
severity: LOW
justification: The gas is fixed in code, but a controller can still set token rates by hand without a signature.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  name: Oracle
  code: verified
  code_url: https://etherscan.io/address/0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76#code
  copies: 2
  family: 1aad1a8a5155e2016b363631b90865e6
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set token rates with updateTokenRate from a controller; the signed oracle update cannot work after EIP-8151.
evidence_level: source
checks:
- id: gas
  source: '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  file: Oracle.sol
  line: 1399
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: every recovery calls the precompile with a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  file: Oracle.sol
  lines:
  - 2820
  - 2821
  has: return signatureOK && signer == address(keccak256(_publicKey));
  says: the response signature is recovered through that call and must match the stored CryptoCompare key
  for:
  - what
- id: badsig
  source: '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  file: Oracle.sol
  line: 2784
  has: revert("invalid signature");
  says: a failed signature check reverts the callback
  for:
  - evidence-1
  - what
- id: cb
  source: '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  file: Oracle.sol
  line: 2702
  has: require(msg.sender == oraclize_cbAddress(), "sender is not oraclize");
  says: the callback is accepted only from the Oraclize connector's callback sender
  for:
  - what
- id: ntok
  storage: '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  slot: '0x8'
  is: '0x000000000000000000000000000000000000000000000000000000000000004b'
  says: the token address list has 75 entries
  for:
  - what
- id: manual
  source: '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  file: Oracle.sol
  line: 2673
  has: function updateTokenRate(address _token, uint _rate, uint _updateDate) external onlyController {
  says: a controller can update a token rate directly
  for:
  - action
  - evidence-2
  - justification
- id: manualset
  source: '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  file: Oracle.sol
  line: 2677
  has: tokens[_token].rate = _rate;
  says: updateTokenRate writes the rate it is given, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: ctrlnode
  storage: '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  slot: '0x6'
  is: '0x7f2ce995617d2816b426c5c8698c5ec2952f7a34bb10f38326f74933d5893697'
  says: the ENS node the oracle resolves to find its controller list
  for:
  - notes
- id: ctrlres
  call: '0x226159d592e2b063810a10ebf6dcbada94ed68b8'
  fn: addr(bytes32)(address)
  args:
  - '0x7f2ce995617d2816b426c5c8698c5ec2952f7a34bb10f38326f74933d5893697'
  is: '0x5F58afC2EBA06FbC2DcC0A5551f4145b82C8D7E0'
  says: that node resolves to Controller 0x5f58...d7e0
  for:
  - notes
- id: ctrlresolver
  call: '0x314159265dd8dbb310642f98f50c066173c1259b'
  fn: resolver(bytes32)(address)
  args:
  - '0x7f2ce995617d2816b426c5c8698c5ec2952f7a34bb10f38326f74933d5893697'
  is: '0x226159d592E2b063810a10Ebf6dcbADA94Ed68b8'
  says: the ENS registry the oracle uses names resolver 0x2261...68b8 for that node
  for:
  - notes
- id: ctrlcount
  call: '0x5f58afc2eba06fbc2dcc0a5551f4145b82c8d7e0'
  fn: controllerCount()(uint256)
  is: '1'
  says: the controller list has one controller
  for:
  - action
  - justification
- id: withdraw
  source: '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  file: Oracle.sol
  line: 2691
  has: function withdraw(address _to, uint _amount) external onlyController {
  says: a controller can withdraw the oracle's ETH, which pays for queries
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76'
  is: '0'
  says: the oracle holds no ETH at the block
  for:
  - what
  - whose
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Oraclize's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: unchanged since block 14,000,000 (2022-01-13)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-cfd5b40f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: TokenCard-style Oracle (verified): the Oraclize callback''s CryptoCompare signature is recovered
    by safer_ecrecover with call(3000, 1, ...) (line 1399), so under EIP-8151 every signed rate update reverts;
    no proxy, no upgrade. LOW, PQ-14: the same act stays open by another path, since a controller (Controller 0x5f58...d7e0,
    one controller) sets any rate with updateTokenRate without a signature. Fix: set rates by hand. Refuter agreed;
    no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TokenCard-style Oracle (verified): the Oraclize callback's CryptoCompare signature is recovered by safer_ecrecover with call(3000, 1, ...) (line 1399), so under EIP-8151 every signed rate update re..."
  claims: "e54d28c5592bc05ff6624b9242a464301f217b959deb291429ade5fff8633c99"
related: []
---

## What happens

This oracle keeps ETH rates for 75 tokens and takes a signed rate from an Oraclize callback, checked by ecrecover with a fixed 3,000 gas. Under EIP-8151 every signed update reverts. It holds no ETH; Oraclize's known senders, silent since January 2022, are not registered.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76#code) calls the precompile with call(3000, 1, ...); a failed check reverts with "invalid signature".
- [updateTokenRate](https://etherscan.io/address/0xcfd5b40f4332cfdc384cf7b7ff0a0c1f214a3a76#code) lets a controller set a token's rate directly, with no signature.

## Reviewer notes

### Mechanism

__callback (line 2700) requires the Oraclize connector's callback sender, then _verifyProof extracts a 65-byte signature over the CryptoCompare response headers; _verifySignature (lines 2815-2821) calls ecrecovery, which calls safer_ecrecover, whose assembly does call(3000, 1, ...) (line 1399; runtime bytes 60006001610bb8f1). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, signatureOK is false and _verifyProof reverts with "invalid signature" (line 2784): no wrong rate is stored, the update just dies. The contract has no proxy and no upgrade path, and no function changes that gas. The controller check (line 167) resolves the ENS node in storage slot 6 on the old ENS registry 0x3141...259b to Controller 0x5f58...d7e0, which has one controller; any controller can call updateTokenRate (lines 2673-2680) to set a rate by hand, and withdraw (line 2691) to move the oracle's ETH. The first listed token's rate was last updated 2019-08-15 (tokens() at the block). The slot-6 node equals namehash(controller.tokencard.eth), a lead that this is TokenCard's oracle.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: CRITICAL (no update path): updateTokenRate lets a controller set any listed token's rate without a signature, and Controller 0x5f58...d7e0 has one controller, so rates can still be updated.
- Ruled out: not-affected (path closed for good): the Oraclize connector's admin 0xa35f...61cb, an account with no code, can still register a callback sender, and a controller can request updates again.
- Ruled out: a wrong verdict: a failed recovery reverts the callback, so no rate is stored from it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
