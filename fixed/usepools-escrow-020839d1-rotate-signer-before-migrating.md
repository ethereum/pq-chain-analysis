---
id: usepools-escrow-020839d1-rotate-signer-before-migrating
format: 2
title: UsePools pool escrow stops approving orders if its oracle key takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the oracle's account moves to real code; the main contract's owner can approve a new
  oracle key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x020839d15d4476c621f1848041450a289ec2eda2'
  name: UsePools_escrow
  code: verified
  code_url: https://etherscan.io/address/0x699cd34d1eb91f1d5a2ea7bf650378e9f177a04e#code
  proxy_of: '0x699cd34d1eb91f1d5a2ea7bf650378e9f177a04e'
  copies: 15
  family: 173ec97471f077a44d73037958975c28
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve a new oracle key with setOracles on the main contract before moving the current oracle's account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x699cd34d1eb91f1d5a2ea7bf650378e9f177a04e'
  file: contracts/UsePools_escrow_helper.sol
  line: 91
  has: return ecrecover(_hash, v, r, s);
  says: the escrow recovers the signer of the order hash with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: oracle
  source: '0x699cd34d1eb91f1d5a2ea7bf650378e9f177a04e'
  file: contracts/UsePools_escrow.sol
  lines:
  - 298
  - 301
  has: if (usepools_main.getOracle(signer)) {
  says: isValidSignature returns the ERC-1271 magic value only when the main contract lists the recovered signer
    as an oracle
  for:
  - evidence-1
  - justification
  - what
- id: getoracle
  source: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  file: contracts/UsePools_main.sol
  lines:
  - 720
  - 721
  has: return oracles[oracle];
  says: getOracle reads the main contract's oracle mapping
  for:
  - what
- id: setter
  source: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  file: contracts/UsePools_main.sol
  lines:
  - 632
  - 634
  has: function setOracles(address oracle, bool isApproved) public onlyOwner {
  says: the main contract's owner approves or removes an oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  fn: owner()(address)
  is: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  says: the main contract has an owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  min: 29
  says: the owner is a key that has sent transactions
  for:
  - action
  - justification
  - what
- id: pool
  call: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  fn: getPool(uint256)((address,address,address,uint256,uint256,bool,bool,uint8))
  args:
  - 26
  is:
  - '0x717aec9717d34f09128548c8bac4c45bda452b57'
  - '0x020839d15d4476c621f1848041450a289ec2eda2'
  - '0x062e691c2054de82f28008a8ccc6d7a1c8ce060d'
  - 555500000000000000
  - 20000000000000000
  - true
  - true
  - 2
  says: pool 26 names this address as its escrow, is in state BOUGHT and allows listing
  for:
  - what
  - whose
- id: nft
  call: '0x062e691c2054de82f28008a8ccc6d7a1c8ce060d'
  fn: ownerOf(uint256)(address)
  args:
  - 4474
  is: '0x020839d15d4476c621f1848041450a289ec2eda2'
  says: the escrow owns the NFT the pool bought
  for:
  - what
  - whose
- id: redeem
  source: '0x699cd34d1eb91f1d5a2ea7bf650378e9f177a04e'
  file: contracts/UsePools_escrow.sol
  lines:
  - 186
  - 193
  has: '!usepools_main.userIsInThePool(poolId, userToClaim) ||'
  says: sale proceeds are redeemed by the pool's participants
  for:
  - whose
- id: zero
  call: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  fn: getOracle(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address a failed recovery returns is not an oracle
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A usepools escrow that approves orders in its name only when ECDSA recovers an oracle listed
    in the main contract 0x23c97d47, whose owner (a live key) can add oracles: INFORMATIONAL under PQ-17 (was LOW).
    The refuter was unsure only because the oracle list cannot be read (no event, no enumerable getter); the card
    already states that as its open question and stays a candidate, so the reader kept it.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (UsePools_escrow.sol:294-305) accepts only an ecrecover signer listed by main getOracle; setOracles (UsePools_main.sol:632) lets the live EOA owner replace it"
  claims: "128ad532f63710fe01ad698be566afe049a33a331ceff7fabe415516828a6505"
related: []
---

## What happens

This escrow holds the NFT a UsePools pool bought, and approves orders in its name when an oracle of the main contract signs them with ECDSA. If the oracle's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The main contract's owner can add an oracle.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x699cd34d1eb91f1d5a2ea7bf650378e9f177a04e#code) recovers the signer with ecrecover and accepts it only if the main contract lists it as an oracle.
- [setOracles](https://etherscan.io/address/0x23c97d4791842e6cbe7ef62aae685aa48c52ff29#code) on the main contract lets its owner approve or remove an oracle.

## Reviewer notes

### Mechanism

The address is a clone of the UsePools escrow code. isValidSignature (UsePools_escrow.sol, lines 294-305) calls recoverSigner, which returns ecrecover of the hash (UsePools_escrow_helper.sol, line 91), then asks the main contract getOracle(signer) and returns the ERC-1271 magic value only if it is true. The main contract (0x23c97d47..., an immutable of the escrow code) keeps oracles in a mapping that setOracles (UsePools_main.sol, lines 632-638) sets, onlyOwner. Its owner at the block is an account without code that has sent 29 transactions. Pool 26 names this address as its escrow, is in state BOUGHT (2) with listing allowed, and the escrow owns token 4474 of the pool's collection. Seaport asks the escrow through ERC-1271 for orders the escrow offers, such as a listing of that NFT.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an oracle with real code: isValidSignature has none (lines 294-305).
- Ruled out: the zero address that a failed recovery returns is not an oracle: getOracle(0) is false at the block.
- Ruled out: an upgrade of this escrow: it is an EIP-1167 clone of code with no delegatecall or upgrade function; the oracle list lives in the main contract, which its owner changes.
- Ruled out: the escrow can also sell by filling an offer itself (acceptOffer, called only by the main contract), which needs no ERC-1271 answer, but the main contract gates that call with its own ECDSA oracle check; that check is the main contract's own row, not this card.

### Questions

- Which addresses are approved oracles at block 26,438,999? setOracles emits no event, so the oracle key cannot be named from the state read here; a past listOpenSea or buyTargetPool transaction with its recovered signer, then getOracle of that address, would show the key this card speaks of is still set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
