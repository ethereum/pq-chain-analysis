---
id: xreservebridge-49ba5f69-signer-key
format: 2
title: "USDC bridge entry accepts deposits one ECDSA key has signed"
status: confirmed
severity: LOW
justification: "A forged signature only admits the sender's own deposit; the owner can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x49ba5f697e743b06df85c62b9ade3ce3f5de0a31"
  name: "XReserveBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x49ba5f697e743b06df85c62b9ade3ce3f5de0a31#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xad938b235df9db4aad9963f84b451d834a871153"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature in the next version of this contract."
evidence_level: source
checks:
- id: "recover"
  source: "0x49ba5f697e743b06df85c62b9ade3ce3f5de0a31"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 76
  has: "if (_signerAddress != ECDSA.recover(hash, signature)) {"
  says: "fundsInXReserve recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x49ba5f697e743b06df85c62b9ade3ce3f5de0a31"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 148
  has: "function setSignerAddress"
  says: "setSignerAddress changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x49ba5f697e743b06df85c62b9ade3ce3f5de0a31"
  fn: "getSignerAddress()(address)"
  is: "0xad938b235df9db4aad9963f84b451d834a871153"
  says: "The signer it keeps in storage is 0xad938b235df9db4aad9963f84b451d834a871153 at the block"
  for:
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x49ba5f697e743b06df85c62b9ade3ce3f5de0a31"
  fn: "owner()(address)"
  is: "0xad938b235df9db4aad9963f84b451d834a871153"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "not-paused"
  call: "0x49ba5f697e743b06df85c62b9ade3ce3f5de0a31"
  fn: "paused()(bool)"
  is: false
  says: "deposits are not paused"
  for:
  - what
  - notes
- id: "usdc-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x49ba5f697e743b06df85c62b9ade3ce3f5de0a31"]
  is: 15000
  says: "the USDC it holds at the block"
  for:
  - notes
- id: "owner-live"
  nonce: "0xad938b235df9db4aad9963f84b451d834a871153"
  min: 180
  says: "the owner, also the signer, has sent 180 transactions"
  for:
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: fundsInXReserve takes a deposit on one stored ECDSA key's signature over the sender's own terms; nothing can be taken through it and the live owner can replace the key: LOW fits."
  claims: "5541f778d83e46d10edb6a81bd3bd389b8002acfe97bf2a68ffd76c6442ce4f5"
related:
- xreservebridge-49ba5f69-rotate-signer-before-migrating
---

## What happens

This contract sends a user's USDC on to another chain, and takes the deposit only when one stored key has signed its terms with ECDSA. A quantum attacker who derives that key can set the terms, such as the fee, of its own deposit. It can't take others' funds.

## Evidence

- [fundsInXReserve](https://etherscan.io/address/0x49ba5f697e743b06df85c62b9ade3ce3f5de0a31#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setSignerAddress](https://etherscan.io/address/0x49ba5f697e743b06df85c62b9ade3ce3f5de0a31#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

fundsInXReserve (XReserveBridge.sol line 64, whenNotPaused) rejects a zero token or recipient, a commission not below the amount, a used nonce and a passed deadline, then requires ECDSA.recover of the eth_sign hash of the sender, this contract, the token, amount, commission, destination, fee, hook data, deadline, nonce, transaction id and chain id to equal _signerAddress (line 76). It then books the commission, pulls the amount from the sender and deposits the rest to xReserve. setSignerAddress (line 148, onlyOwner) replaces the signer; the signer and the owner are the same key, 0xad93...1153, with 180 transactions. It received tokens 20 times (Xatu transfers), from block 24,498,157 to 24,562,584, and holds 0.015 USDC of commission. Rated LOW (exposure rubric): the signature only sets the terms, such as the commission, of the sender's own deposit, and nothing can be taken through it.

### Checks

- eth_getCode at block 26,700,000: 5,236 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xad938b235df9db4aad9963f84b451d834a871153
- Sourcify for 0x49ba5f697e743b06df85c62b9ade3ce3f5de0a31: verified, name XReserveBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at LOW; rewrote the mechanism and added the pause, holding and owner checks.
