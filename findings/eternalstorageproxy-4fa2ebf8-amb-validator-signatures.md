---
id: eternalstorageproxy-4fa2ebf8-amb-validator-signatures
format: 2
title: "Elastos bridge messages can be forged with two validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys release what the bridge's vaults hold; a 4-signature wallet can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0x44f7d2af9e173314fe933a1a153bc1118008b8c6#code"
  proxy_of: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge so that a message also needs a post-quantum signature from its validators."
evidence_level: source
checks:
- id: "impl"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "implementation()(address)"
  is: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  says: "the proxy reports this implementation"
  for:
  - proxy_of
  - upgradeable
- id: "upowner"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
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
  source: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  file: "EternalStorageProxy.sol"
  lines: [299, 299]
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
  - evidence-1
  - justification
- id: "gate"
  source: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  file: "ForeignAMB.sol"
  line: 1387
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "a message runs only after the validator signature check"
  for:
  - what
  - evidence-1
  - justification
- id: "required"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "requiredSignatures()(uint256)"
  is: 2
  says: "two validator signatures are enough"
  for:
  - what
  - evidence-1
  - justification
- id: "valset"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "validatorContract()(address)"
  is: "0xf471f4beed9c74c70ce7ac4810b8c17922329150"
  says: "the contract that lists the validators"
  for:
  - what
  - notes
- id: "valcount"
  call: "0xf471f4beed9c74c70ce7ac4810b8c17922329150"
  fn: "validatorCount()(uint256)"
  is: 2
  says: "it lists 2 validators"
  for:
  - what
  - evidence-1
- id: "bridge-fbec"
  call: "0xfbec16ac396431162789ff4b5f65f47978988d7f"
  fn: "bridgeContract()(address)"
  is: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  says: "this mediator obeys this message bridge"
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - whose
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
- id: "bridge-8872"
  call: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
  fn: "bridgeContract()(address)"
  is: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  says: "this mediator obeys this message bridge"
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - whose
- id: "bal-a0b8"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfbec16ac396431162789ff4b5f65f47978988d7f"]
  is: 108504519353
  says: "the token vault holds this USDC"
  for:
  - what
  - evidence-2
  - whose
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf127003ea39878efeee89aa4e22248cc6cb7728e"]
  is: 11363448534024970210
  says: "the ETH vault holds 11.36 ETH"
  for:
  - what
  - evidence-2
  - whose
- id: "ela"
  call: "0xe6fd75ff38adca4b97fbcd938c86b98772431867"
  fn: "owner()(address)"
  is: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
  says: "the third vault owns the bridged ELA token and mints it"
  for:
  - what
  - evidence-2
- id: "real"
  tx: "0x8797a8fddf69687e67881ef6d8bc78604132b46e74c2aa78a20dec6513f362b1"
  to: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  ok: true
  says: "a relayed message ran in block 26,659,623"
  for:
  - evidence-3
  - notes
- id: "signed-release"
  call: "0x00000000000000000000000000000000c0de5afe"
  data: "0x0000000000000000000000004fa2ebf8ac682f30aafaef1048c86dfd0887f1c80000000000000000000000000000000000000000000000000000000000000080000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000007e57000000000000000000000000000000007e5700000000000000000000000000000000000000000000000000000000000001e43f7658fd0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000b500050000321e65d9ddf1e573c8d26f94914334b7dd0cf0e6ffffffff00000001e6fd75ff38adca4b97fbcd938c86b98772431867fbec16ac396431162789ff4b5f65f47978988d7f001e84800101001401125e4cfb000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000007e57000000000000000000000000000000007e5700000000000000000000000000000000000000000000000000000019435f41bc00000000000000000000000000000000000000000000000000000000000000000000000000000000000083021b1ba2bf95b99d913ef4a3a9d6849d23c5ea1a9d8f360ffdc64184188c3293a1d1c6af7ee402fd68f3188ed8a1b817b2d3b8e78f9a1138c03d9af0e7446b2c23b7b80448297e0d7b3b3ac87e0ff1b3cb6ccb36b34c04e9bd5404961241a094a874661a0224bfdf174bdeb92cd5416800ed515a2e99923f8c1d0f16200f94f84e064d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0x00000000000000000000000000000000c0de5afe": {"code": "0x60806040525f3660608280808061001686826101b0565b93509350935093505f80856001600160a01b031685604051610038919061028c565b5f604051808303815f865af19150503d805f8114610071576040519150601f19603f3d011682016040523d82523d5f602084013e610076565b606091505b50915091508161008857805160208201fd5b5f6001600160a01b0385166100a857506001600160a01b03831631610152565b6040516001600160a01b0385811660248301525f919087169060440160408051601f198184030181529181526020820180516001600160e01b03166370a0823160e01b179052516100f9919061028c565b5f60405180830381855afa9150503d805f8114610131576040519150601f19603f3d011682016040523d82523d5f602084013e610136565b606091505b509150508080602001905181019061014e91906102b8565b9150505b604080516020810183905201604051602081830303815290604052975050505050505050915050805190602001f35b80356001600160a01b0381168114610197575f80fd5b919050565b634e487b7160e01b5f52604160045260245ffd5b5f805f80608085870312156101c3575f80fd5b6101cc85610181565b9350602085013567ffffffffffffffff808211156101e8575f80fd5b818701915087601f8301126101fb575f80fd5b81358181111561020d5761020d61019c565b604051601f8201601f19908116603f011681019083821181831017156102355761023561019c565b816040528281528a602084870101111561024d575f80fd5b826020860160208301375f60208483010152809750505050505061027360408601610181565b915061028160608601610181565b905092959194509250565b5f82515f5b818110156102ab5760208186018101518583015201610291565b505f920191825250919050565b5f602082840312156102c8575f80fd5b505191905056fea264697066735822122002a4661f268b65641a2b2d35d904f3e550c0aed5f50a9f6dd13f8319f3099c6564736f6c63430008180033"}, "0xf471f4beed9c74c70ce7ac4810b8c17922329150": {"stateDiff": {"0xb000121656e4449bcdc68db06d917efa6092b839ab877441622d44091feafe8c": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x75d4d1b309b672cf40bb7efa73d57c9c0f345bbe3409c2ebd2117e9c0fe78583": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x00000000000000000000000000000000000000000000000000000019435f41bc"
  says: "with two test keys listed as validators, their signed message, sent from a new account, makes the vault pay 108,504.50 USDC"
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
- id: "signed-release-control"
  call: "0x00000000000000000000000000000000c0de5afe"
  data: "0x0000000000000000000000004fa2ebf8ac682f30aafaef1048c86dfd0887f1c80000000000000000000000000000000000000000000000000000000000000080000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000007e57000000000000000000000000000000007e5700000000000000000000000000000000000000000000000000000000000001e43f7658fd0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000b500050000321e65d9ddf1e573c8d26f94914334b7dd0cf0e6ffffffff00000001e6fd75ff38adca4b97fbcd938c86b98772431867fbec16ac396431162789ff4b5f65f47978988d7f001e84800101001401125e4cfb000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000007e57000000000000000000000000000000007e5700000000000000000000000000000000000000000000000000000019435f41bc00000000000000000000000000000000000000000000000000000000000000000000000000000000000083021b1ba2bf95b99d913ef4a3a9d6849d23c5ea1a9d8f360ffdc64184188c3293a1d1c6af7ee402fd68f3188ed8a1b817b2d3b8e78f9a1138c03d9af0e7446b2c23b7b80448297e0d7b3b3ac87e0ff1b3cb6ccb36b34c04e9bd5404961241a094a874661a0224bfdf174bdeb92cd5416800ed515a2e99923f8c1d0f16200f94f84e064d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0x00000000000000000000000000000000c0de5afe": {"code": "0x60806040525f3660608280808061001686826101b0565b93509350935093505f80856001600160a01b031685604051610038919061028c565b5f604051808303815f865af19150503d805f8114610071576040519150601f19603f3d011682016040523d82523d5f602084013e610076565b606091505b50915091508161008857805160208201fd5b5f6001600160a01b0385166100a857506001600160a01b03831631610152565b6040516001600160a01b0385811660248301525f919087169060440160408051601f198184030181529181526020820180516001600160e01b03166370a0823160e01b179052516100f9919061028c565b5f60405180830381855afa9150503d805f8114610131576040519150601f19603f3d011682016040523d82523d5f602084013e610136565b606091505b509150508080602001905181019061014e91906102b8565b9150505b604080516020810183905201604051602081830303815290604052975050505050505050915050805190602001f35b80356001600160a01b0381168114610197575f80fd5b919050565b634e487b7160e01b5f52604160045260245ffd5b5f805f80608085870312156101c3575f80fd5b6101cc85610181565b9350602085013567ffffffffffffffff808211156101e8575f80fd5b818701915087601f8301126101fb575f80fd5b81358181111561020d5761020d61019c565b604051601f8201601f19908116603f011681019083821181831017156102355761023561019c565b816040528281528a602084870101111561024d575f80fd5b826020860160208301375f60208483010152809750505050505061027360408601610181565b915061028160608601610181565b905092959194509250565b5f82515f5b818110156102ab5760208186018101518583015201610291565b505f920191825250919050565b5f602082840312156102c8575f80fd5b505191905056fea264697066735822122002a4661f268b65641a2b2d35d904f3e550c0aed5f50a9f6dd13f8319f3099c6564736f6c63430008180033"}}
  reverts: true
  says: "the same signed message reverts while the test keys are not listed"
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: signed-release through executeSignatures pays 108,504.50 USDC from the token vault and reverts unlisted; the three vaults' bridgeContract reads and valcount 2 settle it"
  claims: "8819b596b593ee72feb761306b3d547c75bc97a40e869c900897ef265c6b0e34"
- who: "skylenet:T-01a2a9ad-bfb9-7300-b785-1e6b6dd40c1b, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-release through executeSignatures pays 108,504.50 USDC from the token vault and reverts unlisted; the three vaults' bridgeContract reads and valcount 2 settle it"
  claims: "683af31ac0fa85cc5178a83d523941e3a96ea1071ab57a79fdb1fc0d6d436fc4"
related: []
---

## What happens

This contract runs messages from the Elastos chain once both of its two validators sign them with ECDSA. A quantum attacker who derives both keys can send any message, and the bridge's vaults then pay out their USDC and ETH and mint bridged ELA.

## Evidence

- Run at the block with two test keys listed as validators, a message they sign makes [executeSignatures](https://etherscan.io/address/0x44f7d2af9e173314fe933a1a153bc1118008b8c6#code) pay 108,504 USDC out of the token vault; unlisted, it reverts.
- Three vaults obey it: [one](https://etherscan.io/address/0xfbec16ac396431162789ff4b5f65f47978988d7f) holds 108,505 USDC, [one](https://etherscan.io/address/0xf127003ea39878efeee89aa4e22248cc6cb7728e) 11.36 ETH, and [one](https://etherscan.io/address/0x88723077663f9e24091d2c30c2a2ce213d9080c6) mints ELA.
- [A relayed message](https://etherscan.io/tx/0x8797a8fddf69687e67881ef6d8bc78604132b46e74c2aa78a20dec6513f362b1) ran in block 26,659,623; the signatures alone decide who may submit one.

## Reviewer notes

### Mechanism

executeSignatures (ForeignAMB.sol 1386) calls Message.hasEnoughValidSignatures, which recovers requiredSignatures() signatures with ecrecover and asks the list 0xf471f4be whether each signer is listed; then the message calls its executor with messageSender() set to the message's sender, so a forged message can name the Elastos-side mediator. Who can change this: the list's owner, a wallet that needs two signatures (0x545af626), adds and removes validators and sets the threshold; the code of the list and of this contract is a wallet's that needs four signatures (0x3184be27). Every one of those signers is an ECDSA key. Rated MEDIUM (exposure rubric, step 3): a post-quantum check needs a contract upgrade by a multi-signature wallet.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x545af626985dc4f791cc38e477940daa18b531d5
- Sourcify for 0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- The release was run end to end: a new message id, the token vault's real sender and executor, signed by two test keys whose list entries were set by a storage override and submitted from a new account; without the override it reverts.
- Ruled out: a Hashi or other second check: this version has none.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader: release re-run with signed messages; validator list and who controls it read.
