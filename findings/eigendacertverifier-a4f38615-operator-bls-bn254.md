---
id: eigendacertverifier-a4f38615-operator-bls-bn254
format: 2
title: "EigenDA V3 certificate verifier trusts BN254 quorums quantum can forge"
status: confirmed
severity: MEDIUM
justification: "A forged operator quorum passes any certificate; the verifier is fixed, so its users must move to a new one."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b"
  name: "EigenDACertVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b#code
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
action: "Deploy a verifier that checks post-quantum operator certificates, and have the inboxes and nodes that use this one move to it."
evidence_level: source
checks:
- id: version
  source: '0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b'
  file: "src/integrations/cert/EigenDACertVerifier.sol"
  line: 44
  has: "uint8 internal constant MAJOR_VERSION = 3;"
  says: "it verifies version 3 certificates"
  for:
  - what
- id: entry
  source: '0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b'
  file: "src/integrations/cert/EigenDACertVerifier.sol"
  line: 102
  has: "function checkDACert(bytes calldata abiEncodedCert) external view returns (uint8) {"
  says: "checkDACert is a view open to any caller"
  for:
  - what
  - evidence-1
- id: entry-reverts
  source: '0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b'
  file: "src/integrations/cert/EigenDACertVerifier.sol"
  line: 149
  has: "function checkDACertReverts(CT.EigenDACertV3 calldata daCert) external view {"
  says: "checkDACertReverts, which an inbox calls, is a view open to any caller"
  for:
  - notes
- id: call
  source: '0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b'
  file: "src/integrations/cert/libraries/EigenDACertVerificationLib.sol"
  line: 214
  has: "signatureVerifier.checkSignatures("
  says: "the certificate check calls the signature verifier's checkSignatures"
  for:
  - what
  - evidence-1
- id: fixed
  source: '0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b'
  file: "src/integrations/cert/EigenDACertVerifier.sol"
  line: 31
  has: "IEigenDASignatureVerifier internal immutable _eigenDASignatureVerifier;"
  says: "the signature verifier is immutable"
  for:
  - evidence-2
  - justification
  - action
- id: sigver
  call: '0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b'
  fn: "eigenDASignatureVerifier()(address)"
  is: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  says: "the signature verifier is EigenDA's ServiceManager, whose BN254 check is carded"
  for:
  - what
  - evidence-2
- id: sm-impl
  storage: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ae448d008b6f69033afda361b46b36c472b6fee0'
  says: "the ServiceManager runs the implementation 0xae448d00 at the block"
  for:
  - notes
- id: sm-pairing
  source: '0xae448d008b6f69033afda361b46b36c472b6fee0'
  file: "lib/eigenlayer-middleware/src/BLSSignatureChecker.sol"
  line: 327
  has: "(pairingSuccessful, siganatureIsValid) = BN254.safePairing("
  says: "the ServiceManager's checkSignatures verifies the aggregate BLS signature with a BN254 pairing"
  for:
  - what
  - justification
  - notes
- id: reader
  storage: '0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2'
  slot: '0x0'
  is: '0x00000000000000000000a4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b0001'
  says: "BunnyInbox 0x02b8d132 stores this verifier in slot 0 (with the initializer bytes)"
  for:
  - what
  - notes
- id: reader-call
  source: '0x59888ea06a54bdc7d495c24513ed5b7a58ed7804'
  file: "src/integrations/cert/BunnyInbox.sol"
  line: 56
  has: "verifier.checkDACertReverts(cert);"
  says: "BunnyInbox reverts unless this verifier accepts the certificate"
  for:
  - what
  - notes
- id: reader-named
  call: '0x1ed92e1bc9a2735216540eddd0191144681cb77e'
  fn: "batchInbox()(address)"
  is: '0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2'
  says: "an OP-stack SystemConfig, 0x1ed92e1b, names BunnyInbox as its chain's batch inbox"
  for:
  - what
  - notes
- id: reader-tx
  tx: '0xe0ae71daff334f52d396338ef976d0e7796ffdfcdaf2df1c1ac029b21c3939cc'
  to: '0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2'
  ok: true
  says: "a certificate sent to BunnyInbox in block 24,875,098 passed this verifier"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2637f-bfbf-75eb-9095-b6567ece5eb0, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkDACert calls checkSignatures (EigenDACertVerificationLib.sol 214) on the immutable ServiceManager 0x870679e1, which runs BN254.safePairing; BunnyInbox slot 0 holds this verifier"
  claims: "7fe410cb232870ec34df9569586ed83a37e7cee8d2bac92b8e001cccecf22664"
related: []
---

## What happens

This verifier checks EigenDA V3 data certificates: it calls EigenDA's ServiceManager to check the operators' aggregate BLS signature on BN254. Whoever derives the operator keys signs a certificate for data nobody stores, and it passes. BunnyInbox, a rollup's batch inbox, reverts unless it accepts.

## Evidence

- [checkDACert](https://etherscan.io/address/0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b#code) checks the certificate's quorum with signatureVerifier.checkSignatures.
- Its [signature verifier](https://etherscan.io/address/0x870679e138bcdf293b7ff14dd44b70fc97e12fc0#code) is EigenDA's ServiceManager, fixed in this contract.

## Reviewer notes

### Mechanism

checkDACert (EigenDACertVerifier.sol line 102) and checkDACertReverts (line 149) decode a V3 certificate and run EigenDACertVerificationLib.checkDACertV2, which calls checkSignatures on the immutable signature verifier (line 214). That verifier is EigenDA's ServiceManager 0x870679e1 (implementation 0xae448d00), which verifies the aggregate signature with BN254.safePairing (BLSSignatureChecker.sol line 327) against the operators' registered keys; its own card covers that check. This contract has no owner and no setter: its thresholds and required quorums are set in the constructor.

### Checks

- Path state: open. Both entry points are views with no guard, and nothing here can pause or change them.
- Readers on Ethereum: BunnyInbox 0x02b8d132 stores this verifier and reverts unless it accepts (BunnyInbox.sol line 56); SystemConfig 0x1ed92e1b names that inbox as its chain's batch inbox. The inbox is idle: the latest transaction to it that Etherscan lists is 0xe0ae71da, in block 24,875,098, where the finder's traces also end (12,592 calls by the inbox in the 200,000 blocks before; read from XATU, not a check). A node that asks this verifier by eth_call leaves no trace on chain, so its other readers cannot be listed.
- Fix: nothing here can be changed; a user replaces it by pointing its own contract or node at another verifier.
- eth_getCode at block 26,590,000: 11,046 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b: verified, name EigenDACertVerifier
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1693: MEDIUM kept (fixed code; its users must move). The reader on Ethereum read (BunnyInbox, named by a SystemConfig), its path state corrected from live to open and idle since block 24,875,098, and the ServiceManager's pairing check cited.
