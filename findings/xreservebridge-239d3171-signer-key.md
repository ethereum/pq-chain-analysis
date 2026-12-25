---
id: xreservebridge-239d3171-signer-key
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
  address: "0x239d317147afcd4ac7ea2131d35bd1b444e15a0e"
  name: "XReserveBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x239d317147afcd4ac7ea2131d35bd1b444e15a0e#code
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
  source: "0x239d317147afcd4ac7ea2131d35bd1b444e15a0e"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 77
  has: "if (_signerAddress != ECDSA.recover(hash, signature)) {"
  says: "fundsInXReserve recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x239d317147afcd4ac7ea2131d35bd1b444e15a0e"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 149
  has: "function setSignerAddress"
  says: "setSignerAddress changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x239d317147afcd4ac7ea2131d35bd1b444e15a0e"
  fn: "getSignerAddress()(address)"
  is: "0xad938b235df9db4aad9963f84b451d834a871153"
  says: "The signer it keeps in storage is 0xad938b235df9db4aad9963f84b451d834a871153 at the block"
  for:
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x239d317147afcd4ac7ea2131d35bd1b444e15a0e"
  fn: "owner()(address)"
  is: "0xad938b235df9db4aad9963f84b451d834a871153"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "signer-code"
  code: "0xad938b235df9db4aad9963f84b451d834a871153"
  is: "empty"
  says: "the signer's account has no code: an ECDSA key controls it"
  for:
  - notes
- id: "unpaused"
  call: "0x239d317147afcd4ac7ea2131d35bd1b444e15a0e"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
- id: "pause-guard"
  source: "0x239d317147afcd4ac7ea2131d35bd1b444e15a0e"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 68
  has: "external whenNotPaused {"
  says: "fundsInXReserve runs only while the bridge is not paused"
  for:
  - notes
- id: "own-funds"
  source: "0x239d317147afcd4ac7ea2131d35bd1b444e15a0e"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 85
  has: "IERC20(params.token).safeTransferFrom(msg.sender, address(this), params.amount);"
  says: "the deposit pulls the caller's own tokens"
  for:
  - justification
- id: "only-out"
  source: "0x239d317147afcd4ac7ea2131d35bd1b444e15a0e"
  file: "ethereum/contracts/XReserveBridge.sol"
  lines: [180, 183]
  has: "IERC20(token).safeTransfer(msg.sender, amount);"
  says: "commission leaves only to the commission collector, with no signature"
  for:
  - justification
  - notes
- id: "owner-live"
  nonce: "0xad938b235df9db4aad9963f84b451d834a871153"
  min: 180
  says: "the owner account, which is also the signer, has sent 180 transactions"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fundsInXReserve requires the stored codeless signer and pulls only the caller's tokens; not paused; commission leaves only to the collector"
  claims: "3177d20271c19b803c03b5c0d4e62e312c32cb4fa457d8f4d04042d81e8242fa"
related:
- xreservebridge-239d3171-rotate-signer-before-migrating
---

## What happens

This contract sends a user's USDC on to another chain, and takes the deposit only when one stored key has signed its terms with ECDSA. A quantum attacker who derives that key can set the terms, such as the fee, of its own deposit. It can't take others' funds.

## Evidence

- [fundsInXReserve](https://etherscan.io/address/0x239d317147afcd4ac7ea2131d35bd1b444e15a0e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setSignerAddress](https://etherscan.io/address/0x239d317147afcd4ac7ea2131d35bd1b444e15a0e#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

fundsInXReserve (ethereum/contracts/XReserveBridge.sol, line 65) recovers a signer on line 77 and tests it on line 77 against the signer it keeps in storage (getSignerAddress() returns 0xad938b235df9db4aad9963f84b451d834a871153). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (ethereum/contracts/XReserveBridge.sol, line 149) writes it. Rated LOW (exposure rubric): the signature only sets the terms of the sender's own deposit. The path is live at the block: the bridge is not paused, and its other guards are the deadline, a nonce used once and a commission below the amount. The stored signer is the owner key itself, an account without code; tokens leave only as commission to the collector, with no signature.

### Checks

- eth_getCode at block 26,700,000: 5,988 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xad938b235df9db4aad9963f84b451d834a871153
- Sourcify for 0x239d317147afcd4ac7ea2131d35bd1b444e15a0e: verified, name XReserveBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the pause flag, the guards of fundsInXReserve and the owner read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and nothing held can be taken through the check).