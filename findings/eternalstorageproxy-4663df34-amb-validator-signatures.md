---
id: eternalstorageproxy-4663df34-amb-validator-signatures
format: 2
title: "Q bridge token vault releases its USDC on two forgeable validator signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged validator keys, or one forged key over the validator list, release the tokens; the fix is an upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0x15c4763f350b90c3e19aa3f654e766f4957019d3#code"
  proxy_of: "0x15c4763f350b90c3e19aa3f654e766f4957019d3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9184e85bea1e31db97b7379af7accb7a17b79ebe"
value:
  usd: 51199
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to require a post-quantum attestation beside the bridge's message before it pays."
evidence_level: source
checks:
- id: "impl"
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  fn: "implementation()(address)"
  is: "0x15c4763f350b90c3e19aa3f654e766f4957019d3"
  says: "the proxy reports this implementation"
  for:
  - proxy_of
  - upgradeable
- id: "upowner"
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  fn: "upgradeabilityOwner()(address)"
  is: "0x9184e85bea1e31db97b7379af7accb7a17b79ebe"
  says: "the upgradeability owner is a Safe"
  for:
  - admin
  - upgradeable
  - action
  - justification
- id: "upthr"
  call: "0x9184e85bea1e31db97b7379af7accb7a17b79ebe"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that wallet needs 3 of its owners"
  for:
  - justification
  - action
- id: "upgrade"
  source: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  file: "contracts/upgradeability/OwnedUpgradeabilityProxy.sol"
  lines: [48, 48]
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "only the upgradeability owner can replace the code"
  for:
  - upgradeable
  - action
  - justification
- id: "ecdsa"
  source: "0xac2b6ced00383473cda4d3f823c36f8e0cc9d4f3"
  file: "contracts/libraries/Message.sol"
  lines: [123, 124]
  has: "address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));"
  says: "each signature is recovered with ecrecover and must come from a listed validator"
  for:
  - what
  - evidence-2
  - justification
- id: "gate"
  source: "0xac2b6ced00383473cda4d3f823c36f8e0cc9d4f3"
  file: "contracts/upgradeable_contracts/arbitrary_message/BasicForeignAMB.sol"
  line: 16
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "a message runs only after the validator signature check"
  for:
  - what
  - evidence-2
  - justification
- id: "required"
  call: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  fn: "requiredSignatures()(uint256)"
  is: 2
  says: "two validator signatures are enough"
  for:
  - what
  - evidence-2
  - justification
- id: "bridge-4663"
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  fn: "bridgeContract()(address)"
  is: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  says: "this mediator obeys this message bridge"
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - whose
- id: "other"
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  fn: "mediatorContractOnOtherSide()(address)"
  is: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  says: "the Q-side mediator a message must name"
  for:
  - what
  - notes
- id: "only-bridge"
  source: "0x15c4763f350b90c3e19aa3f654e766f4957019d3"
  file: "contracts/upgradeable_contracts/BasicAMBMediator.sol"
  line: 29
  has: "require(bridge.messageSender() == mediatorContractOnOtherSide());"
  says: "only a bridge message that names the other-side mediator is accepted"
  for:
  - what
  - evidence-1
- id: "pay"
  source: "0x15c4763f350b90c3e19aa3f654e766f4957019d3"
  file: "contracts/upgradeable_contracts/ForeignOmnibridge.sol"
  line: 88
  has: "_releaseTokens(_isNative, _token, _recipient, _value, _value);"
  says: "a bridge message releases the named tokens to the named recipient"
  for:
  - what
  - evidence-1
  - justification
- id: "bal-a0b8"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4663df344ccc2dc54a332f5c27c008d766773856"]
  is: 43187210301
  says: "it holds this USDC"
  for:
  - what
  - evidence-3
  - whose
- id: "bal-c02a"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4663df344ccc2dc54a332f5c27c008d766773856"]
  is: 1338677151764016011
  says: "it holds 1.34 WETH"
  for:
  - what
  - evidence-3
- id: "usdc-day"
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  fn: "executionDailyLimit(address)(uint256)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: 30000000000000
  says: "30 million USDC may leave per day, above what it holds"
  for:
  - notes
- id: "signed-release"
  call: "0x00000000000000000000000000000000c0de5afe"
  data: "0x000000000000000000000000baf08dc9e3d1cc5b027cc748fcdc1406bc61bb970000000000000000000000000000000000000000000000000000000000000080000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000007e57000000000000000000000000000000007e5700000000000000000000000000000000000000000000000000000000000001e43f7658fd0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000b6000500000c5a033d288bff510228f55cec6d550d2a2e2515ffffffff000000014663df344ccc2dc54a332f5c27c008d7667738564663df344ccc2dc54a332f5c27c008d766773856001e84800201008a7101272255bb000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000007e57000000000000000000000000000000007e570000000000000000000000000000000000000000000000000000000a0e27ff50000000000000000000000000000000000000000000000000000000000000000000000000000000000083021c1b7a57e38735ba90946b78d5cf167cbf7b3d979f9dbd4ad1fb714f0ef6e99fa3d4791b90c8cc1644a281a33d9204fe5ea99091025c3850df077646960c671d27383888762ee6ec34eecb10c74d60dd44694f4304b096d342ff660c53c4412818806f7ea4dc100a7d4a06e63015b281d28c93c14f2e6cfe92630d5803af22ed7994000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0x00000000000000000000000000000000c0de5afe": {"code": "0x60806040525f3660608280808061001686826101b0565b93509350935093505f80856001600160a01b031685604051610038919061028c565b5f604051808303815f865af19150503d805f8114610071576040519150601f19603f3d011682016040523d82523d5f602084013e610076565b606091505b50915091508161008857805160208201fd5b5f6001600160a01b0385166100a857506001600160a01b03831631610152565b6040516001600160a01b0385811660248301525f919087169060440160408051601f198184030181529181526020820180516001600160e01b03166370a0823160e01b179052516100f9919061028c565b5f60405180830381855afa9150503d805f8114610131576040519150601f19603f3d011682016040523d82523d5f602084013e610136565b606091505b509150508080602001905181019061014e91906102b8565b9150505b604080516020810183905201604051602081830303815290604052975050505050505050915050805190602001f35b80356001600160a01b0381168114610197575f80fd5b919050565b634e487b7160e01b5f52604160045260245ffd5b5f805f80608085870312156101c3575f80fd5b6101cc85610181565b9350602085013567ffffffffffffffff808211156101e8575f80fd5b818701915087601f8301126101fb575f80fd5b81358181111561020d5761020d61019c565b604051601f8201601f19908116603f011681019083821181831017156102355761023561019c565b816040528281528a602084870101111561024d575f80fd5b826020860160208301375f60208483010152809750505050505061027360408601610181565b915061028160608601610181565b905092959194509250565b5f82515f5b818110156102ab5760208186018101518583015201610291565b505f920191825250919050565b5f602082840312156102c8575f80fd5b505191905056fea264697066735822122002a4661f268b65641a2b2d35d904f3e550c0aed5f50a9f6dd13f8319f3099c6564736f6c63430008180033"}, "0x7894fde7efe3a00479d57f3ca4fa9e4310817964": {"stateDiff": {"0xb000121656e4449bcdc68db06d917efa6092b839ab877441622d44091feafe8c": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x75d4d1b309b672cf40bb7efa73d57c9c0f345bbe3409c2ebd2117e9c0fe78583": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000a0e27ff50"
  says: "with two test keys listed as validators, a message they sign makes the vault pay its tracked 43,187.18 USDC to a new address"
  for:
  - what
  - evidence-1
  - justification
- id: "signed-release-control"
  call: "0x00000000000000000000000000000000c0de5afe"
  data: "0x000000000000000000000000baf08dc9e3d1cc5b027cc748fcdc1406bc61bb970000000000000000000000000000000000000000000000000000000000000080000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000007e57000000000000000000000000000000007e5700000000000000000000000000000000000000000000000000000000000001e43f7658fd0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000b6000500000c5a033d288bff510228f55cec6d550d2a2e2515ffffffff000000014663df344ccc2dc54a332f5c27c008d7667738564663df344ccc2dc54a332f5c27c008d766773856001e84800201008a7101272255bb000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000007e57000000000000000000000000000000007e570000000000000000000000000000000000000000000000000000000a0e27ff50000000000000000000000000000000000000000000000000000000000000000000000000000000000083021c1b7a57e38735ba90946b78d5cf167cbf7b3d979f9dbd4ad1fb714f0ef6e99fa3d4791b90c8cc1644a281a33d9204fe5ea99091025c3850df077646960c671d27383888762ee6ec34eecb10c74d60dd44694f4304b096d342ff660c53c4412818806f7ea4dc100a7d4a06e63015b281d28c93c14f2e6cfe92630d5803af22ed7994000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0x00000000000000000000000000000000c0de5afe": {"code": "0x60806040525f3660608280808061001686826101b0565b93509350935093505f80856001600160a01b031685604051610038919061028c565b5f604051808303815f865af19150503d805f8114610071576040519150601f19603f3d011682016040523d82523d5f602084013e610076565b606091505b50915091508161008857805160208201fd5b5f6001600160a01b0385166100a857506001600160a01b03831631610152565b6040516001600160a01b0385811660248301525f919087169060440160408051601f198184030181529181526020820180516001600160e01b03166370a0823160e01b179052516100f9919061028c565b5f60405180830381855afa9150503d805f8114610131576040519150601f19603f3d011682016040523d82523d5f602084013e610136565b606091505b509150508080602001905181019061014e91906102b8565b9150505b604080516020810183905201604051602081830303815290604052975050505050505050915050805190602001f35b80356001600160a01b0381168114610197575f80fd5b919050565b634e487b7160e01b5f52604160045260245ffd5b5f805f80608085870312156101c3575f80fd5b6101cc85610181565b9350602085013567ffffffffffffffff808211156101e8575f80fd5b818701915087601f8301126101fb575f80fd5b81358181111561020d5761020d61019c565b604051601f8201601f19908116603f011681019083821181831017156102355761023561019c565b816040528281528a602084870101111561024d575f80fd5b826020860160208301375f60208483010152809750505050505061027360408601610181565b915061028160608601610181565b905092959194509250565b5f82515f5b818110156102ab5760208186018101518583015201610291565b505f920191825250919050565b5f602082840312156102c8575f80fd5b505191905056fea264697066735822122002a4661f268b65641a2b2d35d904f3e550c0aed5f50a9f6dd13f8319f3099c6564736f6c63430008180033"}}
  reverts: true
  says: "the same signed message reverts while the test keys are not listed"
  for:
  - what
  - evidence-1
  - justification
- id: "valset"
  call: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  fn: "validatorContract()(address)"
  is: "0x7894fde7efe3a00479d57f3ca4fa9e4310817964"
  says: "the contract that lists the bridge's validators"
  for:
  - evidence-2
  - notes
- id: "valcount"
  call: "0x7894fde7efe3a00479d57f3ca4fa9e4310817964"
  fn: "validatorCount()(uint256)"
  is: 4
  says: "it lists four validators"
  for:
  - what
  - evidence-2
- id: "valowner"
  call: "0x7894fde7efe3a00479d57f3ca4fa9e4310817964"
  fn: "owner()(address)"
  is: "0x2da1f8b1fd46fab801a0e956c4aeeef268b6348a"
  says: "the validator list's owner, who adds and removes validators and sets the threshold, is a contract"
  for:
  - notes
- id: "mgrowner"
  call: "0x2da1f8b1fd46fab801a0e956c4aeeef268b6348a"
  fn: "owner()(address)"
  is: "0x9184e85bea1e31db97b7379af7accb7a17b79ebe"
  says: "that contract is owned by the 3-signature Safe"
  for:
  - notes
- id: "valup"
  call: "0x7894fde7efe3a00479d57f3ca4fa9e4310817964"
  fn: "upgradeabilityOwner()(address)"
  is: "0xda210d9896025d3123949f4162de76556f8914a2"
  says: "the validator list's code is this account's to replace"
  for:
  - evidence-2
  - what
  - justification
  - notes
- id: "valup-key"
  code: "0xda210d9896025d3123949f4162de76556f8914a2"
  is: "empty"
  says: "that account has no code: one plain key"
  for:
  - evidence-2
  - what
  - justification
  - notes
- id: "valup-live"
  nonce: "0xda210d9896025d3123949f4162de76556f8914a2"
  min: 1
  says: "that key has sent transactions"
  for:
  - notes
- id: "valup-fn"
  source: "0x7894fde7efe3a00479d57f3ca4fa9e4310817964"
  file: "EternalStorageProxy.sol"
  lines: [300, 300]
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "only that account can replace the validator list's code"
  for:
  - evidence-2
  - what
  - justification
  - notes
- id: "bridgeup"
  call: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  fn: "upgradeabilityOwner()(address)"
  is: "0x9184e85bea1e31db97b7379af7accb7a17b79ebe"
  says: "the bridge's code is the 3-signature Safe's to replace"
  for:
  - notes
- id: "tracked"
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  fn: "mediatorBalance(address)(uint256)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: 43187175248
  says: "the vault tracks 43,187.18 USDC as bridged"
  for:
  - notes
- id: "vowner"
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  fn: "owner()(address)"
  is: "0x9184e85bea1e31db97b7379af7accb7a17b79ebe"
  says: "the vault's owner"
  for:
  - notes
- id: "setbridge"
  source: "0x15c4763f350b90c3e19aa3f654e766f4957019d3"
  file: "contracts/upgradeable_contracts/BasicAMBMediator.sol"
  line: 36
  has: "function setBridgeContract(address _bridgeContract) external onlyOwner {"
  says: "the owner can change which bridge the vault obeys"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9ad-bfb9-7300-b785-1e6b6dd40c1b, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-release pays the tracked 43,187.18 USDC once two test keys are listed and reverts unlisted; valcount 4, required 2, valup and valup-key show one plain key over the list"
  claims: "e6e3360d87675e331e46fe8d9e642862d6119741e4ec5f8935b8eafb41e7c570"
- who: "skylenet:T-01a2a9ad-bfb9-7300-b785-1e6b6dd40c1b, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-release pays the tracked 43,187.18 USDC once two test keys are listed and reverts unlisted; valcount 4, required 2, valup and valup-key show one plain key over the list"
  claims: "ef4ef8e670a94c40093e7c047cf4785c7dd8ada1bfd25e2252dfe56f2d6526f1"
related: []
---

## What happens

This vault holds the USDC, WETH and other tokens bridged to the Q blockchain. It pays them out on a bridge message, which runs once two of four validators sign it with ECDSA. A quantum attacker who derives two of those keys, or the one key that can replace the validator list, can take the tokens.

## Evidence

- Run at the block with two test keys listed as validators, a message they sign makes [the vault](https://etherscan.io/address/0x15c4763f350b90c3e19aa3f654e766f4957019d3#code) pay its 43,187 USDC to a new address; unlisted, it reverts.
- Its bridge, the [Q message bridge](https://etherscan.io/address/0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97#code), needs two ECDSA signatures from the four validators it lists; one plain key can replace the list's code.
- It holds 43,187 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x4663df344ccc2dc54a332f5c27c008d766773856) and 1.34 WETH.

## Reviewer notes

### Mechanism

The bridge 0xbaf08dc9 checks requiredSignatures() signatures against the list 0x7894fde7, then calls the executor with messageSender() set to the message's sender. handleNativeTokens (BasicOmnibridge.sol 158) takes calls only from the bridge when messageSender() is the Q-side mediator (the same address); _handleTokens (ForeignOmnibridge.sol 75) checks the token's limits (30 million USDC per day) and releases up to the tracked balance. Who can change this: the list's owner is a contract (0x2da1f8b1, unverified) owned by the 3-signature Safe 0x9184e85b; the list's own code is the account 0xda210d98's to replace, which has no code, so one ECDSA key can rewrite who counts as a validator; the bridge's and the vault's code are the Safe's, which as the vault's owner can also point it at another bridge (setBridgeContract). Rated MEDIUM (exposure rubric, step 3): a post-quantum check needs a contract upgrade, of the bridge by the Safe and of the list by that key's holder.

### Checks

- eth_getCode at block 26,700,000: 1,222 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x9184e85bea1e31db97b7379af7accb7a17b79ebe
- Sourcify for 0x4663df344ccc2dc54a332f5c27c008d766773856: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 5 priced tokens = $51,199
- Ruled out: another caller of the paying function: onlyMediator admits only the bridge.
- The release was run end to end: a new message id, the real sender and executor, signed by two test keys whose list entries were set by a storage override; without the override it reverts.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader: release re-run with signed messages; validator list and who controls it read. The finder's "only multi-signature wallets" was corrected: the list's upgrade key is one plain account.
