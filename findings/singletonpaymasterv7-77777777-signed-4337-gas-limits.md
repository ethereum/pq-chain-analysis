---
id: singletonpaymasterv7-77777777-signed-4337-gas-limits
format: 2
title: Pimlico paymaster gas limits signed before EIP-8151 can fall short after it
status: candidate
severity: LOW
justification: Signed limits sized for today's recovery cost can fail after activation; new limits need new signatures.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x777777777777aec03fd955926dbf81597e66834c'
  name: SingletonPaymasterV7
  project: pimlico
  code: verified
  code_url: https://etherscan.io/address/0x777777777777aec03fd955926dbf81597e66834c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 576
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Leave room for EIP-8151 recovery costs in signed paymaster limits; operations signed earlier need new Pimlico
  and sender signatures.
evidence_level: executed
checks:
- id: bundle
  tx: '0xb15399d897d3e7f690b83683fcc3de79d97c921884f9c1abe993a816973f1678'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the bundle is a handleOps to EntryPoint v0.7 and succeeded
  for:
  - evidence-1
  - what
- id: r-today
  replay: '0xb15399d897d3e7f690b83683fcc3de79d97c921884f9c1abe993a816973f1678'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - evidence-1
  - what
- id: r-8151
  replay: '0xb15399d897d3e7f690b83683fcc3de79d97c921884f9c1abe993a816973f1678'
  run: eip8151
  ok: false
  says: under EIP-8151 as sent, the bundle reverts
  for:
  - evidence-1
  - justification
  - what
- id: r-deleg
  replay: '0xb15399d897d3e7f690b83683fcc3de79d97c921884f9c1abe993a816973f1678'
  run: eip8151_signer_delegated
  ok: false
  says: with a 7702 delegation at the Safe owner it still reverts
  for:
  - notes
- id: ep-call
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  line: 538
  has: 'IPaymaster(paymaster).validatePaymasterUserOp{gas: pmVerificationGasLimit}('
  says: the EntryPoint gives the paymaster only the operation's paymaster verification gas limit
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ep-aa36
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  lines:
  - 549
  - 550
  has: revert FailedOp(opIndex, "AA36 over paymasterVerificationGasLimit");
  says: the bundle reverts when paymaster validation, with the EntryPoint's own steps around it, uses more than
    that limit
  for:
  - evidence-3
  - justification
- id: ep-aa26
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  lines:
  - 655
  - 656
  has: revert FailedOp(opIndex, "AA26 over verificationGasLimit");
  says: the bundle reverts when account validation uses more than the account's verification gas limit
  for:
  - notes
- id: mod-vgl
  source: '0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226'
  file: contracts/Safe4337Module.sol
  line: 268
  has: 'verificationGasLimit: uint128(userOp.unpackVerificationGasLimit()),'
  says: the Safe owner's signature covers the account's verification gas limit
  for:
  - notes
- id: mod-pmd
  source: '0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226'
  file: contracts/Safe4337Module.sol
  line: 273
  has: 'paymasterAndDataHash: keccak256(userOp.paymasterAndData),'
  says: the Safe owner's signature covers the whole paymasterAndData, including the paymaster's limit and signature
  for:
  - action
  - what
- id: rec
  source: '0x777777777777aec03fd955926dbf81597e66834c'
  file: src/SingletonPaymasterV7.sol
  line: 199
  has: address recoveredSigner = ECDSA.recover(hash, cfg.signature);
  says: ERC-20 mode recovers the sponsor signer with ECDSA during validation
  for:
  - evidence-2
  - what
- id: valid
  source: '0x777777777777aec03fd955926dbf81597e66834c'
  file: src/SingletonPaymasterV7.sol
  line: 201
  has: bool isSignatureValid = signers[recoveredSigner];
  says: the recovered address must be in the signers set
  for:
  - evidence-2
  - what
- id: oz
  source: '0x777777777777aec03fd955926dbf81597e66834c'
  file: '@openzeppelin-v5.0.2/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: 'the recovery is Solidity''s ecrecover, given all gas: no gas amount fixed in the code'
  for:
  - action
  - what
- id: hash-agl
  source: '0x777777777777aec03fd955926dbf81597e66834c'
  file: src/SingletonPaymasterV7.sol
  line: 352
  has: _userOp.accountGasLimits,
  says: the paymaster signer's hash covers the account's gas limits
  for:
  - notes
- id: hash-pmd
  source: '0x777777777777aec03fd955926dbf81597e66834c'
  file: src/SingletonPaymasterV7.sol
  line: 358
  has: keccak256(_userOp.paymasterAndData[:PAYMASTER_DATA_OFFSET + paymasterDataLength])
  says: the paymaster signer's hash covers paymasterAndData up to its signature, including the paymaster verification
    gas limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x777777777777aec03fd955926dbf81597e66834c'
  fn: signers(address)(bool)
  args:
  - '0x4337dd7891df2580890e4f6eab503465efeb6afe'
  is: true
  says: the address the bundle's paymaster signature recovers to is in the signers set
  for:
  - notes
- id: signer-eoa
  code: '0x4337dd7891df2580890e4f6eab503465efeb6afe'
  is: empty
  says: that signer has no code
  for:
  - notes
- id: author
  source: '0x777777777777aec03fd955926dbf81597e66834c'
  file: src/SingletonPaymasterV7.sol
  line: 20
  has: /// @author Pimlico
  says: the verified source names Pimlico as its author
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-77777777, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: Pimlico cannot ''re-sign pending operations'' alone. The account''s signature covers
    paymasterAndData (Safe4337Module line 273; EntryPoint v0.7 userOpHash), so the sender must sign again. Re-estimating
    only after activation misses the preventive step. Suggested action: ''Sign paymaster verification gas limits
    with 3,100 more gas before EIP-8151; operations signed earlier need new signatures from Pimlico and the sender''
    (or similar, at most 140 characters).; what-1 (not false, incomplete): th (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: Pimlico SingletonPaymasterV7 (reader-1 filed its other issues). In bundle
    0xb153...1678 (ERC-20 mode) the paymaster''s ECDSA recovery runs within the signed paymasterVerificationGasLimit
    35,470 with about 1,400-1,700 gas spare (author''s and refuter''s independent state-override simulations), below
    the 3,100 cold-recovery surcharge, so the bundle reverts AA36 under EIP-8151 alone (replay). LOW PQ-18, liveness,
    candidate (no more-gas run; whose $576 open). Refuter objected only that the action implied Pimlico could re-sign
    alone (the account''s signature covers paymasterAndData); the reader fixed what-1 and the action (no figure)
    and resubmitted ACCEPTED. Consistent with the filed 00000000-signed-4337-gas-limits LOW card.'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the cold recovery costs 5,900 under the amended text inside the signed limit; nobody can warm the signer in the bundler's validation"
  claims: "ea7178e3a4e8a488ba37339a09a2b76d1419cdaf1b8b9dd6dbf9fef6d12bc92e"
- who: "skylenet:T-01a29b68-1c7a-7552-a560-73446af9be3d, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed paymaster window has about 1,700 spare against a 2,900 cold-recovery surcharge; the paymaster's user loses and only the bundler can warm the signer: third-party."
  claims: "9dcfb7edb675ec76c942add2d6b2d6ff2ea27953f8e0a609f622763c4bd79264"
related: []
---

## What happens

A Pimlico paymaster recovers its signer inside a verification gas limit both signer and account sign. A bundle it sponsored passes today and still reverts under the amended text (cold recovery 5,900): only the bundler sending the transaction can warm the signer; the paymaster's user loses.

## Evidence

- [This bundle](https://etherscan.io/tx/0xb15399d897d3e7f690b83683fcc3de79d97c921884f9c1abe993a816973f1678) sponsored by this paymaster passes today; replayed under EIP-8151 alone it reverts.
- [_validateERC20Mode](https://etherscan.io/address/0x777777777777aec03fd955926dbf81597e66834c#code) recovers the sponsor signer with ECDSA over a hash that covers the paymaster's own gas limit.
- [The EntryPoint](https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#code) gives the paymaster only its signed limit and reverts the bundle when validation uses more.

## Reviewer notes

### Mechanism

ERC-20 mode (mode byte 0x02 here) hashes the operation's gas limits and paymasterAndData up to the signature (lines 348-358), recovers the signer with ECDSA (199; ecrecover with all gas) and checks signers (201). The EntryPoint calls it with only the signed limit (538) and reverts with AA36 when that window, with its own deposit and call costs, exceeds it (549-550). Bundle 0xb153...1678: Safe 0xa9b2...fa3b, verificationGasLimit 61,698, paymaster limit 35,470, signed by signer 0x4337...6afe and Safe owner 0x7a12...d9f6. eth_call of that handleOps at block 26,438,999 from its bundler, Safe nonce set back to 1 by state override, reaches AA22 (expired): both gas checks pass. A wrapper at the paymaster burning extra gas (775 of its own, measured) gives AA36 from 934 extra: about 1,700 spare, below the 2,900 a cold recovery adds under the amended text (3,100 under the study text).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the Safe's limit: the same wrapper at the Safe passes AA26 with 22,977 extra gas, far above its owner's 3,100; the Safe row proposes not-affected.
- Ruled out: AA33: validatePaymasterUserOp alone needs 23,138 gas (direct eth_call), 26,238 with the surcharge, under 35,470; the overflow is in the AA36 window.
- Ruled out: a fixed gas amount: ecrecover gets all gas (ECDSA.sol 142); the limit is signed by the paymaster signer (358) and the Safe owner (Safe4337Module 273), so only new signatures lift it; more transaction gas does not.
- Ruled out: a warm recovery: signer 0x4337dd7891df2580890e4f6eab503465efeb6afe is not the bundler and is untouched before it; it is in signers and has no code.
- Ruled out: another step on the same signer: the other recovery is the Safe owner's, in the AA26 window; the run with the owner delegated also reverts.
- Ruled out: a lasting stop: this paymaster signature expired about 10 minutes after its block; only operations signed before activation and bundled after it are exposed.
- Ruled out: the cards singletonpaymasterv7-77777777-paymaster-signer and singletonpaymasterv7-77777777-rotate-signer-before-migrating are separate; not folded here.

### Questions

- No eip8151_more_gas run exists for 0xb153...1678 (more transaction gas would not lift a signed limit); which limit fails rests on eth_call simulations with state overrides that no check kind re-runs. A replay with the paymaster limit raised would confirm it.
- Does Pimlico's service set paymasterVerificationGasLimit per operation by simulation, so limits set after activation include the new cost?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
