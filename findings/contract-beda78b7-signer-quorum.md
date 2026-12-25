---
id: contract-beda78b7-signer-quorum
format: 2
title: "Bridge gateway pays claims on two of three relayers' forgeable signatures"
status: confirmed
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
  whose: users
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
- id: "signed-claim"
  call: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  data: "0x4a10c961000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000738e52000000000000000000000000000000000000000000000000000000000000109200000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004168fabe266d42a96860b242116d47d138a16f8a73041dcc5e5ac10e4f5457851631a4ba578292b917dce813a46c1c084e5fe45dd42b5111359bc0e7a101ad79431c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041675f60cfdb904bfb3fd82c63c3046c902b20117b742eaa96b83944528a02af94608ff2b53cd408c0c35e8e20a6cde1a923eac8bebe9aeaafbaaba85b343f3a971c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f": {"stateDiff": {"0xe61cd20dd0e25c6139c3fe2abcba4b2e617eecad3bbbd8368b35ddbfbec244d3": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x8647a80e222bdb7be857a41f8bfe2ed13037b5b9163391d9a84f2146e6535d83": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "a claim of all 7.573074 USDC to 0x...beef, signed by two test keys set as relayers, passes when another account sends it"
  for: [what, evidence-1, justification]
- id: "signed-claim-refused"
  call: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  data: "0x4a10c961000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000738e52000000000000000000000000000000000000000000000000000000000000109200000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004168fabe266d42a96860b242116d47d138a16f8a73041dcc5e5ac10e4f5457851631a4ba578292b917dce813a46c1c084e5fe45dd42b5111359bc0e7a101ad79431c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041675f60cfdb904bfb3fd82c63c3046c902b20117b742eaa96b83944528a02af94608ff2b53cd408c0c35e8e20a6cde1a923eac8bebe9aeaafbaaba85b343f3a971c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Gecersiz imza: yetkisiz haberci"
  says: "the same claim is refused while the test keys are not relayers"
  for: [what, evidence-1]
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"]
  is: 7573074
  says: "the gateway holds 7.573074 USDC"
  for: [what, whose]
- id: "lock-in"
  tx: "0xb40260a5aec10fad7b1a7cc2cd88fdf81ad8f5d04d5a2a0acaa82cabd1c49c44"
  to: "0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f"
  ok: true
  says: "the first USDC came in through another account's call to the gateway itself (0xb73b68e5)"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-claim pays all the USDC on two test-key relayers and signed-claim-refused refuses it otherwise; required and count read 2 of 3; setrelayer-owner shows the owner replaces relayers"
  claims: "ca631c6f0e3e0a11a8d9f5a8d745990bdf9aa27a8b8843ff863b4ebe39b5d17e"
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

Unverified code. claimTokens(token, recipient, amount, txHash, signatures) builds an EIP-712 digest, recovers each signature with OpenZeppelin ECDSA, requires rising addresses that the relayer mapping lists and at least requiredSignatures (2), marks txHash and transfers: two test keys set as relayers claim all 7.57 USDC. The first USDC came in by another account's call to the gateway's own deposit function. setRelayer and setRequiredSignatures are the owner's. No proxy. Rated MEDIUM (exposure rubric, step 3): a new gateway; the owner can list relayers of its own and claim the tokens over.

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
- 2026-12-24: checked by a second reader with a claim signed by test keys; whose set to users (locked deposits); MEDIUM kept.
