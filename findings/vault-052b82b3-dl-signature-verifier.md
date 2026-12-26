---
id: vault-052b82b3-dl-signature-verifier
format: 2
title: Socket wstETH vault pays out on quantum-forgeable ECDSA relayer keys
status: confirmed
severity: MEDIUM
justification: "Forged relayer signatures would release new deposits if the owner reopens the vault; it is closed and empty now."
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  name: Vault
  project: socket
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x052b82b3a096a592f3f28d4736c4796445bb98ef#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xb0bbff6311b7f245761a7846d3ce7b1b100c1836'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: "Keep the vault closed. Before reopening it, move Socket's transmitters, executors and watchers to post-quantum signatures."
evidence_level: source
checks:
- id: project
  source: '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  file: RescueBase.sol
  line: 9
  has: This contract implements Socket's IPlug
  says: the vault's verified source is built on Socket
  for:
  - project
- id: inbound
  source: '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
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
  source: '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  file: Vault.sol
  line: 120
  has: ERC20(token).safeTransfer(receiver_, amount_);
  says: and pays the receiver from the vault
  for:
  - what
  - evidence-1
  - justification
- id: only-conn
  source: '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  file: Base.sol
  line: 201
  has: if (!validConnectors[msg.sender]) revert InvalidConnector();
  says: only a valid connector may deliver a message
  for:
  - notes
- id: conn
  call: '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  fn: validConnectors(address)(bool)
  args:
  - '0x4e83292d5cacf05b85bed2c3d4a6056f42ee1738'
  is: true
  says: connector 0x4e83292d is valid
  for:
  - what
  - notes
- id: token
  call: '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  fn: token()(address)
  is: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  says: the vault holds wstETH
  for:
  - what
  - whose
- id: deposit
  source: '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  file: Vault.sol
  line: 126
  has: ERC20(token).safeTransferFrom(msg.sender, address(this), amount_);
  says: users lock tokens in the vault when they bridge out
  for:
  - what
  - whose
- id: plug
  source: '0x4e83292d5cacf05b85bed2c3d4a6056f42ee1738'
  file: ConnectorPlug.sol
  line: 68
  has: bridge__.receiveInbound(siblingChainSlug_, payload_);
  says: the connector passes on whatever Socket delivers
  for:
  - what
  - notes
- id: conn-socket
  call: '0x4e83292d5cacf05b85bed2c3d4a6056f42ee1738'
  fn: socket__()(address)
  is: '0x943ac2775928318653e91d350574436a1b9b16f9'
  says: the connector trusts Socket 0x943ac277
  for:
  - what
  - notes
- id: plugcfg
  call: '0x943ac2775928318653e91d350574436a1b9b16f9'
  data: '0x6f38f8700000000000000000000000004e83292d5cacf05b85bed2c3d4a6056f42ee1738000000000000000000000000000000000000000000000000000000004ef9663e'
  is: '0x000000000000000000000000880997ed94dd2098395d2b3ecdb1c93026894106000000000000000000000000d5a83a40f262e2247e6566171f9adc76b745f5cd000000000000000000000000d5a83a40f262e2247e6566171f9adc76b745f5cd000000000000000000000000c3c3c70c0a8540d02142ff9a90189d85e7f508a5000000000000000000000000e011d103e516089e6825a3c825899ed63979e903'
  says: messages to the connector from chain 1324967486 go through FastSwitchboard 0xd5a83a40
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
  - '1324967486'
  is: 2
  says: two watchers serve this path
  for:
  - notes
- id: path-open
  call: '0xd5a83a40f262e2247e6566171f9adc76b745f5cd'
  fn: isPathTripped(uint32)(bool)
  args:
  - '1324967486'
  is: false
  says: the path from chain 1324967486 is not tripped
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
  - '1324967486'
  - '0xfbc5ea2525bb827979e4c33b237cd47bcb8f81c5'
  is: true
  says: 0xfbc5ea25 may transmit packets from chain 1324967486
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
  file: ExecutionManager.sol
  line: 187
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
  call: '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  fn: hook__()(address)
  is: '0x835531a17d01df9ece37fd197e6b232fcda981b3'
  says: the vault's hook is 0x835531a1
  for:
  - notes
- id: limit
  call: '0x835531a17d01df9ece37fd197e6b232fcda981b3'
  fn: getCurrentReceivingLimit(address)(uint256)
  args:
  - '0x4e83292d5cacf05b85bed2c3d4a6056f42ee1738'
  is: 0
  says: "the receiving limit of the vault's connector is 0 at the block, so messages pay nothing"
  for:
  - what
  - justification
  - action
  - notes
- id: pools
  call: '0x835531a17d01df9ece37fd197e6b232fcda981b3'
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
  source: '0x4e83292d5cacf05b85bed2c3d4a6056f42ee1738'
  file: ConnectorPlug.sol
  line: 90
  has: function connect(
  says: the connector's owner can connect it to another switchboard
  for:
  - action
  - notes
- id: set-conn
  source: '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  file: Base.sol
  lines:
  - 79
  - 82
  has: function updateConnectorStatus(
  says: the vault's owner turns connectors on and off
  for:
  - notes
- id: proposed
  logs: '0x943ac2775928318653e91d350574436a1b9b16f9'
  topic: '0x4b8e305abfc214d75df6e3d0b37dc1b2e6e93726d472df847f312d190dcf8704'
  from: 26599001
  to: 26600000
  topics:
  - '0x000000000000000000000000fbc5ea2525bb827979e4c33b237cd47bcb8f81c5'
  has: '0x4ef9663e'
  says: the transmitter proposed packets from chain 1324967486 in the 1,000 blocks to block 26,600,000
  for:
  - what
  - notes
- id: owner-key
  code: '0xb0bbff6311b7f245761a7846d3ce7b1b100c1836'
  is: empty
  says: the vault's owner is a key, not a contract
  for:
  - notes
- id: old-conn
  call: '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  fn: validConnectors(address)(bool)
  args:
  - '0xcb473d87a56b4609a695753711f727e5c4335ccf'
  is: false
  says: the earlier connector 0xcb473d87 is switched off
  for:
  - notes
- id: held
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  is: 0
  says: the vault holds no wstETH at the block
  for:
  - what
  - whose
  - notes
- id: held-before
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x052b82b3a096a592f3f28d4736c4796445bb98ef'
  is: 8528966130770567667
  at: 26600000
  says: at block 26,600,000 it held 8.53 wstETH
  for:
  - what
  - notes
- id: "owner-vault"
  call: "0x052b82b3a096a592f3f28d4736c4796445bb98ef"
  fn: "owner()(address)"
  is: "0xb0bbff6311b7f245761a7846d3ce7b1b100c1836"
  says: "the vault's owner is 0xb0bbff63"
  for: [notes]
- id: "owner-hook"
  call: "0x835531a17d01df9ece37fd197e6b232fcda981b3"
  fn: "owner()(address)"
  is: "0xb0bbff6311b7f245761a7846d3ce7b1b100c1836"
  says: "the hook's owner is 0xb0bbff63"
  for: [notes]
- id: "owner-conn"
  call: "0x4e83292d5cacf05b85bed2c3d4a6056f42ee1738"
  fn: "owner()(address)"
  is: "0xb0bbff6311b7f245761a7846d3ce7b1b100c1836"
  says: "the connector's owner is 0xb0bbff63"
  for: [notes]
- id: "updater-role"
  call: "0x835531a17d01df9ece37fd197e6b232fcda981b3"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x129109734c476f17817fbe7bcf461de566dcce58e4c0cb61b62d1b9af26fe47f", "0xb0bbff6311b7f245761a7846d3ce7b1b100c1836"]
  is: true
  says: "the hook's owner holds LIMIT_UPDATER_ROLE"
  for: [what, justification, action, notes]
- id: "limit-guard"
  source: "0x835531a17d01df9ece37fd197e6b232fcda981b3"
  file: "LimitPlugin.sol"
  line: 47
  has: "external onlyRole(LIMIT_UPDATER_ROLE)"
  says: "only a LIMIT_UPDATER_ROLE holder can change the limit"
  for: [what, justification, action, notes]
- id: "limit-grant"
  source: "0x835531a17d01df9ece37fd197e6b232fcda981b3"
  file: "LimitHook.sol"
  line: 22
  has: "_grantRole(LIMIT_UPDATER_ROLE, owner_);"
  says: "the hook gives its owner the limit updater role"
  for: [notes]
- id: "limit-params"
  call: "0x835531a17d01df9ece37fd197e6b232fcda981b3"
  fn: "getReceivingLimitParams(address)((uint256,uint256,uint256,uint256))"
  args: ["0x4e83292d5cacf05b85bed2c3d4a6056f42ee1738"]
  is: [1797945887, 0, 0, 340282366920938463463374607431768211455]
  says: "the receiving limit has maxLimit 0 and ratePerSecond 0"
  for: [what, justification, notes]
- id: "limit-log"
  logs: "0x835531a17d01df9ece37fd197e6b232fcda981b3"
  topic: "0x19863caed14ed012a54f927e56250018b7ac3c04fd197e0edf23369f75a6ccd4"
  from: 26686221
  to: 26686221
  has: "4e83292d5cacf05b85bed2c3d4a6056f42ee173800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "the owner set this connector's receiving limit to 0 at block 26,686,221"
  for: [what, justification, notes]
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveInbound pays the decoded amount (Vault 120) once Socket runs a transmitter-proposed, executor-signed message the FastSwitchboard allows; all guards read open at the block."
  claims: "8eb86fdbc7374e057e50329c2f7e641ffce8ff36ddd44ae3c0cfd4483fa36571"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read at block 26,700,000: the owner set the connector's receiving limit to 0 and the vault is empty, so no message pays today. The owner can reopen it, and Socket still recovers its relayers with ECDSA: MEDIUM kept."
  claims: "b59d934073b7770bc5856a24838fc6a189fe5f7cef50e514d3a2765b0d28ef55"
- who: "skylenet:T-01a2ad6d-ec13-72af-80fc-7222585049c7, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: all checks re-run at block 26,700,000. The vault is empty with receiving limit 0, the owner holds LIMIT_UPDATER_ROLE, and the MEDIUM rating holds."
  claims: "2c66a8838ec1ec37e2a3156e310428a9ec4c4a8cd350d55bed416b8d9d911ded"
related:
- vault-dff78a94-dl-signature-verifier
- signatureverifier-f1abf110-dl-signature-verifier
---

## What happens

Socket messages, which its relayers sign with ECDSA, release the wstETH in this vault. The 8.53 wstETH it held have been moved out, and its owner has set the payout limit to zero. If the owner reopens it, a quantum attacker who derives the relayers' keys can take new deposits.

## Evidence

- The [vault](https://etherscan.io/address/0x052b82b3a096a592f3f28d4736c4796445bb98ef#code) pays the receiver and amount named in a delivered message.
- Its [switchboard](https://etherscan.io/address/0xd5a83a40f262e2247e6566171f9adc76b745f5cd#code) accepts a packet no watcher attested once two hours pass, unless a watcher trips it.
- Socket's [transmit](https://etherscan.io/address/0xed037afbffc65a94e9cc592947e851fb2f730341#code) and [execution](https://etherscan.io/address/0x98cad9a205f1f7a7150241ef2d565d1702bce57c#code) managers recover signers with ECDSA.

## Reviewer notes

### Mechanism

receiveInbound runs only for a valid connector; connector 0x4e83292d passes on what Socket 0x943ac277 delivers from chain 1324967486. Socket stores a packet root a transmitter signed, then runs a message an executor signed once FastSwitchboard 0xd5a83a40 allows the packet: two watchers attest, or two hours pass. Fewest keys: transmitter 0xfbc5ea25 and executor 0x42639d8f, two keys with no code, since the timeout needs no watcher; any one watcher can still trip a forged proposal within the two hours (tripProposal), which only an un-trip role holder can reverse. Guards read at the block: connector valid, path and switchboard not tripped, the limit hook keeps no pool; the transmitter proposed packets from this chain in the 1,000 blocks to block 26,600,000. The owner 0xb0bbff63, a single key, turns connectors on and off and owns the connector and hook. Fix: Socket governance replaces the managers and the owner reconnects; several parties act, so MEDIUM.

At block 26,700,000 the vault is closed and empty: the owner set the hook's receiving limit to 0 at block 26,686,221, after the balance had left. The owner can raise them again with one call, so the card stays.

### Checks

- eth_getCode at block 26,700,000: 13,282 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() of the vault, hook and connector at block 26,700,000: 0xb0bbff6311b7f245761a7846d3ce7b1b100c1836
- the hook's LIMIT_UPDATER_ROLE is held by that owner; the receiving limit has maxLimit 0 and ratePerSecond 0
- Sourcify/Blockscout/Routescan for 0x052b82b3a096a592f3f28d4736c4796445bb98ef: verified, name Vault
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Role holders read with hasRole at the block; a RoleGranted log scan missed the transmitter's grant, so it is not used as a full list of holders.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-13: judgment written for #2353; proposed MEDIUM.
- 2026-12-13: second reading for #2371 (casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73): path re-traced in source; any watcher can trip a forged proposal, so the two-hour claim is narrowed; balance and deposit checks added; liveness window narrowed to 1,000 blocks, whose backed by the balance and the deposit line.
- 2026-12-25: #5329: re-read at block 26,700,000. The value was $15,709 at block 26,600,000; messages delivered through Socket moved it to Reya's Safe 0x0f575355 between blocks 26,657,023 and 26,685,962. The limit is 0 since. MEDIUM kept: reopening it needs the same fix.
- 2026-12-25: second reading (#5348): checks added for the owners of the vault, hook and connector, the hook's LIMIT_UPDATER_ROLE and the limit update; MEDIUM kept.
