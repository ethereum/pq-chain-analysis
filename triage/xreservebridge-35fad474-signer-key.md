---
id: xreservebridge-35fad474-signer-key
format: 2
title: "USDC bridge entry accepts deposits one ECDSA key has signed"
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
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

fundsInXReserve (XReserveBridge.sol, lines 67-112) hashes the deposit parameters with the sender, this address and the chain id (lines 114-137), recovers the signer with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile with all remaining gas, and reverts with InvalidSignature unless it equals _signerAddress (line 79). It then pulls the user's tokens, keeps the commission in _commissionPools and deposits the rest to the xReserve contract. setSignerAddress (lines 151-154) is onlyOwner. At the block the signer and the owner are both 0x407de7fb7a42d6856ae16650be02036bb63fc16b, an account without code and nonce 483. Rated LOW (exposure rubric): the signature only sets the terms of the sender's own deposit.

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
