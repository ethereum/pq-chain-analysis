---
id: crosschainbridge-r1-868964b9-consensus-key
format: 2
title: CrossChainBridge pays withdrawals on its consensus key's ECDSA signature
status: candidate
severity: MEDIUM
justification: Forging the consensus key drains deposits once a chain is allowed; the fix is the key signing them to a new bridge.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x868964b90589d1695c08cd54dcd44092929662f9"
  name: "CrossChainBridge_R1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x868964b90589d1695c08cd54dcd44092929662f9#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x4069d8a3de3a72eca86ca5e0a4b94619085e7362"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0x868964b90589d1695c08cd54dcd44092929662f9'
  file: contracts/upgrades/CrossChainBridge_R1.sol
  line: 351
  has: require(ECDSAUpgradeable.recover(hash, proofSignature) == _consensusAddress, "bad signature");
  says: withdraw recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0x868964b90589d1695c08cd54dcd44092929662f9'
  file: contracts/upgrades/CrossChainBridge_R1.sol
  line: 522
  has: function changeConsensus
  says: changeConsensus changes the signer
  for:
  - justification
  - notes
- id: allow-condition
  source: '0x868964b90589d1695c08cd54dcd44092929662f9'
  file: contracts/upgrades/CrossChainBridge_R1.sol
  line: 342
  has: require(_bridgeAddressByChainId[proof.chainId] == state.contractAddress, "crosschain event from not allowed contract");
  says: withdraw admits only proofs whose event comes from the contract allowed for its chain
  for:
  - what
  - notes
- id: allow-setter
  source: '0x868964b90589d1695c08cd54dcd44092929662f9'
  file: contracts/upgrades/CrossChainBridge_R1.sol
  lines:
  - 499
  - 503
  has: function addAllowedContract(address allowedContract, uint256 toChain) public onlyOwner {
  says: The owner can allow a contract for a chain and reopen withdrawals
  for:
  - justification
  - notes
- id: pay-eth
  source: '0x868964b90589d1695c08cd54dcd44092929662f9'
  file: contracts/upgrades/CrossChainBridge_R1.sol
  line: 373
  has: state.toAddress.transfer(state.totalAmount);
  says: a signed withdrawal pays ETH out to the named recipient
  for:
  - what
  - evidence-2
- id: dep
  source: '0x868964b90589d1695c08cd54dcd44092929662f9'
  file: contracts/upgrades/CrossChainBridge_R1.sol
  line: 146
  has: function deposit(address fromToken, uint256 toChain, address toAddress, uint256 amount) public nonReentrant wh
  says: deposits pull users' tokens or ETH into the bridge
  for:
  - whose
  - what
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The bridge takes users' deposits and pays withdrawals on its stored consensus key's ECDSA signature, once the owner allows a destination chain. Forging the consensus key drains whatever is deposited.

## Evidence

- [withdraw](https://etherscan.io/address/0x868964b90589d1695c08cd54dcd44092929662f9#code) recovers the signature with ECDSA and requires the stored consensus key.
- A valid withdrawal [pays](https://etherscan.io/address/0x868964b90589d1695c08cd54dcd44092929662f9#code) ETH, mints, or transfers tokens to the named recipient.
- [deposit](https://etherscan.io/address/0x868964b90589d1695c08cd54dcd44092929662f9#code) pulls the user's tokens or ETH in.

## Reviewer notes

### Mechanism

deposit (contracts/upgrades/CrossChainBridge_R1.sol 142, 146) pulls users' ETH or tokens into the bridge. withdraw (327-420) recovers the withdrawal signature with ECDSA (351) and requires the stored consensus key, then pays ETH (373), mints the bridged token (394) or transfers tokens (418) to the signed recipient. The owner allows a chain with addAllowedContract (499) and can pause or unpause. changeConsensus (522) installs another ECDSA key. At block 26,600,000 the bridge holds 0 ETH and no priced token; the explorer lists no other token, and activity was not read. The code is immutable: no proxy, no upgrade selector. No owner or admin function in the verified source moves deposited funds out (the owner can only allow chains, pause, set the consensus key, router and token factories), so the exit is consensus-signed withdrawals and the fix is a new deployment the consensus key signs the funds to. Rated MEDIUM (exposure rubric, step 3): a new deployment, the consensus key's holder acting.

### Checks

- eth_getCode at block 26,600,000: 18,058 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,600,000: 0x4069d8a3de3a72eca86ca5e0a4b94619085e7362
- Sourcify/Blockscout for 0x868964b90589d1695c08cd54dcd44092929662f9: verified, name CrossChainBridge_R1
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Withdrawals admit only proofs from a contract the owner has allowed; tokens deposited once one is allowed are exposed the same way.
- changeConsensus and addAllowedContract install other ECDSA keys or open the path; neither ends the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
