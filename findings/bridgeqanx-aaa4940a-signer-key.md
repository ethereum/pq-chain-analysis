---
id: bridgeqanx-aaa4940a-signer-key
format: 2
title: "QANX bridge pays on a forgeable signature up to its signer's limit"
status: confirmed
severity: LOW
justification: "The signer's limit is 580,000 of the smallest unit, so forged signatures release next to nothing."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  name: "BridgeQANX"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaaa4940aa878d932d3482bf1de332e1d50c15aaa#code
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
action: "Deploy a bridge that checks a post-quantum signature and pay the QANX to it."
evidence_level: source
checks:
- id: "recover"
  source: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  file: "BridgeQANX.sol"
  line: 44
  has: "return amount < signers[ecrecover(txid, v, r, s)];"
  says: "verifySignature recovers the signer with ecrecover and compares it with the stored signer limit"
  for: [evidence-1, what, justification, action, notes]
- id: "withdraw"
  source: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  file: "BridgeQANX.sol"
  line: 81
  has: "require(verifySignature(txid, signature, amount), \"ERR_SIG\");"
  says: "bridgeWithdraw requires verifySignature to pass before it transfers"
  for: [evidence-1, what, notes]
- id: "payout"
  source: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  file: "BridgeQANX.sol"
  line: 88
  has: "require(_qanx.transfer(beneficiary, amount - fee), \"ERR_TXN\");"
  says: "bridgeWithdraw transfers QANX to the beneficiary after the check"
  for: [what]
- id: "signer-limit"
  storage: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  slot: "0x5261b3be18c0f5561f631648756d030cffb29dd5aea0ed6b3ceb58bcdae99203"
  is: "580000"
  says: "the signer entry for 0x68e8198d5b3b3639372358542b92eb997c5c314a is 580,000 at the block"
  for: [evidence-2, what, justification, action, notes]
- id: "setter-guard"
  source: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  file: "BridgeQANX.sol"
  line: 22
  has: "require(signer != address(0) && signers[msg.sender] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);"
  says: "setSigner requires the caller's own signer limit to be the maximum uint256"
  for: [evidence-2, what, justification, notes]
- id: "setter-reverts"
  call: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  fn: "setSigner(address,uint256)"
  args: ["0x0000000000000000000000000000000000000001", "1"]
  from: "0x68e8198d5b3b3639372358542b92eb997c5c314a"
  reverts: true
  says: "setSigner called from the signer account reverts at the block"
  for: [evidence-2, what, justification, notes]
- id: "setsig-1"
  tx: "0x6edde45ee1d94baeb2805ffe4ec30cbbd1b91f8307b157e944fb2d017874d809"
  to: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  ok: true
  says: "the deployer's setSigner gave 0xa08e4106 a limit of 5,000,000 QANX in block 13,521,534"
  for: [notes]
- id: "setsig-2"
  tx: "0x61d16a2db8e7169b9c013400c4231ca148eba0608cc482d75afb26fe248a3fee"
  to: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  ok: true
  says: "the deployer's setSigner set 0xa08e4106's limit to zero in block 14,800,942"
  for: [notes]
- id: "setsig-3"
  tx: "0x503ad522dd786f60002abfe76853e33505332374f8df922134416e23dc4479f8"
  to: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  ok: true
  says: "the deployer's setSigner set its own limit to 580,000 in block 15,732,205"
  for: [notes, justification]
- id: "a08e-zero"
  storage: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  slot: "0x332e7475efdedcb30973e8b77495336e23550d2d10684760ed8fb90efffe343f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "0xa08e4106's limit is zero at the block"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (27-44) accepts amount < signers[ecrecover]; the deployer's three setSigner calls left 0xa08e4106 at zero and itself at 580,000 wei, so forged signatures release next to nothing"
  claims: "8a6620bbaadb7a2c04b90edd43da8a27227fbb6219bbf2446aabd115138e2f61"
related:
- bridgeqanx-aaa4940a-fixed-signer
---

## What happens

This bridge holds 584,440 QANX and pays a withdrawal that a listed signer signed with ECDSA, below that signer's limit. The one signer read here is limited to less than a trillionth of a token. A quantum attacker who derives that key can take no more than that at a time.

## Evidence

- [verifySignature](https://etherscan.io/address/0xaaa4940aa878d932d3482bf1de332e1d50c15aaa#code) recovers the signer with ecrecover and accepts it when the amount is below its stored limit; the code never asks the signer.
- [setSigner](https://etherscan.io/address/0xaaa4940aa878d932d3482bf1de332e1d50c15aaa#code) requires the caller's own limit to be the maximum; signer 0x68E8…314a is limited to 580,000 wei, so its call reverts.

## Reviewer notes

### Mechanism

bridgeWithdraw (BridgeQANX.sol 75) hashes the caller, the chains, a nonce, the beneficiary and the amount; verifySignature (27-44) returns amount < signers[ecrecover(...)]. setSigner needs a caller whose own limit is the maximum; the constructor gave it to the deployer, 0x68e8198d, and its three setSigner calls followed: 0xa08e4106 got 5,000,000 QANX, later zero, and the deployer then cut its own limit to 580,000, giving up the maximum. The two have limits of 580,000 and zero, and setSigner reverts from both. Rated LOW (exposure rubric): what the check can release is negligible.

### Checks

- eth_getCode at block 26,700,000: 4,675 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xaaa4940aa878d932d3482bf1de332e1d50c15aaa: verified, name BridgeQANX
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a larger withdrawal on this key: the amount must be below its limit.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): the deployer's three setSigner calls are now checks, and both signers they named hold at most 580,000 of the smallest unit; LOW stands.
