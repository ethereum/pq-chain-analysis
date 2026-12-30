---
id: remintburnadapter-2bb40460-dvn-mint
format: 2
title: A retired reUSD bridge is shut, though forged signatures would satisfy it
status: confirmed
severity: LOW
justification: 'Shut twice: its owner paused it, and the token''s administrator took away its right to mint. Both must act to open it.'
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  name: ReMintBurnAdapter
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x8eec10616802ef639ca55c98ac856553fadefbad'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Leave this bridge paused, and never give it the right to mint reUSD again.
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
  note: "tools/verify_card.py, another model, from --prepare: LOW fits: paused (run refused), the token's mint role is gone; two distinct holders: a 3-of-5 Safe for the pause and role admin 0x69ddea33 (give-back run ok); CCIP's pool covers the chains."
  claims: "18379e121d832466a7997314bc049390d81db1d3f0059c1d2b02fdfde6b5fd13"
related:
- burnwithfromminttokenpool-f00b3b06-ccip-commit-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
checks:
- id: token
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  fn: token()(address)
  is: '0x5086bf358635b81d8c47c66d1c8b9e567db70c72'
  says: the bridge's token
  for:
  - what
  - notes
- id: token-symbol
  call: '0x5086bf358635b81d8c47c66d1c8b9e567db70c72'
  fn: symbol()(string)
  is: reUSD
  says: that token calls itself reUSD
  for:
  - what
  - notes
- id: paused
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  fn: paused()(bool)
  is: true
  says: the bridge is paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-mint-right
  call: '0x5086bf358635b81d8c47c66d1c8b9e567db70c72'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  is: false
  says: and the token doesn't let it mint
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: verifiers
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b90000000000000000000000002bb4046022b9161f3f84ad8e35cac1d5946e0e85000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: a message from Arbitrum needs two verifiers, 0x589dedbd and 0xa59ba433
  for:
  - what
  - evidence-2
  - notes
- id: verifier-a-ecdsa
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifier 0x589dedbd counts ECDSA signatures
  for:
  - what
  - evidence-2
  - notes
- id: verifier-b-ecdsa
  source: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: verifier 0xa59ba433 counts ECDSA signatures
  for:
  - what
  - evidence-2
  - notes
- id: refused
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  data: '0x13137d65000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000024da429fb87762e35f82200b209defb434655b840000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000028000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000f42400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1a44076050125825900e736c501f859c50fe728c'
  reverts_with: '0xd93c0665'
  says: a message delivered by the endpoint is refused
  for:
  - what
  - evidence-1
  - notes
- id: owner
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  fn: owner()(address)
  is: '0x8eec10616802ef639ca55c98ac856553fadefbad'
  says: the bridge's owner
  for:
  - justification
  - action
  - admin
  - notes
- id: unpause
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  data: '0x3f4ba83a'
  from: '0x8eec10616802ef639ca55c98ac856553fadefbad'
  is: 0x
  says: the owner can lift the pause
  for:
  - justification
  - action
  - notes
- id: unpause-stranger
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  data: '0x3f4ba83a'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused
  for:
  - notes
- id: give-back
  call: '0x5086bf358635b81d8c47c66d1c8b9e567db70c72'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000002bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  from: '0x69ddea332723cf5407151aaf68b9b076557fca93'
  is: 0x
  says: the token's administrator can give the minting right back
  for:
  - justification
  - action
  - notes
- id: give-back-stranger
  call: '0x5086bf358635b81d8c47c66d1c8b9e567db70c72'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000002bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0xe2517d3f'
  says: anyone else is refused
  for:
  - notes
- id: newer-chains
  call: '0xf00b3b06690bc7e2bc6a9ccae55d17b7cd818465'
  fn: getSupportedChains()(uint64[])
  is:
  - 124615329519749607
  - 2459028469735686113
  - 3461204551265785888
  - 4949039107694359620
  - 6433500567565415381
  - 9335212494177455608
  - 11344663589394136015
  - 15971525489660198786
  - 1294465214383781161
  - 7281642695469137430
  - 8481857512324358265
  - 9027416829622342829
  - 3016212468291539606
  says: CCIP's reUSD pool serves 13 chains, Arbitrum, Base, Avalanche, BNB Chain, Plasma, Solana, Ink and Katana among them
  for:
  - evidence-3
  - justification
  - notes
- id: newer-mints
  call: '0x5086bf358635b81d8c47c66d1c8b9e567db70c72'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xf00b3b06690bc7e2bc6a9ccae55d17b7cd818465'
  is: true
  says: and the token lets that pool mint
  for:
  - evidence-3
  - justification
  - notes
- id: peer-30110
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  fn: peers(uint32)(bytes32)
  args:
  - 30110
  is: '0x00000000000000000000000024da429fb87762e35f82200b209defb434655b84'
  says: the bridge has a peer on LayerZero chain 30110
  for:
  - notes
- id: peer-30184
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  fn: peers(uint32)(bytes32)
  args:
  - 30184
  is: '0x0000000000000000000000002fa206d8a93422a4aff4593b19caf521a2f0d1c6'
  says: the bridge has a peer on LayerZero chain 30184
  for:
  - notes
- id: peer-30106
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  fn: peers(uint32)(bytes32)
  args:
  - 30106
  is: '0x000000000000000000000000b5bfcf93fb2d70389b22c10640dcc0a7a796f2c3'
  says: the bridge has a peer on LayerZero chain 30106
  for:
  - notes
- id: peer-30102
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  fn: peers(uint32)(bytes32)
  args:
  - 30102
  is: '0x000000000000000000000000d25f563e12ff616262f8c947fec108db934f8059'
  says: the bridge has a peer on LayerZero chain 30102
  for:
  - notes
- id: peer-30383
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  fn: peers(uint32)(bytes32)
  args:
  - 30383
  is: '0x000000000000000000000000d2e52e2480f26869c032520769cc2aee6a0f5e75'
  says: the bridge has a peer on LayerZero chain 30383
  for:
  - notes
- id: peer-30168
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  fn: peers(uint32)(bytes32)
  args:
  - 30168
  is: '0xdb24afeb172838ea51e4a4307f85ae332d3315334a3b2d2414e8b65530d0f363'
  says: the bridge has a peer on LayerZero chain 30168
  for:
  - notes
- id: peer-30339
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  fn: peers(uint32)(bytes32)
  args:
  - 30339
  is: '0x0000000000000000000000007cbeb68f3c257d310418fef27d0d3e67c55f1043'
  says: the bridge has a peer on LayerZero chain 30339
  for:
  - notes
- id: peer-30375
  call: '0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85'
  fn: peers(uint32)(bytes32)
  args:
  - 30375
  is: '0x0000000000000000000000002ba4e08af6889c4803747a292f69a0ee9bf3dd0c'
  says: the bridge has a peer on LayerZero chain 30375
  for:
  - notes
- id: own-threshold
  call: '0x8eec10616802ef639ca55c98ac856553fadefbad'
  fn: getThreshold()(uint256)
  is: 3
  says: that account is a Safe; so many owners must sign
  for:
  - notes
- id: own-owners
  call: '0x8eec10616802ef639ca55c98ac856553fadefbad'
  fn: getOwners()(address[])
  is:
  - '0x2a3ef2fed07d025b8b1f07d99c77471d11529db9'
  - '0x28d8af3cf7286bdc34ae80cb90093dfa4dbb0020'
  - '0x7dd97c12abd41c53b4f2b3df6b872753f9dabcaa'
  - '0x1f76cc0ef4605f57478f3044e703af6b0c57a297'
  - '0x0ae4eeaffda174f84c84c22f03a28f3aab02fbdc'
  says: that Safe's owners
  for:
  - notes
---

## What happens

This LayerZero bridge minted reUSD on messages from eight chains. Two verifiers prove a message with ECDSA signatures, which a quantum attacker can forge. The bridge is paused, and the token no longer lets it mint, so every message fails. CCIP's pool for reUSD took over.

## Evidence

- [The bridge](https://etherscan.io/address/0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85#readContract) is paused, and [the token](https://etherscan.io/address/0x5086bf358635b81d8c47c66d1c8b9e567db70c72#readContract) doesn't let it mint; a message delivered to it is refused.
- A message needs two verifiers, [one](https://etherscan.io/address/0x589dedbd617e0cbcb916a9223f4d1300c294236b#code) and [the other](https://etherscan.io/address/0xa59ba433ac34d2927232918ef5b2eaafcf130ba5#code), which count ECDSA signatures.
- [CCIP's pool](https://etherscan.io/address/0xf00b3b06690bc7e2bc6a9ccae55d17b7cd818465#readContract) mints reUSD for all eight chains that this bridge served.

## Reviewer notes

### Mechanism

LayerZero's endpoint calls lzReceive once both verifiers have confirmed the message. The bridge then calls _credit, which runs only while it isn't paused, and _credit asks the token to mint, which needs MINTER_ROLE. Both guards have to open before a forged message mints. The peers are still set, so nothing else would have to change.

### Checks

- eth_getCode at block 26,740,000: 14,741 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x8eec10616802ef639ca55c98ac856553fadefbad
- Sourcify for 0x2bb4046022b9161f3f84ad8e35cac1d5946e0e85: verified, name ReMintBurnAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated LOW by the closed-path rule (#5908; the census, 2026-12-30): two guards shut it, only the bridge's owner and the token's administrator can open them, and CCIP's pool serves the same eight chains, so nobody is stranded.
- Who can open it: the pause, the Safe 0x8eec1061, 3 of 5 owners; the minting right, the contract 0x69ddea33. Both must act.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed as a dormant bridge (#209), after the census asked for a card per closed bridge.
