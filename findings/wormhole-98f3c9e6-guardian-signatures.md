---
id: wormhole-98f3c9e6-guardian-signatures
format: 2
title: A quantum attacker with 13 guardian keys can forge Wormhole messages
status: confirmed
severity: HIGH
justification: "Forged guardian keys fake every message, upgrades included; only 13 of the 19 guardians can sign the fix."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  name: Wormhole
  project: wormhole
  code: verified
  code_url: https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code
  proxy_of: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 408138595
  whose: users
  basis: escrow
activity: {}
impact: funds-loss
action: Upgrade this contract to post-quantum guardian signatures by a guardian-signed governance message while
  the ECDSA keys are safe.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: each signature is recovered with ECDSA and must equal the guardian key at its index
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  lines:
  - 54
  - 56
  has: if (vm.signatures.length < quorum(guardianSet.keys.length)){ return (false, "no quorum");
  says: a message needs a quorum of guardian signatures
  for:
  - evidence-1
  - justification
  - what
- id: upgrade
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  lines:
  - 27
  - 48
  has: upgradeImplementation(upgrade.newContract);
  says: submitContractUpgrade swaps the implementation on a verified governance message
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: govcur
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  lines:
  - 197
  - 200
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) { return (false, "not signed by current guardian
    set");
  says: governance messages must be signed by the current guardian set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-upgrade
  selector: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  fn: submitContractUpgrade(bytes)
  says: the running implementation exposes submitContractUpgrade
  for:
  - upgradeable
- id: gidx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 8
  says: the current guardian set is 8
  for:
  - evidence-3
- id: gset
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 8
  is:
  - - '0x5893B5A76c3f739645648885bDCcC06cd70a3Cd3'
    - '0xfF6CB952589BDE862c25Ef4392132fb9D4A42157'
    - '0x114De8460193bdf3A2fCf81f86a09765F4762fD1'
    - '0x107A0086b32d7A0977926A205131d8731D39cbEB'
    - '0x8C82B2fd82FaeD2711d59AF0F2499D16e726f6b2'
    - '0xD6F87B891281c60CA7bfA29f6E0841CcC44bea47'
    - '0x938f104AEb5581293216ce97d771e0CB721221B1'
    - '0xF3ea0AD4FFB5a178AE4EBc21861651B25BdcbB91'
    - '0x9D16870160e703324D057c3361c34C5beFBa2c34'
    - '0x000aC0076727b35FBea2dAc28fEE5cCB0fEA768e'
    - '0xFcdfb20f61B97344b2F96cF5c27054641349DbBF'
    - '0x9f7b6D72f80Eb007Ed4D2171Cd3845beb8c095D1'
    - '0xD2CC37A4dc036a8D232b48f62cDD4731412f4890'
    - '0xDA798F6896A3331F64b48c12D1D57Fd9cbe70811'
    - '0x19f2632345169199706289289Ca794b14b30FD26'
    - '0x3F851Ad586A47ceF8d04748f33ab0D71395f06b4'
    - '0x178e21ad2E77AE06711549CFBB1f9c7a9d8096e8'
    - '0x7899cEAB1DC961Dae9defDB7A4f521269a5448FC'
    - '0x61D9800f9FCb4160FB0C6cf3A0902592bAC2B434'
  - 0
  says: guardian set 8 holds 19 keys and does not expire
  for:
  - evidence-3
  - what
- id: q19
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - 19
  is: 13
  says: 13 signatures make a quorum of 19 guardians
  for:
  - evidence-3
  - what
- id: pname
  source: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  file: Wormhole.sol
  line: 8
  has: contract Wormhole is ERC1967Proxy {
  says: the verified proxy is named Wormhole, in Wormhole's repository
  for:
  - name
- id: tb-core
  call: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: Wormhole's token bridge uses this contract to verify messages
  for:
  - what
- id: tb-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  is: '52107836302490000000000'
  says: the token bridge holds 52,108 WETH
  for:
  - what
  - whose
- id: "fix-quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "any message that changes the check needs 13 of the 19 guardians"
  for:
  - justification
  - notes
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/366dd334dba1df144bba5d5442766ef2ae5e31e7/multisig-power/fork/second-escrows-wormhole.txt"
  says: "on a fork, one message per token with 13 test guardian signatures empties the token bridge and the M portal; 12 are refused"
  for: [what, evidence-3, justification, notes]
- id: run-script
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/366dd334dba1df144bba5d5442766ef2ae5e31e7/multisig-power/fork/second-escrows-wormhole.py"
  says: "the script that made it"
  for: [notes]
- id: run-governance
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/366dd334dba1df144bba5d5442766ef2ae5e31e7/multisig-power/fork/second-escrows-governance.txt"
  says: "on a fork, 13 test guardians' orders empty the Monad bridge and the AAVE manager through Wormhole's governance"
  for: [what, evidence-3, notes]
- id: m-locked
  call: "0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"]
  is: 156251513732495
  says: "M^0's hub portal holds 156,251,514 M"
  for: [what, evidence-3, notes]
- id: monad-locked
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x556790e948b9920a8868bcafcc87d25e82e8a075"]
  is: 5752998019210000000000
  says: "the Monad bridge holds 5,753 WETH"
  for: [notes]
- id: governance-owns
  call: "0x556790e948b9920a8868bcafcc87d25e82e8a075"
  fn: "owner()(address)"
  is: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  says: "Wormhole's governance owns the Monad bridge"
  for: [notes]
- id: token-depositors
  source: "0x381752f5458282d317d12c30d2bd4d6e1fd8841e"
  file: "contracts/bridge/Bridge.sol"
  line: 256
  has: "SafeERC20.safeTransferFrom(IERC20(token), msg.sender, address(this), amount);"
  says: "a user who sends tokens to another chain pays them into the token bridge"
  for: [whose, notes]
- id: m-depositors
  source: "0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee"
  file: "lib/m-portal-v2/evm/src/Portal.sol"
  line: 545
  has: "IERC20(sourceToken).safeTransferFrom(msg.sender, address(this), specifiedAmount);"
  says: "a user who sends M to another chain pays it into M^0's portal"
  for: [whose, notes]
- id: monad-depositors
  source: "0xbd62568e7f561f2067d6916d9cbd6217b4f46127"
  file: "src/MultiTokenNtt/MultiTokenNtt.sol"
  line: 567
  has: "IERC20(params.args.token).safeTransferFrom("
  says: "so does a user who sends tokens to Monad, into its bridge"
  for: [whose, notes]
- id: aave-depositors
  logs: "0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000f58e79a7bd26532ff525db5b78456eb2e79076ec", "0x000000000000000000000000197a0364267e48b9d46c5ff0e14d0a89c2d9fc1b"]
  from: 26721996
  to: 26721996
  count: 1
  has: "000000000000000000000000000000000000000000000003557be428b6860000"
  says: "an outside account, 0xf58e79a7, pays 61.5 AAVE into the manager"
  for: [whose, notes]
- id: aave-sent
  logs: "0x197a0364267e48b9d46c5ff0e14d0a89c2d9fc1b"
  topic: "0xe54e51e42099622516fa3b48e9733581c9dbdcb771cafb093f745a0532a35982"
  from: 26721996
  to: 26721996
  count: 1
  says: "and the manager records the transfer to another chain (TransferSent) in the same block"
  for: [whose, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review17 (on-chain reads, bytecode selectors, Blockscout holdings and internal calls)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-98f3c9e6, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-5): Wormhole''s core bridge accepts any message on 13 of 19
    ECDSA guardian signatures, so a holder of 13 guardian keys can forge transfers (the token bridge holds 48,661
    WETH) and governance upgrades; the guardians can fix it by a governance-signed upgrade while their keys are
    safe. The dossier''s two replays that fail under EIP-8151 alone are sender gas-limit failures (Claude''s more-gas
    replays) and are their own rows on 0x2173f6ec… and the token bridge 0x3ee18b22…. Two refuters agree; Claude
    read the sheet.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the token bridge holds 48,661 WETH, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "990e80be28127de18c677df158ba998f6362140aa037a950008019785b3685b4"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 12 checks re-ran ok at block 26,438,999: parseAndVerifyVM needs quorum 13 of 19 guardian ECDSA signatures; upgrades and guardian-set changes run only on governance VAAs the current set signs."
  claims: "ed8ed44492b93483002870ac11984f5bd852e03c6be154013e12bf751ce57804"
- who: "skylenet:T-01a2d0ac-d6d8-7653-afb7-677d510a5056, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26,740,000, including the new AAVE deposit and TransferSent logs; guardian set 8, 13 of 19 quorum, the $408.1M escrow split and HIGH all hold, and the old review note is restored."
  claims: "4d19a7e95a2dcf6f5d728905117579998c5a151f34eed4b1f4470dced7e7d9a6"
related: []
---

## What happens

Wormhole's core bridge accepts a message when 13 of its 19 guardians sign it with ECDSA. A quantum attacker who recovers 13 guardian keys can forge any message, including one that upgrades this contract. The bridges that trust it hold $408 million, which forged messages pay out.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) matches each ECDSA recovery with the guardian key at its index; two thirds of the keys plus one must sign.
- [submitContractUpgrade](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) replaces this contract's code on a message signed by the current guardian set.
- [Guardian set 8](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b#readProxyContract) holds 19 keys; 13 make a quorum. In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/366dd334dba1df144bba5d5442766ef2ae5e31e7/multisig-power/fork/second-escrows-wormhole.txt) 13 test keys empty [the token bridge](https://etherscan.io/address/0x3ee18b2214aff97000d974cf647e7c347e8fa585) and [M^0's portal](https://etherscan.io/address/0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd); 12 are refused.

## Reviewer notes

### Mechanism

Proxy 0x98f3c9e6 (EIP-1967) runs implementation 0x3c3d457f. parseAndVerifyVM -> verifyVM (Messages.sol 28-66) loads the guardian set named by the VAA, rejects an expired non-current set, requires quorum(n) = 2n/3+1 signatures (line 175; 13 of 19), then verifySignatures (74-100) requires ecrecover(hash, v, r, s) == guardianSet.keys[index] for every signature, indices strictly ascending. There is no other way to validate a VAA. Governance (Governance.sol) acts on VAAs that pass verifyVM, are signed by the current set (line 198) and come from governance chain 1, contract 0x04: submitContractUpgrade (27-49) swaps the implementation, submitNewGuardianSet (79-112) installs a new key set. So 13 recovered guardian keys forge both transfer messages consumed by integrators (the token bridge 0x3ee18b22 has wormhole() = this proxy) and the governance messages that would fix it. Rated HIGH (step 3; the owner's census session, 2026-12-26): only a message signed by 13 of the 19 independent guardians can fix it, and more than ten is many. Current set index 8, 19 keys, all without code at the block; sets 0-7 have expiration times before the block timestamp (1798596023).

### Checks

- Header facts: this address alone, at block 26,740,000.
- Ruled out: ERC-1271 or another path for a guardian with code: verifySignatures has none, only ecrecover compared with the stored key (Messages.sol line 93).
- Ruled out: Fixed gas: Solidity's ecrecover forwards all available gas; there is no constant gas amount for the precompile in Messages.sol.
- Ruled out: Replays: both listed replays revert under EIP-8151 on their senders' gas limits, a separate issue.
- Value: $408.1 million, as escrow: the token bridge, $242.7 million (card bridgeimplementation-3ee18b22-guardian-signatures); M^0's hub portal, $156.3 million, M at its $1 peg (wormholebridgeadapter-acffec28-guardian-signatures); and through Wormhole's governance (governance-23fea551-governance-executor) the Monad bridge, $8.9 million (multitokenntt-556790e9-guardian-signatures, an entry in triage/), and the AAVE manager, $0.4 million (nttmanager-197a0364-guardian-signatures). Those cards count the same money. The core itself holds about $6. Other contracts trust it too and have cards of their own; what no run here released isn't counted. Whose money: users', who lock it to have it on another chain.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): only 13 of the 19 guardians together can sign the fix.
- 2027-01-01: value 6 to 408,138,595: what forged messages release, by the census's ruling on #209 (8274906180); the block moved to 26,740,000. HIGH stands.
