---
id: contract-beda78b7-signer-quorum
format: 2
title: "Bridge gateway pays claims on two of three relayers' forgeable signatures"
status: candidate
severity: MEDIUM
justification: "Two forged keys pay out its tokens; the owner can replace the relayers by a direct call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558"
value:
  usd: 8
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks post-quantum relayer signatures and claim the tokens over to it."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  has: "60015afa"
  says: "the code recovers a signature with a staticcall to address 1 that forwards all remaining gas"
  for: [what, evidence-1, justification, action]
- id: "relayer"
  bytecode: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  has: "60009081526005602052604090205460ff1615610a7b57"
  says: "after each recovery claimTokens reads the relayer mapping for the recovered address and reverts if it is not set"
  for: [what, evidence-1]
- id: "required-code"
  bytecode: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  has: "6007546084356004013510610b1157"
  says: "claimTokens reverts when fewer signatures than requiredSignatures are given"
  for: [evidence-1]
- id: "transfer"
  bytecode: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  has: "63a9059cbb"
  says: "claimTokens pays out with an ERC-20 transfer"
  for: [what, evidence-1]
- id: "required"
  call: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  fn: "requiredSignatures()(uint256)"
  is: "2"
  says: "two relayer signatures are required"
  for: [what, evidence-1, justification]
- id: "count"
  call: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  fn: "relayerCount()(uint256)"
  is: "3"
  says: "three relayers are set"
  for: [what]
- id: "paused"
  call: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  fn: "paused()(bool)"
  is: "false"
  says: "the gateway is not paused"
  for: [notes]
- id: "owner"
  call: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  fn: "owner()(address)"
  is: "0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558"
  says: "the owner is 0x41f09d10"
  for: [evidence-2]
- id: "setrelayer-owner"
  call: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  data: "0xecd8dc3a000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558"
  is: "0x"
  says: "the owner can add a new relayer with setRelayer"
  for: [evidence-2, justification, action]
- id: "setrelayer-other"
  call: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  data: "0xecd8dc3a000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "Ownable: caller is not the owner"
  says: "setRelayer refuses anyone but the owner"
  for: [evidence-2, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-beda78b7-rotate-signer-before-migrating
---

## What happens

This bridge gateway holds locked tokens and pays a claim when two of its three relayers sign it with ECDSA. A quantum attacker who derives two of those keys can sign claims of every token to any address.

## Evidence

- [claimTokens](https://etherscan.io/address/0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f#code) recovers each signature with ECDSA, needs two listed relayers and sends the tokens.
- The [owner](https://etherscan.io/address/0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558) can add and remove relayers, who still sign with ECDSA.

## Reviewer notes

### Mechanism

Unverified code. claimTokens(token, recipient, amount, txHash, signatures) builds an EIP-712 digest, recovers each signature with OpenZeppelin ECDSA, requires rising addresses that the relayer mapping lists and at least requiredSignatures (2), marks txHash and transfers. setRelayer and setRequiredSignatures are the owner's. No proxy. Rated MEDIUM (exposure rubric, step 3): a new gateway; the owner can list relayers of its own and claim the tokens over.

### Checks

- eth_getCode at block 26,700,000: 6,234 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558
- Sourcify and Etherscan for 0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $8
- Ruled out: one signature being enough: the owner can't set fewer than two.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
