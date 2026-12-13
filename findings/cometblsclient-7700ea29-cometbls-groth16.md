---
id: cometblsclient-7700ea29-cometbls-groth16
format: 2
title: Union light client accepts headers a quantum attacker can forge
status: confirmed
severity: MEDIUM
justification: Groth16 on BN254 breaks with a quantum computer; Union's admin can fix it by upgrading the client,
  so MEDIUM.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7700ea295f62989d2c98721389a521c96fe3c4c0'
  name: CometblsClient
  project: union
  code: verified
  code_url: https://etherscan.io/address/0xf2b24b085080cef91f7bffdc6358fe054999e15f#code
  proxy_of: '0xf2b24b085080cef91f7bffdc6358fe054999e15f'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 1816
  whose: users
  basis: escrow
activity:
  txs_90d: 111
impact: funds-loss
action: Replace the Groth16/BN254 header proof with a hash-based proof over post-quantum validator signatures and
  upgrade the client.
evidence_level: source
checks:
- id: c1
  source: '0xf2b24b085080cef91f7bffdc6358fe054999e15f'
  file: contracts/clients/CometblsClient.sol
  line: 643
  has: return CometblsZKVerifier.verifyProof(
  says: internalVerifyZKP returns the result of the Groth16 verifier.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xf2b24b085080cef91f7bffdc6358fe054999e15f'
  file: contracts/lib/CometblsZKVerifier.sol
  line: 190
  has: function verifyProof(
  says: verifyProof is the Groth16 verifier on BN254.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0xf2b24b085080cef91f7bffdc6358fe054999e15f'
  file: libs/@openzeppelin-upgradeable/contracts/proxy/utils/UUPSUpgradeable.sol
  line: 92
  has: function upgradeToAndCall(address newImplementation, bytes memory data) public payable virtual onlyProxy
    {
  says: The client is UUPS upgradeable via upgradeToAndCall.
  for:
  - evidence-3
- id: inputs
  source: '0xf2b24b085080cef91f7bffdc6358fe054999e15f'
  file: contracts/clients/CometblsClient.sol
  has: header.appHash,
  line: 631
  says: The header's appHash is part of the proof's public input.
  for:
  - evidence-1
  - what
- id: pair
  source: '0xf2b24b085080cef91f7bffdc6358fe054999e15f'
  file: contracts/lib/CometblsZKVerifier.sol
  has: success := staticcall(gas(), PRECOMPILE_VERIFY, f, 0x300, f, 0x20)
  line: 237
  says: The Groth16 proof is checked with the BN254 pairing precompile.
  for:
  - evidence-2
  - what
- id: upg
  source: '0xf2b24b085080cef91f7bffdc6358fe054999e15f'
  file: contracts/clients/CometblsClient.sol
  has: internal override restricted {}
  line: 650
  says: Upgrades are authorized by the access manager.
  for:
  - action
  - evidence-3
  - justification
- id: client-reg
  call: '0xee4ea8d358473f0fcebf0329feed95d56e8c04d7'
  fn: clientRegistry(string)(address)
  args:
  - 'cometbls'
  is: '0x7700ea295f62989d2c98721389a521c96fe3c4c0'
  says: 'the IBC handler''s live cometbls client is this address'
  for:
  - notes
- id: zkgm-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fbe74a283f7954f10aa04c2edf55578811aeb03'
  is: '343281563321359793'
  says: 'WETH held by Union''s ZKGM app, in raw token units'
  for:
  - notes
- id: zkgm-lbtc
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fbe74a283f7954f10aa04c2edf55578811aeb03'
  is: '1858783'
  says: 'LBTC held by Union''s ZKGM app, in raw token units'
  for:
  - notes
- id: zkgm-u
  call: '0xba5ed44733953d79717f6269357c77718c8ba5ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fbe74a283f7954f10aa04c2edf55578811aeb03'
  is: '63898501161959769901712481'
  says: 'U held by Union''s ZKGM app, in raw token units; U is not in tools/tokens.json, so it prices as $0'
  for:
  - notes
- id: zkgm-unibtc
  call: '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fbe74a283f7954f10aa04c2edf55578811aeb03'
  is: '7447697'
  says: 'UNIBTC held by Union''s ZKGM app, in raw token units; UNIBTC is not in tools/tokens.json, so it prices as $0'
  for:
  - notes
- id: zkgm-pay
  source: '0x384932cb4bd2a41263713cef81b642d76eb7e5a2'
  file: contracts/apps/ucs/03-zkgm/TokenOrder.sol
  line: 87
  has: 'IERC20(quoteToken).safeTransfer(receiver, quoteAmount);'
  says: 'ZKGM pays the receiver from its own balance once a packet verifies against a client this contract anchors'
  for:
  - notes
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review11 (Claude), finding review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: client-reg; ZKGM.IBC_HANDLER() is 0xee4ea8d3, and ZKGM channel 2's connection uses client 1 of type cometbls, implementation this address; ZKGM 1,815.58 USD"
  claims: "3d40a16ebc49739feed156d37300351ec5f279bbb87bdec62554fcf541d6dcfb"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: ZKGM pays the receiver from its own balance once a packet verifies against a client this contract anchors, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "eefa69b1c5f74dbf18640afb057461c60d292e67173576af70950dee4c315a97"
related: []
---

## What happens

This client accepts a new Union header when a Groth16 proof on BN254 verifies against a fixed verifying key. A quantum attacker with the setup trapdoor can prove a header with any state root and then prove fake IBC packets against it.

## Evidence

- [internalVerifyZKP](https://etherscan.io/address/0xf2b24b085080cef91f7bffdc6358fe054999e15f#code) hashes the header's appHash into the public input of a Groth16 proof.
- [verifyProof](https://etherscan.io/address/0xf2b24b085080cef91f7bffdc6358fe054999e15f#code) checks the proof with the BN254 pairing precompile.
- [_authorizeUpgrade](https://etherscan.io/address/0xf2b24b085080cef91f7bffdc6358fe054999e15f#code) is restricted by the access manager, so the admin can upgrade the client.

## Reviewer notes

### Mechanism

IBCHandler.updateClient calls CometblsClient.updateClient (onlyIBC), then verifyHeader and internalVerifyZKP (line 608). Lines 623-634 sha256 the chainId, height, time, validatorsHash, nextValidatorsHash, appHash and trusted validators hash into one public input. Line 643 calls CometblsZKVerifier.verifyProof (line 190), which runs publicInputMSM, verifyProofCommitmentPOK (pairing check, line 175) and the Groth16 pairing check on precompile 0x08 (line 237). The accepted appHash becomes the consensus root used by verifyMembership for IBC packets. Upgrades go through _authorizeUpgrade (line 648, restricted).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The client itself holds no escrow; the funds sit in Union's ZKGM app.
- Escrow: Union's ZKGM app (0x5fbe74a2…), reached through channels whose connections resolve to this client (directly, or via a state-lens client's `l1ClientId`); holds WETH and LBTC priced, plus large U and UNIBTC balances not in tools/tokens.json, priced at $0.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at ZKGM's escrow (was 0, held).
- 2026-12-13: whose: users (task #2283).
