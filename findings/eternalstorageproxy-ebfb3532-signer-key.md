---
id: eternalstorageproxy-ebfb3532-signer-key
format: 2
title: "Bridge mints wrapped ETC on one validator's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key mints without limit; the proxy owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  name: "EternalStorageProxy"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x98233b9a48ee2caa87d1f7755e728e704ba0805c#code
  proxy_of: "0x98233b9a48ee2caa87d1f7755e728e704ba0805c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x131c608ee32e18430edb439296d1d40819b509e9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum validator signature."
evidence_level: source
checks:
- id: "proxy-impl"
  call: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  fn: "implementation()(address)"
  is: "0x98233b9a48ee2caa87d1f7755e728e704ba0805c"
  says: "the proxy implementation() returns 0x98233b9a48ee2caa87d1f7755e728e704ba0805c"
  for: [evidence-1, what, proxy_of]
- id: "impl-code"
  code: "0x98233b9a48ee2caa87d1f7755e728e704ba0805c"
  is: "contract"
  bytes: 14771
  says: "the implementation address holds 14,771 bytes of contract code"
  for: [what]
- id: "proxy-owner"
  call: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  fn: "proxyOwner()(address)"
  is: "0x131c608ee32e18430edb439296d1d40819b509e9"
  says: "the proxy owner is 0x131c608ee32e18430edb439296d1d40819b509e9"
  for: [what, upgradeable]
- id: "bridge-owner"
  call: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  fn: "owner()(address)"
  is: "0x131c608ee32e18430edb439296d1d40819b509e9"
  says: "the bridge owner is the same address 0x131c608ee32e18430edb439296d1d40819b509e9"
  for: [what]
- id: "validator-contract"
  call: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  fn: "validatorContract()(address)"
  is: "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1"
  says: "the bridge names 0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1 as its validator contract"
  for: [evidence-1, evidence-2, what]
- id: "v-impl"
  call: "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1"
  fn: "implementation()(address)"
  is: "0x79789942fd638efcbb42dfb2873002097bc700fa"
  says: "the validator proxy implementation() returns 0x79789942fd638efcbb42dfb2873002097bc700fa"
  for: [evidence-2]
- id: "v-owner"
  call: "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1"
  fn: "owner()(address)"
  is: "0x131c608ee32e18430edb439296d1d40819b509e9"
  says: "the validator contract owner is the same 0x131c608ee32e18430edb439296d1d40819b509e9"
  for: [evidence-2, what]
- id: "v-required"
  call: "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1"
  fn: "requiredSignatures()(uint256)"
  is: 1
  says: "the validator contract requires one signature"
  for: [evidence-2, what]
- id: "v-count"
  call: "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1"
  fn: "validatorCount()(uint256)"
  is: 1
  says: "the validator contract has one validator"
  for: [evidence-2, what]
- id: "v-list"
  call: "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1"
  fn: "validatorList()(address[])"
  is: ["0x131c608ee32e18430edb439296d1d40819b509e9"]
  says: "the validator list holds only 0x131c608ee32e18430edb439296d1d40819b509e9"
  for: [evidence-2, what]
- id: "v-isval-owner"
  call: "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1"
  fn: "isValidator(address)(bool)"
  args: ["0x131c608ee32e18430edb439296d1d40819b509e9"]
  is: true
  says: "the validator contract accepts the owner address as a validator"
  for: [evidence-2, what]
- id: "exec-sel"
  selector: "0x98233b9a48ee2caa87d1f7755e728e704ba0805c"
  fn: "executeSignatures(uint8[],bytes32[],bytes32[],bytes)"
  says: "the implementation has the executeSignatures selector"
  for: [evidence-1, what]
- id: "msg-prefix"
  bytecode: "0x98233b9a48ee2caa87d1f7755e728e704ba0805c"
  has: "19457468657265756d205369676e6564204d6573736167653a0a"
  says: "the implementation holds the signed-message prefix"
  for: [evidence-1, what]
- id: "msg-104"
  bytecode: "0x98233b9a48ee2caa87d1f7755e728e704ba0805c"
  has: "7f313034"
  says: "the implementation pushes the message length 104"
  for: [evidence-1, what]
- id: "ecrecover-call"
  bytecode: "0x98233b9a48ee2caa87d1f7755e728e704ba0805c"
  has: "6001848a848151811015156122ec57fe5b906020019060200201518a8581518110151561230457fe5b906020019060200201518a8681518110151561231c57fe5b60209081029091018101516040805160008082528185018084529790975260ff9095168582015260608501939093526080840152905160a0808401949293601f19830193908390039091019190865af1"
  says: "the signature loop calls precompile 1 with a 128-byte input and reads a 32-byte address"
  for: [evidence-1, what, justification, action]
- id: "isval-sel"
  selector: "0x98233b9a48ee2caa87d1f7755e728e704ba0805c"
  fn: "isValidator(address)"
  says: "the implementation contains the isValidator selector"
  for: [evidence-1, what, justification, action]
- id: "mint-sel"
  selector: "0x98233b9a48ee2caa87d1f7755e728e704ba0805c"
  fn: "mint(address,uint256)"
  says: "the implementation contains the token mint selector"
  for: [what]
- id: "add-guard"
  call: "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1"
  data: "0xb1819c2b00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "addValidator reverts for a caller that is not the owner"
  for: [evidence-2, what]
- id: "add-ok"
  call: "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1"
  data: "0xb1819c2b00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"
  from: "0x131c608ee32e18430edb439296d1d40819b509e9"
  reverts: false
  is: "0x"
  says: "the owner's addValidator call passes"
  for: [evidence-2, what]
- id: "remove-now"
  call: "0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1"
  data: "0x40a141ff000000000000000000000000131c608ee32e18430edb439296d1d40819b509e9"
  from: "0x131c608ee32e18430edb439296d1d40819b509e9"
  reverts: true
  says: "removing the last validator reverts while the count equals requiredSignatures"
  for: [what]
- id: "probe-no-validator"
  call: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  data: "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000018302b323cabb924c80bfb302e9dd414fbf7a5482637e215a4bb44e9d65e21f20000000000000000000000000000000000000000000000000000000000000000104c559caf83583463a5a4c8bedcc29e7c4a9619768f52eaeb2d93927a7bc29e1000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  override: {"0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a": {"code": "0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd"}}
  reverts: true
  says: "the same message reverts when the signer is not a validator"
  for: [evidence-1, what]
- id: "probe-wrong-signer"
  call: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  data: "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000001e24cfb130c84d0a237b04051ef3b8a403435d08af2fd0e9b954404186a71e037000000000000000000000000000000000000000000000000000000000000000163c0ff4e4deaff31cec2cbfbcb117455417b61ff3abbe50663b7ced39a88b803000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  override: {"0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1": {"stateDiff": {"0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}, "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a": {"code": "0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd"}}
  reverts: true
  says: "a signature from another key reverts"
  for: [evidence-1, what]
- id: "probe-token-revert"
  call: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  data: "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000018302b323cabb924c80bfb302e9dd414fbf7a5482637e215a4bb44e9d65e21f20000000000000000000000000000000000000000000000000000000000000000104c559caf83583463a5a4c8bedcc29e7c4a9619768f52eaeb2d93927a7bc29e1000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  override: {"0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1": {"stateDiff": {"0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}, "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a": {"code": "0x60006000fd"}}
  reverts: true
  says: "the call reverts when the token mint reverts"
  for: [what]
- id: "probe-short"
  call: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  data: "0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000001413f002e76c34670e2592b0299b6417c308da6e5a482ed354d5174c96f2ae1da0000000000000000000000000000000000000000000000000000000000000001531df96aa3c21b4f3c3a68a18abfb07c6258c0ddf23f49dd5e59adc24aed1307000000000000000000000000000000000000000000000000000000000000006770997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e400000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  override: {"0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1": {"stateDiff": {"0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}, "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a": {"code": "0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd"}}
  reverts: true
  says: "a message shorter than 104 bytes reverts"
  for: [what]
- id: "wetc-token"
  call: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  fn: "erc677token()(address)"
  is: "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a"
  says: "the bridge names 0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a as its token"
  for: [what]
- id: "wetc-name"
  call: "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a"
  fn: "name()(string)"
  is: "WrappedETC"
  says: "the token name is WrappedETC"
  for: [what]
- id: "wetc-symbol"
  call: "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a"
  fn: "symbol()(string)"
  is: "WETC"
  says: "the token symbol is WETC"
  for: [what]
- id: "wetc-owner"
  call: "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a"
  fn: "owner()(address)"
  is: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  says: "the bridge is the token owner and can mint"
  for: [what]
- id: "wetc-supply"
  call: "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a"
  fn: "totalSupply()(uint256)"
  is: 0
  says: "the WETC total supply is zero at the block"
  for: [what]
- id: "do-upgrade"
  call: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x131c608ee32e18430edb439296d1d40819b509e9"
  is: "0x"
  says: "an upgrade passes when 0x131c…09e9 calls it"
  for: [evidence-3, justification, action, notes]
- id: "do-upgrade-other"
  call: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes]
- id: "upgrade-src"
  source: "0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0"
  file: "EternalStorageProxy.sol"
  line: 252
  has: "function upgradeTo(uint256 version, address implementation) public onlyProxyOwner {"
  says: "the proxy source makes upgradeTo callable only by its proxy owner"
  for: [upgradeable, evidence-3, justification]
- id: "wetc-cap"
  selector: "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a"
  fn: "cap()"
  absent: true
  says: "the token has no cap function"
  for: [what, justification]
- id: "wetc-mint-src"
  source: "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a"
  file: "PAZZIb.sol"
  lines: [412, 426]
  has: "totalSupply_ = totalSupply_.add(_amount);"
  says: "mint adds to the supply with no cap check"
  for: [what, justification]
- id: "wetc-finish-src"
  source: "0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a"
  file: "PAZZIb.sol"
  lines: [584, 586]
  has: "function finishMinting() public returns (bool) {"
  says: "finishing minting reverts, so minting cannot be closed"
  for: [what, justification]
- id: "owner-eoa"
  code: "0x131c608ee32e18430edb439296d1d40819b509e9"
  is: "empty"
  says: "the owner and validator account holds no code at the block"
  for: [upgradeable]
- id: "owner-nonce"
  nonce: "0x131c608ee32e18430edb439296d1d40819b509e9"
  min: 1
  says: "the owner and validator account has sent transactions"
  for: [upgradeable]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures mints WETC on one validator's ecrecover; the token has no cap; the owner swaps ECDSA keys or upgrades; MEDIUM by the upgrade."
  claims: "ec723e61f49b2e23a41f9fbe613eaa9ed9f6d59699d68a3929cd932c006861b9"
related:
- eternalstorageproxy-ebfb3532-rotate-signer-before-migrating
---

## What happens

This bridge mints wrapped ETC when its one listed validator signs a message with ECDSA. A quantum attacker who derives that key can mint any amount to itself, which would dilute every later holder. No wrapped ETC exists at this block.

## Evidence

- The [bridge](https://etherscan.io/address/0x98233b9a48ee2caa87d1f7755e728e704ba0805c#code) recovers message signatures with ecrecover and checks each signer with its validator contract.
- The [validator contract](https://etherscan.io/address/0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1) holds one validator, the owner's own account.
- The [owner](https://etherscan.io/address/0x131c608ee32e18430edb439296d1d40819b509e9) can upgrade the bridge; the token's mint has no cap.

## Reviewer notes

### Mechanism

Unverified implementation. executeSignatures (0x232a2c1d) decodes the signatures and a 104-byte message, recovers each with ecrecover and asks the validator contract isValidator; one is required and one is listed, the owner's account. It checks its limits and an unused transaction, then mints; the token's mint has no cap and cannot be finished. The owner's account is the validator, the validator contract's owner and the proxy's upgradeability owner: replacing the validator keeps ECDSA, while an upgrade is the fix. Rated MEDIUM (exposure rubric, step 3).

### Checks

- eth_getCode at block 26,700,000: 1,137 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x131c608ee32e18430edb439296d1d40819b509e9
- Sourcify for 0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second validator being needed: one signature is required.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: code: bytecode, because no site shows the source of the implementation; the checks on the validator contract's source gave way to the simulated calls.
- 2026-12-25: confirmed; validator replacement keeps ECDSA, the fix is the upgrade.
