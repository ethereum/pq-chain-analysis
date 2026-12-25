---
id: bridgecontract-74b41d55-signer-key
format: 2
title: "ONFT bridge releases NFTs on one hot wallet's fixed ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key releases the hot wallet's NFTs; that wallet can cancel its approval of the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x74b41d551aa205ad02eaeb9ebfeab81242409989"
  name: "BridgeContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x74b41d551aa205ad02eaeb9ebfeab81242409989#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Cancel the hot wallet's approval of this bridge and move to one with a post-quantum check."
evidence_level: source
checks:
- id: "hotwallet-const"
  source: "0x74b41d551aa205ad02eaeb9ebfeab81242409989"
  file: "contracts/bridge.sol"
  line: 15
  has: "address constant hotwallet = address(0xF2054f0361EFB713047ab7bB748FCF049AbE3A55);"
  says: "the signer the bridge trusts is a constant address in the code"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x74b41d551aa205ad02eaeb9ebfeab81242409989"
  file: "contracts/bridge.sol"
  line: 43
  has: "address signer = ecrecover(_hash, _v, _r, _s);"
  says: "each withdrawal signature is recovered with the ecrecover precompile"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x74b41d551aa205ad02eaeb9ebfeab81242409989"
  file: "contracts/bridge.sol"
  line: 46
  has: "return hotwallet == signer;"
  says: "the recovered address must equal the fixed hotwallet"
  for:
  - evidence-1
  - what
- id: "approved"
  call: "0xa6829bb72b66df93d5a1059123b10ff35a7bcbb4"
  fn: "isApprovedForAll(address,address)(bool)"
  args: ["0xf2054f0361efb713047ab7bb748fcf049abe3a55", "0x74b41d551aa205ad02eaeb9ebfeab81242409989"]
  is: true
  says: "the hotwallet has approved the bridge to move its ONFT tokens"
  for:
  - evidence-2
  - justification
  - action
- id: "signer-onft"
  call: "0xa6829bb72b66df93d5a1059123b10ff35a7bcbb4"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf2054f0361efb713047ab7bb748fcf049abe3a55"]
  is: 0
  says: "0xf2054f03 holds 0 tokens at the block"
  for:
  - evidence-2
- id: "from-hotwallet"
  source: "0x74b41d551aa205ad02eaeb9ebfeab81242409989"
  file: "contracts/bridge.sol"
  line: 101
  has: "IERC721(contr).transferFrom(hotwallet, receiver, tokenID);"
  says: "the withdrawal transfers the token from the hotwallet to the caller"
  for:
  - evidence-2
  - what
- id: "no-set-signer"
  selector: "0x74b41d551aa205ad02eaeb9ebfeab81242409989"
  fn: "setSigner(address)"
  absent: true
  says: "no function sets a signer"
  for:
  - justification
  - action
- id: "no-upgrade"
  selector: "0x74b41d551aa205ad02eaeb9ebfeab81242409989"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: checkSignature recovers with ecrecover (line 43) against the constant hotwallet (lines 15, 46); no setter or upgrade; the hotwallet approves the bridge and holds 0 ONFT"
  claims: "5eb2e35abbf09f5d77c840a9b7a013d5bc24bde16086bebf33c176ea94c64bd7"
related:
- bridgecontract-74b41d55-fixed-signer
---

## What happens

This bridge hands out ONFT tokens from a hot wallet to anyone with that wallet's signature. The key is fixed in the code. A quantum attacker who derives it can sign itself every NFT the hot wallet holds, now or later.

## Evidence

- [BridgeContract source](https://etherscan.io/address/0x74b41d551aa205ad02eaeb9ebfeab81242409989#code) recovers each withdrawal signature with ecrecover, rejects an empty answer, and requires the constant hotwallet.
- The hot wallet [approves the bridge](https://etherscan.io/address/0x74b41d551aa205ad02eaeb9ebfeab81242409989) to move its NFTs, and holds none at the block.

## Reviewer notes

### Mechanism

checkSignature (contracts/bridge.sol 33-47) requires the timestamp to be at or after the current block time, hashes CONTRACT_VERSION 3, the timestamp, msg.sender, the request ID and the token ID, recovers the signer with ecrecover (line 43), rejects a zero answer (line 44), and returns true only when the signer equals the constant hotwallet 0xF2054f0361EFB713047ab7bB748FCF049AbE3A55 (line 15). withdraw (106-117) and lazyWithdraw (119-130) require checkSignature and move the token from the hotwallet to the caller through the ONFT contract 0xa6829Bb72b66df93D5a1059123b10ff35A7bcbb4 (lines 101, 129). The hotwallet is a constant; the address is not a proxy and no function sets it or upgrades the code. The census records 1 caller and 2 recoveries, the last at block 13,831,362 (2022); nothing pauses or closes the bridge. Rated MEDIUM (exposure rubric, step 3): the hot wallet can cancel its approval and a new deployment replaces the contract.

### Checks

- eth_getCode at block 26,700,000: 7,346 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x74b41d551aa205ad02eaeb9ebfeab81242409989: verified, name BridgeContract
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
