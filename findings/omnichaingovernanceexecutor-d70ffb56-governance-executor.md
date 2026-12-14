---
id: omnichaingovernanceexecutor-d70ffb56-governance-executor
format: 2
title: Venus's Ethereum markets obey governance messages a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged DVN signatures queue upgrades of every Venus market on Ethereum; the fix needs DVNs and Venus governance.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xd70ffb56e4763078b8b814c0b48938f35d83be0c"
  name: "OmnichainGovernanceExecutor"
  project: venus
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd70ffb56e4763078b8b814c0b48938f35d83be0c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: config-only
  admin: "0x87ed3fd3a25d157637b955991fb1b41b566916ba"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Require post-quantum DVNs for this executor's BNB Chain path, or move the timelocks' admin to a post-quantum check.
evidence_level: source
checks:
- id: remote
  source: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  lines:
  - 46
  - 47
  has: keccak256(_srcAddress) == keccak256(trustedRemote)
  says: lzReceive accepts a message from the endpoint when it names the trusted sender on the source chain
  for:
  - what
  - evidence-1
- id: trusted
  call: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 102
  is: '0x36a69de601381be7b0dcac5d5dd058825505f8f6d70ffb56e4763078b8b814c0b48938f35d83be0c'
  says: the trusted sender is 0x36a69de6 on LayerZero chain 102 (BNB Chain)
  for:
  - what
  - notes
- id: queue
  source: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  file: contracts/Cross-chain/OmnichainGovernanceExecutor.sol
  line: 447
  has: proposalTimelocks[proposalType_].queueTransaction(target_, value_, signature_, data_, eta_);
  says: each received proposal's calls are queued in the timelock its type names, with any target and data
  for:
  - what
  - evidence-1
  - justification
- id: execute
  source: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  file: contracts/Cross-chain/OmnichainGovernanceExecutor.sol
  line: 217
  has: timelock.executeTransaction(
  says: anyone can execute a queued proposal through the timelock once its delay has passed
  for:
  - what
  - notes
- id: receive-lib
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getReceiveLibraryAddress(address)(address)
  args:
  - '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  is: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  says: the endpoint verifies this executor's messages with ReceiveUln301 0x245b6e8f
  for:
  - what
  - evidence-1
- id: dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x43ea4fa9000000000000000000000000d70ffb56e4763078b8b814c0b48938f35d83be0c0000000000000000000000000000000000000000000000000000000000000066'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: getUlnConfig for this executor and chain 102 requires 4 DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433) and no optional ones
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: admin-normal
  call: '0xd969e79406c35e80750aaae061d402aab9325714'
  fn: admin()(address)
  is: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  says: the executor is the admin of Venus's Normal timelock on Ethereum
  for:
  - what
  - evidence-2
- id: delay-normal
  call: '0xd969e79406c35e80750aaae061d402aab9325714'
  fn: delay()(uint256)
  is: 172800
  says: the Normal timelock's delay is two days
  for:
  - notes
- id: admin-fast
  call: '0x8764f50616b62a99a997876c2deaaa04554c5b2e'
  fn: admin()(address)
  is: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  says: the executor is the admin of the Fast-track timelock
  for:
  - notes
- id: delay-fast
  call: '0x8764f50616b62a99a997876c2deaaa04554c5b2e'
  fn: delay()(uint256)
  is: 21600
  says: the Fast-track timelock's delay is six hours
  for:
  - notes
- id: admin-critical
  call: '0xeb9b85342c34f65af734c7bd4a149c86c472bc00'
  fn: admin()(address)
  is: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  says: the executor is the admin of the Critical timelock
  for:
  - notes
- id: delay-critical
  call: '0xeb9b85342c34f65af734c7bd4a149c86c472bc00'
  fn: delay()(uint256)
  is: 3600
  says: the Critical timelock's delay is one hour
  for:
  - notes
- id: beacon-owner
  call: '0xfc08aadc7a1a93857f6296c3fb78aba1d286533a'
  fn: owner()(address)
  is: '0xd969e79406c35e80750aaae061d402aab9325714'
  says: the Normal timelock owns the beacon that gives Venus's Ethereum vTokens their code
  for:
  - what
  - evidence-2
  - justification
- id: vweth-beacon
  storage: '0x7c8ff7d2a1372433726f879bd945ffb250b94c65'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0xfc08aadc7a1a93857f6296c3fb78aba1d286533a'
  says: the Core pool's vWETH market runs on that beacon
  for:
  - evidence-2
  - whose
- id: vweth-cash
  call: '0x7c8ff7d2a1372433726f879bd945ffb250b94c65'
  fn: getCash()(uint256)
  is: 201130155338005194757
  says: the vWETH market holds about 201 WETH of its suppliers' funds
  for:
  - evidence-2
  - whose
  - notes
- id: vusdt-cash
  call: '0x8c3e3821259b82ffb32b2450a95d2dcbf161c24e'
  fn: getCash()(uint256)
  is: 266229562872
  says: the Core pool's vUSDT market holds about 266,230 USDT
  for:
  - notes
- id: guardian
  call: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  fn: guardian()(address)
  is: '0x285960c5b22fd66a736c7136967a3eb15e93cc67'
  says: the guardian that may cancel a queued proposal is 0x285960c5
  for:
  - notes
- id: cancel
  source: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  file: contracts/Cross-chain/OmnichainGovernanceExecutor.sol
  line: 240
  has: 'require(msg.sender == guardian, "OmnichainGovernanceExecutor::cancel: sender must be guardian");'
  says: only the guardian can cancel a queued proposal before it runs
  for:
  - notes
- id: config-only
  source: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  file: contracts/Cross-chain/OmnichainGovernanceExecutor.sol
  line: 157
  has: function setSrcChainId(uint16 srcChainId_) external onlyOwner {
  says: the owner can reconfigure the executor (source chain, timelocks, LayerZero config) but not replace its code
  for:
  - upgradeable
  - action
- id: comptroller-beacon
  call: '0xae2c3f21896c02510aa187bda0791cda77083708'
  fn: owner()(address)
  is: '0xd969e79406c35e80750aaae061d402aab9325714'
  says: the Normal timelock also owns the comptroller beacon
  for:
  - notes
- id: owner-owner
  call: '0x87ed3fd3a25d157637b955991fb1b41b566916ba'
  fn: owner()(address)
  is: '0xd969e79406c35e80750aaae061d402aab9325714'
  says: the executor's owner is itself owned by the Normal timelock
  for:
  - notes
- id: guardian-safe
  call: '0x285960c5b22fd66a736c7136967a3eb15e93cc67'
  fn: getThreshold()(uint256)
  is: 3
  says: the guardian is a Safe with a threshold of 3
  for:
  - notes
- id: deploy
  ref: https://github.com/VenusProtocol/governance-contracts/blob/46139ec948a8d2035d749e22088952e67fbde4b5/deployments/ethereum/OmnichainGovernanceExecutor.json
  says: Venus's own deployment file lists this address as its OmnichainGovernanceExecutor on Ethereum
  for:
  - project
- id: team-source
  source: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  file: contracts/Cross-chain/OmnichainGovernanceExecutor.sol
  line: 17
  has: https://github.com/VenusProtocol/governance-contracts
  says: the verified source names Venus Protocol's governance repository as its security contact
  for:
  - project
- id: team-author
  source: '0xd70ffb56e4763078b8b814c0b48938f35d83be0c'
  file: contracts/Cross-chain/BaseOmnichainControllerDest.sol
  line: 11
  has: '@author Venus'
  says: the base contract it inherits is authored by Venus
  for:
  - project
sources:
- who: "skylenet:T-01a260b2-1ae4-70b5-80bc-56e07cfd48bd"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26175-2539-760f-a485-88c5929eb6bd, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: lzReceive queues trusted-remote proposals into the three timelocks it administers, four ECDSA DVNs are required, the Normal timelock owns the vToken and comptroller beacons, and the guardian cancel path matches the source. No other card covers this address."
  claims: "2b15770b640f8610db0569975a7746bc5f431dedca0d72ffcaf48b1606dbc16b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block; the new team checks back contract.project from the verified source or the chain, and the card is otherwise unchanged."
  claims: "cf86dbfda0a85ba7c4906045c181603d6137e8aec48bd5426cbce70903b5e206"
related:
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

Venus governs its Ethereum markets from BNB Chain: this executor queues each proposal LayerZero delivers into timelocks, one of which can upgrade the markets. LayerZero accepts it once four ECDSA-signing verifier networks attest it. Forging their keys queues an upgrade that drains the markets.

## Evidence

- [lzReceive](https://etherscan.io/address/0xd70ffb56e4763078b8b814c0b48938f35d83be0c#code) queues the calls of any proposal the endpoint delivers from the trusted sender, and LayerZero requires four ECDSA DVNs for this executor.
- The executor is admin of Venus's [Normal timelock](https://etherscan.io/address/0xd969e79406c35e80750aaae061d402aab9325714), which owns the beacon of the vTokens, such as [vWETH](https://etherscan.io/address/0x7c8ff7d2a1372433726f879bd945ffb250b94c65), holding 201 WETH.

## Reviewer notes

### Mechanism

The LayerZero v1 endpoint 0x66a71dce calls lzReceive after its receive library, ReceiveUln301 0x245b6e8f, has the message verified; for this executor and chain 102 the config requires all of 4 DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433), each of which checks an ECDSA signer quorum and has its own card. LzApp then requires the source address to equal the trusted sender 0x36a69de6 on BNB Chain (lines 46-47), and _blockingLzReceive requires srcChainId 102. _nonblockingLzReceive decodes targets, values, signatures and calldatas with a proposal type, checks the daily command limit and queues every call in that type's timelock (line 447), with eta = now + the timelock's delay: Normal 2 days, Fast-track 6 hours, Critical 1 hour. After the eta anyone calls execute, which runs executeTransaction on the timelock (line 217). The executor is admin of all three timelocks; the Normal timelock owns the vToken beacon 0xfc08aadc and the comptroller beacon, so an upgrade of either replaces the code of every market that runs on it, vWETH among them. The one human check is the guardian 0x285960c5, a 3-of-n Safe, which can cancel a queued proposal (line 240) within the delay. The executor is not upgradeable; its owner 0x87ed3fd3, a contract owned by the Normal timelock, can change the source chain, timelocks and LayerZero config, so a fix also passes through this executor.

### Checks


- eth_getCode at block 26,600,000: 18,652 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,600,000: 0x87ed3fd3a25d157637b955991fb1b41b566916ba
- Sourcify/Blockscout for 0xd70ffb56e4763078b8b814c0b48938f35d83be0c: verified, name OmnichainGovernanceExecutor
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0

- Value: the header is 0 because the executor holds nothing; what it administers at the block includes vWETH 201.1 WETH and vUSDT 266,230 USDT in cash (getCash); other markets were not read one by one.
- The four DVNs have PQ-5 cards; this card covers the executor that runs governance on their verdict. A guardian cancel is a second check only while someone watches. A forged beacon upgrade goes through the Normal timelock, so it waits two days; a forged Critical proposal runs after one hour, with whatever powers that timelock holds (not read).
- Rated MEDIUM by step 2: the fix is a LayerZero config change by Venus governance to post-quantum verifiers, once DVNs offer them (several parties).
- No card or review row on this address before (find.py: no hit).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: second reading for #1404; MEDIUM kept. "Every market" narrowed to the markets on the beacon; the timelock delays and the executor's owner backed by reads.
- 2026-12-12: #2049: venus kept, backed by the verified source.
