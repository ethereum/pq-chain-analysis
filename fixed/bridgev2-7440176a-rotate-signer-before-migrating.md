---
id: bridgev2-7440176a-rotate-signer-before-migrating
format: 2
title: Bridge attestors must rotate their keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An attestor's key stops counting once its account takes real code; the owner can replace it before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  name: BridgeV2
  code: verified
  code_url: https://etherscan.io/address/0x9bdafb24facb9fbd8914bd0c578bd56921f94738#code
  proxy_of: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  copies: 2
  family: 7febeab8d1357b87da0d413eb04a0f5e
  upgradeable: 'yes'
  admin: '0x5dc9fd2094efa30dea9005d33f7a3e804eb07a60'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 96
impact: liveness
action: Replace an attestor's key with removeAttestor and addAttestor before that attestor moves its account to
  real code.
evidence_level: source
checks:
- id: entry
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/main/BridgeV2.sol
  lines:
  - 94
  - 100
  has: 'require(isRegisteredTokenService(msg.sender), "Bridge: unknownTokenService");'
  says: consume is the external entry point; only a registered token service may call it, and it passes quorumRequired
  for:
  - what
- id: notpaused
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/main/BridgeV2.sol
  line: 97
  has: external whenNotPaused returns (PacketLibrary.Vote)
  says: consume does nothing while the bridge is paused
  for:
  - what
- id: threshold
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/ConsumedPacketManagerImpl.sol
  line: 98
  has: 'require(noOfSignatures >= threshold, "ConsumedPacketManagerImpl: inadequate signatures");'
  says: at least the quorum number of signatures is required
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/ConsumedPacketManagerImpl.sol
  line: 52
  has: return ecrecover(prefixedHash, v, r, s);
  says: every attestor signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: preimage
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/ConsumedPacketManagerImpl.sol
  lines:
  - 43
  - 51
  has: 'Ethereum Signed Message:'
  says: the recovery hashes the packet hash and the vote under the Ethereum signed-message prefix
  for:
  - notes
- id: unknown
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/ConsumedPacketManagerImpl.sol
  line: 109
  has: 'require(_validateAttestor(currentAttestor), "ConsumedPacketManagerImpl: unknown signer");'
  says: a recovered address that is not a stored attestor reverts the packet
  for:
  - evidence-1
  - what
- id: order
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/ConsumedPacketManagerImpl.sol
  line: 114
  has: 'require(currentAttestor > lastAttestor, "ConsumedPacketManagerImpl: Signers order mismatch");'
  says: the signatures must come in ascending order of the recovered addresses
  for:
  - notes
- id: vote
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/ConsumedPacketManagerImpl.sol
  line: 118
  has: if(yeas > nays && yeas >= threshold) {
  says: the packet is accepted when yeas exceed nays and reach the threshold
  for:
  - notes
- id: store
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/ConsumedPacketManagerImpl.sol
  line: 149
  has: consumedPackets[sequence] = packetHash;
  says: the packet hash is stored under its sequence, the last state change of the path
  for:
  - notes
- id: validate
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/main/BridgeV2.sol
  line: 87
  has: return isAttestor(signer);
  says: the bridge checks a recovered signer against the stored attestor set
  for:
  - what
- id: isattestor
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/AttestorManagerV2.sol
  lines:
  - 39
  - 41
  has: return attestors[attestor];
  says: the attestor set is a stored mapping
  for:
  - what
- id: add
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/AttestorManagerV2.sol
  lines:
  - 46
  - 49
  has: function addAttestor(address attestor, uint256 newQuorumRequired) public virtual onlyOwner {
  says: the owner can add an attestor and set the quorum
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/AttestorManagerV2.sol
  lines:
  - 72
  - 79
  has: function removeAttestor(address attestor, uint256 newQuorumRequired) external virtual onlyOwner {
  says: the owner can remove an attestor and set the quorum
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addwrite
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/AttestorManagerV2.sol
  line: 57
  has: attestors[attestor] = true;
  says: adding writes the attestor into the mapping
  for:
  - notes
- id: delwrite
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/AttestorManagerV2.sol
  line: 74
  has: delete attestors[attestor];
  says: removing deletes the attestor from the mapping
  for:
  - notes
- id: quorumwrite
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/base/bridge/AttestorManagerV2.sol
  line: 97
  has: quorumRequired = newQuorumRequired;
  says: both set the quorum the packet must reach
  for:
  - notes
- id: pausefn
  source: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  file: contracts/common/Pausable.sol
  line: 21
  has: function pause() virtual onlyOwner whenNotPaused public {
  says: only the owner can pause the bridge
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: owner
  call: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  fn: owner()(address)
  is: '0x5Dc9FD2094eFA30DeA9005D33F7A3e804EB07A60'
  says: the owner that can add and remove attestors
  for:
  - action
  - justification
  - what
- id: quorum
  call: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  fn: quorumRequired()(uint256)
  is: 3
  says: three signatures are required
  for:
  - what
- id: count
  call: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  fn: attestorCount()(uint8)
  is: 4
  says: the attestor count is 4
  for:
  - what
- id: maxcount
  call: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  fn: maxAttestorCount()(uint8)
  is: 5
  says: one more attestor can be added without raising the maximum
  for:
  - notes
- id: tokenservice
  call: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  fn: tokenServices(address)(bool)
  args:
  - '0x28E761500e7Fd17b5B0A21a1eAD29a8E22D73170'
  is: true
  says: the token service of the 30 October transaction is registered
  for:
  - evidence-3
  - what
- id: att1
  call: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  fn: isAttestor(address)(bool)
  args:
  - '0x77b25371b7951fb78e94a965f815e300fda82a34'
  is: true
  says: 0x77b2...2a34 is a stored attestor
  for:
  - notes
- id: att2
  call: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  fn: isAttestor(address)(bool)
  args:
  - '0x9e5b35ecd2b9cbe3968b2ff8984d9fb21a41b414'
  is: true
  says: 0x9e5b...b414 is a stored attestor
  for:
  - notes
- id: att3
  call: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  fn: isAttestor(address)(bool)
  args:
  - '0xc25854dad277c704105b1a3e1adfb57b128b656e'
  is: true
  says: 0xc258...656e is a stored attestor
  for:
  - notes
- id: codeatt1
  code: '0x77b25371b7951fb78e94a965f815e300fda82a34'
  is: empty
  says: attestor 0x77b2...2a34 has no code at the block
  for:
  - notes
- id: codeatt2
  code: '0x9e5b35ecd2b9cbe3968b2ff8984d9fb21a41b414'
  is: empty
  says: attestor 0x9e5b...b414 has no code at the block
  for:
  - notes
- id: codeatt3
  code: '0xc25854dad277c704105b1a3e1adfb57b128b656e'
  is: empty
  says: attestor 0xc258...656e has no code at the block
  for:
  - notes
- id: codeowner
  code: '0x5dc9fd2094efa30dea9005d33f7a3e804eb07a60'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - notes
- id: impl
  storage: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009bdafb24facb9fbd8914bd0c578bd56921f94738'
  says: the proxy delegates to 0x9bdafb..., the implementation whose source the checks cite
  for:
  - notes
- id: implcode
  code: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  is: contract
  bytes: 13016
  says: the implementation has 13,016 bytes of code
  for:
  - notes
- id: addsel
  selector: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  fn: addAttestor(address,uint256)
  says: the deployed implementation dispatches addAttestor(address,uint256)
  for:
  - notes
- id: remsel
  selector: '0x9bdafb24facb9fbd8914bd0c578bd56921f94738'
  fn: removeAttestor(address,uint256)
  says: the deployed implementation dispatches removeAttestor(address,uint256)
  for:
  - notes
- id: tx
  tx: '0x88a08d7578d17256d99334ff1b0746f740ade38920df0f0800c61124a3865d92'
  to: '0x28E761500e7Fd17b5B0A21a1eAD29a8E22D73170'
  ok: true
  says: the transaction to the token service succeeded
  for:
  - evidence-3
  - what
- id: log
  logs: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  topic: '0x34becda61bb85f635633727b86333631320ead15d08be6dc1e8049014f0da149'
  from: 26306436
  to: 26306436
  count: 1
  has: b4c1868104cc4463ddd4b7011745428332aa3d48631cc78b107b76d840446070000000000000000000000000000000000000000000000000000000000000001
  says: the bridge recorded one packet at block 26,306,436, with a YEA vote
  for:
  - evidence-3
  - what
- id: nonceowner
  nonce: '0x5dc9fd2094efa30dea9005d33f7a3e804eb07a60'
  is: 44
  says: the owner key has sent 44 transactions
  for:
  - notes
- id: zeroatt
  call: '0x7440176a6f367d3fad1754519bd8033eaf173133'
  fn: isAttestor(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address zero is not an attestor, so a recovery that returns nothing is refused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7440176a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BridgeV2 releases packets on 3 of 4 stored attestor signatures, and only the owner''s addAttestors/removeAttestor
    write the set (owner a live EOA with nonce 44), so the attestors rotate before their accounts take real code.
    Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). Live at the block: not paused, token service registered,
    a packet consumed on 30 October. The three attestors that signed have no code; the fourth''s code was not read
    (its address is only in logs), which the card says. Refuter agreed; no corrections. Checked with verify_card.py
    (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The attestor set is stored (4 attestors, quorum 3) and only the live owner's addAttestors/removeAttestor write it; not paused, a packet consumed on 30 Oct; no 1271"
  claims: "8aaa26d2bbb5ef3702259493fb5f07bbde758f7d83fd8397fd302844c3dcbb34"
related: []
---

## What happens

This bridge records a packet when three of its four attestors sign it with ECDSA. An attestor whose account takes real code recovers as nothing, so a packet with its signature reverts. A token service consumed a packet on 30 October, so the path is live; the owner can replace a key first.

## Evidence

- [consume](https://etherscan.io/address/0x9bdafb24facb9fbd8914bd0c578bd56921f94738#code) recovers each signature with ecrecover, requires a stored attestor, and needs at least three signatures.
- [AttestorManagerV2](https://etherscan.io/address/0x9bdafb24facb9fbd8914bd0c578bd56921f94738#code) lets the owner add and remove attestors; an EIP-7702 delegation still recovers, real code does not.
- A token service consumed a packet on 30 October: [transaction](https://etherscan.io/tx/0x88a08d7578d17256d99334ff1b0746f740ade38920df0f0800c61124a3865d92).

## Reviewer notes

### Mechanism

consume (BridgeV2.sol lines 94-100) is the external entry point: whenNotPaused, then require(isRegisteredTokenService(msg.sender)), then _consume(packet.hash(), packet.sourceTokenService.chainId, packet.sequence, signatures, quorumRequired). _consume (ConsumedPacketManagerImpl.sol lines 135-161) refuses a consumed sequence, writes consumedPackets[sequence] = packetHash (line 149), then _checkSignatures (lines 88-124): it splits each 65-byte signature and recovers it twice with _recover (lines 42-53), first as a NAY vote, then as a YEA vote; _recover hashes the packet hash and the vote under the signed-message prefix and calls ecrecover (line 52). Each recovered address must be a stored attestor (line 109, through BridgeV2._validateAttestor line 87 and isAttestor line 40), in ascending order (line 114); at least quorumRequired signatures are needed (line 98), and a YEA result needs yeas > nays and yeas >= threshold (line 118). addAttestor (line 46) and removeAttestor (line 72) are onlyOwner and write the attestors mapping and quorumRequired (lines 57, 74, 97). At block 26,438,999: paused false, quorumRequired 3, attestorCount 4, maxAttestorCount 5, owner 0x5Dc9... (no code, nonce 44), token service 0x28E7... registered, the three attestors of the 30 October packet have no code, and the implementation slot holds 0x9bdafb....

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a signature-free way for an attestor to act: consume always takes signatures (ConsumedPacketManagerImpl lines 88-124); sendMessage takes none but only emits an outgoing packet.
- Ruled out: an ERC-1271 path: _recover calls ecrecover directly (line 52) and _validateAttestor reads the stored mapping (BridgeV2 line 87); no isValidSignature is in the code.
- Ruled out: a gas amount fixed in the code: _recover passes the transaction's gas to ecrecover, so a dearer recovery cannot run out of a fixed budget here.
- Ruled out: already broken at the block: paused() is false, the token service is registered, quorum 3 is met by 4 attestors, and the three attestors of the 30 October packet have no code.
- Ruled out: the fourth attestor: the dossier names only the latest signers; the fourth is only in AttestorAdded events, which this row cannot read, so its code was not read.
- Ruled out: the other address with this code: the study's family table counts 2 addresses and this row's copies is 2; the dossier names neither, so this card covers 0x7440176a alone.
- Ruled out: value: the tool reads 0 USD, 0 ETH and no priced tokens; this card makes no holding claim, and the caller that relies on the packet is the registered token service.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
