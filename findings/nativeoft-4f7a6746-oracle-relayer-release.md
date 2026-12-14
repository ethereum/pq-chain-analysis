---
id: nativeoft-4f7a6746-oracle-relayer-release
format: 2
title: Native ETH bridge pays out on forgeable LayerZero v1 messages
status: confirmed
severity: MEDIUM
justification: Two forged keys deliver a payout; the owner can switch verifiers only once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  name: NativeOFT
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x4f7a67464b5976d7547c860109e4432d50afb38e#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x707e29eb5bd9119f9ac31d35d95d44637fe6bca0'
value:
  usd: 91714
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the app to LayerZero verifiers that check post-quantum signatures, once such verifiers exist.
evidence_level: onchain
checks:
- id: receive-lib
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getReceiveLibraryAddress(address)(address)
  args:
  - '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  is: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  says: the endpoint takes this app's messages from UltraLightNodeV2
  for:
  - what
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  is: 64944988741653458043
  says: the contract holds 64.94 ETH
  for:
  - evidence-1
  - whose
- id: cap
  call: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  is: 64944988741653458043
  says: the wrapped tokens it holds itself, which caps what a delivery can burn and pay out
  for:
  - what
  - notes
- id: app-config
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xa4662222000000000000000000000000000000000000000000000000000000000000009a0000000000000000000000004f7a67464b5976d7547c860109e4432d50afb38e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000005a54fe5234e811466d5366846283323c954310b2'
  says: 'getAppConfig for chain 154: oracle 0x5a54fe52, relayer 0x902f0971, library version 2'
  for:
  - what
  - evidence-2
  - justification
- id: relayer-gate
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 81
  has: 'require(uaConfig.relayer == msg.sender, "LayerZero: invalid relayer");'
  says: only the app's relayer can submit a packet proof
  for:
  - what
  - notes
- id: oracle-hash
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 88
  has: uint storedConfirmations = hashLookup[uaConfig.oracle][_srcChainId][_lookupHash][_blockData];
  says: the proof is checked against a block hash the app's oracle posted
  for:
  - what
  - evidence-2
  - notes
- id: deliver
  source: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  file: UltraLightNodeV2.sol
  line: 113
  has: endpoint.receivePayload(_srcChainId, pathData, _dstAddress, _packet.nonce, _gasLimit, _packet.payload);
  says: a proven packet is delivered to the app
  for:
  - what
- id: oracle-mode
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0x71'
  is: '0x000000000000000000000000000000000000000000000000000100e000410044'
  says: the oracle runs in its multisig mode (byte 6 is 1), whose ECDSA signers its own card reads
  for:
  - what
  - notes
- id: peer
  call: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 154
  is: '0xdd69db25f6d620a7bad3023c5d32761d353d3de94f7a67464b5976d7547c860109e4432d50afb38e'
  says: the app trusts a sender on chain 154, so the pathway is live
  for:
  - what
  - notes
- id: credit
  source: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/extension/NativeOFT.sol'
  line: 98
  has: '(bool success, ) = _toAddress.call{value: _amount}("");'
  says: a delivered message pays out of the contract's own balance
  for:
  - what
  - evidence-2
  - notes
- id: deposit
  source: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/extension/NativeOFT.sol'
  line: 33
  has: _mint(msg.sender, msg.value);
  says: the balance comes from users locking funds to send them out
  for:
  - whose
- id: endpoint-gate
  source: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 33
  has: require(_msgSender() == address(lzEndpoint)
  says: lzReceive accepts only the endpoint
  for:
  - what
- id: owner
  call: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  fn: owner()(address)
  is: '0x707e29eb5bd9119f9ac31d35d95d44637fe6bca0'
  says: the owner, who sets the app's LayerZero config
  for:
  - justification
  - action
- id: set-config
  source: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 71
  has: function setConfig(uint16 _version, uint16 _chainId, uint _configType, bytes calldata _config) external override onlyOwner {
  says: setConfig is owner-only (LzApp)
  for:
  - justification
  - action
  - notes
- id: burn
  source: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/extension/NativeOFT.sol'
  line: 97
  has: _burn(address(this), _amount);
  says: a delivery burns wrapped tokens the contract holds before sending ETH
  for:
  - what
  - notes
- id: supply
  call: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  fn: totalSupply()(uint256)
  is: 64944988741653458043
  says: all wrapped tokens here sit in the contract, locked for users' transfers out
  for:
  - whose
  - notes
- id: debit
  source: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/extension/NativeOFT.sol'
  line: 65
  has: _transfer(msg.sender, address(this), _amount);
  says: a user's transfer out locks its wrapped tokens in the contract
  for:
  - whose
- id: own-config-154
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a0000000000000000000000004f7a67464b5976d7547c860109e4432d50afb38e000000000000000000000000000000000000000000000000000000000000009a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000902f09715b6303d4173037652fa7377e5b98089e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000005a54fe5234e811466d5366846283323c954310b2'
  says: 'appConfig for chain 154: the app set every field itself, no default'
  for:
  - notes
- id: own-versions
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  data: '0xf4abee4b0000000000000000000000004f7a67464b5976d7547c860109e4432d50afb38e'
  is: '0x000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004d73adb72bc3dd368966edd0f0b2148401a178e20000000000000000000000004d73adb72bc3dd368966edd0f0b2148401a178e2'
  says: the app pinned send and receive version 2 itself, not the endpoint default
  for:
  - notes
- id: peer-161
  call: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 161
  is: '0x4f7a67464b5976d7547c860109e4432d50afb38e4f7a67464b5976d7547c860109e4432d50afb38e'
  says: the app also trusts a sender on chain 161, the only other chain it ever set
  for:
  - notes
- id: app-config-161
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xa466222200000000000000000000000000000000000000000000000000000000000000a10000000000000000000000004f7a67464b5976d7547c860109e4432d50afb38e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000dead'
  says: 'getAppConfig for chain 161: oracle and relayer are 0xdead, so nothing is delivered'
  for:
  - notes
- id: own-config-161
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  data: '0xddfdef5a0000000000000000000000004f7a67464b5976d7547c860109e4432d50afb38e00000000000000000000000000000000000000000000000000000000000000a1'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: for chain 161 the app set nothing, so it uses the library's defaults
  for:
  - notes
- id: default-161-dead
  logs: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  topic: '0x5a76432853a0871c4e780def7f3ffc7912339b53f022ac31127fe5ff84a36fa1'
  topics:
  - '0x00000000000000000000000000000000000000000000000000000000000000a1'
  from: 26487634
  to: 26487634
  count: 1
  has: 000000000000000000000000000000000000dead
  says: the library's owner set chain 161's default oracle and relayer to 0xdead
  for:
  - notes
- id: last-161-receive
  logs: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  topic: '0xbf551ec93859b170f9b2141bd9298bf3f64322c6f7beb2543a0cb669834118bf'
  topics:
  - '0x00000000000000000000000000000000000000000000000000000000000000a1'
  from: 25847350
  to: 25847350
  count: 1
  says: a transfer from chain 161 paid out before its defaults were set to 0xdead
  for:
  - notes
- id: uln-owner
  call: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: owner()(address)
  is: '0xbe010a7e3686fdf65e93344ab664d065a0b02478'
  says: UltraLightNodeV2's owner, which sets the defaults
  for:
  - notes
- id: uln-owner-threshold
  call: '0xbe010a7e3686fdf65e93344ab664d065a0b02478'
  fn: threshold()(uint256)
  is: 5
  says: the library owner is a multisig needing 5 signatures
  for:
  - notes
- id: no-stored-payload
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: hasStoredPayload(uint16,bytes)(bool)
  args:
  - 154
  - '0xdd69db25f6d620a7bad3023c5d32761d353d3de94f7a67464b5976d7547c860109e4432d50afb38e'
  is: false
  says: the chain 154 pathway is not blocked by a stored payload
  for:
  - what
  - notes
- id: no-pause
  selector: '0x4f7a67464b5976d7547c860109e4432d50afb38e'
  fn: pause()
  absent: true
  says: the contract has no pause function
  for:
  - what
  - notes
- id: relayer-impl
  storage: '0x902f09715b6303d4173037652fa7377e5b98089e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b830a5afcbebb936c30c607a18bbba9f5b0a592f'
  says: the relayer is a proxy to RelayerV2 0xb830a5af
  for:
  - notes
- id: relayer-uln
  call: '0x902f09715b6303d4173037652fa7377e5b98089e'
  fn: uln()(address)
  is: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  says: the relayer submits proofs to UltraLightNodeV2
  for:
  - notes
- id: relayer-approved
  source: '0xb830a5afcbebb936c30c607a18bbba9f5b0a592f'
  file: contracts/RelayerV2.sol
  lines:
  - 97
  - 102
  has: if (owner() != msg.sender) {
  says: onlyApproved lets the owner or an approved address through
  for:
  - evidence-3
  - notes
- id: relayer-proof
  source: '0xb830a5afcbebb936c30c607a18bbba9f5b0a592f'
  file: contracts/RelayerV2.sol
  line: 336
  has: external payable onlyApproved nonReentrant {
  says: validateTransactionProofV2, which forwards the proof, is onlyApproved
  for:
  - evidence-3
  - notes
- id: relayer-owner
  call: '0x902f09715b6303d4173037652fa7377e5b98089e'
  fn: owner()(address)
  is: '0x9f403140bc0574d7d36ea472b82daa1bbd4ef327'
  says: the relayer's owner
  for:
  - evidence-3
  - notes
- id: relayer-owner-eoa
  code: '0x9f403140bc0574d7d36ea472b82daa1bbd4ef327'
  is: empty
  says: the relayer's owner has no code, so one ECDSA key
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: oracle-admin
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000967baf657ec4d4b1cb00b06f7cc6e8ba604e3ac8'
  says: the oracle proxy's admin is ProxyAdmin 0x967baf65
  for:
  - notes
- id: oracle-upgrade
  source: '0x967baf657ec4d4b1cb00b06f7cc6e8ba604e3ac8'
  file: solc_0.7/openzeppelin/proxy/ProxyAdmin.sol
  line: 64
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public onlyOwner {
  says: the ProxyAdmin's owner alone can replace the oracle's code
  for:
  - what
  - justification
  - notes
- id: oracle-pa-owner
  call: '0x967baf657ec4d4b1cb00b06f7cc6e8ba604e3ac8'
  fn: owner()(address)
  is: '0x7b80f2924e3ad59a55f4bcc38ab63480599be6c8'
  says: the oracle ProxyAdmin's owner
  for:
  - notes
- id: oracle-pa-owner-eoa
  code: '0x7b80f2924e3ad59a55f4bcc38ab63480599be6c8'
  is: empty
  says: the oracle ProxyAdmin's owner has no code, so one ECDSA key
  for:
  - what
  - justification
  - notes
- id: oracle-quorum
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  fn: quorum()(uint64)
  is: 2
  says: the oracle's own signing path needs two signatures
  for:
  - notes
- id: owner-threshold
  call: '0x707e29eb5bd9119f9ac31d35d95d44637fe6bca0'
  fn: getThreshold()(uint256)
  is: 3
  says: the app's owner is a Safe that needs 3 signatures
  for:
  - notes
- id: owner-owners
  call: '0x707e29eb5bd9119f9ac31d35d95d44637fe6bca0'
  fn: getOwners()(address[])
  is:
  - '0xa010d673655e1ebb56e4a53adad2f14e4d85ebba'
  - '0xc13b65f7c53cd6db2ea205a4b574b4a0858720a6'
  - '0x73e9c017ad37e2113e709d8070cc9e1b28180e1e'
  - '0x2309ad78326cf3d8ea143c190f176adc89cc1e39'
  - '0xbb6633cc267951e938f9b6421e4f54aa5b2c1936'
  says: the Safe has five owners
  for:
  - notes
- id: owner-1-eoa
  code: '0xa010d673655e1ebb56e4a53adad2f14e4d85ebba'
  is: empty
  says: Safe owner 1 has no code
  for:
  - notes
- id: owner-2-eoa
  code: '0xc13b65f7c53cd6db2ea205a4b574b4a0858720a6'
  is: empty
  says: Safe owner 2 has no code
  for:
  - notes
- id: owner-3-eoa
  code: '0x73e9c017ad37e2113e709d8070cc9e1b28180e1e'
  is: empty
  says: Safe owner 3 has no code
  for:
  - notes
- id: owner-4-eoa
  code: '0x2309ad78326cf3d8ea143c190f176adc89cc1e39'
  is: empty
  says: Safe owner 4 has no code
  for:
  - notes
- id: owner-5-eoa
  code: '0xbb6633cc267951e938f9b6421e4f54aa5b2c1936'
  is: empty
  says: Safe owner 5 has no code
  for:
  - notes
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Chain 154 path live (trusted remote, own ULNv2 config, no stored payload, no pause); oracle upgrader and relayer owner are code-less keys: 2 keys, owner Safe 3"
  claims: "5161efdc759aace9df1e5882c8461b71602d3ea997ac087c25a74f459be4442c"
related:
- contract-5a54fe52-layerzero-dvn-ecdsa-signers
---

## What happens

This LayerZero v1 ETH bridge holds 64.94 ETH and pays it out on transfers delivered from chain 154, a path open at this date. Delivery needs its oracle's block hash and its relayer's proof; one ECDSA key can replace the oracle's code and one sends relayer proofs: two forged keys take the ETH.

## Evidence

- The [contract](https://etherscan.io/address/0x4f7a67464b5976d7547c860109e4432d50afb38e#readContract) holds 64.94 ETH.
- [UltraLightNodeV2](https://etherscan.io/address/0x4d73adb72bc3dd368966edd0f0b2148401a178e2#readContract) `getAppConfig` names the oracle and relayer whose posts deliver chain 154 messages.
- The [relayer](https://etherscan.io/address/0x902f09715b6303d4173037652fa7377e5b98089e#readProxyContract) lets its owner, an account with no code (one ECDSA key), submit packet proofs.

## Reviewer notes

### Mechanism

lzReceive accepts only the endpoint and the trusted sender per chain; NonblockingLzApp passes PT_SEND to _creditTo, which burns the contract's own wrapped tokens and sends ETH. No pause or rate limit; the chain 154 path has no stored payload. UltraLightNodeV2 0x4d73adb7 (pinned by the app as send and receive version 2) delivers once the app's relayer 0x902f0971 (msg.sender) proves the packet against a block hash posted by the app's oracle 0x5a54fe52 with 10 confirmations; every chain 154 field is the app's own. The relayer is RelayerV2 0xb830a5af; its owner 0x9f403140, no code, passes onlyApproved. The oracle signs with a quorum of 2, but its ProxyAdmin 0x967baf65, owned by 0x7b80f292 (no code), can replace its code. Chain 161 is also trusted and paid out at block 25,847,350, but the app uses defaults there and UltraLightNodeV2's owner, a 5-of-9 multisig 0xbe010a7e, set the default oracle and relayer to 0xdead at block 26,487,634: closed unless it or the app's owner sets new ones. Fewest keys 2 on the routes read: the oracle's ProxyAdmin owner and the relayer owner; through the owner, a 3-of-5 Safe 0x707e29eb of accounts with no code, 3 (setConfig repoints oracle and relayer). The owner route changes the attack, not the fix: the owner can switch verifiers only once post-quantum ones exist, which other operators must ship first: several parties, MEDIUM. The ETH backs the wrapped supply, all held by the contract, locked when users sent out: users' funds.

### Checks

- eth_getCode at block 26,590,000: 14,173 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x707e29eb5bd9119f9ac31d35d95d44637fe6bca0
- Sourcify/Blockscout/Routescan for 0x4f7a67464b5976d7547c860109e4432d50afb38e: verified, name NativeOFT
- value at block 26,590,000: 64.94 ETH + 1 priced token = $91,714
- Chains 154 and 161 both still have a trusted remote at the block; no check here covers other chains.
- ReceiveFromChain logs from block 25,620,000 to the block: 4, all from chain 161, the last at 25,847,350.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.
- 2026-12-14: checked by a second reader for #2427: both trusted chains read, relayer owner and oracle upgrader read, fewest keys 2 (owner route 3); MEDIUM kept (step 2: the fix needs post-quantum verifiers from other operators).
