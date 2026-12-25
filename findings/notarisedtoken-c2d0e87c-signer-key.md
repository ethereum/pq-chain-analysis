---
id: notarisedtoken-c2d0e87c-signer-key
format: 2
title: "Token sponsors relayed calls on one key's forgeable signature"
status: confirmed
severity: LOW
justification: "A forged approval only spends the relay deposit; the admin can replace the key by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc2d0e87ca97506e0894cab3af3d72fbce485ad36"
  name: "NotarisedToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc2d0e87ca97506e0894cab3af3d72fbce485ad36#code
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
impact: liveness
action: "Stop funding relayed calls, or check their approval with a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0xc2d0e87ca97506e0894cab3af3d72fbce485ad36"
  file: "NotarisedToken.sol"
  line: 2585
  has: "if (keccak256(blob).toEthSignedMessageHash().recover(approvalData) == _trustedSigner) {"
  says: "acceptRelayedCall recovers a signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "no-1271-legacy"
  bytecode: "0xc2d0e87ca97506e0894cab3af3d72fbce485ad36"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what]
- id: "setter"
  source: "0xc2d0e87ca97506e0894cab3af3d72fbce485ad36"
  file: "NotarisedToken.sol"
  line: 2678
  has: "function setTrustedSigner"
  says: "setTrustedSigner changes the signer"
  for: [evidence-2, what, justification, notes]
- id: "hub"
  call: "0xc2d0e87ca97506e0894cab3af3d72fbce485ad36"
  fn: "getHubAddr()(address)"
  is: "0xd216153c06e857cd7f72665e0af1d7d82172f494"
  says: "the token uses the Gas Station Network relay hub at 0xd216153c"
  for: [what, notes]
- id: "hub-sender-sig"
  source: "0xd216153c06e857cd7f72665e0af1d7d82172f494"
  file: "RelayHub.sol"
  line: 1520
  has: "if (hashedMessage.toEthSignedMessageHash().recover(signature) != from) {"
  says: "the hub relays a call only when its sender signed it, so an approval cannot act for a holder"
  for: [what, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: acceptRelayedCall approves on _trustedSigner's ECDSA signature; the hub it uses relays only calls their sender signed (RelayHub 1520), so only the deposit is spent"
  claims: "2ff6e2960e68e8e13f00af0eb36c7da4d1f202663e30b1ddde4878e94eafb79f"
related:
- notarisedtoken-c2d0e87c-rotate-signer-before-migrating
---

## What happens

This token lets the Gas Station Network relay a holder's call at the contract's cost when one stored key signed it with ECDSA. A quantum attacker who derives that key can have its own calls sponsored. Holders' tokens aren't exposed.

## Evidence

- [acceptRelayedCall](https://etherscan.io/address/0xc2d0e87ca97506e0894cab3af3d72fbce485ad36#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0xc2d0e87ca97506e0894cab3af3d72fbce485ad36#code) changes the signer.

## Reviewer notes

### Mechanism

acceptRelayedCall (NotarisedToken.sol 2557) recovers the signer of the relay request with ECDSA (2585) and approves it when it is _trustedSigner. The relay hub itself checks that the sender signed the call, so a forged approval can't act for a holder; it only draws on the contract's deposit at the hub. setTrustedSigner (2678) is the admin's. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 14,096 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xc2d0e87ca97506e0894cab3af3d72fbce485ad36: verified, name NotarisedToken
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: acting for another holder: the hub checks the sender's own signature.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): the hub's own sender check is now backed; a forged approval only spends the relay deposit; LOW stands.
