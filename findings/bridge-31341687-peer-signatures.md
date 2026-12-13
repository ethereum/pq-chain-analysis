---
id: bridge-31341687-peer-signatures
format: 2
title: HASHI bridge releases and mints tokens on its peers' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forged peer keys take the funds and mint tokens; the fix is the peers signing shutDownAndMigrate to a new contract.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x313416870a4da6f12505a550b67bb73c8e21d5d3"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x313416870a4da6f12505a550b67bb73c8e21d5d3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 527194
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a bridge that checks post-quantum peer signatures and have the peers migrate the funds and token ownership to it.
evidence_level: source
checks:
- id: hashi
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 12
  has: Provides functionality of the HASHI bridge
  says: the verified source names this contract the HASHI bridge
  for:
  - what
- id: needsigs
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 614
  has: uint256 needSigs = peersCount - (peersCount - 1) / 3;
  says: the signatures needed are 3 for 3 peers
  for:
  - what
  - evidence-1
- id: count3
  call: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  fn: peersCount()(uint256)
  args: []
  is: 3
  says: the bridge has three peers at the block
  for:
  - what
  - evidence-1
- id: loop
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 620
  has: address recoveredAddress = recoverAddress(hash, v[i], r[i], s[i]);
  says: each signature is recovered in a loop
  for:
  - what
  - evidence-1
  - justification
- id: ecr
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 661
  has: address res = ecrecover(simple_hash, v, r, s);
  says: the recovery is a plain ecrecover with no gas amount set in code
  for:
  - what
  - evidence-1
  - justification
- id: mint
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  lines:
  - 546
  - 588
  has: tokenInstance.mintTokens(to, amount);
  says: receiveBySidechainAssetId mints to the user only after checkSignatures
  for:
  - what
  - evidence-2
  - justification
- id: release
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 530
  has: coin.safeTransfer(to, amount);
  says: receiveByEthereumAssetAddress pays the signed amount of a held token to the signed recipient
  for:
  - what
  - evidence-2
  - justification
- id: release-eth
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 526
  has: to.transfer(amount);
  says: or the signed amount of ETH
  for:
  - what
  - evidence-2
- id: release-sig
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  lines:
  - 502
  - 503
  has: checkSignatures(
  says: the release requires checkSignatures over the transfer
  for:
  - what
  - evidence-1
- id: initialized
  storage: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  slot: '0x0'
  is: 1
  says: slot 0 holds initialized_ true and preparedForMigration_ false, so releases are open and no migration is prepared
  for:
  - notes
- id: migrate
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  lines:
  - 237
  - 283
  has: token.transferOwnership(newContractAddress);
  says: shutDownAndMigrate, on peer signatures, moves token ownership and the funds to a new contract
  for:
  - evidence-3
  - action
  - justification
- id: no-proxy
  storage: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
  - justification
sources:
- who: "skylenet:T-01a261d8-b8b4-74c5-a8e3-d886df663b62"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignatures needs all three peers' ecrecover signatures; releases pay held tokens or ETH and mints; only peer-signed migration"
  claims: "7ae917508ce370bed06572535ebd661038d7f5627c3a9e36285ac8963c914f97"
related: []
---

## What happens

The HASHI bridge holds tokens and ETH sent to the SORA side and mints SORA's tokens back on Ethereum. Each release or mint needs ECDSA signatures of its peers, three of three today. A quantum attacker who derives the peers' keys can take the bridge's funds and mint its tokens.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x313416870a4da6f12505a550b67bb73c8e21d5d3#code) recovers each signature with ecrecover and needs three of the three peers.
- [receiveByEthereumAssetAddress](https://etherscan.io/address/0x313416870a4da6f12505a550b67bb73c8e21d5d3#code) pays held tokens or ETH, and receiveBySidechainAssetId mints, to the signed recipient.
- The [bridge](https://etherscan.io/address/0x313416870a4da6f12505a550b67bb73c8e21d5d3) has no upgrade path; only a peer-signed shutDownAndMigrate moves its funds to a new contract.

## Reviewer notes

### Mechanism

receiveByEthereumAssetAddress (Bridge.sol 491-533) and receiveBySidechainAssetId (546-588) are open to anyone, require shouldBeInitialized and an unused txHash, and call checkSignatures (598-642), which recovers each signature with ecrecover (recoverAddress, 652-668) and needs peersCount - (peersCount - 1) / 3 distinct peers: 3 of 3 at the block. The first pays held ERC-20 or ETH; the second calls mintTokens on the registered token. The peer set changes only by addPeerByPeer and removePeerByPeer, again on peer signatures, so new ECDSA keys do not help. prepareForMigration and shutDownAndMigrate (199-283), on peer signatures, hand the tokens' ownership and the funds to a new contract. Rated MEDIUM (exposure rubric, step 3): no upgrade, and rotating peers installs only other ECDSA keys; the fix is a new contract that the peers move the funds and token ownership to by signing shutDownAndMigrate. Users have no withdrawal of their own.

### Checks

- eth_getCode at block 26,600,000: 15,588 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x313416870a4da6f12505a550b67bb73c8e21d5d3: verified, name Bridge
- value at block 26,600,000: 157.96 ETH + 15 priced tokens = $527,194
- Slot 0 at block 26,600,000: initialized_ true, preparedForMigration_ false; peersCount() 3.
- Project left empty: the source names SORA as the other chain, and no check names the team that runs the peers.
- Ruled out: a guard on amounts. Neither release nor mint has a cap, window or pause besides initialized_.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
