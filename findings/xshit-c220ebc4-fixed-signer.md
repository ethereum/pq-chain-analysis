---
id: xshit-c220ebc4-fixed-signer
format: 2
title: XSHIT mint stops for good if its relayer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: "The relayer key is fixed and buyers cannot make it vouch; who loses the locked reserve is an open question."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc220ebc4412b3be6bd7787b4fe591dba74be194e'
  name:
  code: bytecode
  code_url: https://etherscan.io/address/0xc220ebc4412b3be6bd7787b4fe591dba74be194e#code
  copies: 2
  family: "0x2c144e21e2d3ef769a7b939f28d30840f5c8e629c9c0415362feeda9f37c2e4c"
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the relayer account free of real code until the mint ends; this contract cannot replace that key.
evidence_level: bytecode
checks:
- id: recover
  source: "0x719c4ea2318fdc04887268298bc72512a847e107"
  file: contracts/XSHIT.sol
  lines:
  - 103
  - 104
  has: if (signer != RELAYER) revert InvalidRelayerSig();
  says: mint recovers the voucher's signer and reverts unless it equals RELAYER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immutable
  source: "0x719c4ea2318fdc04887268298bc72512a847e107"
  file: contracts/XSHIT.sol
  line: 42
  has: address public immutable RELAYER;
  says: the relayer key is an immutable fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setonce
  source: "0x719c4ea2318fdc04887268298bc72512a847e107"
  file: contracts/XSHIT.sol
  line: 69
  has: RELAYER = relayer_;
  says: RELAYER is written only in the constructor
  for:
  - action
  - justification
  - what
- id: ecr
  source: "0x719c4ea2318fdc04887268298bc72512a847e107"
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile, with no ERC-1271 path
  for:
  - evidence-1
  - what
  - justification
- id: price
  source: "0x719c4ea2318fdc04887268298bc72512a847e107"
  file: contracts/XSHIT.sol
  line: 30
  has: uint256 public constant MINT_PRICE       = 0.00111 ether;
  says: a batch costs 0.00111 ETH
  for:
  - what
  - justification
- id: fee
  source: "0x719c4ea2318fdc04887268298bc72512a847e107"
  file: contracts/XSHIT.sol
  line: 111
  has: '(bool ok,) = TEAM.call{value: msg.value}("");'
  says: each mint's payment goes straight to the team address
  for:
  - evidence-2
  - whose
  - justification
- id: xfer
  source: "0x719c4ea2318fdc04887268298bc72512a847e107"
  file: contracts/XSHIT.sol
  line: 115
  has: _transfer(address(this), msg.sender, MINT_AMOUNT);
  says: mint pays the buyer from the contract's own reserve
  for:
  - evidence-2
  - what
  - whose
  - justification
- id: seed
  source: "0x719c4ea2318fdc04887268298bc72512a847e107"
  file: contracts/XSHIT.sol
  line: 75
  has: _mint(address(this), LP_RESERVE);
  says: the public reserve was minted to the contract itself at deployment
  for:
  - whose
  - justification
- id: ownxfer
  source: "0x719c4ea2318fdc04887268298bc72512a847e107"
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 104
  - 105
  has: address owner = _msgSender();
  says: transfer moves only the caller's balance, and the contract never calls it
  for:
  - evidence-2
  - what
  - whose
  - justification
- id: reserve
  call: '0xc220ebc4412b3be6bd7787b4fe591dba74be194e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc220ebc4412b3be6bd7787b4fe591dba74be194e'
  is: '419970000000000000000000000000'
  says: the contract holds 419.97 billion XSHIT of its unsold reserve
  for:
  - evidence-2
  - what
  - whose
  - justification
- id: mints
  call: '0xc220ebc4412b3be6bd7787b4fe591dba74be194e'
  fn: totalMints()(uint256)
  is: '3'
  says: 3 batches were minted by the block
  for:
  - what
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc220ebc4412b3be6bd7787b4fe591dba74be194e'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-2
- id: team
  call: '0xc220ebc4412b3be6bd7787b4fe591dba74be194e'
  fn: TEAM()(address)
  is: '0x4ea4aaa89ba09965710c4301bd84501cd2ea45c1'
  says: the team address that each mint's payment goes to, another address than the relayer
  for:
  - whose
  - justification
  - notes
- id: relayer
  call: '0xc220ebc4412b3be6bd7787b4fe591dba74be194e'
  fn: RELAYER()(address)
  is: '0x32c92168cd5a7fe3c00e8501fec439fda33b82b2'
  says: the relayer key the contract trusts
  for:
  - evidence-3
- id: rcode
  code: '0x32c92168cd5a7fe3c00e8501fec439fda33b82b2'
  is: empty
  says: the relayer has no code at the block
  for:
  - evidence-3
- id: rnonce
  nonce: '0x32c92168cd5a7fe3c00e8501fec439fda33b82b2'
  is: 0
  says: the relayer has never sent a transaction
  for:
  - evidence-3
- id: buyer-fails
  call: '0xc220ebc4412b3be6bd7787b4fe591dba74be194e'
  data: '0xacd379cc000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c69555a2e45bb84634ea7a7aa708ae268b9e07f71d269003882f4ff1029c43185fee0ddb979be6cb5c5775e6822c318f83ff9dcd1c41bbe7fc8ed0bc13df672e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  value: '1110000000000000'
  reverts_with: '0x4f23ab43'
  says: a buyer who sends the price with a signature from another key is refused and pays nothing
  for:
  - what
  - whose
  - justification
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000c220ebc4412b3be6bd7787b4fe591dba74be194e"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x2c144e21e2d3ef769a7b939f28d30840f5c8e629c9c0415362feeda9f37c2e4c"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, evidence-2, justification, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000719c4ea2318fdc04887268298bc72512a847e107"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x2c144e21e2d3ef769a7b939f28d30840f5c8e629c9c0415362feeda9f37c2e4c"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, evidence-2, justification, what, whose]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c220ebc4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: third-party is wrong; buyers lose nothing when mint reverts, the operator (signer''s
    side) loses its reserve and fees while buyers send the checking call, so by the lead''s interim rule the card
    should say unfixed: no-vouch'
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: XSHIT pays buyers from its own reserve against a voucher of an immutable relayer key. PQ-17 notice,
    INFORMATIONAL, funds-locked. The refuter wanted unfixed no-vouch because the operator loses, not the buyer;
    kept as third-party: the owner''s 2026-12-19 ruling on PQ-17 names this case (users submit vouchers, the key
    is fixed in the code), and the lead''s interim no-vouch rule is about a user''s own signature that someone else
    sends. No correction to the card.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. XSHIT pays buyers from its own reserve against a voucher of an immutable relayer key. PQ-17 notice, INFORMATIONAL, funds-locked. The refuter wanted unf"
  claims: "33e2afd6bd31f6e92171757c195d96ce3a759b81d25cd8cc9a6545e02722e083"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "afb3cf05987c5cbf5fabdb9b6215ad2ec7479d210eb834e2c17436e89c564bba"
related: []
---

## What happens

Buyers get XSHIT for 0.00111 ETH a batch only with a voucher signed by a relayer key set at deployment, which nothing can replace. If that account takes real code, every voucher fails and buyers cannot make it vouch. 3 of 21,000 batches are sold; the unsold reserve, whose sales pay the team, locks.

## Evidence

- [mint](https://etherscan.io/address/0x719c4ea2318fdc04887268298bc72512a847e107#code) recovers the voucher's signer with ECDSA and reverts unless it is the immutable RELAYER.
- The [contract](https://etherscan.io/address/0x719c4ea2318fdc04887268298bc72512a847e107#code) holds 419.97 billion of its own XSHIT, which leave only through mint; each mint's ETH goes to the team.
- The [relayer](https://etherscan.io/address/0x32c92168cd5a7fe3c00e8501fec439fda33b82b2) has no code and has never sent a transaction.

## Reviewer notes

### Mechanism

mint(tweetId, signature) checks the price (0.00111 ETH), the global cap of 21,000 batches, the 10-per-wallet cap and tweet reuse, then recovers the signer of the eth-signed hash of (msg.sender, tweetId) with OpenZeppelin ECDSA.recover (ecrecover, no ERC-1271 branch) and reverts InvalidRelayerSig unless it equals the immutable RELAYER (XSHIT.sol lines 93-104). RELAYER is written once in the constructor (line 69); no function sets it, and the contract is not a proxy. On success it forwards msg.value to the immutable TEAM (line 111) and transfers 10 million XSHIT from its own balance to the caller (line 115). The constructor minted 420 billion XSHIT to the contract itself (line 75); ERC20 transfer and transferFrom move only the caller's balance or an allowance, and the contract never calls them, so its reserve leaves only through mint. Under the amended EIP-8151 the relayer's wallet could vouch only if its code ran first in the buyer's transaction; buyers send the transaction and cannot make it vouch, so the fixed key is not covered.

### Checks

- Etherscan shows source for 0xc220ebc4412b3be6bd7787b4fe591dba74be194e only as a Similar Match of 0x719c4ea2318fdc04887268298bc72512a847e107 (XSHIT), which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: mint uses ECDSA.recover only (XSHIT.sol line 103; ECDSA.sol line 148 calls ecrecover).
- Ruled out: a setter or upgrade for RELAYER: it is immutable, assigned only in the constructor, and the scaffold finds no proxy and no owner.
- Ruled out: an unset or code-holding relayer: RELAYER is 0x32c9...82b2, which has no code and nonce 0 at the block.
- Ruled out: a closed sale: totalMints is 3 of 21,000 and nothing pauses mint, so the path is open.
- Ruled out: another exit for the reserve: no owner or sweep function exists; ERC20 transfers move only the caller's balance.
- Ruled out: ETH held: the contract forwards each payment to TEAM and holds 0 ETH.
- Who loses: buyers who are refused pay nothing; the unsold reserve leaves only through mint, whose payments go to TEAM 0x4ea4...45c1. RELAYER 0x32c9...82b2 is another address, and no check ties the key to the team.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-26: #5535: a buyer with another key's signature is refused and pays nothing; back to candidate as no check ties the relayer key to the team.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.

### Questions

- Does the team behind TEAM 0x4ea4...45c1 hold the relayer key 0x32c9...82b2? If so, only the holder loses and the card stays INFORMATIONAL; if not, the team loses its unsold reserve with no update path, and the card is CRITICAL.
