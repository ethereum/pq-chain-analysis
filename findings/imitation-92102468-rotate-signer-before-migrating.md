---
id: imitation-92102468-rotate-signer-before-migrating
format: 2
title: Imitation's dormant whitelist mint would refuse a signer with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92102468c7d210e84ed785264377df8245af1ef2'
  name: Imitation
  code: verified
  code_url: https://etherscan.io/address/0x92102468c7d210e84ed785264377df8245af1ef2#code
  copies: 2
  family: 642735cb0665d2e1961c93cd0d221a2e
  upgradeable: 'no'
  admin: '0x5d30e3eb3d8cda028d43d3b70d3285de20fd4a2f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setAdminAddress before the owner and signer account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  line: 316
  has: address signer = ECDSA.recover(message, signature);
  says: whitlistSale recovers the signature with ECDSA
  for:
  - evidence-1
  - what
- id: hash
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  lines:
  - 314
  - 315
  has: keccak256(abi.encodePacked(msg.sender));
  says: the signed message is the buyer's address alone, with no nonce or expiry
  for:
  - what
- id: compare
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  line: 317
  has: require(signer==adminAddress, "Sign not verified");
  says: the recovered signer must equal the stored adminAddress
  for:
  - evidence-1
  - justification
  - what
- id: flag
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  line: 313
  has: require(startWhitelistSale, "Sale is stoped");
  says: whitlistSale needs the startWhitelistSale flag
  for:
  - what
- id: limits
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  lines:
  - 319
  - 322
  has: require(totalSupply().add(numberOfTokens) < MAX,
  says: a per-buyer limit, the supply cap and the price also guard the mint
  for:
  - what
- id: no1271
  selector: '0x92102468c7d210e84ed785264377df8245af1ef2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0x92102468c7d210e84ed785264377df8245af1ef2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: admin
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  fn: adminAddress()(address)
  is: '0x5d30e3eb3d8cda028d43d3b70d3285de20fd4a2f'
  says: the stored signer at the block
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  fn: owner()(address)
  is: '0x5d30e3eb3d8cda028d43d3b70d3285de20fd4a2f'
  says: the owner at the block is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x5d30e3eb3d8cda028d43d3b70d3285de20fd4a2f'
  is: empty
  says: the owner and signer account has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x5d30e3eb3d8cda028d43d3b70d3285de20fd4a2f'
  min: 11
  says: the owner account has sent at least 11 transactions, so it is live
  for:
  - what
- id: wl-off
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  fn: startWhitelistSale()(bool)
  is: false
  says: the whitelist sale is off at the block
  for:
  - what
- id: open-off
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  fn: startOpenSale()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - evidence-3
- id: supply
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - what
- id: next-id
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  fn: token_id()(uint256)
  is: 1
  says: the next token id is still 1, so nothing was ever minted
  for:
  - what
- id: max
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  fn: MAX()(uint256)
  is: 251
  says: supply must stay below 251, so 250 can be minted
  for:
  - what
- id: perbuyer
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  fn: PerfectOnSell()(uint256)
  is: 1
  says: each buyer may mint one token
  for:
  - what
- id: price
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  fn: cost()(uint256)
  is: 120000000000000000
  says: the price is 0.12 ETH per token
  for:
  - notes
- id: mint-now
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  from: '0x4ed878a580ed803f37ff69c90815478b9eb6794c'
  data: '0xccc2af67000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041f08837cba10ca16aba4c7c14323cde3ae50d7984c189f712a9bdb771ebf0558823de79992c69cd519d6328b7d6123551d819554779b9ed74c545c8956f4d75d01c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Sale is stoped
  says: 'a signed whitelist mint at the block reverts: the sale is off'
  for:
  - what
- id: mint-wrong-key
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  from: '0x4ed878a580ed803f37ff69c90815478b9eb6794c'
  data: '0xccc2af67000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041f08837cba10ca16aba4c7c14323cde3ae50d7984c189f712a9bdb771ebf0558823de79992c69cd519d6328b7d6123551d819554779b9ed74c545c8956f4d75d01c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x92102468c7d210e84ed785264377df8245af1ef2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x0000000000000000000000000000000000000000000000000000000000000100'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Sign not verified
  says: 'sale opened, free: a test key''s signature is refused while the stored key differs'
  for:
  - what
- id: mint-test-key
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  from: '0x4ed878a580ed803f37ff69c90815478b9eb6794c'
  data: '0xccc2af67000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041f08837cba10ca16aba4c7c14323cde3ae50d7984c189f712a9bdb771ebf0558823de79992c69cd519d6328b7d6123551d819554779b9ed74c545c8956f4d75d01c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x92102468c7d210e84ed785264377df8245af1ef2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x0000000000000000000000000000000000000000000000000000000000000100'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: with the stored signer slot set to the test key, the same signature mints
  for:
  - what
- id: toggle-src
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  lines:
  - 415
  - 417
  has: function toogleSale() public onlyOwner {
  says: toogleSale flips the whitelist flag and is owner-only
  for:
  - evidence-2
  - what
- id: setter-src
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  lines:
  - 411
  - 413
  has: function setAdminAddress(address adress) public onlyOwner {
  says: setAdminAddress replaces the stored signer and is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: toggle-owner
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  from: '0x5d30e3eb3d8cda028d43d3b70d3285de20fd4a2f'
  data: '0x814c3634'
  is: 0x
  says: the owner's toogleSale call succeeds at the block
  for:
  - evidence-2
  - what
- id: toggle-other
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  from: '0x4ed878a580ed803f37ff69c90815478b9eb6794c'
  data: '0x814c3634'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account's toogleSale call reverts
  for:
  - evidence-2
  - what
- id: set-owner
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  from: '0x5d30e3eb3d8cda028d43d3b70d3285de20fd4a2f'
  data: '0x2c1e816d00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: the owner's setAdminAddress call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x92102468c7d210e84ed785264377df8245af1ef2'
  from: '0x4ed878a580ed803f37ff69c90815478b9eb6794c'
  data: '0x2c1e816d00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account's setAdminAddress call reverts
  for:
  - evidence-2
  - what
- id: teammint
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  line: 345
  has: function teamMint( address  user, uint numberOfTokens) public payable nonReentrant onlyOwner{
  says: the owner can mint to any address with teamMint, without a signature
  for:
  - evidence-3
- id: opensale
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  lines:
  - 331
  - 332
  has: require(startOpenSale, "Sale is stoped");
  says: openSale needs no signature, only the startOpenSale flag
  for:
  - evidence-3
- id: toggle-open
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  lines:
  - 419
  - 421
  has: function toogleOpenSale() public onlyOwner {
  says: only the owner flips the public sale flag
  for:
  - evidence-3
- id: ecdsa-lib
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/release-v4.8/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin's recover calls ecrecover with all remaining gas
  for:
  - notes
- id: setlimit
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  line: 423
  has: function setLimit(uint256 _newLimit) public onlyOwner {
  says: setLimit, owner-only, changes the per-buyer limit
  for:
  - notes
- id: setcost
  source: '0x92102468c7d210e84ed785264377df8245af1ef2'
  file: contracts/PI.sol
  line: 358
  has: function setCost(uint256 _newCost) public onlyOwner {
  says: setCost, owner-only, changes the price
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change recovers an account holding an EIP-7702 delegation and refuses only real code
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-92102468, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: PQ-17, not PQ-19 (no owner call lets one buyer pay the whitelist price); dormant,
    sale off, the owner can reopen it and replace the signer. INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitlistSale requires ECDSA recover == adminAddress (PI.sol:313-317, no 1271); dormant: wl-off and mint-now revert; owner's toogleSale/setAdminAddress succeed, others revert"
  claims: "6c2439adce2f74540181ca75de6fa1ee171c5023fec139157256d38d9dec4269"
related: []
---

## What happens

Whitelist mints need the buyer's address signed with ECDSA by the stored signer, set to the owner's address. Dormant: sale off, 0 of 250 minted, 1 per buyer; the owner can reopen it (toogleSale) and replace the key. Once the signer's account has real code, its signatures are refused.

## Evidence

- [whitlistSale](https://etherscan.io/address/0x92102468c7d210e84ed785264377df8245af1ef2#code) recovers the buyer's signed address with ECDSA and requires it to equal adminAddress; it never asks the signer's account.
- The [owner](https://etherscan.io/address/0x5d30e3eb3d8cda028d43d3b70d3285de20fd4a2f) can replace the signer with setAdminAddress and reopen the sale with toogleSale; other accounts cannot.
- The owner can also [mint with teamMint, or open a public sale](https://etherscan.io/address/0x92102468c7d210e84ed785264377df8245af1ef2#code) that needs no signature.

## Reviewer notes

### Mechanism

whitlistSale (PI.sol, lines 312-329) requires startWhitelistSale (313), hashes the caller's address with the Ethereum signed-message prefix (314-315), recovers it with OpenZeppelin ECDSA (316) and requires adminAddress (317); then a per-buyer limit of PerfectOnSell, supply below MAX and payment of cost (319-322). The message has no nonce or expiry. At the block adminAddress and owner are the same account without code that has sent transactions; startWhitelistSale and startOpenSale are false; totalSupply is 0 and token_id is 1; MAX is 251, PerfectOnSell 1, cost 0.12 ETH. A signed mint reverts on the flag; with the flag set and cost zeroed by override, a test key's signature is refused, and mints once adminAddress holds that key. toogleSale and setAdminAddress succeed from the owner and revert from another account. setLimit and setCost are owner-only setters of the other guards.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: OpenZeppelin's recover calls Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: a signature-rechecked issue: the signature is checked in the same call that mints.
- Ruled out: a closed path: the owner can reopen the sale and replace the signer at the block, so it is dormant.
- Ruled out: a fixed signer: setAdminAddress replaces it, and the owner's call succeeds.
- Ruled out: a signed shortcut with a direct twin: teamMint mints free to any address and openSale opens to everyone; neither lets one chosen buyer pay the whitelist price.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
