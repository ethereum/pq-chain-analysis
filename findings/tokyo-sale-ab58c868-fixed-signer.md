---
id: tokyo-sale-ab58c868-fixed-signer
format: 2
title: Tokyo Degenerates presale stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab58c8683c28901a52c347354c141bfd13e26831'
  name: tokyo_sale
  code: verified
  code_url: https://etherscan.io/address/0xab58c8683c28901a52c347354c141bfd13e26831#code
  copies: 3
  family: f41539de7e9de4f9bad19b362683e420
  upgradeable: 'no'
  admin: '0x6e1b479afe54e401f15df107977f3d9337acc2c8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: presigner
  source: '0xab58c8683c28901a52c347354c141bfd13e26831'
  file: contracts/configuration/configuration.sol
  line: 108
  has: address             constant _presigner = 0x419B3f5982DA6AD4D590c44B071409f3982ce810;
  says: the presale signer is a constant fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xab58c8683c28901a52c347354c141bfd13e26831'
  file: contracts/sale/tokyo_sale.sol
  lines:
  - 221
  - 229
  has: _presigner == recovered;
  says: verify recovers the signature with ecrecover and accepts it only when it equals the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: gate-eth
  source: '0xab58c8683c28901a52c347354c141bfd13e26831'
  file: contracts/sale/tokyo_sale.sol
  lines:
  - 150
  - 151
  has: require(verify(msg.sender,signature) ,"Invalid Presale Secret");
  says: mintPresale requires the presale signature
  for:
  - what
- id: gate-ens
  source: '0xab58c8683c28901a52c347354c141bfd13e26831'
  file: contracts/sale/tokyo_sale.sol
  lines:
  - 118
  - 119
  has: require(verify(msg.sender,signature) ,"Invalid Presale Secret");
  says: mintPresaleWithENS requires the presale signature
  for:
  - what
- id: signer-code
  code: '0x419b3f5982da6ad4d590c44b071409f3982ce810'
  is: empty
  says: the presale signer's account has no code at the block
  for:
  - what
- id: presale-off
  call: '0xab58c8683c28901a52c347354c141bfd13e26831'
  fn: checkPresaleIsActive()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - what
- id: sale-off
  call: '0xab58c8683c28901a52c347354c141bfd13e26831'
  fn: checkSaleIsActive()(bool)
  is: false
  says: the public sale is closed at the block
  for:
  - what
- id: reopen
  source: '0xab58c8683c28901a52c347354c141bfd13e26831'
  file: contracts/sale/tokyo_sale.sol
  lines:
  - 169
  - 175
  has: function setPresaleStatus(bool active) external onlyOwner {
  says: the owner can open the sale and the presale
  for:
  - evidence-2
  - what
- id: owner
  call: '0xab58c8683c28901a52c347354c141bfd13e26831'
  fn: owner()(address)
  is: '0x6e1b479afe54e401f15df107977f3d9337acc2c8'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x6e1b479afe54e401f15df107977f3d9337acc2c8'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: owner-nonce
  nonce: '0x6e1b479afe54e401f15df107977f3d9337acc2c8'
  is: 28
  says: the owner has sent 28 transactions
  for:
  - notes
- id: reopen-call
  call: '0xab58c8683c28901a52c347354c141bfd13e26831'
  data: '0x8895283f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6e1b479afe54e401f15df107977f3d9337acc2c8'
  is: 0x
  says: setPresaleStatus(true) from the owner succeeds at the block
  for:
  - what
- id: sold
  call: '0xab58c8683c28901a52c347354c141bfd13e26831'
  fn: _presaleSold()(uint256)
  is: 14
  says: 14 of the 1,000 presale cards are sold
  for:
  - notes
- id: token-mint
  call: '0xabfbeed8a1bc3ece0d3615d5a324a2753192d893'
  data: '0x134f33370000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xab58c8683c28901a52c347354c141bfd13e26831'
  is: 0x
  says: the token still mints cards when this sale asks
  for:
  - what
- id: public-mint
  source: '0xab58c8683c28901a52c347354c141bfd13e26831'
  file: contracts/sale/tokyo_sale.sol
  lines:
  - 144
  - 148
  has: _mintPayable(numberOfCards, msg.sender, _fullPrice);
  says: the public mint needs no signature and charges the full price
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xab58c8683c28901a52c347354c141bfd13e26831'
  is: 0
  says: the sale holds no ETH; payments are forwarded on mint
  for:
  - notes
- id: who-sends
  source: '0xab58c8683c28901a52c347354c141bfd13e26831'
  file: 'contracts/sale/tokyo_sale.sol'
  line: 119
  has: 'require(verify(msg.sender,signature) ,"Invalid Presale Secret");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-ab58c868, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tokyo Degenerates sale (verified): presale mints accept only signatures from a constant signer,
    checked with plain ecrecover and no ERC-1271. Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL.
    Both sales closed at the block, but the live owner can reopen them (14 of 1,000 presale cards sold), so dormant;
    the public mint needs no signature but costs more. Action and whose empty (key holder not shown). Refuter agreed;
    no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: verify returns _presigner == recovered against a constant (configuration.sol:108) with no setter and no proxy; owner can reopen; every node check returns ok, so PQ-17 fits"
  claims: "c6eb601856b22dbb8ea2058de57a1bc1e0d70d18acd20c6d55ccf9ddb48846db"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "34fae92d361f82fa43ffe3f64dae6c96492a10dd97355bacf502da487c65bfc6"
related: []
---

## What happens

This sale mints presale cards only for buyers who send a signature from one signer address written into its code. If that signer's account takes real code, presale signatures stop counting. Both sales are closed; the owner can reopen them. Minters can't make the key vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0xab58c8683c28901a52c347354c141bfd13e26831#code) compares the recovered address with a constant presale signer, which no function can change.
- The [owner](https://etherscan.io/address/0x6e1b479afe54e401f15df107977f3d9337acc2c8) can reopen the presale; the public sale mints at full price with no signature.

## Reviewer notes

### Mechanism

mintPresale and mintPresaleWithENS (tokyo_sale.sol lines 118-156) first require verify(msg.sender, signature). verify (lines 200-230) hashes the buyer's address, wraps it in the Ethereum signed message prefix, recovers it with ecrecover and returns true only when the result equals _presigner, a constant (configuration.sol line 108). No setter exists for a constant, and the contract is not a proxy, so only a new deployment changes the signer. The presale also needs checkPresaleIsActive (lines 194-198): _presaleActive, set by the owner through setPresaleStatus (line 173), or a timed window set by setPresaleDates; both are off at the block. The owner is an account with no code (28 transactions). Cards are minted through the token at 0xabfbeed8a1bc3ece0d3615d5a324a2753192d893, which still accepts mintCards from this sale at the block. The public mint (lines 144-148) needs no signature, at 0.08 ETH instead of 0.05 ETH. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify has none (lines 200-230).
- Ruled out: a rated finding for a signature already relied on: the buyer's signature is checked in the same call that mints, so nobody has acted on it before.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all remaining gas (line 221).
- Ruled out: a path closed for good: the owner, an account with no code, can reopen the presale, 14 of the 1,000 presale cards are sold, and the token accepts mints from this sale at the block.
- Ruled out: the signer key unset or already code: the constant is non-zero and its account has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
