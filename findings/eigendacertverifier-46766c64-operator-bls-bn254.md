---
id: eigendacertverifier-46766c64-operator-bls-bn254
format: 2
title: "Second EigenDA V3 certificate verifier trusts BN254 quorums quantum can forge"
status: confirmed
severity: MEDIUM
justification: "A forged operator quorum passes any certificate; the verifier is fixed, so its users must move to a new one."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x46766c6426ef4d3092f73f72660a8b7b510e6846"
  name: "EigenDACertVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x46766c6426ef4d3092f73f72660a8b7b510e6846#code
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
action: "Verify a post-quantum aggregate certificate instead of the BN254 quorum check, through an upgrade or a new deployment."
evidence_level: source
checks:
- id: call
  source: '0x46766c6426ef4d3092f73f72660a8b7b510e6846'
  file: "src/integrations/cert/libraries/EigenDACertVerificationLib.sol"
  line: 202
  has: "signatureVerifier.checkSignatures("
  says: "the certificate check calls the signature verifier's checkSignatures"
  for:
  - what
  - evidence-1
- id: fixed
  source: '0x46766c6426ef4d3092f73f72660a8b7b510e6846'
  file: "src/integrations/cert/EigenDACertVerifier.sol"
  line: 34
  has: "IEigenDASignatureVerifier internal immutable _eigenDASignatureVerifier;"
  says: "the signature verifier is immutable"
  for:
  - evidence-2
  - justification
  - action
- id: sigver
  call: '0x46766c6426ef4d3092f73f72660a8b7b510e6846'
  fn: "eigenDASignatureVerifier()(address)"
  is: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  says: "the signature verifier is EigenDA's ServiceManager"
  for:
  - what
  - evidence-2
- id: router
  call: '0x1be7258230250bc6a4548f8d59d576a87d216c12'
  fn: "getCertVerifierAt(uint32)(address)"
  args:
  - 24000000
  is: '0x46766c6426ef4d3092f73f72660a8b7b510e6846'
  says: "the router 0x1be72582 sends a certificate with reference block 24,000,000 to this verifier"
  for:
  - notes
- id: router-from
  call: '0x1be7258230250bc6a4548f8d59d576a87d216c12'
  fn: "certVerifierABNs(uint256)(uint32)"
  args:
  - 1
  is: 23786550
  says: "the router's second verifier, this one, starts at reference block 23,786,550"
  for:
  - notes
- id: router-to
  call: '0x1be7258230250bc6a4548f8d59d576a87d216c12'
  fn: "certVerifierABNs(uint256)(uint32)"
  args:
  - 2
  is: 25575801
  says: "its third verifier starts at reference block 25,575,801"
  for:
  - notes
- id: router-now
  call: '0x1be7258230250bc6a4548f8d59d576a87d216c12'
  fn: "getCertVerifierAt(uint32)(address)"
  args:
  - 26589999
  is: '0xd2e690d08db56fb648b1340457281ede7b6f53fe'
  says: "a certificate with reference block 26,589,999 goes to 0xd2e690d0, not here"
  for:
  - notes
- id: router-owner
  call: '0x1be7258230250bc6a4548f8d59d576a87d216c12'
  fn: "owner()(address)"
  is: '0x002721b4790d97dc140a049936aa710152ba92d5'
  says: "the router's owner, who adds verifiers"
  for:
  - notes
- id: inbox-1
  storage: '0x35b419ee9e5624d5f8cda03be90f98ede179d4f2'
  slot: '0x0'
  is: '0x0000000000000000000046766c6426ef4d3092f73f72660a8b7b510e68460001'
  says: "the proxy 0x35b419ee stores this verifier in slot 0 (with the initializer bytes)"
  for:
  - what
  - notes
- id: inbox-2
  storage: '0x62f3fc01251e552dcdca7978bd21985dc6300a55'
  slot: '0x0'
  is: '0x0000000000000000000046766c6426ef4d3092f73f72660a8b7b510e68460001'
  says: "the proxy 0x62f3fc01 stores this verifier in slot 0 (with the initializer bytes)"
  for:
  - what
  - notes
- id: inbox-1-tx
  tx: '0x3dba799017fc711e5914af9b1b77d5ed2012e4fa295c44b08e64cde70b2688d8'
  to: '0x35b419ee9e5624d5f8cda03be90f98ede179d4f2'
  ok: true
  says: "a certificate sent to 0x35b419ee in block 24,388,784 succeeded"
  for:
  - notes
- id: inbox-2-tx
  tx: '0x798e61e1c256b814de77c8d0326de8c6baa5b865dc30e7065501e6a3ec6f0cdb'
  to: '0x62f3fc01251e552dcdca7978bd21985dc6300a55'
  ok: true
  says: "a certificate sent to 0x62f3fc01 in block 24,388,792 succeeded"
  for:
  - notes
- id: sender-then
  nonce: '0xafb4d0f52abbdc30656631e80da05542a55dc11b'
  at: 24388803
  is: 13
  says: "the sender of both inboxes' certificates had sent 13 transactions by block 24,388,803"
  for:
  - notes
- id: sender-now
  nonce: '0xafb4d0f52abbdc30656631e80da05542a55dc11b'
  is: 13
  says: "and has sent none since"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2645f-2401-722b-a029-592ec40ef8ff, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignatures on the immutable verifier (EigenDACertVerificationLib.sol 202) is EigenDA's ServiceManager; both proxies hold this verifier in slot 0 and their cited calls ran BN254 precompiles"
  claims: "83a2c304cd4162a8e5f965b79f91d96c4b61bb95724feb9ac3e0b57b5692d958"
related: []
---

## What happens

This verifier checks EigenDA V3 data certificates: it calls EigenDA's ServiceManager to check the operators' aggregate BLS signature on BN254. Whoever derives the operator keys signs a certificate for data nobody stores, and it passes. Two idle proxies store it; a router sends it older certificates.

## Evidence

- [checkDACert](https://etherscan.io/address/0x46766c6426ef4d3092f73f72660a8b7b510e6846#code) checks the certificate's quorum with signatureVerifier.checkSignatures.
- Its [signature verifier](https://etherscan.io/address/0x870679e138bcdf293b7ff14dd44b70fc97e12fc0#code) is EigenDA's ServiceManager, fixed in this contract.

## Reviewer notes

### Mechanism

checkDACert decodes a V3 certificate and runs EigenDACertVerificationLib, which calls checkSignatures on the immutable signature verifier (line 202), EigenDA's ServiceManager 0x870679e1, whose pairing check is its own card. A router, 0x1be72582 (verified as EigenDACertVerifierRouter behind a proxy), picks a verifier by the certificate's reference block: this one from block 23,786,550 to 25,575,800, and 0xd2e690d0 from 25,575,801.

### Checks

- Path state: open. A view with no guard; nothing here can be changed. Through the router it is reached only by a certificate whose reference block is in the range above, which ended about a million blocks before the card's block.
- Readers on Ethereum: two transparent proxies with one admin, 0x35b419ee9e5624d5f8cda03be90f98ede179d4f2 and 0x62f3fc01251e552dcdca7978bd21985dc6300a55, store this verifier in slot 0 as BunnyInbox stores its own. Both take transactions from one sender, 0xafb4d0f5 (read with eth_getTransactionByHash), and called checkDACertReverts (0x1e5de2ab) here; XATU's traces for blocks 24,388,000 to 24,388,999 list their four calls. That sender sent 13 transactions in all, none after block 24,388,803, so both are idle. Neither holds ETH; their implementations are not verified, and neither has a card. A node that asks this verifier by eth_call leaves no trace on chain, so its other readers cannot be listed.
- A user replaces it by pointing its own contract at another verifier.
- eth_getCode at block 26,590,000: 9,897 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x46766c6426ef4d3092f73f72660a8b7b510e6846: verified, name EigenDACertVerifier
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1693: stays a candidate. The source and the signature verifier re-read; the router that reaches it and its range of reference blocks read; the question narrowed to the two callers' full addresses and to old reference blocks.
- 2026-12-11: checked on #1840: confirmed at MEDIUM (fixed code; its users must move). The two calling proxies' full addresses read from XATU: idle proxies that store this verifier.
