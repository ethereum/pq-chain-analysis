---
id: fraxoftmintableadapterupgradeable-9033bad7-dvn-mint
format: 2
title: The FPI bridge is shut, but its owner could open it to forged messages
status: confirmed
severity: MEDIUM
justification: 'Shut today: it trusts no contract on any chain read. Holders there have no way back shown, so it''s rated as open.'
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  name: FraxOFTMintableAdapterUpgradeable
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x9033bad7aa130a2466060a2da71fae2219781b4b#code
  proxy_of: '0x2063961f26019b588f48007d1cc43770e8b7383c'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x223a681fc5c5522c85c96157c0efa18cd6c5405c'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Leave this bridge without peers until its verifiers check post-quantum signatures, and show holders on other chains the way back.
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: As open, MEDIUM fits: five peers read empty, 12 set and 13 removed in logged blocks, the token still lets it mint, and the 3-of-5 Safe owner can set a peer (run ok, stranger refused)."
  claims: "302a873b0f8e3e1a191360401641d0c9c4f29c2825244a183e1e277c56815d55"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
checks:
- id: token
  call: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  fn: token()(address)
  is: '0x5ca135cb8527d76e932f34b5145575f9d8cbe08e'
  says: the bridge's token
  for:
  - what
  - notes
- id: token-symbol
  call: '0x5ca135cb8527d76e932f34b5145575f9d8cbe08e'
  fn: symbol()(string)
  is: FPI
  says: that token calls itself FPI
  for:
  - what
  - notes
- id: no-peer-30255
  call: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  fn: peers(uint32)(bytes32)
  args:
  - 30255
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no contract on Fraxtal is trusted any more
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-peer-30168
  call: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  fn: peers(uint32)(bytes32)
  args:
  - 30168
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no contract on Solana is trusted any more
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-peer-30110
  call: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  fn: peers(uint32)(bytes32)
  args:
  - 30110
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no contract on Arbitrum is trusted any more
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-peer-30184
  call: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  fn: peers(uint32)(bytes32)
  args:
  - 30184
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no contract on Base is trusted any more
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-peer-30102
  call: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  fn: peers(uint32)(bytes32)
  args:
  - 30102
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no contract on BNB Chain is trusted any more
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: peers-once
  logs: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  topic: '0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b'
  from: 21867846
  to: 21867846
  min: 10
  says: in block 21,867,846 the owner trusted contracts on more than ten chains
  for:
  - what
  - evidence-3
  - notes
- id: peers-gone
  logs: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  topic: '0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b'
  from: 23848833
  to: 23848833
  min: 10
  says: in block 23,848,833 it took most of them away
  for:
  - evidence-3
  - notes
- id: verifiers
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b90000000000000000000000009033bad7aa130a2466060a2da71fae2219781b4b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: a message from Arbitrum would need 4 verifiers, 0x38027580 and 0x589dedbd and 0xa4fe5a5b and 0xa59ba433
  for:
  - what
  - evidence-2
  - notes
- id: verifier-1-ecdsa
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifier 0x589dedbd counts ECDSA signatures
  for:
  - what
  - evidence-2
  - notes
- id: verifier-2-ecdsa
  source: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifier 0xa4fe5a5b counts ECDSA signatures
  for:
  - what
  - evidence-2
  - notes
- id: verifier-3-ecdsa
  source: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifier 0xa59ba433 counts ECDSA signatures
  for:
  - what
  - evidence-2
  - notes
- id: verifier-4-ecdsa
  source: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifier 0x38027580 counts ECDSA signatures
  for:
  - what
  - evidence-2
  - notes
- id: refused
  call: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  data: '0x13137d65000000000000000000000000000000000000000000000000000000000000759e000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000028000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000f42400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1a44076050125825900e736c501f859c50fe728c'
  reverts_with: '0xf6ff4fb7'
  says: 'a message delivered by the endpoint is refused: no peer'
  for:
  - what
  - evidence-1
  - notes
- id: may-mint
  call: '0x5ca135cb8527d76e932f34b5145575f9d8cbe08e'
  fn: minters(address)(bool)
  args:
  - '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  is: true
  says: the token still lets this bridge mint
  for:
  - notes
  - justification
- id: owner
  call: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  fn: owner()(address)
  is: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  says: the bridge's owner
  for:
  - justification
  - action
  - admin
  - notes
- id: set-peer
  call: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  data: '0x3400288b000000000000000000000000000000000000000000000000000000000000759e000000000000000000000000bebebebebebebebebebebebebebebebebebebebe'
  from: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  is: 0x
  says: the owner can trust a contract there again
  for:
  - justification
  - action
  - notes
- id: set-peer-stranger
  call: '0x9033bad7aa130a2466060a2da71fae2219781b4b'
  data: '0x3400288b000000000000000000000000000000000000000000000000000000000000759e000000000000000000000000bebebebebebebebebebebebebebebebebebebebe'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x08c379a0'
  says: anyone else is refused
  for:
  - notes
- id: own-threshold
  call: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  fn: getThreshold()(uint256)
  is: 3
  says: that account is a Safe; so many owners must sign
  for:
  - notes
- id: own-owners
  call: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  fn: getOwners()(address[])
  is:
  - '0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2'
  - '0xcbc616d595d38483e6adc45c7e426f44bf230928'
  - '0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e'
  - '0xc8de9f45601da8c76158b8caf3e56e8a037f2228'
  - '0x6e74053a3798e0fc9a9775f7995316b27f21c4d2'
  says: that Safe's owners
  for:
  - notes
---

## What happens

This LayerZero bridge minted FPI on messages from more than ten chains. Verifiers prove a message with ECDSA signatures, which a quantum attacker can forge. The owner has removed the contracts it trusted on those chains, so every message fails. The owner can add one again.

## Evidence

- [The bridge](https://etherscan.io/address/0x9033bad7aa130a2466060a2da71fae2219781b4b#readContract) trusts no contract on Fraxtal, Solana, Arbitrum, Base or BNB Chain, and a message delivered to it is refused.
- A message from Arbitrum would need 4 [verifiers](https://etherscan.io/address/0x380275805876ff19055ea900cdb2b46a94ecf20d#code), who count ECDSA signatures.
- The [bridge's owner](https://etherscan.io/address/0xb1748c79709f4ba2dd82834b8c82d4a505003f27) set its peers in block 21,867,846 and removed most in block 23,848,833.

## Reviewer notes

### Mechanism

LayerZero's endpoint calls lzReceive once the verifiers have confirmed the message. The bridge first compares the sender with the peer stored for that chain; with no peer it refuses. If the owner sets one again, a forged message from it mints, because the token still lets this bridge mint.

### Checks

- eth_getCode at block 26,740,000: 1,945 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x2063961f26019b588f48007d1cc43770e8b7383c
- EIP-1967 admin slot at block 26,740,000: 0x223a681fc5c5522c85c96157c0efa18cd6c5405c
- Sourcify for 0x9033bad7aa130a2466060a2da71fae2219781b4b: verified, name TransparentUpgradeableProxy
- Etherscan for 0x2063961f26019b588f48007d1cc43770e8b7383c: verified, name FraxOFTMintableAdapterUpgradeable
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated as if open (#5908; the census, 2026-12-30), because the third condition isn't shown: it served more than ten chains, and what FPI is left there and how it comes back isn't read.
- Who can open it: the Safe 0xb1748c79, 3 of 5 owners.
- The peers of 32 LayerZero chains were read at the block, and none is set; five stand in the checks.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed as a dormant bridge (#209), after the census asked for a card per closed bridge.
