---
id: xreservebridge-35fad474-signer-key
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
  address: "0x35fad4746a20229c8c833103643401df0c8121ca"
  name: "XReserveBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x35fad4746a20229c8c833103643401df0c8121ca#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x407de7fb7a42d6856ae16650be02036bb63fc16b"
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
- id: "ecdsa"
  source: "0x35fad4746a20229c8c833103643401df0c8121ca"
  file: "contracts/XReserveBridge.sol"
  line: 79
  has: "if (_signerAddress != ECDSA.recover(hash, signature)) {"
  says: "the deposit is refused unless the ECDSA-recovered address is the stored signer"
  for:
  - evidence-1
  - what
- id: "rotate"
  source: "0x35fad4746a20229c8c833103643401df0c8121ca"
  file: "contracts/XReserveBridge.sol"
  lines: [151, 154]
  has: "function setSignerAddress(address signerAddress_) external onlyOwner {"
  says: "the owner can replace the stored signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "owner"
  call: "0x35fad4746a20229c8c833103643401df0c8121ca"
  fn: "owner()(address)"
  is: "0x407de7fb7a42d6856ae16650be02036bb63fc16b"
  says: "the owner that can replace the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "transfer"
  source: "0x35fad4746a20229c8c833103643401df0c8121ca"
  file: "contracts/XReserveBridge.sol"
  lines: [87, 92]
  has: "IXReserve(_xReserveContract).depositToRemote("
  says: "the user's tokens are pulled and deposited to the xReserve contract after the signature check"
  for:
  - what
- id: "signer"
  call: "0x35fad4746a20229c8c833103643401df0c8121ca"
  fn: "getSignerAddress()(address)"
  is: "0x407de7fb7a42d6856ae16650be02036bb63fc16b"
  says: "the stored signer is the owner's account"
  for:
  - what
- id: "signer-code"
  code: "0x407de7fb7a42d6856ae16650be02036bb63fc16b"
  is: "empty"
  says: "the signer's account has no code: an ECDSA key controls it"
  for:
  - notes
- id: "unpaused"
  call: "0x35fad4746a20229c8c833103643401df0c8121ca"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
- id: "pause-guard"
  source: "0x35fad4746a20229c8c833103643401df0c8121ca"
  file: "contracts/XReserveBridge.sol"
  line: 70
  has: "external whenNotPaused {"
  says: "fundsInXReserve runs only while the bridge is not paused"
  for:
  - notes
- id: "own-funds"
  source: "0x35fad4746a20229c8c833103643401df0c8121ca"
  file: "contracts/XReserveBridge.sol"
  line: 87
  has: "IERC20(params.token).safeTransferFrom(msg.sender, address(this), params.amount);"
  says: "the deposit pulls the caller's own tokens"
  for:
  - justification
- id: "only-out"
  source: "0x35fad4746a20229c8c833103643401df0c8121ca"
  file: "contracts/XReserveBridge.sol"
  lines: [184, 187]
  has: "IERC20(token).safeTransfer(msg.sender, amount);"
  says: "commission leaves only to the commission collector, with no signature"
  for:
  - justification
  - notes
- id: "owner-live"
  nonce: "0x407de7fb7a42d6856ae16650be02036bb63fc16b"
  min: 483
  says: "the owner account, which is also the signer, has sent 483 transactions"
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
  claims: "07dbaeb5ca5d621f4be4a920c54e5adb2bbc40dc5203861b88065bb72e2f9bae"
related:
- xreservebridge-35fad474-rotate-signer-before-migrating
---

## What happens

This contract sends a user's USDC on to another chain, and takes the deposit only when one stored key has signed its terms with ECDSA. A quantum attacker who derives that key can set the terms, such as the fee, of its own deposit. It can't take others' funds.

## Evidence

- [fundsInXReserve](https://etherscan.io/address/0x35fad4746a20229c8c833103643401df0c8121ca#code) reverts unless the recovered address equals the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x35fad4746a20229c8c833103643401df0c8121ca#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

fundsInXReserve (XReserveBridge.sol, lines 67-112) hashes the deposit parameters with the sender, this address and the chain id (lines 114-137), recovers the signer with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile with all remaining gas, and reverts with InvalidSignature unless it equals _signerAddress (line 79). It then pulls the user's tokens, keeps the commission in _commissionPools and deposits the rest to the xReserve contract. setSignerAddress (lines 151-154) is onlyOwner. At the block the signer and the owner are both 0x407de7fb7a42d6856ae16650be02036bb63fc16b, an account without code and nonce 483. Rated LOW (exposure rubric): the signature only sets the terms of the sender's own deposit. The path is live at the block: the bridge is not paused, and its other guards are the deadline, a nonce used once and a commission below the amount. The stored signer is the owner key itself, an account without code; tokens leave only as commission to the collector, with no signature.

### Checks

- eth_getCode at block 26,700,000: 6,434 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x407de7fb7a42d6856ae16650be02036bb63fc16b
- Sourcify for 0x35fad4746a20229c8c833103643401df0c8121ca: verified, name XReserveBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the pause flag, the guards of fundsInXReserve and the owner read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and nothing held can be taken through the check).