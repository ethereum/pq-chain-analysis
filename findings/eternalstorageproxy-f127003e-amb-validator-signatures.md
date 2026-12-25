---
id: eternalstorageproxy-f127003e-amb-validator-signatures
format: 2
title: "Elastos ETH vault releases its ETH on two forgeable validator signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys release the held ETH; a 4-signature wallet can upgrade the vault."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68#code"
  proxy_of: "0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
value:
  usd: 17720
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
  call: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  fn: "implementation()(address)"
  is: "0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68"
  says: "the proxy reports this implementation"
  for:
  - proxy_of
  - upgradeable
- id: "upowner"
  call: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  fn: "upgradeabilityOwner()(address)"
  is: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
  says: "the upgradeability owner is a multi-signature wallet"
  for:
  - admin
  - upgradeable
  - action
  - justification
- id: "upthr"
  call: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
  fn: "required()(uint256)"
  is: 4
  says: "that wallet needs 4 of its owners"
  for:
  - justification
  - action
- id: "upgrade"
  source: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  file: "EternalStorageProxy.sol"
  lines: [303, 303]
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "only the upgradeability owner can replace the code"
  for:
  - upgradeable
  - action
  - justification
- id: "ecdsa"
  source: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  file: "ForeignAMB.sol"
  lines: [156, 157]
  has: "address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));"
  says: "each signature is recovered with ecrecover and must come from a listed validator"
  for:
  - what
  - evidence-2
  - justification
- id: "gate"
  source: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  file: "ForeignAMB.sol"
  line: 1387
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "a message runs only after the validator signature check"
  for:
  - what
  - evidence-2
  - justification
- id: "required"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "requiredSignatures()(uint256)"
  is: 2
  says: "two validator signatures are enough"
  for:
  - what
  - evidence-2
  - justification
- id: "bridge-f127"
  call: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  fn: "bridgeContract()(address)"
  is: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  says: "this mediator obeys this message bridge"
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - whose
- id: "other"
  call: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  fn: "mediatorContractOnOtherSide()(address)"
  is: "0x314dfec1fb4de1e0be70f260d0a065e497f7e2eb"
  says: "the Elastos-side mediator a message must name"
  for:
  - what
  - notes
- id: "only-bridge"
  source: "0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68"
  file: "HomeAMBNativeToErc20.sol"
  lines: [396, 397]
  has: "require(msg.sender == address(bridgeContract())); require(messageSender() == mediatorContractOnOtherSide());"
  says: "only a bridge message that names the other-side mediator is accepted"
  for:
  - what
  - evidence-1
- id: "pay"
  source: "0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68"
  file: "HomeAMBNativeToErc20.sol"
  line: 1202
  has: "Address.safeSendValue(_receiver, valueToTransfer);"
  says: "a bridge message sends ETH to the named recipient"
  for:
  - what
  - evidence-1
  - justification
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf127003ea39878efeee89aa4e22248cc6cb7728e"]
  is: 11363448534024970210
  says: "it holds 11.36 ETH"
  for:
  - what
  - evidence-3
  - whose
- id: "max"
  call: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  fn: "executionMaxPerTx()(uint256)"
  is: 750000000000000000000000
  says: "one message may release far more than it holds"
  for:
  - notes
- id: "signed-release"
  call: "0x00000000000000000000000000000000c0de5afe"
  data: "0x0000000000000000000000004fa2ebf8ac682f30aafaef1048c86dfd0887f1c8000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e57000000000000000000000000000000007e5700000000000000000000000000000000000000000000000000000000000001c43f7658fd00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000009500050000321e65d9ddf1e573c8d26f94914334b7dd0cf0e6ffffffff00000001314dfec1fb4de1e0be70f260d0a065e497f7e2ebf127003ea39878efeee89aa4e22248cc6cb7728e001e848001010014018b6c03540000000000000000000000007e57000000000000000000000000000000007e570000000000000000000000000000000000000000000000009db3143c4dfddfe200000000000000000000000000000000000000000000000000000000000000000000000000000000000083021b1cb2c33cadb78450d2175bcc7b35d54543b6640aaac15230d32765fc86dbc334544f94e54bd3060d0b612e69d1b7ac082e1c535b0b60e06086cd00b87375446e315c43fd94b088aadf2abc98d3fbf4c9f122ecbfce7d12562ba098b1abe66ab2272be75e53b5e3ea9143c22a59285c0c10a426a41b91b69e8381c4f15c175430cb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0x00000000000000000000000000000000c0de5afe": {"code": "0x60806040525f3660608280808061001686826101b0565b93509350935093505f80856001600160a01b031685604051610038919061028c565b5f604051808303815f865af19150503d805f8114610071576040519150601f19603f3d011682016040523d82523d5f602084013e610076565b606091505b50915091508161008857805160208201fd5b5f6001600160a01b0385166100a857506001600160a01b03831631610152565b6040516001600160a01b0385811660248301525f919087169060440160408051601f198184030181529181526020820180516001600160e01b03166370a0823160e01b179052516100f9919061028c565b5f60405180830381855afa9150503d805f8114610131576040519150601f19603f3d011682016040523d82523d5f602084013e610136565b606091505b509150508080602001905181019061014e91906102b8565b9150505b604080516020810183905201604051602081830303815290604052975050505050505050915050805190602001f35b80356001600160a01b0381168114610197575f80fd5b919050565b634e487b7160e01b5f52604160045260245ffd5b5f805f80608085870312156101c3575f80fd5b6101cc85610181565b9350602085013567ffffffffffffffff808211156101e8575f80fd5b818701915087601f8301126101fb575f80fd5b81358181111561020d5761020d61019c565b604051601f8201601f19908116603f011681019083821181831017156102355761023561019c565b816040528281528a602084870101111561024d575f80fd5b826020860160208301375f60208483010152809750505050505061027360408601610181565b915061028160608601610181565b905092959194509250565b5f82515f5b818110156102ab5760208186018101518583015201610291565b505f920191825250919050565b5f602082840312156102c8575f80fd5b505191905056fea264697066735822122002a4661f268b65641a2b2d35d904f3e550c0aed5f50a9f6dd13f8319f3099c6564736f6c63430008180033"}, "0xf471f4beed9c74c70ce7ac4810b8c17922329150": {"stateDiff": {"0xb000121656e4449bcdc68db06d917efa6092b839ab877441622d44091feafe8c": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x75d4d1b309b672cf40bb7efa73d57c9c0f345bbe3409c2ebd2117e9c0fe78583": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x0000000000000000000000000000000000000000000000009d8ab53d44b29cd8"
  says: "with two test keys listed as validators, a message they sign makes the vault send 11.35 ETH to a new address"
  for:
  - what
  - evidence-1
  - justification
- id: "signed-release-control"
  call: "0x00000000000000000000000000000000c0de5afe"
  data: "0x0000000000000000000000004fa2ebf8ac682f30aafaef1048c86dfd0887f1c8000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e57000000000000000000000000000000007e5700000000000000000000000000000000000000000000000000000000000001c43f7658fd00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000009500050000321e65d9ddf1e573c8d26f94914334b7dd0cf0e6ffffffff00000001314dfec1fb4de1e0be70f260d0a065e497f7e2ebf127003ea39878efeee89aa4e22248cc6cb7728e001e848001010014018b6c03540000000000000000000000007e57000000000000000000000000000000007e570000000000000000000000000000000000000000000000009db3143c4dfddfe200000000000000000000000000000000000000000000000000000000000000000000000000000000000083021b1cb2c33cadb78450d2175bcc7b35d54543b6640aaac15230d32765fc86dbc334544f94e54bd3060d0b612e69d1b7ac082e1c535b0b60e06086cd00b87375446e315c43fd94b088aadf2abc98d3fbf4c9f122ecbfce7d12562ba098b1abe66ab2272be75e53b5e3ea9143c22a59285c0c10a426a41b91b69e8381c4f15c175430cb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0x00000000000000000000000000000000c0de5afe": {"code": "0x60806040525f3660608280808061001686826101b0565b93509350935093505f80856001600160a01b031685604051610038919061028c565b5f604051808303815f865af19150503d805f8114610071576040519150601f19603f3d011682016040523d82523d5f602084013e610076565b606091505b50915091508161008857805160208201fd5b5f6001600160a01b0385166100a857506001600160a01b03831631610152565b6040516001600160a01b0385811660248301525f919087169060440160408051601f198184030181529181526020820180516001600160e01b03166370a0823160e01b179052516100f9919061028c565b5f60405180830381855afa9150503d805f8114610131576040519150601f19603f3d011682016040523d82523d5f602084013e610136565b606091505b509150508080602001905181019061014e91906102b8565b9150505b604080516020810183905201604051602081830303815290604052975050505050505050915050805190602001f35b80356001600160a01b0381168114610197575f80fd5b919050565b634e487b7160e01b5f52604160045260245ffd5b5f805f80608085870312156101c3575f80fd5b6101cc85610181565b9350602085013567ffffffffffffffff808211156101e8575f80fd5b818701915087601f8301126101fb575f80fd5b81358181111561020d5761020d61019c565b604051601f8201601f19908116603f011681019083821181831017156102355761023561019c565b816040528281528a602084870101111561024d575f80fd5b826020860160208301375f60208483010152809750505050505061027360408601610181565b915061028160608601610181565b905092959194509250565b5f82515f5b818110156102ab5760208186018101518583015201610291565b505f920191825250919050565b5f602082840312156102c8575f80fd5b505191905056fea264697066735822122002a4661f268b65641a2b2d35d904f3e550c0aed5f50a9f6dd13f8319f3099c6564736f6c63430008180033"}}
  reverts: true
  says: "the same signed message reverts while the test keys are not listed"
  for:
  - what
  - evidence-1
  - justification
- id: "valset"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "validatorContract()(address)"
  is: "0xf471f4beed9c74c70ce7ac4810b8c17922329150"
  says: "the contract that lists the bridge's validators"
  for:
  - evidence-2
  - notes
- id: "valcount"
  call: "0xf471f4beed9c74c70ce7ac4810b8c17922329150"
  fn: "validatorCount()(uint256)"
  is: 2
  says: "it lists two validators"
  for:
  - what
  - evidence-2
- id: "valowner"
  call: "0xf471f4beed9c74c70ce7ac4810b8c17922329150"
  fn: "owner()(address)"
  is: "0x545af626985dc4f791cc38e477940daa18b531d5"
  says: "the validator list's owner, who adds and removes validators and sets the threshold"
  for:
  - notes
- id: "ownreq"
  call: "0x545af626985dc4f791cc38e477940daa18b531d5"
  fn: "required()(uint256)"
  is: 2
  says: "that owner is a wallet that needs two of its owners"
  for:
  - notes
- id: "valup"
  call: "0xf471f4beed9c74c70ce7ac4810b8c17922329150"
  fn: "upgradeabilityOwner()(address)"
  is: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
  says: "the validator list's code is the same 4-signature wallet's to replace"
  for:
  - notes
- id: "bridgeup"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "upgradeabilityOwner()(address)"
  is: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
  says: "the bridge's code is the same 4-signature wallet's to replace"
  for:
  - notes
- id: "vowner"
  call: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  fn: "owner()(address)"
  is: "0x545af626985dc4f791cc38e477940daa18b531d5"
  says: "the vault's owner"
  for:
  - notes
- id: "setbridge"
  source: "0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68"
  file: "HomeAMBNativeToErc20.sol"
  line: 405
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
  note: "tools/verify_card.py, another model, from --prepare: signed-release sends 11.35 ETH once two test keys are listed and reverts unlisted; onlyMediator and handleBridgedTokens lines and valcount 2, required 2 settle it"
  claims: "f78cd28eae871faabfeeeb04a2030d7c1c7ce4a288c5a04398cd8de62262f724"
related: []
---

## What happens

This vault holds the ETH users bridged to the Elastos chain. It sends ETH out on a message from the Elastos-side vault, and its bridge runs a message once both of its two validators sign it with ECDSA. A quantum attacker who derives both keys can take the ETH.

## Evidence

- Run at the block with two test keys listed as validators, a message they sign makes [the vault](https://etherscan.io/address/0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68#code) send 11.35 ETH to a new address; unlisted, it reverts.
- Its bridge, the [Elastos message bridge](https://etherscan.io/address/0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8#code), recovers each signature with ecrecover and needs two, from the two validators it lists.
- It holds [11.36 ETH](https://etherscan.io/address/0xf127003ea39878efeee89aa4e22248cc6cb7728e).

## Reviewer notes

### Mechanism

The bridge 0x4fa2ebf8 checks requiredSignatures() signatures against the list 0xf471f4be, then calls the executor with messageSender() set to the message's sender. handleBridgedTokens (HomeAMBNativeToErc20.sol 871) takes calls only from the bridge when messageSender() is the Elastos-side mediator 0x314dfec1, checks the limits (750,000 ETH per message) and sends ETH. Who can change this: the list's owner, a wallet that needs two signatures (0x545af626), adds and removes validators and sets the threshold, and as the vault's owner can point it at another bridge (setBridgeContract); the code of the list, the bridge and the vault is a wallet's that needs four signatures (0x3184be27). Every one of those signers is an ECDSA key. Rated MEDIUM (exposure rubric, step 3): a post-quantum check needs a contract upgrade by a multi-signature wallet.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x545af626985dc4f791cc38e477940daa18b531d5
- Sourcify for 0xf127003ea39878efeee89aa4e22248cc6cb7728e: verified, name EternalStorageProxy
- value at block 26,700,000: 11.36 ETH + 1 priced token = $17,720
- Ruled out: another caller of the paying function: onlyMediator admits only the bridge.
- The release was run end to end: a new message id, the real sender and executor, signed by two test keys whose list entries were set by a storage override; without the override it reverts.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader: release re-run with signed messages; validator list and who controls it read.
