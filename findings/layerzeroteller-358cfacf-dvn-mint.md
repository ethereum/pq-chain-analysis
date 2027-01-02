---
id: layerzeroteller-358cfacf-dvn-mint
format: 2
title: "Forged bridge messages mint scUSD vault shares with nothing paid in"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  name: "LayerZeroTeller"
  project: rings
  label:
  code: verified
  code_url: https://etherscan.io/address/0x358cfacf00d0b4634849821bb3d1965b472c776a#code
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
  source: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  file: "LayerZeroTeller.sol"
  line: 4959
  has: "vault.enter(address(0), ERC20(address(0)), 0, m.to, m.shareAmount);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "vault()(address)"
  is: "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae"
  says: "the vault whose shares it mints"
  for: [what]
- id: "vault-name"
  call: "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae"
  fn: "name()(string)"
  is: "Sonic USD"
  says: "the vault whose shares it mints is named Sonic USD on chain"
  for: [project, what]
- id: "project-page"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/3f01b6b778d872dd673f1f6bd519e690b66b629c/money-owners/project-pages/rings.md"
  says: "Rings' own documentation names this teller as the scUSD teller on Ethereum"
  for: [project, notes]
- id: "allow-rule"
  source: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  file: "LayerZeroTeller.sol"
  line: 5174
  has: "if (!source.allowMessagesFrom) revert LayerZeroTeller__MessagesNotAllowedFrom(_origin.srcEid);"
  says: "a message from a chain that is switched off is refused"
  for: [notes]
- id: "route-open"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "idToChains(uint32)(bool,bool,uint128)"
  args: [30332]
  is: [true, true, 100000]
  says: "messages from Sonic are let in"
  for: [what, notes]
- id: "mint-paused"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  data: "0x13137d65000000000000000000000000000000000000000000000000000000000000767c000000000000000000000000358cfacf00d0b4634849821bb3d1965b472c776a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000001a44076050125825900e736c501f859c50fe728c000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000200000000000000000000f424099999999999999999999999999999999999999990000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  override:
    "0x358cfacf00d0b4634849821bb3d1965b472c776a":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000010000000000000000000000000000000000000eac"
  is: "0x"
  says: "a message the endpoint delivers from Sonic is accepted even with the teller paused: the pause is not on this path"
  for: [what, notes]
- id: "enter-rule"
  source: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  file: "LayerZeroTeller.sol"
  lines: [3620, 3622]
  has: "function enter(address from, ERC20 asset, uint256 assetAmount, address to, uint256 shareAmount) external requiresAuth"
  says: "the vault mints shares only for an account its authority allows"
  for: [notes]
- id: "vault-lets-mint"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x358cfacf00d0b4634849821bb3d1965b472c776a", "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae", "0x39d6ba32"]
  is: true
  says: "the vault lets this teller mint its shares"
  for: [what, notes]
- id: "symbol"
  call: "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae"
  fn: "symbol()(string)"
  is: "scUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae"
  fn: "totalSupply()(uint256)"
  is: 1337897086
  says: "the supply here is 1,337 scUSD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "peers(uint32)(bytes32)"
  args: [30332]
  is: "0x000000000000000000000000358cfacf00d0b4634849821bb3d1965b472c776a"
  says: "a sender is set for Sonic, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x358cfacf00d0b4634849821bb3d1965b472c776a", 30332]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Sonic counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000358cfacf00d0b4634849821bb3d1965b472c776a000000000000000000000000000000000000000000000000000000000000767c"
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
  args: ["0x358cfacf00d0b4634849821bb3d1965b472c776a"]
  is: "0x0000000000000000000000000000000000000000"
  says: "no delegate is set on LayerZero's endpoint, so one must be named before any verifier changes"
  for: [justification, action, notes]
- id: "authority"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "authority()(address)"
  is: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  says: "the contract that says who may call what here"
  for: [notes]
- id: "name-delegate"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc", "0x358cfacf00d0b4634849821bb3d1965b472c776a", "0xca5eb5e1"]
  is: true
  says: "a timelock may name the delegate, who sets the verifiers"
  for: [justification, action, notes]
- id: "name-delegate-other"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x1111111111111111111111111111111111111111", "0x358cfacf00d0b4634849821bb3d1965b472c776a", "0xca5eb5e1"]
  is: false
  says: "another account may not"
  for: [notes]
- id: "timelock-role"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "getUserRoles(address)(bytes32)"
  args: ["0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000100"
  says: "the timelock holds role 8"
  for: [notes]
- id: "role-setdelegate"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "getRolesWithCapability(address,bytes4)(bytes32)"
  args: ["0x358cfacf00d0b4634849821bb3d1965b472c776a", "0xca5eb5e1"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000100"
  says: "role 8 may call setDelegate on the teller"
  for: [notes]
- id: "name-delegate-call"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "setDelegate(address)()"
  args: ["0x9999999999999999999999999999999999999999"]
  from: "0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc"
  is: "0x"
  says: "called by the timelock, the teller names a delegate in one call"
  for: [justification, action, notes]
- id: "name-delegate-stranger-call"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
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
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "setUserRole(address,uint8,bool)()"
  args: ["0x9999999999999999999999999999999999999999", 2, true]
  from: "0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc"
  is: "0x"
  says: "as the authority's owner, the timelock may change who holds a role"
  for: [notes]
- id: "role-setter-stranger"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "setUserRole(address,uint8,bool)()"
  args: ["0x9999999999999999999999999999999999999999", 2, true]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "UNAUTHORIZED"
  says: "another account is refused"
  for: [notes]
- id: "route-setter"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc", "0x358cfacf00d0b4634849821bb3d1965b472c776a", "0x202eac57"]
  is: true
  says: "the timelock may also switch the route off or on"
  for: [notes]
- id: "timelock-delay"
  call: "0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "what that timelock does waits at least a day"
  for: [notes]
- id: "timelock-proposer"
  call: "0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xb77d74f032cfe55190325474e061052685ceccc0"]
  is: true
  says: "the Safe 0xb77d74f0 proposes what the timelock does"
  for: [notes]
- id: "timelock-executor"
  call: "0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc"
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
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "owner()(address)"
  is: "0xfb6ec7ccbd77a42922a35d22a94fdf7fd54ee4bc"
  says: "the same timelock owns the authority"
  for: [notes]
- id: "owner"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the teller has no owner: what it allows is up to its authority"
  for: [notes]
- id: "not-paused"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "isPaused()(bool)"
  is: false
  says: "the teller is not paused"
  for: [notes]
- id: "redeem-open"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "isCapabilityPublic(address,bytes4)(bool)"
  args: ["0x358cfacf00d0b4634849821bb3d1965b472c776a", "0x3e64ce99"]
  is: true
  says: "the vault's authority leaves bulkWithdraw on this teller public"
  for: [what, notes]
- id: "redeem-asset"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  fn: "assetData(address)(bool,bool,uint16)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [true, true, 0]
  says: "the teller lets USDC be withdrawn"
  for: [what, notes]
- id: "redeem-rate"
  call: "0xa76e0f54918e39a63904b51f688513043242a0be"
  fn: "getRateInQuoteSafe(address)(uint256)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: 1000000
  says: "the vault pays 1 USDC for each scUSD"
  for: [notes]
- id: "redeem-exit"
  call: "0x7d5f6108e23c0cb2cfd744e5c46f1aaffc30a348"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x358cfacf00d0b4634849821bb3d1965b472c776a", "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae", "0x18457e61"]
  is: true
  says: "the vault lets this teller burn shares and pay out"
  for: [notes]
- id: "redeem-pot"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae"]
  is: 22769633881
  says: "the vault held 22,769.63 USDC"
  for: [what, evidence-3, notes]
- id: "redeem"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  data: "0x3e64ce99000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd3dce716f3ef535c5ff8d041c1a41c3bd89b97ae":
      stateDiff:
        "0x77468996d19e0125117ef815b1f26c9be03907698e036a61b22eb60eaead74e9": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  is: "0x00000000000000000000000000000000000000000000000000000000000f4240"
  says: "a holder with one scUSD burns it through bulkWithdraw and is paid 1 USDC from the vault"
  for: [what, notes]
- id: "redeem-paused"
  call: "0x358cfacf00d0b4634849821bb3d1965b472c776a"
  data: "0x3e64ce99000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x358cfacf00d0b4634849821bb3d1965b472c776a":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000010000000000000000000000000000000000000eac"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: two verifiers (3 keys) on an open Sonic route mint scUSD, the timelock's Safe (4 of 6) names a delegate, and bulkWithdraw pays the vault's 22,769.63 USDC."
  claims: "895d132a4656a55fdfce2c629cff41ede1ad8af8ae860eacd140a04e42baef82"
related: []
---

## What happens

This LayerZero teller mints Sonic USD vault shares (scUSD), with nothing paid in, when a message from Sonic arrives. Two verifiers sign it with ECDSA keys; a quantum attacker who recovers three mints at will. Holders then take the vault's 22,769.63 USDC through bulkWithdraw.

## Evidence

- [Its code](https://etherscan.io/address/0x358cfacf00d0b4634849821bb3d1965b472c776a#code) has the vault mint shares for whatever a delivered message states, with nothing paid in.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Sonic through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/c945764ab919c47e13bb78790bdb2b01fc913dc3/message-minters-below-12/run-1.txt), test keys in the verifiers' place mint 1,337 scUSD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library's settings approve it. The teller checks the sender it has on file and that the source chain is switched on (LayerZeroTeller.sol line 5174), then has the vault mint shares with vault.enter, which takes no asset (line 4959). It has no rate limit or cap. Its pause is not on this path: a delivered message is accepted with the pause set (mint-paused), while the pause refuses bulkWithdraw (redeem-paused). The route from Sonic is on, and the vault lets this teller mint.

Who can change the verifiers: no delegate is set on LayerZero's endpoint, and the teller has no owner. Its authority is the RolesAuthority 0xa7f4aec4, owned by the TimelockController 0x4d55c111 (a day's delay), which holds role 8, the role that may call setDelegate on the teller (timelock-role, role-setdelegate, name-delegate). A call from it names a delegate in one call (name-delegate-call); another account is refused (name-delegate-stranger-call). That delegate then changes the verifiers on the endpoint (endpoint-rule). The timelock's proposer and executor is the Safe 0xb77d74f0, needing four of its six plain keys (timelock-proposer, timelock-executor, safe-threshold, safe-owners, safe-owner-1 to 6), with no module or guard. As the authority's owner, the timelock can also change roles (role-setter) and switch the route (route-setter).

Where forged scUSD can go: a holder calls bulkWithdraw here, which the vault's authority leaves public (redeem-open); it burns the shares and pays the vault's USDC at 1 USDC per scUSD (redeem, redeem-rate, redeem-asset, redeem-exit). The vault held 22,769.63 USDC (redeem-pot).

A shorter way in: none found. The Safe needs four ECDSA keys, the verifiers three.

Rating: one setting switches the verifiers, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,054 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not a proxy; not a clone
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x358cfacf00d0b4634849821bb3d1965b472c776a: verified, name LayerZeroTeller
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds; the teller holds nothing, so `whose` stays empty. The vault's USDC is the holders' collateral.
- `value.basis` is `held` at $0, as on #7305.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed for #7414; the verifier switchers read through the timelock and its Safe, the pause and the redemption path read, and the team named from the vault's name and Rings' own page.
