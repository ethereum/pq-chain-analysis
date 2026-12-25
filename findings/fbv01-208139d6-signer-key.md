---
id: fbv01-208139d6-signer-key
format: 2
title: "CCTP bridge accepts fee quotes signed with one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged quote only changes the fee on the sender's own transfer; the admin can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x208139d6481419e4454782fe9cb118ba67812f14"
  name: "FBV01"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x208139d6481419e4454782fe9cb118ba67812f14#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7d775ad4771cc2c6a760f9373a35e93ea149d02d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature on fee quotes in the next version of this contract."
evidence_level: source
checks:
- id: "sig-bridge"
  source: "0x208139d6481419e4454782fe9cb118ba67812f14"
  file: "contracts/ParseCctpBridge.sol"
  line: 348
  has: "if (l.hash.toEthSignedMessageHash().recover(signature) != operator) revert InvalidSignature();"
  says: "bridge recovers the quote signer with ECDSA and reverts unless it is the operator"
  for:
  - evidence-1
  - what
- id: "sig-auth"
  source: "0x208139d6481419e4454782fe9cb118ba67812f14"
  file: "contracts/ParseCctpBridge.sol"
  line: 511
  has: "if (l.hash.toEthSignedMessageHash().recover(operatorSignature) != operator) revert InvalidSignature();"
  says: "bridgeWithAuth recovers the quote signer with ECDSA and reverts unless it is the operator"
  for:
  - evidence-1
  - what
- id: "operator"
  call: "0x208139d6481419e4454782fe9cb118ba67812f14"
  fn: "operator()(address)"
  is: "0x7d775ad4771cc2c6a760f9373a35e93ea149d02d"
  says: "the stored operator is 0x7d77…d02d"
  for:
  - evidence-2
  - what
- id: "admin"
  call: "0x208139d6481419e4454782fe9cb118ba67812f14"
  fn: "admin()(address)"
  is: "0x7d775ad4771cc2c6a760f9373a35e93ea149d02d"
  says: "the admin is the same account 0x7d77…d02d"
  for:
  - evidence-2
  - justification
  - action
- id: "paused"
  call: "0x208139d6481419e4454782fe9cb118ba67812f14"
  fn: "paused()(bool)"
  is: "true"
  says: "the bridge is paused at the block"
  for:
  - evidence-2
  - what
- id: "onlyadmin"
  source: "0x208139d6481419e4454782fe9cb118ba67812f14"
  file: "contracts/ParseCctpBridge.sol"
  line: 269
  has: "if (msg.sender != admin) revert NotAdmin();"
  says: "admin functions check only the caller, with no signature"
  for:
  - evidence-2
- id: "setter"
  source: "0x208139d6481419e4454782fe9cb118ba67812f14"
  file: "contracts/ParseCctpBridge.sol"
  lines: [773, 777]
  has: "operator = _operator;"
  says: "the admin's setOperator replaces the operator"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The operator's signature only prices the sender's own transfer and releases nothing; the bridge is paused and the admin can replace the key; LOW holds."
  claims: "680bc7e466e8ab2dc884ded3fc5c4dce81b4a236c11e10ede04e1404e7921221"
related:
- fbv01-208139d6-rotate-signer-before-migrating
---

## What happens

This USDC bridge takes a transfer only with a fee quote that one stored key has signed with ECDSA. A quantum attacker who derives that key can quote itself a lower fee. The signature releases nothing. The bridge is paused at the block.

## Evidence

- [bridge and bridgeWithAuth](https://etherscan.io/address/0x208139d6481419e4454782fe9cb118ba67812f14#code) recover the quote signature with ECDSA and revert unless it is the stored operator.
- [setOperator](https://etherscan.io/address/0x208139d6481419e4454782fe9cb118ba67812f14#code) lets the admin replace the operator; both roles are 0x7d77…d02d and the bridge is paused.

## Reviewer notes

### Mechanism

bridge (ParseCctpBridge.sol, line 348) and bridgeWithAuth (line 511) hash the quote with chain id and this address, apply the eth_sign prefix, recover the signer with OpenZeppelin ECDSA.recover and revert InvalidSignature unless it equals the stored operator. unpause (lines 818-820) and setOperator (lines 773-777) are onlyAdmin, a msg.sender check (line 269). operator, admin and pauser are all 0x7d77…d02d, an account without code with nonce 90, so it can unpause and can replace the operator, even after its own account takes code, because the admin acts by a direct call. bridge pulls the user's USDC with transferFrom (line 406); bridgeWithAuth pulls it with USDC's receiveWithAuthorization (line 574). The operator's own nonce bitmap word 0 is 192, so two quotes for that address have been used. Rated LOW (exposure rubric): the check guards only a fee quote on the sender's own transfer.

### Checks

- eth_getCode at block 26,700,000: 11,835 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0x7d775ad4771cc2c6a760f9373a35e93ea149d02d
- Etherscan for 0x208139d6481419e4454782fe9cb118ba67812f14: verified, name FBV01
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5272), as a reader of the finder's family while no reader of another family was free (the owners, 2026-12-09); the rating holds under R1/R2 (the owner, 2026-12-25).
