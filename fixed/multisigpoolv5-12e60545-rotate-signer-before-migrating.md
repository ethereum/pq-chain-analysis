---
id: multisigpoolv5-12e60545-rotate-signer-before-migrating
format: 2
title: Pool withdrawal signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until two signers move to real code; a 3-of-5 Safe can replace the signer set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  name: MultiSigPoolV5
  code: verified
  code_url: https://etherscan.io/address/0x12e605457b49957f945e4873a7d460c9eef8b5d3#code
  copies: 5
  family: d34d53c7d92ccd005ec5feb086f21fba
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer key through the Safe with changeSigners before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover-eth
  source: '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  file: contracts/core/MultiSigPoolV5.sol
  line: 215
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: withdrawETH recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: allowed
  source: '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  file: contracts/core/MultiSigPoolV5.sol
  line: 217
  has: require(isAllowedSigner(signer), "not allowed signer");
  says: the recovered address must be one of the stored signers
  for:
  - evidence-1
  - what
- id: recover-erc20
  source: '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  file: contracts/core/MultiSigPoolV5.sol
  line: 260
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: withdrawErc20 recovers each signature with ECDSA
  for:
  - what
- id: recover-fast
  source: '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  file: contracts/core/MultiSigPoolV5.sol
  line: 306
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: factTransferErc20 recovers each signature with ECDSA
  for:
  - what
- id: two
  source: '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  file: contracts/core/MultiSigPoolV5.sol
  lines:
  - 206
  - 208
  has: require(allSigners[0] != allSigners[1],"can not be same signer");
  says: a withdrawal needs at least two signatures from two different signers
  for:
  - justification
  - what
- id: rotate
  source: '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  file: contracts/core/MultiSigPoolV5.sol
  lines:
  - 89
  - 96
  has: require(msg.sender == SAFE_ADDRESS, "caller is not the SAFE_ADDRESS");
  says: changeSigners replaces the signer list and only SAFE_ADDRESS may call it
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  fn: SAFE_ADDRESS()(address)
  is: '0xbe310053134c0ebba9ba8f084a5e6e289fc7fe0c'
  says: the Safe that may replace the signers
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0xbe310053134c0ebba9ba8f084a5e6e289fc7fe0c'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 owner confirmations
  for:
  - evidence-2
  - justification
- id: owners
  call: '0xbe310053134c0ebba9ba8f084a5e6e289fc7fe0c'
  fn: getOwners()(address[])
  is:
  - '0xa52bb0bebfadeda9dfffa3ba5ebfe86d9f6db321'
  - '0xba430e784fe11adbc20fa1a99193eed87acd68c7'
  - '0xc7f81b58ec3937d11bf4ba74c04ff69e944423f2'
  - '0x86141432ba8f0ecf4d1180c728236674445b3a02'
  - '0x27f05308f4b80242d3dca1d5e9c3ae976098e9c8'
  says: the Safe has five owners
  for:
  - justification
- id: s0
  call: '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xf86aa0c8d9ba9c58382458c2c9920f5de7bcd750'
  says: first stored signer
  for:
  - what
- id: s1
  call: '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x150e44fbc63e41e11ce64b781de20a100d5a3a30'
  says: second stored signer
  for:
  - what
- id: s2
  call: '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x61b08bcd54d86c678c753c39842da59bd47457ea'
  says: third stored signer
  for:
  - what
- id: s0code
  code: '0xf86aa0c8d9ba9c58382458c2c9920f5de7bcd750'
  is: empty
  says: the first signer has no code
  for:
  - justification
- id: s1code
  code: '0x150e44fbc63e41e11ce64b781de20a100d5a3a30'
  is: empty
  says: the second signer has no code
  for:
  - justification
- id: s2code
  code: '0x61b08bcd54d86c678c753c39842da59bd47457ea'
  is: empty
  says: the third signer has no code
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  is: 0
  says: the pool holds no ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x12e605457b49957f945e4873a7d460c9eef8b5d3'
  is: 0
  says: the pool holds no USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-12e60545, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultisigPoolV5 pays out on each of its three withdrawal paths only when two different stored
    signers sign, each recovered with ECDSA (no ERC-1271 path, no fixed gas amount); all three signers have no code
    at block 26,438,999. A signer moving to real code stops counting: a migration notice, INFORMATIONAL, PQ-17 (was
    LOW). Only the Safe 1.3.0 (3 of 5 owners, no code; nonce 0, presumed live) can call changeSigners to replace
    them first. Outstanding withdrawal signatures expire and the Safe can void them, so it is not a rechecked signature.
    The pool holds no ETH or USDT; whose stays empty, no team named. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawETH/withdrawErc20/factTransferErc20 check stored signers by ECDSA.recover (lines 215, 260, 306); changeSigners (89-96) is gated to a 3-of-5 Safe, read at the block"
  claims: "0dc0ff6c6d3eedb0ebdf5f6bdac4d5b90e666867c191e52f4f670e4dd7a5d018"
related: []
---

## What happens

This pool pays out ETH, tokens and fast withdrawals when two of its three stored signers sign with ECDSA. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. At the block it holds no ETH and no USDT.

## Evidence

- [withdrawETH](https://etherscan.io/address/0x12e605457b49957f945e4873a7d460c9eef8b5d3#code) recovers each signature with ECDSA and requires the signer to be in the stored list.
- [changeSigners](https://etherscan.io/address/0x12e605457b49957f945e4873a7d460c9eef8b5d3#code) replaces the three signers; only a 3-of-5 Safe may call it.

## Reviewer notes

### Mechanism

withdrawETH (lines 198-229), withdrawErc20 (242-271) and factTransferErc20 (286-325) build an operation hash, recover each signature with OpenZeppelin ECDSA.recover (ecrecover), require it to equal the claimed signer and isAllowedSigner (336-344) to find it in the stored signers array. At least two signatures with distinct first two signers are required (lines 206-208). changeSigners (89-96) replaces the three signers and may be called only by the immutable SAFE_ADDRESS, a Safe 1.3.0 with threshold 3 of 5 owners, all of them accounts without code at the block. The three signers have no code at the block (nonces 0, 0 and 1).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the withdraw functions use ECDSA.recover only (lines 215, 260, 306) and no isValidSignature call.
- Ruled out: a direct path without signatures: no owner or Safe function moves ETH or tokens out; changeSigners only sets the signer list (lines 89-96).
- Ruled out: a break under EIP-8151 alone: the recovery goes through Solidity's ecrecover with all gas, no fixed gas amount.
- Ruled out: an unused implementation: the address is not a proxy; its constructor set the signers and the Safe, which read back at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
