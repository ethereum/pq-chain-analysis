---
id: layerzeroteller-31a5a9f6-dvn-mint
format: 2
title: "Forged bridge messages mint Sonic ETH vault shares with nothing paid in"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  name: "LayerZeroTeller"
  project: rings
  label:
  code: verified
  code_url: https://etherscan.io/address/0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  file: "LayerZeroTeller.sol"
  line: 4959
  has: "vault.enter(address(0), ERC20(address(0)), 0, m.to, m.shareAmount);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  fn: "vault()(address)"
  is: "0x3bce5cb273f0f148010bbea2470e7b5df84c7812"
  says: "the vault whose shares it mints"
  for: [what]
- id: "vault-name"
  call: "0x3bce5cb273f0f148010bbea2470e7b5df84c7812"
  fn: "name()(string)"
  is: "Sonic ETH"
  says: "the vault whose shares it mints is named Sonic ETH on chain"
  for: [project, what]
- id: "project-page"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/3f01b6b778d872dd673f1f6bd519e690b66b629c/money-owners/project-pages/rings.md"
  says: "Rings' own documentation names this teller as the scETH teller on Ethereum"
  for: [project, notes]
- id: "allow-rule"
  source: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  file: "LayerZeroTeller.sol"
  line: 5174
  has: "if (!source.allowMessagesFrom) revert LayerZeroTeller__MessagesNotAllowedFrom(_origin.srcEid);"
  says: "a message from a chain that is switched off is refused"
  for: [notes]
- id: "route-open"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  fn: "idToChains(uint32)(bool,bool,uint128)"
  args: [30332]
  is: [true, true, 100000]
  says: "messages from Sonic are let in"
  for: [what, notes]
- id: "mint-paused"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  data: "0x13137d65000000000000000000000000000000000000000000000000000000000000767c00000000000000000000000031a5a9f60dc3d62fa5168352caf0ee05aa18f5b80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000001a44076050125825900e736c501f859c50fe728c00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000020000000000de0b6b3a764000099999999999999999999999999999999999999990000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  override:
    "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000010000000000000000000000000000000000000ba0"
  is: "0x"
  says: "a message the endpoint delivers from Sonic is accepted even with the teller paused: the pause is not on this path"
  for: [what, notes]
- id: "enter-rule"
  source: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  file: "LayerZeroTeller.sol"
  lines: [3620, 3622]
  has: "function enter(address from, ERC20 asset, uint256 assetAmount, address to, uint256 shareAmount) external requiresAuth"
  says: "the vault mints shares only for an account its authority allows"
  for: [notes]
- id: "vault-lets-mint"
  call: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8", "0x3bce5cb273f0f148010bbea2470e7b5df84c7812", "0x39d6ba32"]
  is: true
  says: "the vault lets this teller mint its shares"
  for: [what, notes]
- id: "symbol"
  call: "0x3bce5cb273f0f148010bbea2470e7b5df84c7812"
  fn: "symbol()(string)"
  is: "scETH"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x3bce5cb273f0f148010bbea2470e7b5df84c7812"
  fn: "totalSupply()(uint256)"
  is: 3678907168023194823
  says: "the supply here is 3 scETH"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  fn: "peers(uint32)(bytes32)"
  args: [30332]
  is: "0x00000000000000000000000031a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  says: "a sender is set for Sonic, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8", 30332]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Sonic counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000031a5a9f60dc3d62fa5168352caf0ee05aa18f5b8000000000000000000000000000000000000000000000000000000000000767c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Sonic counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "no-delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"]
  is: "0x0000000000000000000000000000000000000000"
  says: "no delegate is set on LayerZero's endpoint, so one must be named before any verifier changes"
  for: [justification, action, notes]
- id: "authority"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  fn: "authority()(address)"
  is: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  says: "the contract that says who may call what here"
  for: [notes]
- id: "name-delegate"
  call: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x4d55c111058df989dda24c8a101f8bd69b730a73", "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8", "0xca5eb5e1"]
  is: true
  says: "a timelock may name the delegate, who sets the verifiers"
  for: [justification, action, notes]
- id: "name-delegate-other"
  call: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x1111111111111111111111111111111111111111", "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8", "0xca5eb5e1"]
  is: false
  says: "another account may not"
  for: [notes]
- id: "timelock-role"
  call: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  fn: "getUserRoles(address)(bytes32)"
  args: ["0x4d55c111058df989dda24c8a101f8bd69b730a73"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000100"
  says: "the timelock holds role 8"
  for: [notes]
- id: "role-setdelegate"
  call: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  fn: "getRolesWithCapability(address,bytes4)(bytes32)"
  args: ["0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8", "0xca5eb5e1"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000100"
  says: "role 8 may call setDelegate on the teller"
  for: [notes]
- id: "name-delegate-call"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  fn: "setDelegate(address)()"
  args: ["0x9999999999999999999999999999999999999999"]
  from: "0x4d55c111058df989dda24c8a101f8bd69b730a73"
  is: "0x"
  says: "called by the timelock, the teller names a delegate in one call"
  for: [justification, action, notes]
- id: "name-delegate-stranger-call"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  fn: "setDelegate(address)()"
  args: ["0x9999999999999999999999999999999999999999"]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "UNAUTHORIZED"
  says: "another account is refused"
  for: [notes]
- id: "endpoint-rule"
  source: "0x1a44076050125825900e736c501f859c50fe728c"
  file: "contracts/EndpointV2.sol"
  line: 356
  has: "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();"
  says: "only the teller or the delegate it names may change its verifier settings"
  for: [notes]
- id: "role-setter"
  call: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  fn: "setUserRole(address,uint8,bool)()"
  args: ["0x9999999999999999999999999999999999999999", 2, true]
  from: "0x4d55c111058df989dda24c8a101f8bd69b730a73"
  is: "0x"
  says: "as the authority's owner, the timelock may change who holds a role"
  for: [notes]
- id: "role-setter-stranger"
  call: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  fn: "setUserRole(address,uint8,bool)()"
  args: ["0x9999999999999999999999999999999999999999", 2, true]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "UNAUTHORIZED"
  says: "another account is refused"
  for: [notes]
- id: "route-setter"
  call: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x4d55c111058df989dda24c8a101f8bd69b730a73", "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8", "0x202eac57"]
  is: true
  says: "the timelock may also switch the route off or on"
  for: [notes]
- id: "timelock-delay"
  call: "0x4d55c111058df989dda24c8a101f8bd69b730a73"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "what that timelock does waits at least a day"
  for: [notes]
- id: "timelock-proposer"
  call: "0x4d55c111058df989dda24c8a101f8bd69b730a73"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xb77d74f032cfe55190325474e061052685ceccc0"]
  is: true
  says: "the Safe 0xb77d74f0 proposes what the timelock does"
  for: [notes]
- id: "timelock-executor"
  call: "0x4d55c111058df989dda24c8a101f8bd69b730a73"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xb77d74f032cfe55190325474e061052685ceccc0"]
  is: true
  says: "and executes it after the delay"
  for: [notes]
- id: "safe-threshold"
  call: "0xb77d74f032cfe55190325474e061052685ceccc0"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "that Safe needs four of its six owners"
  for: [notes]
- id: "safe-owners"
  call: "0xb77d74f032cfe55190325474e061052685ceccc0"
  fn: "getOwners()(address[])"
  is: ["0x3ae790af0c4d5a248b3509cd4a1dc052e89d2e66", "0x8fb0b2cf20b7178c11f01592936dd063fe244c9a", "0xa0c28511caa67ec91a9b76287e2db47939a66d36", "0x4d5eb3827bde5183a627eb996af75ef56bb9ab9a", "0xf35dee924f483bc234f09cbfbc8b4488fd06be20", "0x3df8cc3923b55a92d992d9a3f119d3923f960986"]
  says: "the owners of that Safe"
  for: [notes]
- id: "safe-owner-1"
  code: "0x3ae790af0c4d5a248b3509cd4a1dc052e89d2e66"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-owner-2"
  code: "0x8fb0b2cf20b7178c11f01592936dd063fe244c9a"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-owner-3"
  code: "0xa0c28511caa67ec91a9b76287e2db47939a66d36"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-owner-4"
  code: "0x4d5eb3827bde5183a627eb996af75ef56bb9ab9a"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-owner-5"
  code: "0xf35dee924f483bc234f09cbfbc8b4488fd06be20"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-owner-6"
  code: "0x3df8cc3923b55a92d992d9a3f119d3923f960986"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "safe-no-module"
  call: "0xb77d74f032cfe55190325474e061052685ceccc0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "the Safe has no module"
  for: [notes]
- id: "safe-no-guard"
  storage: "0xb77d74f032cfe55190325474e061052685ceccc0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "and no guard, so nothing delays what four owners sign"
  for: [notes]
- id: "authority-owner"
  call: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  fn: "owner()(address)"
  is: "0x4d55c111058df989dda24c8a101f8bd69b730a73"
  says: "the same timelock owns the authority"
  for: [notes]
- id: "owner"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the teller has no owner: what it allows is up to its authority"
  for: [notes]
- id: "not-paused"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  fn: "isPaused()(bool)"
  is: false
  says: "the teller is not paused"
  for: [notes]
- id: "redeem-open"
  call: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  fn: "isCapabilityPublic(address,bytes4)(bool)"
  args: ["0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8", "0x3e64ce99"]
  is: true
  says: "the vault's authority leaves bulkWithdraw on this teller public"
  for: [what, notes]
- id: "redeem-asset"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  fn: "assetData(address)(bool,bool,uint16)"
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: [true, true, 0]
  says: "the teller lets WETH be withdrawn"
  for: [what, notes]
- id: "redeem-rate"
  call: "0x3a592f9ea2463379c4154d03461a73c484993668"
  fn: "getRateInQuoteSafe(address)(uint256)"
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: 1000000000000000000
  says: "the vault pays 1 WETH for each scETH"
  for: [notes]
- id: "redeem-exit"
  call: "0xa7f4aec487ca3f3a9b5addc058dafd4644725902"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8", "0x3bce5cb273f0f148010bbea2470e7b5df84c7812", "0x18457e61"]
  is: true
  says: "the vault lets this teller burn shares and pay out"
  for: [notes]
- id: "redeem-pot"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3bce5cb273f0f148010bbea2470e7b5df84c7812"]
  is: 2445589294231815550
  says: "the vault held 2.4456 WETH"
  for: [what, evidence-3, notes]
- id: "redeem"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  data: "0x3e64ce99000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3bce5cb273f0f148010bbea2470e7b5df84c7812":
      stateDiff:
        "0x77468996d19e0125117ef815b1f26c9be03907698e036a61b22eb60eaead74e9": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  is: "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  says: "a holder with one scETH burns it through bulkWithdraw and is paid 1 WETH from the vault"
  for: [what, notes]
- id: "redeem-paused"
  call: "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8"
  data: "0x3e64ce99000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000010000000000000000000000000000000000000ba0"
  reverts_with: "0xe0f9e71d"
  says: "with the teller paused, bulkWithdraw is refused"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c945764ab919c47e13bb78790bdb2b01fc913dc3/message-minters-below-12/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c945764ab919c47e13bb78790bdb2b01fc913dc3/message-minters-below-12/MintersBelow10.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d40e-ccd4-71be-b486-989a7b1a91db, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: two verifiers (3 keys) on an open Sonic route mint scETH, the timelock's Safe (4 of 6) names a delegate, and bulkWithdraw pays the vault's 2.4456 WETH."
  claims: "59bc561071e1c728f2b79d067e81edfa1353fc52ac073b37432e48e63740a2aa"
related: []
---

## What happens

This LayerZero teller mints Sonic ETH vault shares (scETH), with nothing paid in, when a message from Sonic arrives. Two verifiers sign it with ECDSA keys; a quantum attacker who recovers three mints at will. Holders then take the vault's 2.4456 WETH through bulkWithdraw.

## Evidence

- [Its code](https://etherscan.io/address/0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8#code) has the vault mint shares for whatever a delivered message states, with nothing paid in.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Sonic through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/c945764ab919c47e13bb78790bdb2b01fc913dc3/message-minters-below-12/run-1.txt), test keys in the verifiers' place mint 3 scETH, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library's settings approve it. The teller checks the sender it has on file and that the source chain is switched on (LayerZeroTeller.sol line 5174), then has the vault mint shares with vault.enter, which takes no asset (line 4959). It has no rate limit or cap. Its pause is not on this path: a delivered message is accepted with the pause set (mint-paused), while the pause refuses bulkWithdraw (redeem-paused). The route from Sonic is on, and the vault lets this teller mint.

Who can change the verifiers: no delegate is set on LayerZero's endpoint, and the teller has no owner. Its authority is the RolesAuthority 0xa7f4aec4, owned by the TimelockController 0x4d55c111 (a day's delay), which holds role 8, the role that may call setDelegate on the teller (timelock-role, role-setdelegate, name-delegate). A call from it names a delegate in one call (name-delegate-call); another account is refused (name-delegate-stranger-call). That delegate then changes the verifiers on the endpoint (endpoint-rule). The timelock's proposer and executor is the Safe 0xb77d74f0, needing four of its six plain keys (timelock-proposer, timelock-executor, safe-threshold, safe-owners, safe-owner-1 to 6), with no module or guard. As the authority's owner, the timelock can also change roles (role-setter) and switch the route (route-setter).

Where forged scETH can go: a holder calls bulkWithdraw here, which the vault's authority leaves public (redeem-open); it burns the shares and pays the vault's WETH at 1 WETH per scETH (redeem, redeem-rate, redeem-asset, redeem-exit). The vault held 2.4456 WETH (redeem-pot).

A shorter way in: none found. The Safe needs four ECDSA keys, the verifiers three.

Rating: one setting switches the verifiers, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,054 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not a proxy; not a clone
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x31a5a9f60dc3d62fa5168352caf0ee05aa18f5b8: verified, name LayerZeroTeller
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds; the teller holds nothing, so `whose` stays empty. The vault's WETH is the holders' collateral.
- `value.basis` is `held` at $0, as on #7305.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed for #7414; the verifier switchers read through the timelock and its Safe, the pause and the redemption path read, and the team named from the vault's name and Rings' own page.
