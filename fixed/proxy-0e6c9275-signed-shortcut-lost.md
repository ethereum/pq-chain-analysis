---
id: proxy-0e6c9275-signed-shortcut-lost
format: 2
title: Wallet owner moving to real code loses relayed payments and upgrades
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path is lost if the owner's account takes real code; the owner's direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e6c927514677814f0f3ce2ff0bff08c5d67a139'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0x0e6c927514677814f0f3ce2ff0bff08c5d67a139#code
  copies: 1
value:
  usd: 45
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call pay and upgrade directly from the owner account once it has real code; relayed signatures stop counting
  then.
evidence_level: source
checks:
- id: fallback
  call: '0x0e6c927514677814f0f3ce2ff0bff08c5d67a139'
  fn: store(bytes32)(bytes)
  args:
  - '0x66616c6c6261636b000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000009892527914356473380b3aebe1f96ce0dc6982c'
  says: the wallet's stored implementation is 0x09892527
  for:
  - what
- id: delegate
  source: '0x0e6c927514677814f0f3ce2ff0bff08c5d67a139'
  file: Factory.sol
  line: 183
  has: let result := delegatecall(gas, impl, ptr, calldatasize, 0, 0)
  says: the proxy delegates every call to the stored implementation
  for:
  - what
- id: owner
  call: '0x0e6c927514677814f0f3ce2ff0bff08c5d67a139'
  fn: store(bytes32)(bytes)
  args:
  - '0x6f776e6572000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000002184755e6ed936dafd96d46803cee8519aafe46a'
  says: the wallet's owner is 0x2184755e
  for:
  - evidence-1
  - whose
- id: ownercode
  code: '0x2184755e6ed936dafd96d46803cee8519aafe46a'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
  - whose
- id: sigpay
  source: '0x0e6c927514677814f0f3ce2ff0bff08c5d67a139'
  file: Factory.sol
  line: 110
  has: require(abi.decode(store["owner"], (address)) == recover(
  says: relayed pay requires the recovered signer to be the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: sigupg
  source: '0x0e6c927514677814f0f3ce2ff0bff08c5d67a139'
  file: Factory.sol
  line: 136
  has: require(owner == recover(
  says: relayed upgrade requires the recovered signer to be the stored owner
  for:
  - evidence-2
  - what
- id: recover
  source: '0x0e6c927514677814f0f3ce2ff0bff08c5d67a139'
  file: Factory.sol
  line: 156
  has: return ecrecover(prefixedMessageHash, v, r, s);
  says: recover uses ecrecover only
  for:
  - evidence-1
  - what
- id: dirpay
  source: '0x0e6c927514677814f0f3ce2ff0bff08c5d67a139'
  file: Factory.sol
  lines:
  - 118
  - 120
  has: function pay(address to, uint value, address tokenContract) onlyOwner public returns (bool) {
  says: the owner can send tokens by a direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dirupg
  source: '0x0e6c927514677814f0f3ce2ff0bff08c5d67a139'
  file: Factory.sol
  lines:
  - 146
  - 147
  has: function upgrade(address implementation) onlyOwner public returns (bool) {
  says: the owner can switch the implementation by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x0e6c927514677814f0f3ce2ff0bff08c5d67a139'
  file: Factory.sol
  line: 85
  has: require(msg.sender == abi.decode(store["owner"], (address))
  says: onlyOwner checks the caller against the stored owner, with no signature
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sel-sigpay
  selector: '0x09892527914356473380b3aebe1f96ce0dc6982c'
  fn: pay(address,uint256,uint256,address,uint8,bytes32,bytes32)
  says: the implementation has the relayed pay
  for:
  - what
- id: sel-dirpay
  selector: '0x09892527914356473380b3aebe1f96ce0dc6982c'
  fn: pay(address,uint256,address)
  says: the implementation has the direct pay
  for:
  - what
- id: sel-sigupg
  selector: '0x09892527914356473380b3aebe1f96ce0dc6982c'
  fn: upgrade(address,uint256,address,uint8,bytes32,bytes32)
  says: the implementation has the relayed upgrade
  for:
  - what
- id: sel-dirupg
  selector: '0x09892527914356473380b3aebe1f96ce0dc6982c'
  fn: upgrade(address)
  says: the implementation has the direct upgrade
  for:
  - what
- id: nonce
  call: '0x0e6c927514677814f0f3ce2ff0bff08c5d67a139'
  fn: store(bytes32)(bytes)
  args:
  - '0x6e6f6e6365000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one relayed signed operation has run on this wallet
  for:
  - notes
- id: ownernonce
  nonce: '0x2184755e6ed936dafd96d46803cee8519aafe46a'
  is: 0
  says: the owner account has never sent a transaction itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-0e6c9275, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To signed-shortcut-lost, INFORMATIONAL PQ-19: SmartWallet whose owner loses only the relayed signed
    pay/upgrade path and keeps its direct onlyOwner calls; parent card of the 68 wallets of factory 0x0a6d9d8e (copies
    listed on #730). Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayed pay/upgrade (Factory.sol 110, 136) need recover()==store['owner'], while onlyOwner pay and upgrade(address) (118, 146, line 85) take the owner's direct call"
  claims: "5bf751ea7372ab6a1407be25a534a5cc5c7e9922be4d614455067c7819f636a8"
related: []
---

## What happens

This wallet sends tokens or switches its code when a relayer brings the owner's ECDSA signature, or when the owner calls it directly. If the owner's account takes real code, relayed signatures stop counting; the owner's direct calls keep working, as does an EIP-7702 delegation.

## Evidence

- [pay](https://etherscan.io/address/0x0e6c927514677814f0f3ce2ff0bff08c5d67a139#code) accepts a relayed transfer only when the recovered signer is the stored owner; a second pay lets the owner send it directly.
- [upgrade](https://etherscan.io/address/0x0e6c927514677814f0f3ce2ff0bff08c5d67a139#code) has the same two forms: a relayed one signed by the owner and a direct one the owner calls.

## Reviewer notes

### Mechanism

The address is a Proxy whose fallback delegates every call to the implementation stored under key 'fallback' in its own store mapping, 0x09892527 at the block (the SmartWallet; its code holds the selectors of both pay and both upgrade forms). store['owner'] is 0x2184755e, an account without code and nonce 0; store['nonce'] is 1, so one relayed signed operation has run. Signed pay (lines 108-116) and signed upgrade (132-144) are onlyRelay (registry 0xd23e2F48) and require recover() (ecrecover of an eth_sign-prefixed hash, line 156) to equal store['owner']. Direct pay (118-122), batch pay (124-130) and upgrade(address) (146-150) are onlyOwner: msg.sender equal to store['owner'] or store['factory'] (line 85), with no signature. Under EIP-8151 an owner whose account has real code fails the signed checks but still passes onlyOwner. No function writes store['owner'] after initiate, which only the factory may call (line 91); the owner can still install new code through upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's old issue): the owner key is replaceable only by an upgrade, but the same acts stay open by a direct call from the owner (lines 85, 118-122, 146-150), so the loss is a signed shortcut.
- Ruled out: ERC-1271 for an owner with code: recover() calls ecrecover only (line 156); there is no isValidSignature call.
- Ruled out: ETH: the SmartWallet source moves ERC-20 tokens only (lines 108-130) and the proxy fallback is not payable; the 0.025 ETH it holds does not depend on the signed path.
- Ruled out: The 67 other wallets of factory 0x0a6d9d8e run the same proxy with their own owners and are copies of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
