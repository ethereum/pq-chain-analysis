---
id: ethereummultifeedadapterwithoutroundsv2-46a2b849-fixed-signer
format: 2
title: Dormant RedStone adapter stops updating once three node keys take real code
status: candidate
severity: INFORMATIONAL
justification: "If three node keys take real code, readers lose the fresh price and can't make them vouch; nothing replaces them."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46a2b84901410a81c6421104a12d6555ca286021'
  name: EthereumMultiFeedAdapterWithoutRoundsV2
  project: redstone
  code: verified
  code_url: https://etherscan.io/address/0x46a2b84901410a81c6421104a12d6555ca286021#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before a third node account moves to real code, move any protocol still reading this adapter to one that
  accepts the nodes' new keys.
evidence_level: source
checks:
- id: ecdsa
  source: '0x46a2b84901410a81c6421104a12d6555ca286021'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 27
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each data package's signer comes from ecrecover
  for:
  - evidence-1
  - what
- id: index
  source: '0x46a2b84901410a81c6421104a12d6555ca286021'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  line: 242
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered signer must be an authorised node
  for:
  - evidence-1
  - what
- id: nodes
  source: '0x46a2b84901410a81c6421104a12d6555ca286021'
  file: '@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol'
  lines:
  - 15
  - 21
  has: revert SignerNotAuthorised(signerAddress);
  says: the five node addresses are constants in the code; any other signer reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thrsrc
  source: '0x46a2b84901410a81c6421104a12d6555ca286021'
  file: '@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol'
  lines:
  - 8
  - 10
  has: return 3;
  says: three distinct node signatures are needed
  for:
  - justification
  - what
- id: thr
  call: '0x46a2b84901410a81c6421104a12d6555ca286021'
  fn: getUniqueSignersThreshold()(uint8)
  is: 3
  says: the threshold at the block is 3
  for:
  - what
- id: bytes
  bytecode: '0x46a2b84901410a81c6421104a12d6555ca286021'
  has: 8bb8f32df04c8b654987daaed53d6b6091e3b774
  says: node 0's address is compiled into the runtime code
  for:
  - what
- id: impl
  storage: '0x46a2b84901410a81c6421104a12d6555ca286021'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no EIP-1967 implementation: the address runs its own code'
  for:
  - action
  - justification
- id: noup1
  selector: '0x46a2b84901410a81c6421104a12d6555ca286021'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function
  for:
  - action
  - justification
- id: noup2
  selector: '0x46a2b84901410a81c6421104a12d6555ca286021'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgrade-and-call function
  for:
  - action
  - justification
- id: n0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: node 0 has no code
  for:
  - what
- id: n1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: node 1 has no code
  for:
  - what
- id: n2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: node 2 has no code
  for:
  - what
- id: n3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: node 3 has no code
  for:
  - what
- id: n4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: node 4 has no code
  for:
  - what
- id: eth
  call: '0x46a2b84901410a81c6421104a12d6555ca286021'
  fn: getLastUpdateDetailsUnsafe(bytes32)(uint256,uint256,uint256)
  args:
  - '0x4554480000000000000000000000000000000000000000000000000000000000'
  is:
  - '1738758640000'
  - '1738758695'
  - '279077070278'
  says: the ETH feed was last written at block timestamp 1738758695 (2025-02-05)
  for:
  - what
- id: open
  source: '0x46a2b84901410a81c6421104a12d6555ca286021'
  file: '@redstone-finance/on-chain-relayer/contracts/price-feeds/without-rounds/MultiFeedAdapterWithoutRounds.sol'
  line: 68
  has: function updateDataFeedsValuesPartial(bytes32[] memory dataFeedsIds) public {
  says: anyone can submit signed packages
  for:
  - what
- id: wait
  source: '0x46a2b84901410a81c6421104a12d6555ca286021'
  file: contracts/ethereumMultiFeed/EthereumMultiFeedAdapterWithoutRoundsV2.sol
  line: 32
  has: return block.timestamp > lastBlockTimestamp + 40 seconds;
  says: a caller outside the updater whitelist only waits 40 seconds after the last update
  for:
  - what
- id: team
  source: '0x46a2b84901410a81c6421104a12d6555ca286021'
  file: '@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol'
  line: 15
  has: '0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774'
  says: the first fixed signer is RedStone's first production signer
  for:
  - notes
- id: team-package
  source: '0x46a2b84901410a81c6421104a12d6555ca286021'
  file: contracts/ethereumMultiFeed/EthereumMultiFeedAdapterWithoutRoundsV2.sol
  line: 6
  has: '@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol'
  says: the contract extends RedStone's production adapter, imported from RedStone's own package
  for:
  - project
- id: "who-sends"
  source: "0x46a2b84901410a81c6421104a12d6555ca286021"
  file: "@redstone-finance/on-chain-relayer/contracts/price-feeds/without-rounds/MultiFeedAdapterWithoutRounds.sol"
  line: 68
  has: "function updateDataFeedsValuesPartial(bytes32[] memory dataFeedsIds) public {"
  says: "updateDataFeedsValuesPartial doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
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
- who: r-46a2b849, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone EthereumMultiFeedAdapterWithoutRoundsV2 at its own address (not a proxy, no upgrade):
    it stores prices only when 3 of 5 RedStone node keys fixed in its code sign them. Re-rated from HIGH to INFORMATIONAL,
    PQ-17: it breaks only if node accounts move to real code (a migration notice). Dormant: its feeds were last
    written on 2025-02-05, but anyone may post signed prices after a 40-second wait and the node keys are live with
    no code, so it can restart. The adapter in use is the V3 behind proxy 0xd72a6ba4, which has its own cards. whose
    left empty (its readers need its callers). The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: ecrecover maps to five constant nodes (PrimaryProd 15-21), threshold 3, nodes codeless, no proxy or upgrade, public update path, ETH feed dormant."
  claims: "8a40203402685cde5fab36f660a906e6fcaf8ae13ab92b321e541d98ace0afb5"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source enforces three of five fixed ECDSA signers with no replacement path, while refreshed reads confirm the empty correct implementation slot, codeless nodes and dormant ETH feed."
  claims: "219b3efd79489d3d6a11e0713083f7d1703bcfd0f7c4dd759d9e79a01964e517"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: the five signers fixed in MultiFeedAdapterWithoutRoundsPrimaryProd.sol (lines 15-19) are the production signer"
  claims: "ecef1956c2f581efac6d4005804f4a6d207478f9d4f5cd2899a04dbd30204250"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redstone: EthereumMultiFeedAdapterWithoutRoundsV2.sol:6 reads \"@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MultiFeed...\"; all 19 checks and the header facts hold on the node"
  claims: "0631bf51d27db69e1c68ff166905daebfb1048bd000bdb0bf6050f20724ce582"
related: []
---

## What happens

Stores prices only from packages that three of five fixed RedStone node keys sign with ECDSA. A node with real code stops counting (an EIP-7702 delegation still does); at three, prices stop updating. Readers of the feed cannot make it vouch; a 7702 delegation still works.

## Evidence

- [The adapter's code](https://etherscan.io/address/0x46a2b84901410a81c6421104a12d6555ca286021#code) recovers each package signer with ecrecover and accepts only five constant node addresses.

## Reviewer notes

### Mechanism

updateDataFeedsValuesPartial (MultiFeedAdapterWithoutRounds.sol line 68) is public; it reads RedStone data packages from calldata. SignatureLib.recoverSignerAddress (line 27) recovers each package signer with ecrecover, forwarding all gas, and RedstoneConsumerBase (line 242) maps it through getAuthorisedSignerIndex (PrimaryProd lines 12-23) to one of five constant node addresses, reverting otherwise. A value needs three distinct signers (getUniqueSignersThreshold returns 3, line 9). The address is not a proxy (EIP-1967 slot empty, no upgradeTo selectors), so the node list cannot change here; only a new deployment can accept other keys. The ETH feed was last written at block timestamp 1738758695 (2025-02-05); a caller outside the updater whitelist only waits 40 seconds after the last update, so anyone with fresh signed packages can update it again. Amended text: readers of the feed need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks by itself (gas): ecrecover is the Solidity builtin, which forwards all gas (SignatureLib line 27).
- Ruled out: an ERC-1271 or second path for nodes with code: getAuthorisedSignerIndex reverts for any address but the five constants (PrimaryProd line 21), and no other function writes prices.
- Ruled out: the updater whitelist: it compares msg.sender for timing only, so an updater with real code still sends.
- Ruled out: closed for good: the five node accounts have no code and the update function is public, so the path can reopen; the copy in use, EthereumMultiFeedAdapterWithoutRoundsV3 behind proxy 0xd72a6ba4, has its own cards.
- Team: the five signers fixed in MultiFeedAdapterWithoutRoundsPrimaryProd.sol (lines 15-19) are the production signers in RedStone's own repository (redstone-finance/redstone-oracles-monorepo, packages/stellar-connector/stellar/contracts/redstone-adapter/src/config/config_prod.rs lines 12-16 at 6109c58b), whose relayer manifests list this same address as a price feed on Base and Sei.
- Use: no contract read or updated it from block 24,000,000 to the block (execution traces); its ETH price is of 2025-02-05. So nobody is known to rely on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading limits the inactivity claim to the ETH feed, whose timestamp was checked; other feeds update independently.
- 2026-12-09: team name checked for #582.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
- 2026-12-29: screened for a reader: the justification now says three node keys, as the text does (#209).
