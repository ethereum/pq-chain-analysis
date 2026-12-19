---
id: pool-contract-18491abd-rotate-signer-before-migrating
format: 2
title: UsePools pool stops honouring oracle signatures from accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an oracle moves to real code; the main contract's owner can list a new oracle
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18491abd1a2cd498a85a241944787f14e9f73f79'
  name: Pool_Contract
  project: usepools
  code: verified
  code_url: https://etherscan.io/address/0x74fa95ccbef3a3b032ba5d4548388119d31381ee#code
  proxy_of: '0x74fa95ccbef3a3b032ba5d4548388119d31381ee'
  copies: 25
  family: b5682385e9debf92b68768ca1e42ca17
  admin: '0x62552b70b59c37b180fb613d7079c562da6dcff9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the UsePools main contract's owner list a new oracle with setOracle before any oracle's account moves
  to real code.
evidence_level: source
checks:
- id: rec
  source: '0x74fa95ccbef3a3b032ba5d4548388119d31381ee'
  file: contracts/V2/Pool.sol
  line: 654
  has: address signer = _recoverSigner(_hash, _signature);
  says: isValidSignature recovers the signer of the hash
  for:
  - evidence-1
  - what
- id: oraclecheck
  source: '0x74fa95ccbef3a3b032ba5d4548388119d31381ee'
  file: contracts/V2/Pool.sol
  lines:
  - 655
  - 658
  has: usePools_main.getOracle(signer)
  says: the magic value is returned only when the main contract lists the signer as an oracle
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x74fa95ccbef3a3b032ba5d4548388119d31381ee'
  file: contracts/V2/Helpers/Signature.sol
  line: 38
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recovery is plain ecrecover
  for:
  - evidence-1
  - what
- id: main
  storage: '0x18491abd1a2cd498a85a241944787f14e9f73f79'
  slot: '0x3'
  is: '0x0000000000000000000000007b0e0948e0da5a43123296a357776e6a9115f0e4'
  says: this pool's main contract is 0x7b0e…f0e4
  for:
  - action
  - what
- id: setter
  source: '0x7b0e0948e0da5a43123296a357776e6a9115f0e4'
  file: contracts/V2/Usepool_V2.sol
  lines:
  - 183
  - 184
  has: oracles[_oracle] = _isOracle;
  says: setOracle, onlyOwner, adds or removes an oracle
  for:
  - action
  - evidence-2
  - justification
- id: mainowner
  call: '0x7b0e0948e0da5a43123296a357776e6a9115f0e4'
  fn: owner()(address)
  is: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  says: the main contract's owner
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: invest
  source: '0x74fa95ccbef3a3b032ba5d4548388119d31381ee'
  file: contracts/V2/Pool.sol
  lines:
  - 171
  - 178
  has: _mint(msg.sender, amount);
  says: participants put in their own ETH for pool shares
  for:
  - whose
- id: state
  call: '0x18491abd1a2cd498a85a241944787f14e9f73f79'
  fn: state()(uint8)
  is: 1
  says: the pool is ACTIVE
  for:
  - what
- id: supply
  call: '0x18491abd1a2cd498a85a241944787f14e9f73f79'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares are outstanding
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x18491abd1a2cd498a85a241944787f14e9f73f79'
  is: 0
  says: the pool holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x18491abd1a2cd498a85a241944787f14e9f73f79'
  is: 0
  says: the pool holds no WETH
  for:
  - what
- id: oldoracle
  call: '0x7b0e0948e0da5a43123296a357776e6a9115f0e4'
  fn: getOracle(address)(bool)
  args:
  - '0x3f535800749772c48a34c5f9c9b0ab0df272916a'
  is: true
  at: 23396676
  says: the key that signed this pool's 2025 orders was an oracle then
  for:
  - what
- id: oraclenow
  call: '0x7b0e0948e0da5a43123296a357776e6a9115f0e4'
  fn: getOracle(address)(bool)
  args:
  - '0x3f535800749772c48a34c5f9c9b0ab0df272916a'
  is: false
  says: that key is no longer an oracle at the block
  for:
  - what
- id: seaport
  tx: '0x6f784cc95cb59383c20a1e69f535e4a45cf9723a1e138248ad63ee11b6f81d6a'
  to: '0x0000000000000068f116a894984e2db1123eb395'
  ok: true
  says: a Seaport order of this pool was validated in September 2025
  for:
  - notes
- id: team
  source: '0x74fa95ccbef3a3b032ba5d4548388119d31381ee'
  file: contracts/V2/Pool.sol
  line: 23
  has: '@author UsePools Team'
  says: the verified source names the UsePools team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18491abd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UsePools pool: isValidSignature accepts only a plain-ecrecover signer listed as an oracle in
    main contract 0x7b0e, whose live owner replaces oracles with setOracle; withdraw needs no signature. PQ-17,
    INFORMATIONAL (re-rated from LOW). Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature ecrecovers and returns the magic value only if usePools_main.getOracle(signer) (Pool.sol:654-658); setOracle is onlyOwner (Usepool_V2.sol:183) and the owner is a codeless EOA"
  claims: "6d6c6de4766ee7aa83dffcdee0d4be7890456ce7cec10f5fbe043cac9dd8b294"
related: []
---

## What happens

The pool accepts orders made in its name on OpenSea when an oracle listed by the UsePools main contract signs them with ECDSA. An oracle whose account moves to real code stops counting. Today the pool is open and empty, and the oracle key that signed its 2025 orders is no longer listed.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x74fa95ccbef3a3b032ba5d4548388119d31381ee#code) recovers the signer with ecrecover and accepts it only if the main contract lists it as an oracle.
- [setOracle](https://etherscan.io/address/0x7b0e0948e0da5a43123296a357776e6a9115f0e4#code) lets the main contract's owner, an account without code, add or remove oracles.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of Pool_Contract. isValidSignature (Pool.sol 650-659) recovers the signer with plain ecrecover (Signature.sol 38) and returns the ERC-1271 magic value only when usePools_main.getOracle(signer) is true; usePools_main is stored in slot 3 and is 0x7b0e…f0e4. Seaport calls this when someone other than the pool submits or validates an order whose offerer is the pool. setOracle (Usepool_V2.sol 183-185) is onlyOwner and emits no event, so the current oracle set cannot be listed from logs. The only key seen recovering here, 0x3f53…916a, was an oracle at block 23,396,676 (a Seaport validate of this pool's order succeeded) and at 24,000,000, and is not one at 26,438,999. Whether any oracle is listed at the block is not established; the owner, an account without code with 29 transactions, can list one. State at the block: state ACTIVE, totalSupply 0, no ETH or WETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 25 addresses run this code.
- Ruled out: an ERC-1271 path for an oracle with code: isValidSignature never asks the signer's code (Pool.sol 650-659).
- Ruled out: a direct path: the pool's own Seaport calls (cancelOrder, acceptOffer, listTargetPool) need an oracle signature that the main contract checks with ECDSA too (SignatureVerifier.sol 51-54); that check belongs to the main contract's own row.
- Ruled out: locked funds: withdraw (Pool.sol 186-198) returns participants' ETH without any signature, so impact is liveness.
- Ruled out: a gas issue: Solidity's ecrecover forwards all available gas.
- Ruled out: copies: 24 other pools run this code with their own state; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
