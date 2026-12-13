---
id: eternalstorageproxy-1e4f16c9-rotate-signer-before-migrating
format: 2
title: VLX bridge stops minting if its one validator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator moves its account to real code; the owner can replace the validator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e4f16c92026b96d5bb42045993657d8b39253e9'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x06f6512a2f08df9f566b0843ee27326a688883b7#code
  proxy_of: '0x06f6512a2f08df9f566b0843ee27326a688883b7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2c1686fbba3041c0c91b037a0c2445a57c559ec0'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the validator with addValidator and removeValidator before moving the validator's account to real
  code.
evidence_level: source
checks:
- id: impl
  storage: '0x1e4f16c92026b96d5bb42045993657d8b39253e9'
  slot: 8
  is: '0x00000000000000000000000006f6512a2f08df9f566b0843ee27326a688883b7'
  says: the proxy's implementation slot holds 0x06f6512a
  for:
  - evidence-1
  - proxy_of
- id: fallback
  source: '0x1e4f16c92026b96d5bb42045993657d8b39253e9'
  file: EternalStorageProxy.sol
  line: 112
  has: let result := delegatecall(gas, _impl, ptr, calldatasize, 0, 0)
  says: the proxy delegates every call to its implementation
  for:
  - proxy_of
- id: upg
  source: '0x1e4f16c92026b96d5bb42045993657d8b39253e9'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can replace the implementation
  for:
  - upgradeable
- id: upgowner
  call: '0x1e4f16c92026b96d5bb42045993657d8b39253e9'
  fn: upgradeabilityOwner()(address)
  is: '0x69f6f089b054cfce42f88f4982fb20348a2150f4'
  says: the upgradeability owner at the block
  for:
  - upgradeable
- id: upgowner-code
  code: '0x69f6f089b054cfce42f88f4982fb20348a2150f4'
  is: empty
  says: the upgradeability owner is an account without code
  for:
  - upgradeable
- id: exec
  source: '0x06f6512a2f08df9f566b0843ee27326a688883b7'
  file: ForeignBridgeNativeToErc.sol
  lines:
  - 946
  - 947
  has: Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);
  says: executeSignatures first checks the validators' signatures on the message
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x06f6512a2f08df9f566b0843ee27326a688883b7'
  file: ForeignBridgeNativeToErc.sol
  line: 258
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isval
  source: '0x06f6512a2f08df9f566b0843ee27326a688883b7'
  file: ForeignBridgeNativeToErc.sol
  line: 259
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be a listed validator
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x06f6512a2f08df9f566b0843ee27326a688883b7'
  file: ForeignBridgeNativeToErc.sol
  line: 1477
  has: return IBurnableMintableERC677Token(erc677token()).mint(_recipient, valueToMint);
  says: an accepted message mints the bridged token to the recipient named in it
  for:
  - evidence-1
  - what
  - whose
- id: vcontract
  call: '0x1e4f16c92026b96d5bb42045993657d8b39253e9'
  fn: validatorContract()(address)
  is: '0xa6a7cae8fe19daa4af8f06f5c9b13db432c73e7e'
  says: the validator contract this bridge asks
  for:
  - what
- id: vcount
  call: '0xa6a7cae8fe19daa4af8f06f5c9b13db432c73e7e'
  fn: validatorCount()(uint256)
  is: '1'
  says: one validator is listed
  for:
  - what
- id: vreq
  call: '0xa6a7cae8fe19daa4af8f06f5c9b13db432c73e7e'
  fn: requiredSignatures()(uint256)
  is: '1'
  says: one signature is required
  for:
  - what
- id: vone
  call: '0xa6a7cae8fe19daa4af8f06f5c9b13db432c73e7e'
  fn: isValidator(address)(bool)
  args:
  - '0x56a9fbca8e9be07bdaa23aa31ae8c7cdd2dc2408'
  is: 'true'
  says: 0x56a9fbca is the listed validator
  for:
  - what
- id: vcode
  code: '0x56a9fbca8e9be07bdaa23aa31ae8c7cdd2dc2408'
  is: empty
  says: the validator's account has no code at the block, so its signatures recover today
  for:
  - what
- id: token
  call: '0x8c543aed163909142695f2d2acd0d55791a9edb9'
  fn: symbol()(string)
  is: VLX
  says: the bridged token is VLX
  for:
  - what
- id: tokenbridge
  call: '0x8c543aed163909142695f2d2acd0d55791a9edb9'
  fn: bridgeContract()(address)
  is: '0x1e4f16c92026b96d5bb42045993657d8b39253e9'
  says: the token names this address as its bridge
  for:
  - notes
- id: rotate
  source: '0x540e698b5fa712a06ea64eb377692a7df7815653'
  file: BridgeValidators.sol
  lines:
  - 355
  - 363
  has: function removeValidator(address _validator) external onlyOwner {
  says: the validator contract's owner can add and remove validators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vowner
  call: '0xa6a7cae8fe19daa4af8f06f5c9b13db432c73e7e'
  fn: owner()(address)
  is: '0x2c1686fbba3041c0c91b037a0c2445a57c559ec0'
  says: the owner that can replace the validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vowner-live
  nonce: '0x2c1686fbba3041c0c91b037a0c2445a57c559ec0'
  min: 23
  says: the owner has sent transactions
  for:
  - justification
- id: use
  call: '0x1e4f16c92026b96d5bb42045993657d8b39253e9'
  fn: totalExecutedPerDay(uint256)(uint256)
  args:
  - '20765'
  is: '39421000000000000000000'
  says: 39,421 VLX were minted through executeSignatures on day 20,765
  for:
  - notes
- id: gas
  bytecode: '0x06f6512a2f08df9f566b0843ee27326a688883b7'
  has: 82885af2
  says: the recovery is a CALLCODE given all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e4f16c9, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): the VLX bridge proxy (EternalStorageProxy, verified, implementation
    slot 8) mints only when its one listed validator signs with ECDSA (no ERC-1271 path, all gas to the recovery);
    the live owner replaces the validator with addValidator then removeValidator. Not PQ-15: the signature is checked
    in the same executeSignatures call that mints, and transfers are keyed by the home tx hash, so pending transfers
    survive a rotation. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "3053168c8a0f83677ac5682de2991def2a0ce02312826aa6bae8845c08b0666b"
related: []
---

## What happens

This bridge mints VLX on Ethereum when its one validator signs the transfer with ECDSA. If the validator moves its account to real code, transfers stop until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x06f6512a2f08df9f566b0843ee27326a688883b7#code), the code this bridge runs, recovers each signature with ecrecover, requires a listed validator, then mints VLX.
- [addValidator and removeValidator](https://etherscan.io/address/0x540e698b5fa712a06ea64eb377692a7df7815653#code) let the validator contract's owner replace the validator.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy whose implementation, the verified ForeignBridgeNativeToErc at 0x06f6512a, sits in storage slot 8; its fallback delegates every call there. executeSignatures (line 946) calls Message.hasEnoughValidSignatures (lines 230-263): it reads requiredSignatures (1) from the validator contract 0xa6a7cae8, recovers each signature with ecrecover (line 258), requires isValidator (line 259) and no repeat. It then mints the bridged VLX token 0x8c543aed to the recipient (line 1477); the token's bridgeContract and owner are this proxy. The validator contract (a proxy to BridgeValidators 0x540e698b) lists one validator, 0x56a9fbca, an account with no code at the block. Its owner 0x2c1686fb (no code, 23 transactions sent) can addValidator and removeValidator (lines 355-363, onlyOwner at line 51). The bridge's upgradeability owner 0x69f6f089 (no code, 5 transactions sent) can upgradeTo. The bridge is in use: 39,421 VLX were executed on day 20,765, ten days before the block's day.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: hasEnoughValidSignatures has none (lines 230-263).
- Ruled out: a rated gas issue: the recovery is the 0.4.24 ecrecover builtin, compiled as a CALLCODE that forwards all remaining gas (GAS then CALLCODE in the bytecode), no constant amount.
- Ruled out: a signature checked after others relied on it: the user deposits on the other chain before the validator signs, and nothing acts on the signature before executeSignatures checks it; a validator that migrates after signing leaves the user where a validator that never signs does, so this is a notice, not a rated finding.
- Ruled out: an unreachable owner: the validator contract's owner 0x2c1686fb and the upgradeability owner 0x69f6f089 have no code and have sent transactions.
- Ruled out: a second signed path: recoverAddressFromSignedMessage (line 186) is defined but called nowhere in this code, so executeSignatures is the only function that recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
