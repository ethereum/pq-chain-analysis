---
id: governance-23fea551-governance-executor
format: 2
title: Wormhole's guardian governance runs any call on token contracts it controls
status: confirmed
severity: MEDIUM
justification: Forged guardian keys run any call here, upgrades of the NTT managers it owns included; the fix needs the guardians.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
  name: "Governance"
  project: wormhole
  label:
  code: verified
  code_url: https://etherscan.io/address/0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the guardians move to post-quantum signatures and upgrade the core contract this governance contract trusts.
evidence_level: source
checks:
- id: core
  bytecode: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the contract's code embeds the Wormhole core contract 0x98f3c9e6 as the verifier it calls
  for:
  - what
  - evidence-1
- id: verify
  source: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  file: src/wormhole/Governance.sol
  line: 119
  has: wormhole.parseAndVerifyVM(encodedVM);
  says: performGovernance accepts a message only on the core contract's guardian signature check
  for:
  - what
  - evidence-1
  - justification
  - action
- id: emitter
  source: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  file: src/wormhole/Governance.sol
  line: 125
  has: if (vm.emitterChainId != wormhole.governanceChainId()) {
  says: the message must come from the guardians' governance emitter, a check on the signed VAA's own fields
  for:
  - notes
- id: anycall
  source: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  file: src/wormhole/Governance.sol
  line: 100
  has: (bool success, bytes memory returnData) = message.governedContract.call(message.callData);
  says: a valid message makes the contract call any contract with any calldata, with no delay
  for:
  - what
  - evidence-1
  - justification
- id: owner-aave
  call: '0x197a0364267e48b9d46c5ff0e14d0a89c2d9fc1b'
  fn: owner()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: this contract owns the AAVE NTT manager
  for:
  - what
  - evidence-2
  - whose
- id: owner-pepe
  call: '0x12e068ae92b4cf4b945cc87a33f890f01c72fdd1'
  fn: owner()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: this contract owns the PEPE NTT manager
  for:
  - evidence-2
- id: owner-morpho
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: owner()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: this contract owns the MORPHO NTT manager
  for:
  - evidence-2
- id: owner-bill
  call: '0x53a9bfbbac6d4918c55d5a1580f0470572eabbb7'
  fn: owner()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: this contract owns the BILL NTT manager
  for:
  - evidence-2
- id: aave-locked
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x197a0364267e48b9d46c5ff0e14d0a89c2d9fc1b'
  is: 4116206211450000000000
  says: the AAVE NTT manager holds about 4,116 AAVE locked for users
  for:
  - evidence-2
  - whose
  - notes
- id: morpho-locked
  call: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  is: 359204406926180000000000
  says: the MORPHO NTT manager holds about 359,204 MORPHO locked for users
  for:
  - evidence-2
  - notes
- id: aave-impl
  storage: '0x197a0364267e48b9d46c5ff0e14d0a89c2d9fc1b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7f4821e8d71f7588b6333c7b1d169f6bcf340743'
  says: the AAVE NTT manager is a proxy running the NttManager code 0x7f4821e8
  for:
  - evidence-2
  - notes
- id: aave-mode
  call: '0x197a0364267e48b9d46c5ff0e14d0a89c2d9fc1b'
  fn: getMode()(uint8)
  is: 0
  says: the AAVE NTT manager is in locking mode (mode 0)
  for:
  - evidence-2
  - notes
- id: manager-upgrade
  source: '0x7f4821e8d71f7588b6333c7b1d169f6bcf340743'
  file: src/NttManager/ManagerBase.sol
  lines:
  - 331
  - 333
  has: ') external onlyOwner {'
  says: the NTT manager's owner can replace its code with upgrade
  for:
  - what
  - evidence-2
  - justification
- id: w-admin
  call: '0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  is: true
  says: this contract holds the default admin role of the W token, which grants every other role
  for:
  - evidence-3
  - notes
- id: w-impl
  storage: '0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x344518934533ec82b49ea533b196dce5cfa64411'
  says: the W token is a proxy running the WToken code 0x34451893
  for:
  - evidence-3
  - notes
- id: w-mint
  source: '0x344518934533ec82b49ea533b196dce5cfa64411'
  file: src/WToken.sol
  lines:
  - 138
  - 139
  has: _checkRole(MINTER_ROLE);
  says: the W token mints to whoever holds the minter role, which its default admin grants
  for:
  - evidence-3
  - notes
- id: deploy
  ref: https://github.com/wormhole-foundation/native-token-transfers/blob/5e56c0a0bfce0b3705cc2c1beaffca83dfec5341/evm/ts-scripts/config/mainnet/contracts.json
  says: Wormhole's NTT deployment file lists this address as the general purpose governance contract on Ethereum (chain 2)
  for:
  - project
- id: team-source
  source: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  file: src/wormhole/Governance.sol
  line: 59
  has: https://github.com/wormhole-foundation/wormhole
  says: the verified source follows the Wormhole governance packet standard of the wormhole-foundation repository
  for:
  - project
sources:
- who: "skylenet:T-01a260b2-1ae4-70b5-80bc-56e07cfd48bd"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26175-2539-760f-a485-88c5929eb6bd, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: performGovernance runs any call on a guardian-verified VAA with no delay, the contract owns the four NTT managers and holds W's default admin role, and the AAVE manager is an upgradeable locking manager. No other card covers this address."
  claims: "8562341a34b02db00d20e218403f36f93aa54da6638de488c76990eddf2aa02c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block; the new team checks back contract.project from the verified source or the chain, and the card is otherwise unchanged."
  claims: "6224794ba6f87fd04bb147c952915e29978fa5a73f5f47a77a1bbc6b93438570"
related:
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

Wormhole's guardian governance contract on Ethereum makes any call a guardian-signed governance message asks for, with no delay. It owns NTT token managers that hold locked tokens and can upgrade them. A quantum attacker who forges enough guardian keys can upgrade them and take what they hold.

## Evidence

- [performGovernance](https://etherscan.io/address/0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf#code) checks the message with the core contract's guardian signatures, then calls the named contract with the named data.
- It owns the [AAVE NTT manager](https://etherscan.io/address/0x197a0364267e48b9d46c5ff0e14d0a89c2d9fc1b), which holds about 4,116 AAVE locked for users and can be upgraded by its owner, and three other NTT managers.
- It holds the default admin role of the [W token](https://etherscan.io/address/0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91#code), so it can grant the role that mints W.

## Reviewer notes

### Mechanism

performGovernance(vaa) calls parseAndVerifyVM (line 119) on the core contract 0x98f3c9e6, whose address is fixed in this contract's code; the core contract checks ECDSA signatures from a quorum of the guardian set; then it requires the emitter to be the guardians' governance chain and contract (lines 125-131), marks the VAA hash consumed and, for an EVM_CALL action naming this chain and this contract, calls governedContract with callData (line 100). There is no timelock, allow list or second check. The contract has no owner, no upgrade path and no state beyond the consumed set, so it changes only if the core contract does: the core contract is upgradeable by a guardian governance message, which is how a post-quantum guardian check would arrive. What it administers at the block: the NTT managers for AAVE 0x197a0364, PEPE 0x12e068ae, MORPHO 0x1e0fe9dd and BILL 0x53a9bfbb (owner() of each is this contract); the AAVE manager runs the NttManager code 0x7f4821e8 in locking mode, whose upgrade is onlyOwner (ManagerBase lines 331-333); and the W token's DEFAULT_ADMIN_ROLE. A forged message can upgrade a manager to code that sends its locked tokens anywhere, or grant itself the W minter role.

### Checks


- eth_getCode at block 26,600,000: 3,408 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf: verified, name Governance
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0

- Locked in the governed managers at the block: 4,116.2 AAVE and 359,204 MORPHO (balanceOf each token for its manager); the PEPE and BILL managers' holdings were not re-read. The value header is 0 because this address holds nothing itself.
- The guardian check itself is carded (wormhole-98f3c9e6-guardian-signatures); this card covers what the governance contract runs on it. The locking managers are release contracts of the bridge task, not this card.
- Rated MEDIUM by step 2: the fix is the guardians moving to post-quantum keys and a guardian-signed upgrade of the core contract (several parties), as on the core card.
- No card or review row on this address before (find.py: no hit).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: second reading for #1389; MEDIUM kept. The core contract is upgradeable, not immutable (only its address is fixed here); unbacked claims on transceivers and two managers' holdings dropped; the AAVE manager's code and mode checked.
- 2026-12-12: team name checked for #2049: wormhole kept, backed by the verified source (src/wormhole/Governance.sol line 59, the wormhole-foundation governance standard).
