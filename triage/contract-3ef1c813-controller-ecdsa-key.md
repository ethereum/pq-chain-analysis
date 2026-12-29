---
id: contract-3ef1c813-controller-ecdsa-key
format: 2
title: "One forged controller key empties this relay wallet"
status: candidate
severity: MEDIUM
justification: "One forged key takes everything; the controller can't be changed, so its holder must move the money."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x3ef1c8133d80665ec873ac41e152dda3251a7606"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3ef1c8133d80665ec873ac41e152dda3251a7606#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 197502
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the controller's holder move the money to a wallet that checks post-quantum signatures."
evidence_level: executed
checks:
- id: cmp
  source: '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  file: src/RelayContract.sol
  line: 54
  has: require(signer == controller);
  says: the named signer must be the stored controller
  for:
  - evidence-1
  - what
- id: rec
  source: '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  file: src/RelayContract.sol
  line: 59
  has: return recoveredSigner == signer;
  says: the ECDSA-recovered address must equal the signer
  for:
  - evidence-1
- id: exec
  source: '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  file: src/RelayContract.sol
  line: 103
  has: if (to.call.value(value)(data)) {
  says: the verified transaction sends value and data
  for:
  - what
- id: once
  source: '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  file: src/RelayContract.sol
  line: 116
  has: if (msg.sender == initializer && controller == address(0)) {
  says: the controller can be set only while it is unset
  for:
  - evidence-3
  - what
  - justification
- id: ctrl
  call: '0x3ef1c8133d80665ec873ac41e152dda3251a7606'
  fn: controller()(address)
  is: '0xE3b713228e4ae0c21a283b9aec7956Ec7e54A87D'
  says: the controller is set at the block
  for:
  - evidence-3
  - what
- id: ctrlcode
  code: '0xe3b713228e4ae0c21a283b9aec7956ec7e54a87d'
  is: empty
  says: the controller's account has no code at the block
  for:
  - notes
- id: recover
  source: "0x3ef1c8133d80665ec873ac41e152dda3251a7606"
  file: src/RelayContract.sol
  line: 128
  has: "return ecrecover(prefixedHash, signature.v, signature.r, signature.s);"
  says: "the signature is recovered with ecrecover"
  for: [evidence-1, what, justification]
- id: held
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x3ef1c8133d80665ec873ac41e152dda3251a7606"]
  is: 125488001000000000000
  says: "the contract's WETH, 18 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000184620000715f395f5f620001845f5f733ef1c8133d80665ec873ac41e152dda3251a76065af162000035573d5f5f3e3d5ffd5b62000024620001f55f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af16200006c573d5f5f3e3d5ffd5b60205ff362c529e40000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b0f6bab640e6cccd4827bf571d4845286de7476435a0b22403447e6cd5654caee7dca1b08f3a3cce3deb86f3599cec38e155e73cc01068ebff78b431780851d430000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a0000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000006cd7ef00baadd10000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x3ef1c8133d80665ec873ac41e152dda3251a7606":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  is: "0x000000000000000000000000000000000000000000000006cd7ef00baadd1000"
  says: "with a test key as controller, one signature sends the wallet's whole WETH to the attacker"
  for: [what, evidence-2, justification]
- id: unsigned
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000184620000715f395f5f620001845f5f733ef1c8133d80665ec873ac41e152dda3251a76065af162000035573d5f5f3e3d5ffd5b62000024620001f55f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af16200006c573d5f5f3e3d5ffd5b60205ff362c529e40000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a0000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000006cd7ef00baadd10000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x3ef1c8133d80665ec873ac41e152dda3251a7606":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call without a valid signature moves nothing"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000184620000715f395f5f620001845f5f733ef1c8133d80665ec873ac41e152dda3251a76065af162000035573d5f5f3e3d5ffd5b62000024620001f55f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af16200006c573d5f5f3e3d5ffd5b60205ff362c529e40000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b0f6bab640e6cccd4827bf571d4845286de7476435a0b22403447e6cd5654caee7dca1b08f3a3cce3deb86f3599cec38e155e73cc01068ebff78b431780851d430000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a0000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000006cd7ef00baadd10000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key as controller, the same call is refused"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [relaycontract-3ef1c813-fixed-signer]
---

## What happens

This wallet runs any call that its one controller key signs with ECDSA, and anyone may submit it. The controller was set once and can never be changed. A quantum attacker who recovers that key sends the wallet's 125.49 WETH to itself.

## Evidence

- [isVerifiedController](https://etherscan.io/address/0x3ef1c8133d80665ec873ac41e152dda3251a7606#code) recovers the signature with ecrecover and accepts only the stored controller.
- In a simulation, one test key set as controller sends all 125.49 WETH of [the wallet](https://etherscan.io/address/0x3ef1c8133d80665ec873ac41e152dda3251a7606) to the attacker; a call without its signature moves nothing.
- [setController](https://etherscan.io/address/0x3ef1c8133d80665ec873ac41e152dda3251a7606#code) works only while no controller is set, and one is set.

## Reviewer notes

### Mechanism

executeTransaction (RelayContract.sol 87) is open to any caller. It hashes the recipient, the data and the value, recovers the signer (128) and makes the call.

There is no owner, no upgrade and no delegatecall. The only thing the controller can do is sign the money away, which is what this card's action asks: MEDIUM.

### Checks

- eth_getCode at block 26,732,540: 4,295 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x3ef1c8133d80665ec873ac41e152dda3251a7606: not verified; Etherscan shows only a Similar Match of 0x39f5636e350c62dd3807346da30a3788dd41ad2e, a lead
- value at block 26,732,540: 0.00 ETH + 1 priced token = $197,502
- The rating follows the split proposed to the census on #209 on 2026-12-29.

### Questions

Is the money the signers' own, or deposits of other people? The chain does not show it. If it is other people's, nobody can change the check, and the proposed rating is CRITICAL.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
