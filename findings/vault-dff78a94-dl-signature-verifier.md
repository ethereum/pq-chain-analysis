---
id: vault-dff78a94-dl-signature-verifier
format: 2
title: Socket USDC vault pays out on quantum-forgeable ECDSA relayer keys
status: confirmed
severity: MEDIUM
justification: "Forged relayer signatures would release new deposits if the owner reopens the vault; it is closed and empty now."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7"
  name: "Vault"
  project: socket
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb0bbff6311b7f245761a7846d3ce7b1b100c1836"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Keep the vault closed. Before reopening it, move Socket's transmitters, executors and watchers to post-quantum signatures."
evidence_level: source
checks:
- id: project
  source: '0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7'
  file: RescueBase.sol
  line: 9
  has: This contract implements Socket's IPlug
  says: the vault's verified source is built on Socket
  for:
  - project
- id: inbound
  source: '0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7'
  file: Vault.sol
  lines:
  - 67
  - 76
  has: function receiveInbound( uint32 siblingChainSlug_, bytes memory payload_ ) external payable override nonReentrant {
    ( address receiver, uint256 unlockAmount,
  says: receiveInbound decodes a receiver and an amount from the message
  for:
  - what
  - evidence-1
- id: pay
  source: '0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7'
  file: Vault.sol
  line: 119
  has: ERC20(token).safeTransfer(receiver_, amount_);
  says: and pays the receiver from the vault
  for:
  - what
  - evidence-1
  - justification
- id: only-conn
  source: '0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7'
  file: Base.sol
  line: 198
  has: if (!validConnectors[msg.sender]) revert InvalidConnector();
  says: only a valid connector may deliver a message
  for:
  - notes
- id: conn
  call: '0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7'
  fn: validConnectors(address)(bool)
  args:
  - '0x2dba37e679358125bab2132ddf5133d7d66f7d06'
  is: true
  says: connector 0x2dba37e6 is valid
  for:
  - what
  - notes
- id: token
  call: '0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault holds USDC
  for:
  - whose
- id: plug
  source: '0x2dba37e679358125bab2132ddf5133d7d66f7d06'
  file: ConnectorPlug.sol
  line: 52
  has: bridge__.receiveInbound(siblingChainSlug_, payload_);
  says: the connector passes on whatever Socket delivers
  for:
  - what
  - notes
- id: conn-socket
  call: '0x2dba37e679358125bab2132ddf5133d7d66f7d06'
  fn: socket__()(address)
  is: '0x943ac2775928318653e91d350574436a1b9b16f9'
  says: the connector trusts Socket 0x943ac277
  for:
  - what
  - notes
- id: plugcfg
  call: '0x943ac2775928318653e91d350574436a1b9b16f9'
  data: '0x6f38f8700000000000000000000000002dba37e679358125bab2132ddf5133d7d66f7d06000000000000000000000000000000000000000000000000000000004ef9663e'
  is: '0x000000000000000000000000807b2e8724cdf346c87eeff4e309bbfcb8681ec1000000000000000000000000d5a83a40f262e2247e6566171f9adc76b745f5cd000000000000000000000000d5a83a40f262e2247e6566171f9adc76b745f5cd000000000000000000000000c3c3c70c0a8540d02142ff9a90189d85e7f508a5000000000000000000000000e011d103e516089e6825a3c825899ed63979e903'
  says: messages to the connector from its sibling chain go through FastSwitchboard 0xd5a83a40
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
  says: the switchboard passes a packet without watcher attestations once the timeout has passed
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
- id: watchers
  call: '0xd5a83a40f262e2247e6566171f9adc76b745f5cd'
  fn: totalWatchers(uint32)(uint256)
  args:
  - '1324967486'
  is: 2
  says: two watchers serve this path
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
- id: hook
  call: '0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7'
  fn: hook__()(address)
  is: '0x4fb274909ffeef635270915a729dc40500c7260b'
  says: the vault's hook is a limit hook 0x4fb27490
  for:
  - notes
- id: limit
  call: '0x4fb274909ffeef635270915a729dc40500c7260b'
  fn: getCurrentReceivingLimit(address)(uint256)
  args:
  - '0x2dba37e679358125bab2132ddf5133d7d66f7d06'
  is: 0
  says: "the receiving limit of the vault's connector is 0 at the block, so messages pay nothing"
  for:
  - what
  - justification
  - action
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
  source: '0x2dba37e679358125bab2132ddf5133d7d66f7d06'
  file: ConnectorPlug.sol
  line: 74
  has: function connect(
  says: the connector's owner can connect it to another switchboard
  for:
  - action
  - notes
- id: held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7'
  is: 51469
  says: the vault holds 0.0515 USDC at the block
  for:
  - what
  - whose
  - notes
- id: held-before
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7'
  is: 1980327077297
  at: 26600000
  says: at block 26,600,000 it held 1,980,327.08 USDC
  for:
  - what
  - notes
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveInbound (Vault.sol:67-91) pays what Socket delivers; SocketDst checks ECDSA transmitter/executor signers and FastSwitchboard.allowPacket passes after 7200s; no trip set at block"
  claims: "8a321f808f4ee40ee8afad1f6b50e1d64b7f3e1b5cb974e05f2b5501da36509c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read at block 26,700,000: the owner set the connector's receiving limit to 0 and the vault is empty, so no message pays today. The owner can reopen it, and Socket still recovers its relayers with ECDSA: MEDIUM kept."
  claims: "621d581627d8e210434988ea1277dd49f604347b848777b2630cf6d33c5639d9"
related:
- signatureverifier-f1abf110-dl-signature-verifier
---

## What happens

Socket messages, which its relayers sign with ECDSA, release the USDC in this vault. The 1.98 million USDC it held have been moved out, and its owner has set the payout limit to zero. If the owner reopens it, a quantum attacker who derives the relayers' keys can take new deposits.

## Evidence

- The [vault](https://etherscan.io/address/0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7#code) pays the receiver and amount named in a delivered message.
- Its [switchboard](https://etherscan.io/address/0xd5a83a40f262e2247e6566171f9adc76b745f5cd#code) accepts a packet without watchers once two hours have passed.
- Socket's [transmit](https://etherscan.io/address/0xed037afbffc65a94e9cc592947e851fb2f730341#code) and [execution](https://etherscan.io/address/0x98cad9a205f1f7a7150241ef2d565d1702bce57c#code) managers recover signers with ECDSA.

## Reviewer notes

### Mechanism

receiveInbound runs only for a valid connector; connector 0x2dba37e6 passes on what Socket 0x943ac277 delivers. Socket stores a packet root a transmitter signed, then executes a message an executor signed if the switchboard allows the packet. FastSwitchboard 0xd5a83a40 allows it once two watchers attest or two hours pass. Transmitter, executor and watcher signatures all go through the carded SignatureVerifier.  Fix: Socket governance replaces the managers and the connector's owner reconnects; several parties act, so MEDIUM.

At block 26,700,000 the vault is closed and empty: the owner set the hook's receiving limits to 0 at blocks 26,686,176 to 26,686,221, after the balance had left. The owner can raise them again with one call, so the card stays.

### Checks

- eth_getCode at block 26,700,000: 13,267 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xb0bbff6311b7f245761a7846d3ce7b1b100c1836
- Sourcify/Blockscout for 0xdff78a949e47c1e90f3dd6dd7fe2fa72b42a75f7: verified, name Vault
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Whether watchers trip a path within the two hours was not read.
- Activity not counted.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-25: #5329: re-read at block 26,700,000. The value was $1,980,199 at block 26,600,000; messages delivered through Socket moved it to Reya's Safe 0x0f575355 between blocks 26,657,023 and 26,685,962. The limit is 0 since. MEDIUM kept: reopening it needs the same fix.
