---
id: bridgeethethereum-531c4ad1-signer-key
format: 2
title: "Bridge forwards deposits to receivers on one ECDSA signer key"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out transfers that never happened; the owner can switch the key but not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x531c4ad144a776952fa8cb9bc1784b81778a8894"
  name: "BridgeEthEthereum"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x531c4ad144a776952fa8cb9bc1784b81778a8894#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6278a5a4e6ca72c502a307d8752f8648c5095232"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "fwd-arg"
  source: "0x531c4ad144a776952fa8cb9bc1784b81778a8894"
  file: "BridgeEthEthereum.sol"
  has: "_bridgeSigner,"
  says: "forward passes the stored signer variable as the account the signature is checked against"
  line: 2336
  for:
  - evidence-1
- id: "pays"
  source: "0x531c4ad144a776952fa8cb9bc1784b81778a8894"
  file: "BridgeEthEthereum.sol"
  line: 2348
  has: "_collectFeeAndForward(to, value)"
  says: "after both checks forward pays the receiver, less the fee"
  for:
  - evidence-1
  - what
- id: "fwd-fn"
  source: "0x531c4ad144a776952fa8cb9bc1784b81778a8894"
  file: "BridgeEthEthereum.sol"
  has: "_verifyForwardSignature("
  says: "forward, in its whole body, passes the stored signer variable and the v, r, s arguments to the function that checks the signature"
  lines: [2313, 2350]
  for:
  - what
- id: "verify-fn"
  source: "0x531c4ad144a776952fa8cb9bc1784b81778a8894"
  file: "BridgeEthEthereum.sol"
  has: "address _signer = ECDSA.recover(hash, v, r, s);"
  says: "the whole signature-check function recovers the address with ECDSA and compares it with its from argument"
  lines: [2272, 2301]
  for:
  - what
- id: "cmp"
  source: "0x531c4ad144a776952fa8cb9bc1784b81778a8894"
  file: "BridgeEthEthereum.sol"
  has: "if (_signer != from) {"
  says: "the recovered address is compared with the account the signature is checked against"
  line: 2298
  for:
  - what
- id: "setter"
  source: "0x531c4ad144a776952fa8cb9bc1784b81778a8894"
  file: "BridgeEthEthereum.sol"
  has: "function setSigner(address _signer) external onlyOwner {"
  says: "setSigner is guarded by onlyOwner"
  line: 2080
  for:
  - justification
  - action
- id: "owner"
  call: "0x531c4ad144a776952fa8cb9bc1784b81778a8894"
  fn: "owner()(address)"
  is: "0x6278a5a4e6ca72c502a307d8752f8648c5095232"
  says: "the owner at the block"
  for:
  - justification
  - action
- id: "token-usdc"
  storage: "0x531c4ad144a776952fa8cb9bc1784b81778a8894"
  slot: "0x8"
  is: "0x0000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800"
  says: "the bridged token stored in slot 8 is USDC"
  for:
  - what
  - notes
- id: "usdc-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x531c4ad144a776952fa8cb9bc1784b81778a8894"]
  is: 0
  says: "the bridge holds no USDC at the block"
  for:
  - what
  - notes
- id: "not-paused"
  call: "0x531c4ad144a776952fa8cb9bc1784b81778a8894"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: forward passes _bridgeSigner to _verifyForwardSignature (2336), which recovers with ECDSA (2272-2301) and compares (2298), then pays in USDC (2348); not paused; USDC balance 0"
  claims: "c9994d43e85aba2d13c0fab1b509fcbde5b8cf4eb54408f9f636c7709d239d9d"
related:
- bridgeethethereum-531c4ad1-rotate-signer-before-migrating
---

## What happens

This bridge pays a receiver when one stored signer key, and the depositor, have signed the transfer with ECDSA. A quantum attacker who derives the signer key can sign for a deposit of its own that never happened and be paid from the bridge's USDC; it holds none at the block.

## Evidence

- [forward](https://etherscan.io/address/0x531c4ad144a776952fa8cb9bc1784b81778a8894#code) checks the stored signer's ECDSA signature, then pays the receiver.

## Reviewer notes

### Mechanism

forward (BridgeEthEthereum.sol lines 2313-2350) checks the depositor's signature, then passes the stored signer to _verifyForwardSignature, which recovers with ECDSA (lines 2272-2301) and compares (line 2298); it then pays the receiver in the bridged token, USDC, less a fee (line 2348). The depositor's signature can be the attacker's own, so the stored signer key is the only guard. The bridge is not paused, so the path is live, but it holds no USDC at the block; its USDC transfers stop in block 19,208,241 (Xatu). setSigner (line 2080) lets the owner replace the key with another ECDSA key. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 12,632 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x6278a5a4e6ca72c502a307d8752f8648c5095232
- Sourcify for 0x531c4ad144a776952fa8cb9bc1784b81778a8894: verified, name BridgeEthEthereum
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the mechanism written out, the token and the empty balance read.
