---
id: vault-2f87464d-dl-signature-verifier
format: 2
title: Socket KINTO vault could pay out on quantum-forgeable ECDSA relayer keys
status: confirmed
severity: MEDIUM
justification: "The switch keeps users' KINTO inside; open, two forged keys take it. The fix is a new connector by the vault's owner."
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-10
block: 26600000
contract:
  address: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  name: Vault
  project: socket
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2f87464d5f5356db350dcb302fe28040986783a7#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xf152abda9e4ce8b134ef22dc3c6ace19c4895d82'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: "List a new connector that checks a post-quantum signature, so that holders get their KINTO back; keep the old one off."
evidence_level: source
checks:
- id: project
  source: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  file: RescueBase.sol
  line: 9
  has: This contract implements Socket's IPlug
  says: the vault's verified source is built on Socket
  for:
  - project
- id: inbound
  source: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  file: Vault.sol
  lines:
  - 68
  - 77
  has: function receiveInbound( uint32 siblingChainSlug_, bytes memory payload_ ) external payable override nonReentrant { ( address receiver, uint256 unlockAmount,
  says: receiveInbound decodes a receiver and an amount from the message
  for:
  - what
  - evidence-1
- id: pay
  source: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  file: Vault.sol
  line: 120
  has: ERC20(token).safeTransfer(receiver_, amount_);
  says: and pays the receiver from the vault
  for:
  - what
  - evidence-1
  - justification
- id: only-conn
  source: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  file: Base.sol
  line: 199
  has: if (!validConnectors[msg.sender]) revert InvalidConnector();
  says: only a valid connector may deliver a message
  for:
  - notes
- id: conn
  call: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  fn: validConnectors(address)(bool)
  args:
  - '0xa7384185a6428e6b0d33199256fe67b6fa5d8e40'
  is: false
  says: connector 0xa7384185 is switched off
  for:
  - what
  - notes
- id: token
  call: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  fn: token()(address)
  is: '0x2367c8395a283f0285c6e312d5aa15826f1fea25'
  says: the vault holds KINTO
  for:
  - what
- id: held
  call: '0x2367c8395a283f0285c6e312d5aa15826f1fea25'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f87464d5f5356db350dcb302fe28040986783a7'
  is: 1574722222222222222219505
  says: the vault holds 1,574,722.22 KINTO
  for:
  - what
- id: deposit
  source: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  file: Vault.sol
  line: 126
  has: ERC20(token).safeTransferFrom(msg.sender, address(this), amount_);
  says: users lock tokens in the vault when they bridge out
  for:
  - what
- id: plug
  source: '0xa7384185a6428e6b0d33199256fe67b6fa5d8e40'
  file: ConnectorPlug.sol
  line: 52
  has: bridge__.receiveInbound(siblingChainSlug_, payload_);
  says: the connector passes on whatever Socket delivers
  for:
  - what
  - notes
- id: conn-socket
  call: '0xa7384185a6428e6b0d33199256fe67b6fa5d8e40'
  fn: socket__()(address)
  is: '0x943ac2775928318653e91d350574436a1b9b16f9'
  says: the connector trusts Socket 0x943ac277
  for:
  - what
  - notes
- id: plugcfg
  call: '0x943ac2775928318653e91d350574436a1b9b16f9'
  data: '0x6f38f870000000000000000000000000a7384185a6428e6b0d33199256fe67b6fa5d8e400000000000000000000000000000000000000000000000000000000000001ecf'
  is: '0x0000000000000000000000000bf0dcefa8d7e31d18cef882a74499fa277f088c000000000000000000000000d5a83a40f262e2247e6566171f9adc76b745f5cd000000000000000000000000d5a83a40f262e2247e6566171f9adc76b745f5cd000000000000000000000000d689ad4c7808c870ad3e2a4e40f2794f80c6efaa0000000000000000000000001806ebf6adc16ba02fca60c01e903ce81fa06922'
  says: messages to the connector from chain 7887 go through FastSwitchboard 0xd5a83a40
  for:
  - notes
- id: transmit
  source: '0x943ac2775928318653e91d350574436a1b9b16f9'
  file: SocketDst.sol
  line: 120
  has: (address transmitter, bool isTransmitter) = transmitManager__
  says: Socket accepts a packet root signed by a transmitter
  for:
  - what
  - notes
- id: executor
  source: '0x943ac2775928318653e91d350574436a1b9b16f9'
  file: SocketDst.sol
  line: 205
  has: (address executor, bool isValidExecutor) = executionManager__
  says: and runs a message signed by an executor
  for:
  - what
  - notes
- id: timeout
  source: '0xd5a83a40f262e2247e6566171f9adc76b745f5cd'
  file: FastSwitchboard.sol
  line: 209
  has: if (block.timestamp - proposeTime_ > timeoutInSeconds) return true;
  says: after the timeout the switchboard passes a packet no watcher attested, if no one tripped it
  for:
  - what
  - evidence-2
  - notes
- id: timeout-s
  call: '0xd5a83a40f262e2247e6566171f9adc76b745f5cd'
  fn: timeoutInSeconds()(uint256)
  is: 7200
  says: the timeout is two hours
  for:
  - evidence-2
  - notes
- id: trip-guard
  source: '0xd5a83a40f262e2247e6566171f9adc76b745f5cd'
  file: FastSwitchboard.sol
  line: 200
  has: isProposalTripped[packetId_][proposalCount_] ||
  says: a tripped proposal is refused even after the timeout
  for:
  - what
  - evidence-2
  - notes
- id: trip
  source: '0xd5a83a40f262e2247e6566171f9adc76b745f5cd'
  file: SwitchboardBase.sol
  line: 260
  has: isProposalTripped[packetId_][proposalCount_] = true;
  says: any one watcher's signature trips a proposal
  for:
  - what
  - evidence-2
  - notes
- id: watchers
  call: '0xd5a83a40f262e2247e6566171f9adc76b745f5cd'
  fn: totalWatchers(uint32)(uint256)
  args:
  - '7887'
  is: 1
  says: one watcher serves this path
  for:
  - notes
- id: path-open
  call: '0xd5a83a40f262e2247e6566171f9adc76b745f5cd'
  fn: isPathTripped(uint32)(bool)
  args:
  - '7887'
  is: false
  says: the path from chain 7887 is not tripped
  for:
  - notes
- id: global-open
  call: '0xd5a83a40f262e2247e6566171f9adc76b745f5cd'
  fn: isGlobalTipped()(bool)
  is: false
  says: the switchboard is not tripped globally
  for:
  - notes
- id: attest
  source: '0xd5a83a40f262e2247e6566171f9adc76b745f5cd'
  file: FastSwitchboard.sol
  line: 108
  has: address watcher = signatureVerifier__.recoverSigner(
  says: watchers sign attestations recovered by the signature verifier
  for:
  - notes
- id: sv-fsb
  call: '0xd5a83a40f262e2247e6566171f9adc76b745f5cd'
  fn: signatureVerifier__()(address)
  is: '0xf1abf110d1b6ff0e2e8c05dd64fbf9eba4d8af98'
  says: the switchboard recovers signers with SignatureVerifier 0xf1abf110
  for:
  - what
  - evidence-2
  - justification
- id: tm
  call: '0x943ac2775928318653e91d350574436a1b9b16f9'
  fn: transmitManager__()(address)
  is: '0xed037afbffc65a94e9cc592947e851fb2f730341'
  says: Socket's transmit manager is 0xed037afb
  for:
  - notes
- id: sv-tm
  call: '0xed037afbffc65a94e9cc592947e851fb2f730341'
  fn: signatureVerifier__()(address)
  is: '0xf1abf110d1b6ff0e2e8c05dd64fbf9eba4d8af98'
  says: which recovers transmitters with the same verifier
  for:
  - what
  - evidence-3
  - justification
- id: tm-rec
  source: '0xed037afbffc65a94e9cc592947e851fb2f730341'
  file: TransmitManager.sol
  line: 82
  has: address transmitter = signatureVerifier__.recoverSigner(
  says: the transmitter is the recovered signer
  for:
  - evidence-3
- id: transmitter
  call: '0xed037afbffc65a94e9cc592947e851fb2f730341'
  fn: hasRoleWithSlug(bytes32,uint32,address)(bool)
  args:
  - '0xd6a0f92c822ccba0fa91b30f08f085e68bc8eb3bb140aa16f8dc33ea47eb6cf2'
  - '7887'
  - '0xfbc5ea2525bb827979e4c33b237cd47bcb8f81c5'
  is: true
  says: 0xfbc5ea25 may transmit packets from chain 7887
  for:
  - what
  - notes
- id: tx-key
  code: '0xfbc5ea2525bb827979e4c33b237cd47bcb8f81c5'
  is: empty
  says: the transmitter is a key, not a contract
  for:
  - notes
- id: em
  call: '0x943ac2775928318653e91d350574436a1b9b16f9'
  fn: executionManager__()(address)
  is: '0x98cad9a205f1f7a7150241ef2d565d1702bce57c'
  says: Socket's execution manager is 0x98cad9a2
  for:
  - notes
- id: sv-em
  call: '0x98cad9a205f1f7a7150241ef2d565d1702bce57c'
  fn: signatureVerifier__()(address)
  is: '0xf1abf110d1b6ff0e2e8c05dd64fbf9eba4d8af98'
  says: which recovers executors with the same verifier
  for:
  - what
  - evidence-3
  - justification
- id: em-rec
  source: '0x98cad9a205f1f7a7150241ef2d565d1702bce57c'
  file: ExecutionManagerDF.sol
  line: 197
  has: executor = signatureVerifier__.recoverSigner(packedMessage, sig);
  says: the executor is the recovered signer
  for:
  - evidence-3
- id: executor-role
  call: '0x98cad9a205f1f7a7150241ef2d565d1702bce57c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x42639d8fd154b72472e149a7d5ac13fa280303d9'
  is: true
  says: 0x42639d8f may execute messages
  for:
  - what
  - notes
- id: ex-key
  code: '0x42639d8fd154b72472e149a7d5ac13fa280303d9'
  is: empty
  says: the executor is a key, not a contract
  for:
  - notes
- id: hook
  call: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  fn: hook__()(address)
  is: '0x7851dfc291573eaa50b25755ccdf059d0fd5029c'
  says: the vault's hook is 0x7851dfc2
  for:
  - notes
- id: limit
  call: '0x7851dfc291573eaa50b25755ccdf059d0fd5029c'
  fn: getCurrentReceivingLimit(address)(uint256)
  args:
  - '0xa7384185a6428e6b0d33199256fe67b6fa5d8e40'
  is: 500000000000000000000000
  says: the connector's current receiving limit is 500,000 KINTO, less than the vault holds
  for:
  - notes
- id: pools
  call: '0x7851dfc291573eaa50b25755ccdf059d0fd5029c'
  fn: useControllerPools()(bool)
  is: false
  says: the hook keeps no per-connector pool
  for:
  - notes
- id: set-tm
  source: '0x943ac2775928318653e91d350574436a1b9b16f9'
  file: SocketBase.sol
  line: 124
  has: function setTransmitManager(
  says: Socket governance can replace the transmit manager
  for:
  - action
  - notes
- id: set-em
  source: '0x943ac2775928318653e91d350574436a1b9b16f9'
  file: SocketBase.sol
  line: 110
  has: function setExecutionManager(
  says: and the execution manager
  for:
  - action
  - notes
- id: reconnect
  source: '0xa7384185a6428e6b0d33199256fe67b6fa5d8e40'
  file: ConnectorPlug.sol
  line: 74
  has: function connect(
  says: the connector's owner can connect it to another switchboard
  for:
  - action
  - notes
- id: set-conn
  source: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  file: Base.sol
  lines:
  - 79
  - 82
  has: function updateConnectorStatus(
  says: the vault's owner turns connectors on and off
  for:
  - notes
- id: owner-safe
  call: '0xf152abda9e4ce8b134ef22dc3c6ace19c4895d82'
  fn: getThreshold()(uint256)
  is: 2
  says: the vault's owner is a Safe needing 2 signatures
  for:
  - notes
- id: switched-off
  logs: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  topic: '0x857309f1a328784e9fc9749624be5d32fd8e7afab58e7fe9a218dd613a37f15c'
  from: 22120137
  to: 22120137
  count: 1
  has: a7384185a6428e6b0d33199256fe67b6fa5d8e40
  says: the vault switched connector 0xa7384185 off at block 22,120,137
  for:
  - what
  - notes
- id: only-connector
  logs: '0x2f87464d5f5356db350dcb302fe28040986783a7'
  topic: '0x857309f1a328784e9fc9749624be5d32fd8e7afab58e7fe9a218dd613a37f15c'
  from: 20162145
  count: 2
  has: a7384185a6428e6b0d33199256fe67b6fa5d8e40
  says: since creation at block 20,162,145, exactly two ConnectorStatusUpdated events, both naming 0xa7384185 (on, then off)
  for:
  - what
  - notes
- id: new-connector
  call: "0x2f87464d5f5356db350dcb302fe28040986783a7"
  data: "0xe272ad3f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0xf152abda9e4ce8b134ef22dc3c6ace19c4895d82"
  is: "0x"
  says: "the owner Safe can list another connector"
  for: [justification, action, notes]
- id: new-connector-other
  call: "0x2f87464d5f5356db350dcb302fe28040986783a7"
  data: "0xe272ad3f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0x5fc483c5"
  says: "another account cannot (OnlyOwner)"
  for: [notes]
- id: drop-hook
  call: "0x2f87464d5f5356db350dcb302fe28040986783a7"
  data: "0xaad48d8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf152abda9e4ce8b134ef22dc3c6ace19c4895d82"
  is: "0x"
  says: "the owner Safe can take the hook off, which holds the transfer limits"
  for: [action, notes]
- id: new-pays
  call: "0x2f87464d5f5356db350dcb302fe28040986783a7"
  data: "0x873ea7550000000000000000000000000000000000000000000000000000000000001ecf000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000014d75dcdb3333ec88d8f1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000"
  from: "0xcccccccccccccccccccccccccccccccccccccccc"
  is: "0x"
  override:
    "0x2f87464d5f5356db350dcb302fe28040986783a7":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000000000000000000000000000000000000000000000"
        "0xfedc2f5002906acfd1bb12d508f5f7500b7a26519b7c0415559dfea791f7005b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with a new connector listed and the hook off, that connector releases all the vault holds"
  for: [justification, action, notes]
- id: old-refused
  call: "0x2f87464d5f5356db350dcb302fe28040986783a7"
  data: "0x873ea7550000000000000000000000000000000000000000000000000000000000001ecf000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000014d75dcdb3333ec88d8f1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa7384185a6428e6b0d33199256fe67b6fa5d8e40"
  reverts_with: "0x5b0a7583"
  override:
    "0x2f87464d5f5356db350dcb302fe28040986783a7":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000000000000000000000000000000000000000000000"
        "0xfedc2f5002906acfd1bb12d508f5f7500b7a26519b7c0415559dfea791f7005b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "and the old connector is still refused (InvalidConnector)"
  for: [action, notes]
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a271b9-5e2a-731b-b70e-9d6a5cea7cc2, amp"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every guard and key re-read at the block; the only-connector logs check settles the dormancy: one connector ever, off since 22,120,137"
  claims: "4e0dc8ad61d965ee437c0d1be7fa63da4e2ce4ad7120c4872aa1e979ea9a165c"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the check em-rec changed: it now cites ExecutionManagerDF.sol line 197, the contract the execution manager's address runs (verified on Sourcify), where the executor is the signer recovered from the packet; the code is the same as the line it replaced. All 50 checks and the header facts re-ran ok at the block, and no claim, rating or impact changed."
  claims: "7f0eb44d9e2dfbb96908c5eb00f4aca5d802d58edfd49d9d928451aeea5ec880"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM as if open is right: the off connector strands users' KINTO, and the owner Safe can list a new connector (new-pays, old-refused). My run: 2 approvals pass the Safe, 1 reverts GS020."
  claims: "e86f1a5d60e4e7a2ba35b27ce5662c1a61abd5357e3303f8d0161f83457ed5a8"
related:
- vault-dff78a94-dl-signature-verifier
- signatureverifier-f1abf110-dl-signature-verifier
---

## What happens

This vault holds 1.57 million KINTO that users bridged out through Socket. Its only connector, to chain 7887, is switched off, so it releases nothing through it today: the path is dormant. If its owner switches it back on, forged ECDSA transmitter and executor keys release the vault.

## Evidence

- The [vault](https://etherscan.io/address/0x2f87464d5f5356db350dcb302fe28040986783a7#code) pays the receiver and amount named in a delivered message.
- Its [switchboard](https://etherscan.io/address/0xd5a83a40f262e2247e6566171f9adc76b745f5cd#code) accepts a packet no watcher attested once two hours pass, unless a watcher trips it.
- Socket's [transmit](https://etherscan.io/address/0xed037afbffc65a94e9cc592947e851fb2f730341#code) and [execution](https://etherscan.io/address/0x98cad9a205f1f7a7150241ef2d565d1702bce57c#code) managers recover signers with ECDSA.

## Reviewer notes

### Mechanism

receiveInbound runs only for a valid connector; connector 0xa7384185 passes on what Socket 0x943ac277 delivers from chain 7887. It is the only connector the vault has ever listed: its ConnectorStatusUpdated logs since its creation at block 20,162,145 hold exactly two events, the on at 20,170,173 and the off, both naming 0xa7384185. Socket stores a packet root a transmitter signed, then runs a message an executor signed once FastSwitchboard 0xd5a83a40 allows the packet: its watcher attests, or two hours pass. Fewest keys: transmitter 0xfbc5ea25 and executor 0x42639d8f, two keys with no code, since the timeout needs no watcher; any one watcher can still trip a forged proposal within the two hours (tripProposal), which only an un-trip role holder can reverse. The connector was switched off at block 22,120,137; every other guard is open, so switching it on reopens the path. The owner, a Safe needing 2 signatures (0xf152abda), turns connectors on and off and owns the connector. The connector's receiving limit (500,000 KINTO) is below what the vault holds (1.57 million), so a forged release would take at most that much per refill. Rated MEDIUM as if open (step 3, #5908): the switch keeps users' KINTO inside. The owner Safe has the fix: it lists a new connector (new-connector) and takes the hook off (drop-hook) or has limits set for it; that one then pays, the old one doesn't (new-pays, old-refused). The Safe must act before its owners' keys can be forged.

### Checks

- eth_getCode at block 26,600,000: 13,267 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() at block 26,600,000: 0xf152abda9e4ce8b134ef22dc3c6ace19c4895d82
- Role holders read with hasRole at the block; a RoleGranted log scan missed the transmitter's grant, so it is not used as a full list of holders.

### History

- 2026-12-14: settled for #2435 by skylenet:T-01a271b9-5e2a-731b-b70e-9d6a5cea7cc2: the only-connector question answered with a logs check over the vault's whole life (creation found at block 20,162,145 by eth_getCode bisection); moved to findings as confirmed, LOW kept.
- 2026-12-13: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-13: judgment written for #2353; proposed LOW.
- 2026-12-13: second reading for #2371 (casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73): path re-traced in source; any watcher can trip a forged proposal, so the two-hour claim is narrowed; balance and deposit checks added; liveness window narrowed to 1,000 blocks, whose emptied since the vault holds no priced token. LOW kept: nothing passes the off connector today, as for the dormant adapters myoftadapter-801642b6 and oftlockboxbridge-e0d147f2.
- 2026-12-24: the check of the executor's recovery now cites ExecutionManagerDF, the contract this address runs; its code there is the same.
- 2026-12-28: LOW to MEDIUM (#5908): users' KINTO is behind the switch; the fix is the owner's own.
