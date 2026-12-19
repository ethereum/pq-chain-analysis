---
id: chlcrowdsale-7ddb63f5-rotate-signer-before-migrating
format: 2
title: CHL sale's contribution signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can then add another signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  name: CHLCrowdsale
  project: chellecoin
  code: verified
  code_url: https://etherscan.io/address/0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x966917a4c19888a012786d3220126090b8236da2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner and remove the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  file: CHLToken.sol
  line: 1119
  has: return ecrecover(keccak256(abi.encodePacked(prefix, hash)), _v, _r, _s);
  says: verify returns the address ecrecover recovers from the signed message
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  file: CHLToken.sol
  line: 1115
  has: bytes32 hash = keccak256(abi.encodePacked(this, _sender));
  says: the signed message is this contract's address and the buyer's address
  for:
  - what
- id: require
  source: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  file: CHLToken.sol
  lines:
  - 1392
  - 1394
  has: require(signers[recoveredAddress]);
  says: contribute requires the recovered address to be in the signer list
  for:
  - evidence-1
  - justification
  - what
- id: addsigner
  source: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  file: CHLToken.sol
  lines:
  - 1059
  - 1060
  has: function addSigner(address _signer) public onlyOwner {
  says: the owner adds signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: removesigner
  source: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  file: CHLToken.sol
  lines:
  - 1064
  - 1065
  has: signers[_signer] = false;
  says: the owner removes signers
  for:
  - action
- id: owner
  call: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  fn: owner()(address)
  is: '0x966917a4c19888a012786d3220126090b8236da2'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-eoa
  nonce: '0x966917a4c19888a012786d3220126090b8236da2'
  is: 790
  says: the owner is an account that has sent 790 transactions
  for:
  - action
  - justification
- id: state
  call: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  fn: getState()(uint8)
  is: '4'
  says: 'the sale reports state Success: it is over'
  for:
  - what
- id: enddate
  call: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  fn: endDate()(uint256)
  is: '1551474000'
  says: the sale ended on 2019-03-01
  for:
  - what
- id: dates
  call: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  fn: pricingStrategy()(address)
  is: '0x4c809a6dc4a9babea959103bfd560c81cf7c415e'
  says: the pricing strategy whose tier dates the sale reads
  for:
  - what
- id: updatetier
  source: '0x4c809a6dc4a9babea959103bfd560c81cf7c415e'
  file: CHLToken.sol
  lines:
  - 1829
  - 1854
  has: tier.endDate = _end;
  says: the pricing strategy's owner can rewrite a tier's start and end dates
  for:
  - what
- id: pricing-owner
  call: '0x4c809a6dc4a9babea959103bfd560c81cf7c415e'
  fn: owner()(address)
  is: '0x966917a4c19888a012786d3220126090b8236da2'
  says: the pricing strategy has the same owner
  for:
  - what
- id: addsigner-tx
  tx: '0x64022ac405716bf3db2ab3658e3852fd32e3f5f1b17c97147f08a36f8a5e2275'
  to: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  ok: true
  says: the owner's addSigner transaction succeeded
  for:
  - evidence-2
- id: signer-set
  call: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  fn: signers(address)(bool)
  args:
  - '0xc9601c87640c39189328c1ef44b754b410573072'
  is: 'true'
  says: the signer added in that transaction is still in the list
  for:
  - evidence-2
- id: signer-eoa
  code: '0xc9601c87640c39189328c1ef44b754b410573072'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: team
  source: '0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d'
  file: CHLToken.sol
  line: 543
  has: OpenZeppelinERC20(0, 'ChelleCoin', 18, 'CHL', false)
  says: the verified source names the token ChelleCoin
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ddb63f5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: CHLCrowdsale. Signed contributions need an ECDSA signature from a signer the owner listed
    (0xc9601c87, no code); whitelisted buyers can also pay directly. Nothing breaks unless that signer moves to
    code: PQ-17 INFORMATIONAL. The sale ended in 2019 but is not finalized and the owner (live, 790 transactions)
    can reopen it and add a signer first. Refuter agrees; no corrections.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "77b890780944dcb8dbdafcc4d5bbecb4aa2908f931d661173c2fe13faadb0477"
related: []
---

## What happens

This CHL sale accepts a signed contribution only if a signer the owner added signed the buyer's address with ECDSA. The sale has been over since March 2019; the owner can reopen it by changing its dates. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [contribute](https://etherscan.io/address/0x7ddb63f501c8f80a1280a9bc1858aca6910b9c1d#code) recovers the signer with ecrecover and requires it to be in the owner's signer list.
- The owner [added the signer](https://etherscan.io/tx/0x64022ac405716bf3db2ab3658e3852fd32e3f5f1b17c97147f08a36f8a5e2275) in February 2019; it is still in the list.

## Reviewer notes

### Mechanism

CHLCrowdsale.contribute (lines 1392-1394) calls verify (lines 1114-1119), which hashes this contract's address and msg.sender with the Ethereum signed-message prefix and returns ecrecover's result; contribute requires signers[recovered] and then runs internalContribution, which requires the state InCrowdsale. signers is set by addSigner and removeSigner (lines 1059-1066), both onlyOwner (lines 283-284). The owner, an account with no code and nonce 790 at the block, added 0xc9601c87640c39189328c1ef44b754b410573072 as signer in tx 0x64022ac4 (block 7,218,646); signers(that address) is still true at the block and the address has no code. The sale's dates come from the pricing strategy 0x4c809a6d (getActualDates); getState() returns 4 (Success), endDate is 1,551,474,000 (2019-03-01). The pricing strategy's updateTier (onlyOwner, same owner) rewrites a tier's start and end dates, which would reopen the sale. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so signers[0] is false and contribute reverts; the owner can add a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify calls ecrecover only (lines 1114-1119) and contribute has no other branch (lines 1392-1394).
- Ruled out: a closed path: the sale is over (getState 4), but the pricing strategy's owner, a live account with no code, can rewrite tier dates with updateTier, so the path can reopen.
- Ruled out: a lockout of buyers: the fallback lets whitelisted buyers contribute without a signature (allowWhitelisted is true), and externalContribution lets an agent contribute for anyone; the signer address is itself an external-contribution agent at the block.
- Ruled out: funds at stake here: the contract holds 0 ETH at the block; tokens it may hold were not enumerated, so the card makes no claim about holdings.
- Ruled out: the token 0x8b8e088c, whose row was removed: it recovers nothing itself and names this contract as crowdsale().

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
