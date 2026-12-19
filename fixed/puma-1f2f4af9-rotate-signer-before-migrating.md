---
id: puma-1f2f4af9-rotate-signer-before-migrating
format: 2
title: PUMA chip keys must be remapped before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A registered chip key with real code stops counting; an operator can remap the chip first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  name: PUMA
  code: bytecode
  code_url: https://etherscan.io/address/0x1f2f4af94c6f3504e85684969283053c315692b2#code
  proxy_of: '0x0cc1d0d37a920312d54d3ce64af05608726e597d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Remap a token to a new chip key with updateChips if the address of its registered chip ever takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  fn: name()(string)
  is: PUMA
  says: the token's name read from the chain
  for:
  - name
- id: sel-claim
  selector: '0x0cc1d0d37a920312d54d3ce64af05608726e597d'
  fn: transferTokenWithChip(bytes,uint256,bool)
  says: the claim by chip signature is in the implementation's code
  for:
  - what
- id: sel-update
  selector: '0x0cc1d0d37a920312d54d3ce64af05608726e597d'
  fn: updateChips(address[],address[])
  says: the chip remapping function is in the implementation's code
  for:
  - action
- id: bc-msg
  bytecode: '0x0cc1d0d37a920312d54d3ce64af05608726e597d'
  has: 6bffffffffffffffffffffffff193360601b166020820152824060348201
  says: the signed message packs the caller with the hash of the given block
  for:
  - evidence-1
  - what
- id: bc-prefix
  bytecode: '0x0cc1d0d37a920312d54d3ce64af05608726e597d'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the message is hashed with the eth_sign prefix
  for:
  - evidence-1
- id: bc-recover
  bytecode: '0x0cc1d0d37a920312d54d3ce64af05608726e597d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: bc-lookup
  bytecode: '0x0cc1d0d37a920312d54d3ce64af05608726e597d'
  has: 5b6001600160a01b0381811660009081526102276020908152604091829020
  says: the recovered address is looked up in the chip mapping at slot 0x227
  for:
  - evidence-1
  - what
- id: bad-sig
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  data: '0xdcf960ee00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000001936d560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x8baa579f'
  says: a valid-form signature from an unregistered key, over the previous block, is refused with InvalidSignature
  for:
  - evidence-2
  - what
- id: paused
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  fn: paused()(bool)
  is: 'false'
  says: token transfers are not paused at the block
  for:
  - evidence-2
  - what
- id: window
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  fn: getMaxBlockhashValidWindow()(uint256)
  is: '100'
  says: a chip signature is valid over a block hash at most 100 blocks old
  for:
  - evidence-2
  - what
- id: upd-norole
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  data: '0xd30d520c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000bb'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'AccessControl: account 0x000000000000000000000000000000000000dead is missing role 0x62b695a3da77363a912e609c01f7fcecee884e8b21968a4e6ff0be61056ea8c9'
  says: updateChips refuses a caller without the operational role
  for:
  - evidence-3
  - justification
  - what
- id: upd-role
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  data: '0xd30d520c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000bb'
  from: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
  reverts_with: '0x794ea609'
  says: 'a role holder passes the role check and is refused only as the old chip is unset: it replaces existing
    chips'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: op-count
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x62b695a3da77363a912e609c01f7fcecee884e8b21968a4e6ff0be61056ea8c9'
  is: '2'
  says: two accounts hold the operational role
  for:
  - evidence-3
  - justification
- id: op-0
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x62b695a3da77363a912e609c01f7fcecee884e8b21968a4e6ff0be61056ea8c9'
  - '0'
  is: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
  says: the owner holds the operational role
  for:
  - action
  - evidence-3
  - justification
- id: op-1
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x62b695a3da77363a912e609c01f7fcecee884e8b21968a4e6ff0be61056ea8c9'
  - '1'
  is: '0x1b7da49ca439e25c000d79680d56a83c3951bc37'
  says: a second account holds the operational role
  for:
  - evidence-3
  - justification
- id: xfer-off
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0xa4c13034bff64bb763a256f66819182ad7348134'
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0xa4c13034bff64bb763a256f66819182ad7348134'
  reverts_with: ERC721 public transferFrom not allowed
  says: a holder cannot transfer its token directly
  for:
  - what
- id: holder-1
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0xa4c13034bff64bb763a256f66819182ad7348134'
  says: token 1 is held by a user account, not by the operator
  for:
  - whose
- id: owner-bal
  call: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
  is: '0'
  says: the owner holds none of the tokens
  for:
  - whose
- id: deploy
  tx: '0x0b0decf9790bb34477a040d21de972bbf3724d7285ee2c5496de4510ca92dd1a'
  ok: true
  says: the owner deployed the proxy, initialized with initialize(0x1b7d...) only
  for:
  - notes
- id: mint-tx
  tx: '0x418dc7d22fb68ad88e752fa4ea4fe2c833aeb1a6f35f6489628c5dd714050971'
  to: '0x1f2f4af94c6f3504e85684969283053c315692b2'
  ok: true
  says: an operator mint 0x44506d6a, which emits the redemption event beside a Transfer from zero
  for:
  - notes
- id: op0-start
  nonce: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
  is: 28
  at: 17175025
  says: the owner had sent 28 transactions before the proxy existed
  for:
  - notes
- id: op0-end
  nonce: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
  is: 94
  at: 17417274
  says: the owner's last transaction is in block 17,417,274
  for:
  - notes
- id: op0-now
  nonce: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
  is: 94
  says: the owner has sent nothing since block 17,417,274
  for:
  - notes
- id: op1-nonce
  nonce: '0x1b7da49ca439e25c000d79680d56a83c3951bc37'
  is: 0
  says: the second operational account has never sent a transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-1f2f4af9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: ''No chip is registered'' / ''Dormant today'' is unbacked; seedChipToTokenMapping
    writes the chip mapping silently and the owner sent 66 transactions while the proxy existed. The card should
    say it is not established whether any chip is registered (a question), or add a check that shows it. (the card
    was edited after this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; PUMA proxy moves a token only with a recent ECDSA signature from
    the chip key registered to it; operators can remap chips (updateChips). Bytecode, candidate. Reader corrected
    what-2 and justification per the refuter''s one objection: the path is open, and whether any chip is registered
    is an open question (seeding emits no event). Added by reader-76 step 5.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode chip-key ECDSA gate, transferFrom off; operators updateChips; state stated: open, chip registration an open question"
  claims: "ccf08b168a377da807b825585dcb4daec0c95521f6390fd6cdbadbe0a555ad18"
related: []
---

## What happens

A PUMA token moves to whoever presents a recent signature from the chip key registered to it; the holder's own transferFrom reverts. The path is open: nothing pauses it, and operators can register chips. A chip key whose account takes real code stops counting until an operator remaps it.

## Evidence

- The [code](https://etherscan.io/address/0x0cc1d0d37a920312d54d3ce64af05608726e597d#code) recovers the signer of the caller and a recent block hash with ecrecover and looks it up in its chip registry.
- [transferTokenWithChip](https://etherscan.io/address/0x1f2f4af94c6f3504e85684969283053c315692b2#readProxyContract) refuses a signature from an unregistered key; the contract is not paused.
- [updateChips](https://etherscan.io/address/0x1f2f4af94c6f3504e85684969283053c315692b2#writeProxyContract) is open to the two holders of the operational role; others are refused.

## Reviewer notes

### Mechanism

ERC-1967 proxy for unverified implementation 0x0cc1d0d3..., read from its disassembly. transferTokenWithChip (0x2346) is non-reentrant, asks the Chainalysis oracle about the caller, requires a block at most 100 blocks old (0x3ee3), signs caller plus that blockhash with the eth_sign prefix and recovers with ECDSA, all gas (0x4580). The signer keys the chip mapping at slot 0x227 (0x3fd4); unset, it reverts InvalidSignature; set, it moves the mapped token from its owner to the caller (0x3796). updateChips (0x22f3) checks the operational role and rewrites existing entries (unset old chip: UpdatingChipForUnsetChipMapping). Role members: owner 0x9f4a... (also sole DEFAULT_ADMIN_ROLE, which upgradeTo needs) and 0x1b7d..., no code. Dormant: only seedChipToTokenMapping (0xc7e460ba, no event) and updateChips (event 0xcd66beec, never emitted) write the mapping. Deployment (owner nonce 28) called only initialize(0x1b7d...). The owner's nonces 29 to 93 (blocks 17,175,062 to 17,417,274, read block by block) are setters, 42 mints and calls elsewhere, none to 0xc7e460ba or 0xd30d520c; 0x1b7d... has nonce 0, and neither sent anything after block 17,417,274. So no chip is registered; the owner can still register chips.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the precompile call at 0x4580 is GAS then STATICCALL, so it forwards all gas.
- Ruled out: An ERC-1271 path for a chip with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: A signature others already rely on: the chip's signature is checked in the same call that moves the token, over a block hash at most 100 blocks old.
- Ruled out: Event 0x048fe24d is the redemption record: the operator mint 0x44506d6a emits it beside a Transfer from the zero address (tx 0x418dc7d2, block 17,175,235), and the public redeem 0x81a900b6 emits it too; that redeem now reverts with 0xaa966919 and its end time 0x645d6560. Neither registers a chip or moves an existing token.
- Ruled out: The deploy block holds one Upgraded, one OwnershipTransferred and three RoleGranted events (DEFAULT_ADMIN_ROLE to the owner, the operational role to the owner and to 0x1b7d...), not six.

### Questions

- Is any chip registered at block 26,438,999? Chips are seeded without an event (seedChipToTokenMapping writes slot 0x227); the owner's transactions to the proxy after deployment would show it, and none since block 17,417,274 was seen by the author.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
